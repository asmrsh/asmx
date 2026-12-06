    .file	"<stdin>"
    .text
    .globl	asmx_clear_x86_tls              // -- Begin function asmx_clear_x86_tls
    .p2align	2
    .type	asmx_clear_x86_tls,@function
asmx_clear_x86_tls:                     // @asmx_clear_x86_tls
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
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
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_clear_x86_tls, .Lfunc_end0-asmx_clear_x86_tls
                                        // -- End function
    .globl	ie_address                      // -- Begin function ie_address
    .p2align	2
    .type	ie_address,@function
ie_address:                             // @ie_address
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
    cmp	x2, #5
    b.lo	.LBB1_9
// %bb.1:                               // %next.25
    mov	x21, x1
    mov	x19, x0
    ldr	x0, [x1, x0]
    adrp	x1, :got:ie_fs
    mov	x22, x4
    mov	x20, x3
    ldr	x1, [x1, :got_lo12:ie_fs]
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
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.Lfunc_end1:
    .size	ie_address, .Lfunc_end1-ie_address
    .cfi_endproc
                                        // -- End function
    .globl	ie_register                     // -- Begin function ie_register
    .p2align	2
    .type	ie_register,@function
ie_register:                            // @ie_register
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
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
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB2_4:                                // %next.127
    mov	x0, x19
    mov	w1, #49                         // =0x31
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    b	asmx_x86_register
.Lfunc_end2:
    .size	ie_register, .Lfunc_end2-ie_register
    .cfi_endproc
                                        // -- End function
    .globl	x86_tls_preserves_basis         // -- Begin function x86_tls_preserves_basis
    .p2align	2
    .type	x86_tls_preserves_basis,@function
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
.Lfunc_end3:
    .size	x86_tls_preserves_basis, .Lfunc_end3-x86_tls_preserves_basis
                                        // -- End function
    .globl	x86_add_thread_pointer          // -- Begin function x86_add_thread_pointer
    .p2align	2
    .type	x86_add_thread_pointer,@function
x86_add_thread_pointer:                 // @x86_add_thread_pointer
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x3, #6
    b.ne	.LBB4_8
// %bb.1:                               // %next.176
    str	x30, [sp, #-48]!                // 8-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    mov	x19, x1
    adrp	x1, :got:ie_add
    mov	x20, x0
    ldr	x0, [x2]
    ldr	x1, [x1, :got_lo12:ie_add]
    mov	x21, x2
    mov	x22, x4
    bl	asmx_streq
    cbz	x0, .LBB4_10
// %bb.2:                               // %next.186
    adrp	x1, :got:ie_fs
    ldr	x0, [x21, #8]
    ldr	x1, [x1, :got_lo12:ie_fs]
    bl	asmx_streq
    cbz	x0, .LBB4_10
// %bb.3:                               // %next.196
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB4_9
// %bb.4:                               // %next.204
    adrp	x1, :got:ie_zero
    ldr	x0, [x21, #24]
    ldr	x1, [x1, :got_lo12:ie_zero]
    bl	asmx_streq
    cbz	x0, .LBB4_10
// %bb.5:                               // %next.214
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_9
// %bb.6:                               // %next.222
    ldr	x0, [x21, #40]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cmp	x0, x22
    b.ne	.LBB4_9
// %bb.7:                               // %next.233
    adrp	x1, :got:ie_materialize
    mov	x3, x22
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:ie_materialize]
    mov	x2, x19
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB4_10
.LBB4_8:
    mov	x0, xzr
    ret
.LBB4_9:
    mov	x0, xzr
.LBB4_10:
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end4:
    .size	x86_add_thread_pointer, .Lfunc_end4-x86_add_thread_pointer
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_x86_tls_initial,@function
asmx_lower_x86_tls_initial:             // @asmx_lower_x86_tls_initial
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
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
    .cfi_offset w30, -88
    .cfi_offset w29, -96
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
    adrp	x1, :got:ie_mov
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:ie_mov]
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
    adrp	x1, :got:gd_rip
    ldr	x0, [x21, #24]
    ldr	x1, [x1, :got_lo12:gd_rip]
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
    adrp	x1, :got:ie_rsp
    mov	x21, x0
    ldr	x1, [x1, :got_lo12:ie_rsp]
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
    adrp	x1, :got:gd_call
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:gd_call]
    bl	asmx_streq
    cbnz	x0, .LBB5_18
// %bb.17:                              // %next.383
    adrp	x1, :got:gd_callq
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:gd_callq]
    bl	asmx_streq
    cbz	x0, .LBB5_20
.LBB5_18:                               // %bb.clear
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    str	d0, [x19, #192]
.LBB5_19:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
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
    mov	w29, #1                         // =0x1
    mov	w28, #1                         // =0x1
.LBB5_24:                               // %next.408.outer
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_26 Depth 2
    lsl	x25, x28, #3
    sub	x26, x23, x28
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
    mov	w29, wzr
    add	x28, x8, #1
    cmp	x28, x23
    b.lo	.LBB5_24
    b	.LBB5_35
.LBB5_34:                               // %bb.continuation
    tbnz	w29, #0, .LBB5_18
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
    adrp	x3, :got:ie_initial
    mov	x0, x25
    mov	x1, x20
    ldr	x3, [x3, :got_lo12:ie_initial]
    mov	x2, x26
    bl	asmx_x86_initial_tls
    cbz	x0, .LBB5_9
// %bb.39:                              // %next.335
    adrp	x1, :got:ie_kill
    mov	x2, x20
    mov	x3, x21
    ldr	x1, [x1, :got_lo12:ie_kill]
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
.Lfunc_end5:
    .size	asmx_lower_x86_tls_initial, .Lfunc_end5-asmx_lower_x86_tls_initial
    .cfi_endproc
                                        // -- End function
    .globl	x86_tls_local_name              // -- Begin function x86_tls_local_name
    .p2align	2
    .type	x86_tls_local_name,@function
x86_tls_local_name:                     // @x86_tls_local_name
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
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
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end6:
    .size	x86_tls_local_name, .Lfunc_end6-x86_tls_local_name
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_x86_tls_module,@function
asmx_lower_x86_tls_module:              // @asmx_lower_x86_tls_module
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
    ldr	x8, [x4, #200]
    cbz	x8, .LBB7_21
// %bb.1:                               // %next.496
    adrp	x0, :got:ld_rax
    mov	x22, x1
    mov	w1, #56                         // =0x38
    ldr	x0, [x0, :got_lo12:ld_rax]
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
    mov	w26, #64                        // =0x40
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI7_1]
    mov	w28, #1                         // =0x1
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI7_2]
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI7_3]
    str	q0, [sp]                        // 16-byte Spill
.LBB7_3:                                // %next.506.lr.ph
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB7_5 Depth 2
                                        //     Child Loop BB7_18 Depth 2
    lsl	x29, x25, #3
    b	.LBB7_5
.LBB7_4:                                // %bb.advance
                                        //   in Loop: Header=BB7_5 Depth=2
    add	x25, x25, #1
    add	x29, x29, #8
    cmp	x25, x21
    b.hs	.LBB7_22
.LBB7_5:                                // %next.506
                                        //   Parent Loop BB7_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x24, [x20, x29]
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
    add	x8, x20, x29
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
    add	x8, x20, x29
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
    add	x28, x19, #56
.LBB7_18:                               // %bb.externs.i
                                        //   Parent Loop BB7_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x28, [x28]
    cbz	x28, .LBB7_20
// %bb.19:                              // %next.474.i
                                        //   in Loop: Header=BB7_18 Depth=2
    ldr	x1, [x28, #8]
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
    strb	w26, [x27]
    cmp	x25, x21
    mov	w27, #1                         // =0x1
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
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
    ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
    add	sp, sp, #160
    ret
.LBB7_28:                               // %x86_tls_local_name.exit.thread
    mov	w8, #64                         // =0x40
    mov	x0, #-1                         // =0xffffffffffffffff
    strb	w8, [x27]
    b	.LBB7_27
.LBB7_29:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB7_27
.Lfunc_end7:
    .size	asmx_lower_x86_tls_module, .Lfunc_end7-asmx_lower_x86_tls_module
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	x86_resolve_tls_descriptor,@function
x86_resolve_tls_descriptor:             // @x86_resolve_tls_descriptor
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x3, #5
    b.ne	.LBB8_8
// %bb.1:                               // %next.612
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
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB8_13
// %bb.2:                               // %next.620
    mov	x20, x1
    adrp	x1, :got:ld_rax
    mov	x21, x0
    ldr	x0, [x2, #24]
    ldr	x1, [x1, :got_lo12:ld_rax]
    mov	x19, x5
    mov	x24, x4
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB8_13
// %bb.3:                               // %next.630
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB8_13
// %bb.4:                               // %next.638
    ldr	x8, [x22, #8]
    ldrb	w9, [x8]
    cmp	w9, #42
    b.ne	.LBB8_13
// %bb.5:                               // %next.646
    add	x23, x8, #1
    mov	x22, x23
    ldrb	w8, [x22]
    cbz	w8, .LBB8_13
.LBB8_6:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB8_9
// %bb.7:                               // %next.657
                                        //   in Loop: Header=BB8_6 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, .LBB8_6
    b	.LBB8_13
.LBB8_8:
    mov	x0, #-1                         // =0xffffffffffffffff
    ret
.LBB8_9:                                // %bb.relocation
    adrp	x1, :got:descriptor_call
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:descriptor_call]
    bl	asmx_streq
    cbnz	x0, .LBB8_11
// %bb.10:                              // %next.667
    adrp	x1, :got:descriptor_lower_call
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:descriptor_lower_call]
    bl	asmx_streq
    cbz	x0, .LBB8_13
.LBB8_11:                               // %bb.descriptor
    mov	x0, x23
    mov	x1, x19
    strb	wzr, [x22]
    bl	asmx_streq
    mov	w8, #64                         // =0x40
    strb	w8, [x22]
    cbz	x0, .LBB8_13
// %bb.12:                              // %next.686
    adrp	x1, :got:descriptor_load
    mov	x0, x21
    mov	x2, x20
    ldr	x1, [x1, :got_lo12:descriptor_load]
    mov	x3, x19
    bl	asmx_render
    mov	x0, x24
    bl	asmx_clear_x86_tls
    adrp	x0, :got:ld_rax
    mov	w1, #56                         // =0x38
    ldr	x0, [x0, :got_lo12:ld_rax]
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
    b	.LBB8_14
.LBB8_13:                               // %common.ret.loopexit
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB8_14:
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end8:
    .size	x86_resolve_tls_descriptor, .Lfunc_end8-x86_resolve_tls_descriptor
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_x86_tls_dynamic,@function
asmx_lower_x86_tls_dynamic:             // @asmx_lower_x86_tls_dynamic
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
    mov	x23, x1
    ldr	x25, [x2]
    adrp	x1, :got:gd_data16
    ldp	x22, x26, [x4, #176]
    ldr	x1, [x1, :got_lo12:gd_data16]
    mov	x20, x0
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
    adrp	x1, :got:gd_rex64
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:gd_rex64]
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
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB9_10:                               // %next.737
    cbz	x22, .LBB9_17
// %bb.11:                              // %bb.resolver
    adrp	x1, :got:gd_callq
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:gd_callq]
    bl	asmx_streq
    cbnz	x0, .LBB9_13
// %bb.12:                              // %next.938
    adrp	x1, :got:gd_call
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:gd_call]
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
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	x86_resolve_tls_descriptor
.LBB9_17:                               // %next.739
    adrp	x1, :got:gd_lea
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:gd_lea]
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
    adrp	x1, :got:gd_relocation
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:gd_relocation]
    bl	asmx_streq
    cbnz	x0, .LBB9_25
// %bb.24:                              // %next.772
    adrp	x1, :got:gd_lower_relocation
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:gd_lower_relocation]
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
    adrp	x1, :got:gd_rip
    ldr	x0, [x21, #24]
    ldr	x1, [x1, :got_lo12:gd_rip]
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
    adrp	x8, :got:gd_rdi
    adrp	x9, :got:ld_rax
    cmp	x24, #2
    ldr	x8, [x8, :got_lo12:gd_rdi]
    ldr	x9, [x9, :got_lo12:ld_rax]
    ldr	x0, [x21, #48]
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
    adrp	x1, :got:gd_got
    ldr	x1, [x1, :got_lo12:gd_got]
    bl	asmx_streq
    cbz	x0, .LBB9_5
// %bb.36:                              // %next.982
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB9_5
// %bb.37:                              // %next.990
    adrp	x1, :got:gd_rip
    ldr	x0, [x21, #24]
    ldr	x1, [x1, :got_lo12:gd_rip]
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
    adrp	x1, :got:gd_resolver
    ldr	x1, [x1, :got_lo12:gd_resolver]
    bl	asmx_streq
    cbz	x0, .LBB9_5
.LBB9_41:                               // %bb.lower
    ldr	x21, [x19, #208]
    adrp	x8, :got:ld_module
    adrp	x9, :got:gd_load
    ldr	x8, [x8, :got_lo12:ld_module]
    ldr	x9, [x9, :got_lo12:gd_load]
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
    adrp	x1, :got:ld_relocation
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:ld_relocation]
    bl	asmx_streq
    cbnz	x0, .LBB9_44
// %bb.43:                              // %next.788
    adrp	x1, :got:ld_lower_relocation
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:ld_lower_relocation]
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
    adrp	x1, :got:descriptor_relocation
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:descriptor_relocation]
    bl	asmx_streq
    cbnz	x0, .LBB9_51
// %bb.50:                              // %next.804
    adrp	x1, :got:descriptor_lower_relocation
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:descriptor_lower_relocation]
    bl	asmx_streq
    cbz	x0, .LBB9_21
.LBB9_51:
    mov	w24, #2                         // =0x2
    cbnz	x26, .LBB9_5
    b	.LBB9_26
.Lfunc_end9:
    .size	asmx_lower_x86_tls_dynamic, .Lfunc_end9-asmx_lower_x86_tls_dynamic
    .cfi_endproc
                                        // -- End function
    .type	gd_lea,@object                  // @gd_lea
    .section	.rodata,"a",@progbits
    .globl	gd_lea
gd_lea:
    .asciz	"leaq"
    .size	gd_lea, 5

    .type	gd_data16,@object               // @gd_data16
    .globl	gd_data16
gd_data16:
    .asciz	"data16"
    .size	gd_data16, 7

    .type	gd_rex64,@object                // @gd_rex64
    .globl	gd_rex64
gd_rex64:
    .asciz	"rex64"
    .size	gd_rex64, 6

    .type	gd_relocation,@object           // @gd_relocation
    .globl	gd_relocation
gd_relocation:
    .asciz	"@TLSGD"
    .size	gd_relocation, 7

    .type	gd_lower_relocation,@object     // @gd_lower_relocation
    .globl	gd_lower_relocation
gd_lower_relocation:
    .asciz	"@tlsgd"
    .size	gd_lower_relocation, 7

    .type	ld_relocation,@object           // @ld_relocation
    .globl	ld_relocation
ld_relocation:
    .asciz	"@TLSLD"
    .size	ld_relocation, 7

    .type	ld_lower_relocation,@object     // @ld_lower_relocation
    .globl	ld_lower_relocation
ld_lower_relocation:
    .asciz	"@tlsld"
    .size	ld_lower_relocation, 7

    .type	ld_rax,@object                  // @ld_rax
    .globl	ld_rax
ld_rax:
    .asciz	"%rax"
    .size	ld_rax, 5

    .type	ld_module,@object               // @ld_module
    .globl	ld_module
ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"
    .size	ld_module, 65

    .type	gd_rip,@object                  // @gd_rip
    .globl	gd_rip
gd_rip:
    .asciz	"%rip"
    .size	gd_rip, 5

    .type	gd_rdi,@object                  // @gd_rdi
    .globl	gd_rdi
gd_rdi:
    .asciz	"%rdi"
    .size	gd_rdi, 5

    .type	gd_call,@object                 // @gd_call
    .globl	gd_call
gd_call:
    .asciz	"call"
    .size	gd_call, 5

    .type	gd_callq,@object                // @gd_callq
    .globl	gd_callq
gd_callq:
    .asciz	"callq"
    .size	gd_callq, 6

    .type	gd_resolver,@object             // @gd_resolver
    .globl	gd_resolver
gd_resolver:
    .asciz	"__tls_get_addr"
    .size	gd_resolver, 15

    .type	gd_got,@object                  // @gd_got
    .globl	gd_got
gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"
    .size	gd_got, 25

    .type	gd_load,@object                 // @gd_load
    .globl	gd_load
gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"
    .size	gd_load, 28

    .type	descriptor_relocation,@object   // @descriptor_relocation
    .globl	descriptor_relocation
descriptor_relocation:
    .asciz	"@TLSDESC"
    .size	descriptor_relocation, 9

    .type	descriptor_lower_relocation,@object // @descriptor_lower_relocation
    .globl	descriptor_lower_relocation
descriptor_lower_relocation:
    .asciz	"@tlsdesc"
    .size	descriptor_lower_relocation, 9

    .type	descriptor_call,@object         // @descriptor_call
    .globl	descriptor_call
descriptor_call:
    .asciz	"@TLSCALL"
    .size	descriptor_call, 9

    .type	descriptor_lower_call,@object   // @descriptor_lower_call
    .globl	descriptor_lower_call
descriptor_lower_call:
    .asciz	"@tlscall"
    .size	descriptor_lower_call, 9

    .type	descriptor_load,@object         // @descriptor_load
    .globl	descriptor_load
descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"
    .size	descriptor_load, 66

    .type	ie_mov,@object                  // @ie_mov
    .globl	ie_mov
ie_mov:
    .asciz	"movq"
    .size	ie_mov, 5

    .type	ie_add,@object                  // @ie_add
    .globl	ie_add
ie_add:
    .asciz	"addq"
    .size	ie_add, 5

    .type	ie_zero,@object                 // @ie_zero
    .globl	ie_zero
ie_zero:
    .asciz	"0"
    .size	ie_zero, 2

    .type	ie_fs,@object                   // @ie_fs
    .globl	ie_fs
ie_fs:
    .asciz	"%fs"
    .size	ie_fs, 4

    .type	ie_rsp,@object                  // @ie_rsp
    .globl	ie_rsp
ie_rsp:
    .asciz	"rsp"
    .size	ie_rsp, 4

    .type	ie_initial,@object              // @ie_initial
    .globl	ie_initial
ie_initial:
    .asciz	"__asmx_x86_initial_tls"
    .size	ie_initial, 23

    .type	ie_kill,@object                 // @ie_kill
    .globl	ie_kill
ie_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	ie_kill, 19

    .type	ie_materialize,@object          // @ie_materialize
    .globl	ie_materialize
ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"
    .size	ie_materialize, 36

    .section	".note.GNU-stack","",@progbits
