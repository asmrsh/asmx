    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_clear_x86_tls;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_clear_x86_tls              // -- Begin function asmx_clear_x86_tls
    .p2align	2
asmx_clear_x86_tls:                     // @asmx_clear_x86_tls
// %bb.0:                               // %entry
    stp	x19, x30, [sp, #-16]!           // 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #176]
    cbz	x0, .LBB0_2
// %bb.1:                               // %next.4
    bl	free
.LBB0_2:                                // %bb.cleared
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    stp	q0, q0, [x19, #176]
    str	d1, [x19, #208]
    ldp	x19, x30, [sp], #16             // 16-byte Folded Reload
    ret
                                        // -- End function
    .def	ie_address;
    .scl	2;
    .type	32;
    .endef
    .globl	ie_address                      // -- Begin function ie_address
    .p2align	2
ie_address:                             // @ie_address
.seh_proc ie_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x30, [sp, #48]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 48
    .seh_endprologue
    cmp	x2, #5
    b.lo	.LBB1_9
// %bb.1:                               // %next.25
    mov	x19, x0
    ldr	x0, [x1, x0]
    mov	x21, x1
    adrp	x1, ie_fs
    add	x1, x1, :lo12:ie_fs
    mov	x22, x4
    mov	x20, x3
    mov	x23, x2
    bl	asmx_streq
    cbz	x0, .LBB1_9
// %bb.2:                               // %next.36
    add	x24, x19, #8
    ldr	x8, [x24, x21]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB1_9
// %bb.3:                               // %next.47
    add	x25, x21, #16
    ldr	x0, [x25, x19]
    ldrb	w8, [x0]
    cmp	w8, #40
    b.ne	.LBB1_6
.LBB1_4:                                // %bb.open_paren
    ldr	x0, [x24, x25]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cmp	x0, x20
    b.ne	.LBB1_9
// %bb.5:                               // %next.94
    add	x0, x25, #16
    ldr	x8, [x0, x19]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB1_9
    b	.LBB1_10
.LBB1_6:                                // %next.58
    cmp	x23, #5
    b.eq	.LBB1_9
// %bb.7:                               // %next.62
    mov	x1, x22
    bl	asmx_literal
    cbz	x0, .LBB1_9
// %bb.8:                               // %next.69
    add	x25, x21, #24
    ldr	x8, [x25, x19]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.eq	.LBB1_4
.LBB1_9:                                // %bb.no
    mov	x0, xzr
.LBB1_10:                               // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #48]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 48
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
    .def	ie_register;
    .scl	2;
    .type	32;
    .endef
    .globl	ie_register                     // -- Begin function ie_register
    .p2align	2
ie_register:                            // @ie_register
.seh_proc ie_register
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    mov	w1, #56                         // =0x38
    mov	x19, x0
    bl	asmx_x86_register
    cbnz	x0, .LBB2_3
// %bb.1:                               // %next.115
    mov	x0, x19
    mov	w1, #52                         // =0x34
    bl	asmx_x86_register
    cbnz	x0, .LBB2_3
// %bb.2:                               // %next.121
    mov	x0, x19
    mov	w1, #50                         // =0x32
    bl	asmx_x86_register
    cbz	x0, .LBB2_4
.LBB2_3:                                // %bb.done
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
.LBB2_4:                                // %next.127
    mov	x0, x19
    mov	w1, #49                         // =0x31
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    b	asmx_x86_register
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	x86_tls_preserves_basis;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_tls_preserves_basis         // -- Begin function x86_tls_preserves_basis
    .p2align	2
x86_tls_preserves_basis:                // @x86_tls_preserves_basis
// %bb.0:                               // %entry
    movi	d0, #0x0000000000ffff
    ldr	h1, [x0]
    ldrb	w9, [x0, #2]
    mov	w10, #28525                     // =0x6f6d
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x10
    mov	w10, #118                       // =0x76
    ccmp	w9, w10, #0, eq
    mov	w10, #25697                     // =0x6461
    cset	w11, eq
    cmp	x8, x10
    mov	w10, #100                       // =0x64
    ccmp	w9, w10, #0, eq
    mov	w10, #25964                     // =0x656c
    csinc	w11, w11, wzr, ne
    cmp	x8, x10
    mov	w8, #97                         // =0x61
    ccmp	w9, w8, #0, eq
    csinc	w0, w11, wzr, ne
    ret
                                        // -- End function
    .def	x86_add_thread_pointer;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_add_thread_pointer          // -- Begin function x86_add_thread_pointer
    .p2align	2
x86_add_thread_pointer:                 // @x86_add_thread_pointer
.seh_proc x86_add_thread_pointer
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    cmp	x3, #6
    b.ne	.LBB4_8
// %bb.1:                               // %next.176
    mov	x20, x0
    ldr	x0, [x2]
    mov	x19, x1
    adrp	x1, ie_add
    add	x1, x1, :lo12:ie_add
    mov	x21, x2
    mov	x22, x4
    bl	asmx_streq
    cbz	x0, .LBB4_9
// %bb.2:                               // %next.186
    ldr	x0, [x21, #8]
    adrp	x1, ie_fs
    add	x1, x1, :lo12:ie_fs
    bl	asmx_streq
    cbz	x0, .LBB4_9
// %bb.3:                               // %next.196
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB4_8
// %bb.4:                               // %next.204
    ldr	x0, [x21, #24]
    adrp	x1, ie_zero
    add	x1, x1, :lo12:ie_zero
    bl	asmx_streq
    cbz	x0, .LBB4_9
// %bb.5:                               // %next.214
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_8
// %bb.6:                               // %next.222
    ldr	x0, [x21, #40]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cmp	x0, x22
    b.ne	.LBB4_8
// %bb.7:                               // %next.233
    mov	x3, x22
    adrp	x1, ie_materialize
    add	x1, x1, :lo12:ie_materialize
    mov	x0, x20
    mov	x2, x19
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB4_9
.LBB4_8:
    mov	x0, xzr
.LBB4_9:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_x86_tls_initial;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_tls_initial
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
    .globl	asmx_lower_x86_tls_initial
    .p2align	2
asmx_lower_x86_tls_initial:             // @asmx_lower_x86_tls_initial
.seh_proc asmx_lower_x86_tls_initial
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 96
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x27, 64
    str	x30, [sp, #80]                  // 8-byte Spill
    .seh_save_reg	x30, 80
    .seh_endprologue
    ldr	x22, [x2]
    ldr	x24, [x4, #192]
    mov	x19, x4
    mov	x23, x3
    mov	x21, x2
    mov	x20, x1
    cmp	x3, #7
    mov	x25, x0
    b.ne	.LBB5_10
// %bb.1:                               // %next.258
    adrp	x1, ie_mov
    add	x1, x1, :lo12:ie_mov
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB5_10
// %bb.2:                               // %next.266
    ldr	x26, [x21, #8]
    mov	x0, x26
    bl	asmx_x86_initial_symbol
    cbz	x0, .LBB5_10
// %bb.3:                               // %next.273
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB5_9
// %bb.4:                               // %next.281
    ldr	x0, [x21, #24]
    adrp	x1, gd_rip
    add	x1, x1, :lo12:gd_rip
    bl	asmx_streq
    cbz	x0, .LBB5_9
// %bb.5:                               // %next.291
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB5_9
// %bb.6:                               // %next.299
    ldr	x8, [x21, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_9
// %bb.7:                               // %next.307
    ldr	x0, [x21, #48]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbz	x0, .LBB5_9
// %bb.8:                               // %next.315
    adrp	x1, ie_rsp
    add	x1, x1, :lo12:ie_rsp
    mov	x21, x0
    bl	asmx_streq
    cbz	x0, .LBB5_38
.LBB5_9:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB5_19
.LBB5_10:                               // %bb.boundary
    cbz	x24, .LBB5_13
// %bb.11:                              // %next.351
    mov	x0, x25
    mov	x1, x20
    mov	x2, x21
    mov	x3, x23
    mov	x4, x24
    bl	x86_add_thread_pointer
    cbz	x0, .LBB5_14
// %bb.12:                              // %bb.release
    movi	v0.2d, #0000000000000000
    mov	w0, #1                          // =0x1
    str	d0, [x19, #192]
    str	d0, [x19, #40]
    b	.LBB5_19
.LBB5_13:
    mov	x0, xzr
    b	.LBB5_19
.LBB5_14:                               // %next.364
    ldrb	w8, [x22]
    cmp	w8, #46
    b.eq	.LBB5_18
// %bb.15:                              // %next.364
    cmp	w8, #106
    b.eq	.LBB5_18
// %bb.16:                              // %next.375
    adrp	x1, gd_call
    add	x1, x1, :lo12:gd_call
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB5_18
// %bb.17:                              // %next.383
    adrp	x1, gd_callq
    add	x1, x1, :lo12:gd_callq
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB5_20
.LBB5_18:                               // %bb.clear
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    str	d0, [x19, #192]
.LBB5_19:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    ret
.LBB5_20:                               // %next.391
    cmp	x23, #2
    b.ne	.LBB5_22
// %bb.21:                              // %next.395
    ldr	x8, [x21, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.eq	.LBB5_18
    b	.LBB5_23
.LBB5_22:                               // %bb.scan
    b.lo	.LBB5_18
.LBB5_23:                               // %next.408.outer.preheader
    mov	w8, #1                          // =0x1
    mov	w28, #1                         // =0x1
.LBB5_24:                               // %next.408.outer
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_26 Depth 2
    lsl	x25, x28, #3
    sub	x26, x23, x28
    str	x8, [sp, #88]                   // 8-byte Spill
    b	.LBB5_26
.LBB5_25:                               // %bb.advance
                                        //   in Loop: Header=BB5_26 Depth=2
    add	x28, x28, #1
    add	x25, x25, #8
    sub	x26, x26, #1
    cmp	x28, x23
    b.hs	.LBB5_34
.LBB5_26:                               // %next.408
                                        //   Parent Loop BB5_24 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x21
    mov	x1, x25
    mov	x2, x26
    mov	x3, x24
    mov	x4, x20
    bl	ie_address
    cbnz	x0, .LBB5_33
// %bb.27:                              // %bb.other
                                        //   in Loop: Header=BB5_26 Depth=2
    ldr	x27, [x21, x25]
    mov	w1, #56                         // =0x38
    mov	x0, x27
    bl	asmx_x86_register
    cbnz	x0, .LBB5_31
// %bb.28:                              // %next.115.i
                                        //   in Loop: Header=BB5_26 Depth=2
    mov	x0, x27
    mov	w1, #52                         // =0x34
    bl	asmx_x86_register
    cbnz	x0, .LBB5_31
// %bb.29:                              // %next.121.i
                                        //   in Loop: Header=BB5_26 Depth=2
    mov	x0, x27
    mov	w1, #50                         // =0x32
    bl	asmx_x86_register
    cbnz	x0, .LBB5_31
// %bb.30:                              // %next.127.i
                                        //   in Loop: Header=BB5_26 Depth=2
    mov	x0, x27
    mov	w1, #49                         // =0x31
    bl	asmx_x86_register
.LBB5_31:                               // %ie_register.exit
                                        //   in Loop: Header=BB5_26 Depth=2
    cmp	x0, x24
    b.ne	.LBB5_25
// %bb.32:                              // %next.443
                                        //   in Loop: Header=BB5_26 Depth=2
    movi	v0.2d, #0000000000000000
    str	d0, [x19, #192]
    b	.LBB5_25
.LBB5_33:                               // %bb.advance.thread
                                        //   in Loop: Header=BB5_24 Depth=1
    mov	x26, x0
    mov	x0, x21
    mov	x1, x25
    bl	asmx_x86_mark_initial_tls
    lsr	x8, x26, #3
    add	x28, x8, #1
    mov	w8, wzr
    cmp	x28, x23
    b.lo	.LBB5_24
    b	.LBB5_35
.LBB5_34:                               // %bb.continuation
    ldr	x8, [sp, #88]                   // 8-byte Reload
    tbnz	w8, #0, .LBB5_18
.LBB5_35:                               // %next.449
    movi	d0, #0x0000000000ffff
    ldr	h1, [x22]
    ldrb	w10, [x22, #2]
    mov	w8, #28525                      // =0x6f6d
    mov	w9, #25697                      // =0x6461
    mov	w12, #25964                     // =0x656c
    cmp	w10, #118
    mov	x0, xzr
    and	v0.8b, v1.8b, v0.8b
    fmov	x11, d0
    ccmp	x11, x8, #0, eq
    cset	w8, ne
    cmp	w10, #100
    ccmp	x11, x9, #0, eq
    cset	w9, ne
    cmp	x11, x12
    mov	w11, #97                        // =0x61
    ccmp	w10, w11, #0, eq
    b.eq	.LBB5_19
// %bb.36:                              // %next.449
    cbz	w8, .LBB5_19
// %bb.37:                              // %next.449
    cbnz	w9, .LBB5_18
    b	.LBB5_19
.LBB5_38:                               // %next.323
    adrp	x3, ie_initial
    add	x3, x3, :lo12:ie_initial
    mov	x0, x25
    mov	x1, x20
    mov	x2, x26
    bl	asmx_x86_initial_tls
    cbz	x0, .LBB5_9
// %bb.39:                              // %next.335
    adrp	x1, ie_kill
    add	x1, x1, :lo12:ie_kill
    mov	x2, x20
    mov	x3, x21
    bl	asmx_render
    adrp	x8, .LCPI5_0
    dup	v0.2d, x21
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w0, #1                          // =0x1
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #192]
    b	.LBB5_19
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	x86_tls_local_name;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_tls_local_name              // -- Begin function x86_tls_local_name
    .p2align	2
x86_tls_local_name:                     // @x86_tls_local_name
.seh_proc x86_tls_local_name
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x20, x1
    mov	x19, x0
    bl	asmx_is_data_name
    cbz	x0, .LBB6_4
// %bb.1:                               // %next.470
    add	x21, x20, #56
    mov	w20, #1                         // =0x1
.LBB6_2:                                // %bb.externs
                                        // =>This Inner Loop Header: Depth=1
    ldr	x21, [x21]
    cbz	x21, .LBB6_5
// %bb.3:                               // %next.474
                                        //   in Loop: Header=BB6_2 Depth=1
    ldr	x1, [x21, #8]
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB6_2
.LBB6_4:
    mov	x20, xzr
.LBB6_5:                                // %common.ret
    mov	x0, x20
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
    .def	asmx_lower_x86_tls_module;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_tls_module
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
    .text
    .globl	asmx_lower_x86_tls_module
    .p2align	2
asmx_lower_x86_tls_module:              // @asmx_lower_x86_tls_module
.seh_proc asmx_lower_x86_tls_module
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
    .seh_endprologue
    ldr	x8, [x4, #200]
    cbz	x8, .LBB7_21
// %bb.1:                               // %next.496
    mov	x22, x1
    adrp	x0, ld_rax
    add	x0, x0, :lo12:ld_rax
    mov	w1, #56                         // =0x38
    mov	x19, x4
    mov	x21, x3
    mov	x20, x2
    bl	asmx_x86_register
    cmp	x21, #2
    b.lo	.LBB7_26
// %bb.2:                               // %next.506.lr.ph.lr.ph
    adrp	x8, .LCPI7_0
    adrp	x9, .LCPI7_2
    adrp	x10, .LCPI7_3
    ldr	q0, [x8, :lo12:.LCPI7_0]
    adrp	x8, .LCPI7_1
    mov	x23, x0
    mov	w27, wzr
    mov	w25, #1                         // =0x1
    mov	w28, #1                         // =0x1
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI7_1]
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI7_2]
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI7_3]
    str	q0, [sp]                        // 16-byte Spill
.LBB7_3:                                // %next.506.lr.ph
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB7_5 Depth 2
                                        //     Child Loop BB7_18 Depth 2
    lsl	x26, x25, #3
    b	.LBB7_5
.LBB7_4:                                // %bb.advance
                                        //   in Loop: Header=BB7_5 Depth=2
    add	x25, x25, #1
    add	x26, x26, #8
    cmp	x25, x21
    b.hs	.LBB7_22
.LBB7_5:                                // %next.506
                                        //   Parent Loop BB7_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x24, [x20, x26]
    mov	x0, x24
    bl	asmx_x86_module_symbol
    cbnz	x0, .LBB7_12
// %bb.6:                               // %bb.other
                                        //   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbnz	x0, .LBB7_9
// %bb.7:                               // %next.115.i
                                        //   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #52                         // =0x34
    bl	asmx_x86_register
    cbnz	x0, .LBB7_9
// %bb.8:                               // %next.121.i
                                        //   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #50                         // =0x32
    bl	asmx_x86_register
    cbz	x0, .LBB7_11
.LBB7_9:                                // %ie_register.exit
                                        //   in Loop: Header=BB7_5 Depth=2
    cmp	x0, x23
    b.ne	.LBB7_4
.LBB7_10:                               // %next.585
                                        //   in Loop: Header=BB7_5 Depth=2
    movi	v0.2d, #0000000000000000
    str	d0, [x19, #200]
    b	.LBB7_4
.LBB7_11:                               // %next.127.i
                                        //   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #49                         // =0x31
    bl	asmx_x86_register
    cmp	x0, x23
    b.eq	.LBB7_10
    b	.LBB7_4
.LBB7_12:                               // %next.516
                                        //   in Loop: Header=BB7_3 Depth=1
    sub	x8, x21, x25
    cmp	x8, #4
    cset	w8, lo
    orr	w8, w27, w8
    tbnz	w8, #0, .LBB7_29
// %bb.13:                              // %next.525
                                        //   in Loop: Header=BB7_3 Depth=1
    add	x8, x20, x26
    ldr	x9, [x8, #8]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	.LBB7_29
// %bb.14:                              // %next.536
                                        //   in Loop: Header=BB7_3 Depth=1
    mov	x27, x0
    ldr	x0, [x8, #16]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cmp	x0, x23
    b.ne	.LBB7_29
// %bb.15:                              // %next.550
                                        //   in Loop: Header=BB7_3 Depth=1
    add	x8, x20, x26
    ldr	x8, [x8, #24]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB7_29
// %bb.16:                              // %next.561
                                        //   in Loop: Header=BB7_3 Depth=1
    mov	x0, x24
    strb	wzr, [x27]
    bl	asmx_is_data_name
    cbz	x0, .LBB7_28
// %bb.17:                              // %bb.externs.i.preheader
                                        //   in Loop: Header=BB7_3 Depth=1
    add	x26, x19, #56
.LBB7_18:                               // %bb.externs.i
                                        //   Parent Loop BB7_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x26, [x26]
    cbz	x26, .LBB7_20
// %bb.19:                              // %next.474.i
                                        //   in Loop: Header=BB7_18 Depth=2
    ldr	x1, [x26, #8]
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB7_18
    b	.LBB7_28
.LBB7_20:                               // %next.572
                                        //   in Loop: Header=BB7_3 Depth=1
    dup	v0.2d, x24
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    add	x25, x25, #4
    mov	w8, #64                         // =0x40
    mov	w28, wzr
    cmp	x25, x21
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    strb	w8, [x27]
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	w27, #1                         // =0x1
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #32]
    b.lo	.LBB7_3
    b	.LBB7_23
.LBB7_21:
    mov	x0, xzr
    b	.LBB7_27
.LBB7_22:                               // %bb.completed
    tbnz	w28, #0, .LBB7_26
.LBB7_23:                               // %next.591
    ldr	x8, [x20]
    movi	d0, #0x0000000000ffff
    mov	w9, #25697                      // =0x6461
    mov	w12, #25964                     // =0x656c
    mov	x0, xzr
    ldr	h1, [x8]
    ldrb	w10, [x8, #2]
    mov	w8, #28525                      // =0x6f6d
    and	v0.8b, v1.8b, v0.8b
    cmp	w10, #118
    fmov	x11, d0
    ccmp	x11, x8, #0, eq
    cset	w8, ne
    cmp	w10, #100
    ccmp	x11, x9, #0, eq
    cset	w9, ne
    cmp	x11, x12
    mov	w11, #97                        // =0x61
    ccmp	w10, w11, #0, eq
    b.eq	.LBB7_27
// %bb.24:                              // %next.591
    cbz	w8, .LBB7_27
// %bb.25:                              // %next.591
    cbz	w9, .LBB7_27
.LBB7_26:                               // %bb.clear
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    str	d0, [x19, #200]
.LBB7_27:                               // %common.ret
    .seh_startepilogue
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
.LBB7_28:                               // %x86_tls_local_name.exit.thread
    mov	w8, #64                         // =0x40
    mov	x0, #-1                         // =0xffffffffffffffff
    strb	w8, [x27]
    b	.LBB7_27
.LBB7_29:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB7_27
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	x86_resolve_tls_descriptor;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_resolve_tls_descriptor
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
    .globl	x86_resolve_tls_descriptor
    .p2align	2
x86_resolve_tls_descriptor:             // @x86_resolve_tls_descriptor
.seh_proc x86_resolve_tls_descriptor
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
    cmp	x3, #5
    b.ne	.LBB8_12
// %bb.1:                               // %next.612
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB8_12
// %bb.2:                               // %next.620
    mov	x21, x0
    ldr	x0, [x2, #24]
    mov	x20, x1
    adrp	x1, ld_rax
    add	x1, x1, :lo12:ld_rax
    mov	x19, x5
    mov	x24, x4
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB8_12
// %bb.3:                               // %next.630
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB8_12
// %bb.4:                               // %next.638
    ldr	x8, [x22, #8]
    ldrb	w9, [x8]
    cmp	w9, #42
    b.ne	.LBB8_12
// %bb.5:                               // %next.646
    add	x23, x8, #1
    mov	x22, x23
    ldrb	w8, [x22]
    cbz	w8, .LBB8_12
.LBB8_6:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB8_8
// %bb.7:                               // %next.657
                                        //   in Loop: Header=BB8_6 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, .LBB8_6
    b	.LBB8_12
.LBB8_8:                                // %bb.relocation
    adrp	x1, descriptor_call
    add	x1, x1, :lo12:descriptor_call
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB8_10
// %bb.9:                               // %next.667
    adrp	x1, descriptor_lower_call
    add	x1, x1, :lo12:descriptor_lower_call
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB8_12
.LBB8_10:                               // %bb.descriptor
    mov	x0, x23
    mov	x1, x19
    strb	wzr, [x22]
    bl	asmx_streq
    mov	w8, #64                         // =0x40
    strb	w8, [x22]
    cbz	x0, .LBB8_12
// %bb.11:                              // %next.686
    adrp	x1, descriptor_load
    add	x1, x1, :lo12:descriptor_load
    mov	x0, x21
    mov	x2, x20
    mov	x3, x19
    bl	asmx_render
    mov	x0, x24
    bl	asmx_clear_x86_tls
    adrp	x0, ld_rax
    add	x0, x0, :lo12:ld_rax
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    adrp	x8, .LCPI8_0
    adrp	x9, .LCPI8_1
    dup	v0.2d, x0
    adrp	x10, .LCPI8_2
    ldr	q1, [x8, :lo12:.LCPI8_0]
    adrp	x8, .LCPI8_3
    ldr	q2, [x9, :lo12:.LCPI8_1]
    ldr	q3, [x10, :lo12:.LCPI8_2]
    ldr	q4, [x8, :lo12:.LCPI8_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w0, #1                          // =0x1
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    str	d1, [x24, #40]
    str	d0, [x24, #192]
    b	.LBB8_13
.LBB8_12:                               // %common.ret.loopexit
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB8_13:                               // %common.ret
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
    .def	asmx_lower_x86_tls_dynamic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_tls_dynamic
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
    .globl	asmx_lower_x86_tls_dynamic
    .p2align	2
asmx_lower_x86_tls_dynamic:             // @asmx_lower_x86_tls_dynamic
.seh_proc asmx_lower_x86_tls_dynamic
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
    ldr	x25, [x2]
    ldp	x22, x26, [x4, #176]
    mov	x23, x1
    mov	x20, x0
    adrp	x1, gd_data16
    add	x1, x1, :lo12:gd_data16
    mov	x0, x25
    mov	x19, x4
    mov	x24, x3
    mov	x21, x2
    bl	asmx_streq
    cbz	x0, .LBB9_2
// %bb.1:                               // %bb.data_prefix
    cmp	x22, #0
    mov	w8, #1                          // =0x1
    cinc	x8, x8, ne
    cmp	x24, #1
    ccmp	x26, x8, #2, eq
    b.lo	.LBB9_4
    b	.LBB9_5
.LBB9_2:                                // %next.729
    adrp	x1, gd_rex64
    add	x1, x1, :lo12:gd_rex64
    mov	x0, x25
    bl	asmx_streq
    cbz	x0, .LBB9_10
// %bb.3:                               // %bb.rex_prefix
    cmp	x24, #1
    ccmp	x26, #3, #2, eq
    ccmp	x22, #0, #4, lo
    b.eq	.LBB9_5
.LBB9_4:                                // %next.916
    ldr	x8, [x19, #208]
    cmp	x8, #2
    b.ne	.LBB9_6
.LBB9_5:                                // %bb.invalid
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB9_9
.LBB9_6:                                // %next.922
    add	x8, x26, #1
    adrp	x9, .LCPI9_0
    adrp	x10, .LCPI9_1
    dup	v0.2d, x8
    adrp	x8, .LCPI9_2
    ldr	q1, [x9, :lo12:.LCPI9_0]
    adrp	x9, .LCPI9_3
    ldr	q2, [x10, :lo12:.LCPI9_1]
    ldr	q3, [x8, :lo12:.LCPI9_2]
    ldr	q4, [x9, :lo12:.LCPI9_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #184]
.LBB9_7:                                // %common.ret
    strb	wzr, [x20]
.LBB9_8:                                // %common.ret
    mov	w0, #1                          // =0x1
.LBB9_9:                                // %common.ret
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
.LBB9_10:                               // %next.737
    cbz	x22, .LBB9_17
// %bb.11:                              // %bb.resolver
    adrp	x1, gd_callq
    add	x1, x1, :lo12:gd_callq
    mov	x0, x25
    bl	asmx_streq
    cbnz	x0, .LBB9_13
// %bb.12:                              // %next.938
    adrp	x1, gd_call
    add	x1, x1, :lo12:gd_call
    mov	x0, x25
    bl	asmx_streq
    cbz	x0, .LBB9_5
.LBB9_13:                               // %bb.resolver_target
    ldr	x8, [x19, #24]
    and	x8, x8, #0xf
    cmp	x8, #8
    b.ne	.LBB9_5
// %bb.14:                              // %next.954
    ldrb	w8, [x19, #49]
    cbnz	w8, .LBB9_5
// %bb.15:                              // %next.958
    ldr	x8, [x19, #208]
    cmp	x8, #2
    b.ne	.LBB9_33
// %bb.16:                              // %bb.descriptor_resolver
    mov	x0, x20
    mov	x1, x23
    mov	x2, x21
    mov	x3, x24
    mov	x4, x19
    mov	x5, x22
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
    b	x86_resolve_tls_descriptor
.LBB9_17:                               // %next.739
    adrp	x1, gd_lea
    add	x1, x1, :lo12:gd_lea
    mov	x0, x25
    bl	asmx_streq
    cmp	x24, #7
    ccmp	x0, #0, #4, eq
    b.eq	.LBB9_21
// %bb.18:                              // %next.751
    ldr	x23, [x21, #8]
    mov	x22, x23
    ldrb	w8, [x22]
    cbz	w8, .LBB9_21
.LBB9_19:                               // %bb.relocation
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB9_23
// %bb.20:                              // %next.762
                                        //   in Loop: Header=BB9_19 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, .LBB9_19
.LBB9_21:                               // %bb.outside
    cbnz	x26, .LBB9_5
// %bb.22:
    mov	x0, xzr
    b	.LBB9_9
.LBB9_23:                               // %bb.model
    adrp	x1, gd_relocation
    add	x1, x1, :lo12:gd_relocation
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB9_25
// %bb.24:                              // %next.772
    adrp	x1, gd_lower_relocation
    add	x1, x1, :lo12:gd_lower_relocation
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB9_42
.LBB9_25:
    mov	x24, xzr
.LBB9_26:                               // %bb.validate
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB9_5
// %bb.27:                              // %next.822
    ldr	x0, [x21, #24]
    adrp	x1, gd_rip
    add	x1, x1, :lo12:gd_rip
    bl	asmx_streq
    cbz	x0, .LBB9_5
// %bb.28:                              // %next.832
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB9_5
// %bb.29:                              // %next.840
    ldr	x8, [x21, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB9_5
// %bb.30:                              // %next.848
    ldr	x0, [x21, #48]
    adrp	x8, gd_rdi
    add	x8, x8, :lo12:gd_rdi
    cmp	x24, #2
    adrp	x9, ld_rax
    add	x9, x9, :lo12:ld_rax
    csel	x1, x9, x8, eq
    bl	asmx_streq
    cbz	x0, .LBB9_5
// %bb.31:                              // %next.865
    cmp	x24, #1
    mov	x0, x23
    strb	wzr, [x22]
    b.ne	.LBB9_45
// %bb.32:                              // %bb.local_symbol
    mov	x1, x19
    bl	x86_tls_local_name
    b	.LBB9_46
.LBB9_33:                               // %next.964
    ldr	x0, [x21, #8]
    cmp	x24, #2
    b.eq	.LBB9_39
// %bb.34:                              // %next.964
    cmp	x24, #5
    b.ne	.LBB9_5
// %bb.35:                              // %next.974
    adrp	x1, gd_got
    add	x1, x1, :lo12:gd_got
    bl	asmx_streq
    cbz	x0, .LBB9_5
// %bb.36:                              // %next.982
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB9_5
// %bb.37:                              // %next.990
    ldr	x0, [x21, #24]
    adrp	x1, gd_rip
    add	x1, x1, :lo12:gd_rip
    bl	asmx_streq
    cbz	x0, .LBB9_5
// %bb.38:                              // %next.1000
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB9_5
    b	.LBB9_41
.LBB9_39:                               // %bb.classic
    bl	asmx_native_call_symbol
    cbz	x0, .LBB9_5
// %bb.40:                              // %next.1013
    adrp	x1, gd_resolver
    add	x1, x1, :lo12:gd_resolver
    bl	asmx_streq
    cbz	x0, .LBB9_5
.LBB9_41:                               // %bb.lower
    ldr	x21, [x19, #208]
    adrp	x8, ld_module
    add	x8, x8, :lo12:ld_module
    adrp	x9, gd_load
    add	x9, x9, :lo12:gd_load
    mov	x0, x20
    cmp	x21, #0
    mov	x2, x23
    mov	x3, x22
    csel	x1, x9, x8, eq
    bl	asmx_render
    mov	x1, x23
    bl	asmx_emit_x86_call_clobbers
    mov	x0, x19
    bl	asmx_clear_x86_tls
    adrp	x8, .LCPI9_0
    dup	v0.2d, x21
    adrp	x9, .LCPI9_1
    adrp	x10, .LCPI9_2
    ldr	q1, [x8, :lo12:.LCPI9_0]
    adrp	x8, .LCPI9_3
    ldr	q2, [x9, :lo12:.LCPI9_1]
    ldr	q3, [x10, :lo12:.LCPI9_2]
    ldr	q4, [x8, :lo12:.LCPI9_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    str	d1, [x19, #40]
    str	d0, [x19, #200]
    b	.LBB9_8
.LBB9_42:                               // %next.780
    adrp	x1, ld_relocation
    add	x1, x1, :lo12:ld_relocation
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB9_44
// %bb.43:                              // %next.788
    adrp	x1, ld_lower_relocation
    add	x1, x1, :lo12:ld_lower_relocation
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB9_49
.LBB9_44:
    mov	w24, #1                         // =0x1
    cbnz	x26, .LBB9_5
    b	.LBB9_26
.LBB9_45:                               // %next.871
    bl	asmx_is_data_name
.LBB9_46:                               // %bb.descriptor
    cbz	x0, .LBB9_5
// %bb.47:                              // %next.881
    mov	x0, x23
    bl	strdup
    mov	w8, #64                         // =0x40
    strb	w8, [x22]
    cbz	x0, .LBB9_5
// %bb.48:                              // %next.888
    adrp	x8, .LCPI9_0
    dup	v0.2d, x0
    adrp	x9, .LCPI9_1
    adrp	x10, .LCPI9_2
    ldr	q1, [x8, :lo12:.LCPI9_0]
    adrp	x8, .LCPI9_3
    ldr	q2, [x9, :lo12:.LCPI9_1]
    ldr	q3, [x10, :lo12:.LCPI9_2]
    ldr	q4, [x8, :lo12:.LCPI9_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d0, d1, [x19, #176]
    mov	v1.b[0], w24
    str	d1, [x19, #208]
    b	.LBB9_7
.LBB9_49:                               // %next.796
    adrp	x1, descriptor_relocation
    add	x1, x1, :lo12:descriptor_relocation
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB9_51
// %bb.50:                              // %next.804
    adrp	x1, descriptor_lower_relocation
    add	x1, x1, :lo12:descriptor_lower_relocation
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB9_21
.LBB9_51:
    mov	w24, #2                         // =0x2
    cbnz	x26, .LBB9_5
    b	.LBB9_26
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	gd_lea                          // @gd_lea
gd_lea:
    .asciz	"leaq"

    .globl	gd_data16                       // @gd_data16
gd_data16:
    .asciz	"data16"

    .globl	gd_rex64                        // @gd_rex64
gd_rex64:
    .asciz	"rex64"

    .globl	gd_relocation                   // @gd_relocation
gd_relocation:
    .asciz	"@TLSGD"

    .globl	gd_lower_relocation             // @gd_lower_relocation
gd_lower_relocation:
    .asciz	"@tlsgd"

    .globl	ld_relocation                   // @ld_relocation
ld_relocation:
    .asciz	"@TLSLD"

    .globl	ld_lower_relocation             // @ld_lower_relocation
ld_lower_relocation:
    .asciz	"@tlsld"

    .globl	ld_rax                          // @ld_rax
ld_rax:
    .asciz	"%rax"

    .globl	ld_module                       // @ld_module
ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"

    .globl	gd_rip                          // @gd_rip
gd_rip:
    .asciz	"%rip"

    .globl	gd_rdi                          // @gd_rdi
gd_rdi:
    .asciz	"%rdi"

    .globl	gd_call                         // @gd_call
gd_call:
    .asciz	"call"

    .globl	gd_callq                        // @gd_callq
gd_callq:
    .asciz	"callq"

    .globl	gd_resolver                     // @gd_resolver
gd_resolver:
    .asciz	"__tls_get_addr"

    .globl	gd_got                          // @gd_got
gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"

    .globl	gd_load                         // @gd_load
gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"

    .globl	descriptor_relocation           // @descriptor_relocation
descriptor_relocation:
    .asciz	"@TLSDESC"

    .globl	descriptor_lower_relocation     // @descriptor_lower_relocation
descriptor_lower_relocation:
    .asciz	"@tlsdesc"

    .globl	descriptor_call                 // @descriptor_call
descriptor_call:
    .asciz	"@TLSCALL"

    .globl	descriptor_lower_call           // @descriptor_lower_call
descriptor_lower_call:
    .asciz	"@tlscall"

    .globl	descriptor_load                 // @descriptor_load
descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"

    .globl	ie_mov                          // @ie_mov
ie_mov:
    .asciz	"movq"

    .globl	ie_add                          // @ie_add
ie_add:
    .asciz	"addq"

    .globl	ie_zero                         // @ie_zero
ie_zero:
    .asciz	"0"

    .globl	ie_fs                           // @ie_fs
ie_fs:
    .asciz	"%fs"

    .globl	ie_rsp                          // @ie_rsp
ie_rsp:
    .asciz	"rsp"

    .globl	ie_initial                      // @ie_initial
ie_initial:
    .asciz	"__asmx_x86_initial_tls"

    .globl	ie_kill                         // @ie_kill
ie_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	ie_materialize                  // @ie_materialize
ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"

