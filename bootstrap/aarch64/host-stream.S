    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function stream_open
.LCPI0_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
    .text
    .globl	stream_open
    .p2align	2
    .type	stream_open,@function
stream_open:                            // @stream_open
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	w19, w0
    mov	w0, #4120                       // =0x1018
    bl	malloc
    cbz	x0, .LBB0_2
// %bb.1:                               // %next.4
    dup	v0.4s, w19
    adrp	x8, .LCPI0_0
    ldr	q1, [x8, :lo12:.LCPI0_0]
    ushl	v0.4s, v0.4s, v1.4s
    xtn	v0.4h, v0.4s
    uzp1	v0.8b, v0.8b, v0.8b
    str	s0, [x0]
.LBB0_2:                                // %common.ret
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	stream_open, .Lfunc_end0-stream_open
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function stream_own
.LCPI1_0:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
    .text
    .globl	stream_own
    .p2align	2
    .type	stream_own,@function
stream_own:                             // @stream_own
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x19, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB1_2
.LBB1_1:                                // %common.ret
    mov	x0, xzr
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB1_2:                                // %next.16
    mov	w0, #4120                       // =0x1018
    bl	malloc
    cbz	x0, .LBB1_4
// %bb.3:                               // %stream_open.exit
    dup	v0.2d, x19
    adrp	x8, .LCPI1_0
    ldr	q1, [x8, :lo12:.LCPI1_0]
    adrp	x8, .LCPI1_1
    ldr	q2, [x8, :lo12:.LCPI1_1]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w8, v1.s[1]
    mov	v1.h[1], w8
    mov	w8, v0.s[1]
    mov	v1.h[2], v0.h[0]
    mov	v1.h[3], w8
    xtn	v1.8b, v1.8h
    str	s1, [x0]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB1_4:                                // %next.21
    mov	w0, #2                          // =0x2
    mov	x1, x19
    mov	x2, xzr
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    b	.LBB1_1
.Lfunc_end1:
    .size	stream_own, .Lfunc_end1-stream_own
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function fdopen
.LCPI2_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
    .text
    .globl	fdopen
    .p2align	2
    .type	fdopen,@function
fdopen:                                 // @fdopen
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	w19, w0
    mov	w0, #4120                       // =0x1018
    bl	malloc
    cbz	x0, .LBB2_2
// %bb.1:                               // %next.4.i
    dup	v0.4s, w19
    adrp	x8, .LCPI2_0
    ldr	q1, [x8, :lo12:.LCPI2_0]
    ushl	v0.4s, v0.4s, v1.4s
    xtn	v0.4h, v0.4s
    uzp1	v0.8b, v0.8b, v0.8b
    str	s0, [x0]
.LBB2_2:                                // %stream_open.exit
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end2:
    .size	fdopen, .Lfunc_end2-fdopen
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function fopen
.LCPI3_0:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI3_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
    .text
    .globl	fopen
    .p2align	2
    .type	fopen,@function
fopen:                                  // @fopen
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    ldrb	w9, [x1]
    mov	w8, #524288                     // =0x80000
    mov	x19, x0
    cmp	w9, #119
    mov	w9, #577                        // =0x241
    movk	w9, #8, lsl #16
    csel	x20, x9, x8, eq
.LBB3_1:                                // %bb.again
                                        // =>This Inner Loop Header: Depth=1
    mov	w0, #6                          // =0x6
    mov	x1, #-100                       // =0xffffffffffffff9c
    mov	x2, x19
    mov	x3, x20
    mov	w4, #438                        // =0x1b6
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB3_1
// %bb.2:                               // %next.62
    mov	x19, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB3_4
.LBB3_3:                                // %stream_own.exit
    mov	x0, xzr
    b	.LBB3_6
.LBB3_4:                                // %next.16.i
    mov	w0, #4120                       // =0x1018
    bl	malloc
    cbz	x0, .LBB3_7
// %bb.5:                               // %stream_open.exit.i
    dup	v0.2d, x19
    adrp	x8, .LCPI3_0
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_1
    ldr	q2, [x8, :lo12:.LCPI3_1]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w8, v1.s[1]
    mov	v1.h[1], w8
    mov	w8, v0.s[1]
    mov	v1.h[2], v0.h[0]
    mov	v1.h[3], w8
    xtn	v1.8b, v1.8h
    str	s1, [x0]
.LBB3_6:                                // %stream_own.exit
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.LBB3_7:                                // %next.21.i
    mov	w0, #2                          // =0x2
    mov	x1, x19
    mov	x2, xzr
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    b	.LBB3_3
.Lfunc_end3:
    .size	fopen, .Lfunc_end3-fopen
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function tmpfile
.LCPI4_0:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI4_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
    .text
    .globl	tmpfile
    .p2align	2
    .type	tmpfile,@function
tmpfile:                                // @tmpfile
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    adrp	x1, :got:stream_temp_name
    mov	w0, #15                         // =0xf
    mov	w2, #1                          // =0x1
    ldr	x1, [x1, :got_lo12:stream_temp_name]
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x19, x0
    bl	asmx_linux_errno
    mov	w8, w0
    mov	x0, xzr
    cbz	w8, .LBB4_2
// %bb.1:                               // %stream_own.exit
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB4_2:                                // %next.16.i
    mov	w0, #4120                       // =0x1018
    bl	malloc
    cbz	x0, .LBB4_4
// %bb.3:                               // %stream_open.exit.i
    dup	v0.2d, x19
    adrp	x8, .LCPI4_0
    ldr	q1, [x8, :lo12:.LCPI4_0]
    adrp	x8, .LCPI4_1
    ldr	q2, [x8, :lo12:.LCPI4_1]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w8, v1.s[1]
    mov	v1.h[1], w8
    mov	w8, v0.s[1]
    mov	v1.h[2], v0.h[0]
    mov	v1.h[3], w8
    xtn	v1.8b, v1.8h
    str	s1, [x0]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB4_4:                                // %next.21.i
    mov	w0, #2                          // =0x2
    mov	x1, x19
    mov	x2, xzr
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x0, xzr
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end4:
    .size	tmpfile, .Lfunc_end4-tmpfile
    .cfi_endproc
                                        // -- End function
    .globl	fileno                          // -- Begin function fileno
    .p2align	2
    .type	fileno,@function
fileno:                                 // @fileno
// %bb.0:                               // %entry
    ldr	w0, [x0]
    ret
.Lfunc_end5:
    .size	fileno, .Lfunc_end5-fileno
                                        // -- End function
    .globl	ferror                          // -- Begin function ferror
    .p2align	2
    .type	ferror,@function
ferror:                                 // @ferror
// %bb.0:                               // %entry
    ldr	w0, [x0, #4]
    ret
.Lfunc_end6:
    .size	ferror, .Lfunc_end6-ferror
                                        // -- End function
    .globl	fclose                          // -- Begin function fclose
    .p2align	2
    .type	fclose,@function
fclose:                                 // @fclose
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0]
    mov	x19, x0
    mov	w0, #2                          // =0x2
    mov	x2, xzr
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    and	v0.8b, v1.8b, v0.8b
    fmov	x1, d0
    bl	asmx_linux_call
    bl	asmx_linux_errno
    mov	w20, w0
    mov	x0, x19
    bl	free
    cmp	w20, #0
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    csetm	w0, ne
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end7:
    .size	fclose, .Lfunc_end7-fclose
    .cfi_endproc
                                        // -- End function
    .globl	fflush                          // -- Begin function fflush
    .p2align	2
    .type	fflush,@function
fflush:                                 // @fflush
// %bb.0:                               // %entry
    mov	w0, wzr
    ret
.Lfunc_end8:
    .size	fflush, .Lfunc_end8-fflush
                                        // -- End function
    .globl	fseek                           // -- Begin function fseek
    .p2align	2
    .type	fseek,@function
fseek:                                  // @fseek
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0]
    mov	x8, x1
    mov	x19, x0
    cmp	w2, #1
    mov	w3, w2
    and	v0.8b, v1.8b, v0.8b
    fmov	x1, d0
    b.ne	.LBB9_2
// %bb.1:                               // %next.124
    ldp	x9, x10, [x19, #8]
    add	x8, x9, x8
    sub	x8, x8, x10
.LBB9_2:                                // %bb.seek
    mov	w0, #3                          // =0x3
    mov	x2, x8
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    bl	asmx_linux_errno
    cbz	w0, .LBB9_4
// %bb.3:
    mov	w0, #-1                         // =0xffffffff
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB9_4:                                // %next.150
    movi	v0.2d, #0000000000000000
    stur	q0, [x19, #8]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end9:
    .size	fseek, .Lfunc_end9-fseek
    .cfi_endproc
                                        // -- End function
    .globl	ftell                           // -- Begin function ftell
    .p2align	2
    .type	ftell,@function
ftell:                                  // @ftell
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0]
    mov	x19, x0
    mov	w0, #3                          // =0x3
    mov	x2, xzr
    mov	w3, #1                          // =0x1
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    and	v0.8b, v1.8b, v0.8b
    fmov	x1, d0
    bl	asmx_linux_call
    mov	x20, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB10_2
// %bb.1:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB10_3
.LBB10_2:                               // %next.173
    ldp	x8, x9, [x19, #8]
    add	x8, x8, x20
    sub	x0, x8, x9
.LBB10_3:                               // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end10:
    .size	ftell, .Lfunc_end10-ftell
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function stream_refill
.LCPI11_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
.LCPI11_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI11_2:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI11_3:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI11_4:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	stream_refill
    .p2align	2
    .type	stream_refill,@function
stream_refill:                          // @stream_refill
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    movi	d0, #0x000000ffffffff
    mov	x20, x0
    mov	x19, x0
    ldr	s1, [x20], #24
    and	v0.8b, v1.8b, v0.8b
    fmov	x21, d0
.LBB11_1:                               // %bb.retry
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, xzr
    mov	x1, x21
    mov	x2, x20
    mov	w3, #4096                       // =0x1000
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB11_1
// %bb.2:                               // %next.205
    mov	x20, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB11_4
// %bb.3:                               // %bb.failed
    mov	w8, w0
    mov	x0, xzr
    dup	v0.4s, w8
    adrp	x8, .LCPI11_0
    ldr	q1, [x8, :lo12:.LCPI11_0]
    ushl	v0.4s, v0.4s, v1.4s
    xtn	v0.4h, v0.4s
    uzp1	v0.8b, v0.8b, v0.8b
    str	s0, [x19, #4]
    b	.LBB11_5
.LBB11_4:                               // %next.210
    adrp	x8, .LCPI11_1
    dup	v0.2d, x20
    adrp	x9, .LCPI11_2
    adrp	x10, .LCPI11_3
    ldr	q1, [x8, :lo12:.LCPI11_1]
    adrp	x8, .LCPI11_4
    ldr	q2, [x9, :lo12:.LCPI11_2]
    ldr	q3, [x10, :lo12:.LCPI11_3]
    ldr	q4, [x8, :lo12:.LCPI11_4]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, x20
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x19, #8]
.LBB11_5:                               // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end11:
    .size	stream_refill, .Lfunc_end11-stream_refill
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function stream_next
.LCPI12_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
.LCPI12_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI12_2:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI12_3:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI12_4:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	stream_next
    .p2align	2
    .type	stream_next,@function
stream_next:                            // @stream_next
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    ldp	x8, x9, [x0, #8]
    mov	x19, x0
    cmp	x8, x9
    b.hs	.LBB12_3
// %bb.1:                               // %entry.bb.read_crit_edge
    add	x20, x19, #24
.LBB12_2:                               // %bb.read
    add	x9, x8, #1
    adrp	x10, .LCPI12_1
    adrp	x11, .LCPI12_2
    dup	v0.2d, x9
    adrp	x9, .LCPI12_3
    ldr	q1, [x10, :lo12:.LCPI12_1]
    adrp	x10, .LCPI12_4
    ldr	q2, [x11, :lo12:.LCPI12_2]
    ldr	q3, [x9, :lo12:.LCPI12_3]
    ldr	q4, [x10, :lo12:.LCPI12_4]
    ldrb	w0, [x20, x8]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    b	.LBB12_8
.LBB12_3:                               // %next.231
    movi	d0, #0x000000ffffffff
    mov	x20, x19
    ldr	s1, [x20], #24
    and	v0.8b, v1.8b, v0.8b
    fmov	x21, d0
.LBB12_4:                               // %bb.retry.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, xzr
    mov	x1, x21
    mov	x2, x20
    mov	w3, #4096                       // =0x1000
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB12_4
// %bb.5:                               // %next.205.i
    mov	x21, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB12_9
// %bb.6:                               // %stream_refill.exit.thread
    dup	v0.4s, w0
    adrp	x8, .LCPI12_0
    ldr	q1, [x8, :lo12:.LCPI12_0]
    ushl	v0.4s, v0.4s, v1.4s
    xtn	v0.4h, v0.4s
    uzp1	v0.8b, v0.8b, v0.8b
    str	s0, [x19, #4]
.LBB12_7:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB12_8:                               // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.LBB12_9:                               // %stream_refill.exit
    adrp	x8, .LCPI12_1
    dup	v0.2d, x21
    adrp	x9, .LCPI12_2
    adrp	x10, .LCPI12_3
    ldr	q1, [x8, :lo12:.LCPI12_1]
    adrp	x8, .LCPI12_4
    ldr	q2, [x9, :lo12:.LCPI12_2]
    ldr	q3, [x10, :lo12:.LCPI12_3]
    ldr	q4, [x8, :lo12:.LCPI12_4]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x19, #8]
    cbz	x21, .LBB12_7
// %bb.10:
    mov	x8, xzr
    b	.LBB12_2
.Lfunc_end12:
    .size	stream_next, .Lfunc_end12-stream_next
    .cfi_endproc
                                        // -- End function
    .globl	stream_items                    // -- Begin function stream_items
    .p2align	2
    .type	stream_items,@function
stream_items:                           // @stream_items
// %bb.0:                               // %entry
    cmp	x1, #1
    b.ne	.LBB13_2
// %bb.1:
    ret
.LBB13_2:                               // %next.255
    cmp	x0, x1
    b.hs	.LBB13_4
// %bb.3:
    mov	x0, xzr
    ret
.LBB13_4:                               // %bb.grow.preheader
    lsr	x8, x0, #1
    mov	w9, #1                          // =0x1
    cmp	x1, x8
    b.hi	.LBB13_6
.LBB13_5:                               // %next.268
                                        // =>This Inner Loop Header: Depth=1
    lsl	x1, x1, #1
    lsl	x9, x9, #1
    cmp	x1, x8
    b.ls	.LBB13_5
.LBB13_6:                               // %bb.step.preheader
    mov	x8, xzr
.LBB13_7:                               // %bb.step
                                        // =>This Inner Loop Header: Depth=1
    cmp	x0, x1
    csel	x10, xzr, x9, lo
    lsr	x9, x9, #1
    csel	x11, xzr, x1, lo
    lsr	x1, x1, #1
    orr	x8, x10, x8
    sub	x0, x0, x11
    cbnz	x9, .LBB13_7
// %bb.8:                               // %common.ret
    mov	x0, x8
    ret
.Lfunc_end13:
    .size	stream_items, .Lfunc_end13-stream_items
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function fread
.LCPI14_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
.LCPI14_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI14_2:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI14_3:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI14_4:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	fread
    .p2align	2
    .type	fread,@function
fread:                                  // @fread
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #160
    str	d8, [sp, #64]                   // 8-byte Spill
    stp	x30, x27, [sp, #80]             // 16-byte Folded Spill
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
    .cfi_offset w30, -80
    .cfi_offset b8, -96
    mov	x19, x1
    mov	x22, x0
    mov	x0, x1
    mov	x1, x2
    mov	x21, x3
    mov	x20, x2
    bl	asmx_size_product
    cbz	x0, .LBB14_12
// %bb.1:                               // %bb.next.preheader
    adrp	x8, .LCPI14_1
    adrp	x9, .LCPI14_3
    movi	d8, #0x000000ffffffff
    ldr	q0, [x8, :lo12:.LCPI14_1]
    adrp	x8, .LCPI14_2
    adrp	x10, .LCPI14_4
    ldr	x27, [x21, #8]
    mov	x23, x0
    mov	x25, xzr
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI14_2]
    add	x26, x21, #24
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI14_3]
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI14_4]
    str	q0, [sp]                        // 16-byte Spill
    b	.LBB14_3
.LBB14_2:                               // %bb.copy
                                        //   in Loop: Header=BB14_3 Depth=1
    sub	x9, x23, x25
    sub	x8, x8, x27
    add	x0, x25, x22
    cmp	x8, x9
    add	x1, x26, x27
    csel	x24, x8, x9, lo
    mov	x2, x24
    bl	memcpy
    add	x8, x24, x27
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    dup	v0.2d, x8
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    add	x25, x24, x25
    cmp	x25, x23
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    fmov	x27, d0
    str	d0, [x21, #8]
    b.hs	.LBB14_13
.LBB14_3:                               // %bb.next
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB14_5 Depth 2
    ldr	x8, [x21, #16]
    cmp	x27, x8
    b.lo	.LBB14_2
// %bb.4:                               // %next.313
                                        //   in Loop: Header=BB14_3 Depth=1
    ldr	s0, [x21]
    and	v0.8b, v0.8b, v8.8b
    fmov	x24, d0
.LBB14_5:                               // %bb.retry.i
                                        //   Parent Loop BB14_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    add	x2, x21, #24
    mov	x0, xzr
    mov	x1, x24
    mov	w3, #4096                       // =0x1000
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB14_5
// %bb.6:                               // %next.205.i
                                        //   in Loop: Header=BB14_3 Depth=1
    mov	x24, x0
    bl	asmx_linux_errno
    cbnz	w0, .LBB14_9
// %bb.7:                               // %stream_refill.exit
                                        //   in Loop: Header=BB14_3 Depth=1
    dup	v0.2d, x24
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x21, #8]
    cbz	x24, .LBB14_10
// %bb.8:                               //   in Loop: Header=BB14_3 Depth=1
    mov	x8, x24
    mov	x27, xzr
    b	.LBB14_2
.LBB14_9:                               // %stream_refill.exit.thread
    dup	v0.4s, w0
    adrp	x8, .LCPI14_0
    ldr	q1, [x8, :lo12:.LCPI14_0]
    ushl	v0.4s, v0.4s, v1.4s
    xtn	v0.4h, v0.4s
    uzp1	v0.8b, v0.8b, v0.8b
    str	s0, [x21, #4]
.LBB14_10:                              // %bb.partial
    cmp	x19, #1
    b.eq	.LBB14_14
// %bb.11:                              // %next.255.i
    cmp	x25, x19
    b.hs	.LBB14_15
.LBB14_12:
    mov	x20, xzr
.LBB14_13:                              // %common.ret
    mov	x0, x20
    ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
    ldr	d8, [sp, #64]                   // 8-byte Reload
    ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
    ldp	x30, x27, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #160
    ret
.LBB14_14:
    mov	x20, x25
    b	.LBB14_13
.LBB14_15:                              // %bb.grow.preheader.i
    lsr	x9, x25, #1
    mov	w8, #1                          // =0x1
    cmp	x9, x19
    b.lo	.LBB14_17
.LBB14_16:                              // %next.268.i
                                        // =>This Inner Loop Header: Depth=1
    lsl	x19, x19, #1
    lsl	x8, x8, #1
    cmp	x19, x9
    b.ls	.LBB14_16
.LBB14_17:                              // %bb.step.i.preheader
    mov	x20, xzr
.LBB14_18:                              // %bb.step.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	x25, x19
    csel	x9, xzr, x8, lo
    lsr	x8, x8, #1
    csel	x10, xzr, x19, lo
    lsr	x19, x19, #1
    orr	x20, x9, x20
    sub	x25, x25, x10
    cbnz	x8, .LBB14_18
    b	.LBB14_13
.Lfunc_end14:
    .size	fread, .Lfunc_end14-fread
    .cfi_endproc
                                        // -- End function
    .globl	stream_write                    // -- Begin function stream_write
    .p2align	2
    .type	stream_write,@function
stream_write:                           // @stream_write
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
    cbz	x2, .LBB15_7
// %bb.1:                               // %bb.next.outer.split.preheader
    mov	x20, x2
    mov	x21, x1
    mov	x19, xzr
    mov	w22, w0
    mov	x23, x2
.LBB15_2:                               // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x19, x21
    mov	w0, #1                          // =0x1
    mov	x1, x22
    mov	x3, x23
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB15_2
// %bb.3:                               // %next.396
                                        //   in Loop: Header=BB15_2 Depth=1
    mov	x23, x0
    bl	asmx_linux_errno
    cbz	x23, .LBB15_8
// %bb.4:                               // %next.396
                                        //   in Loop: Header=BB15_2 Depth=1
    cbnz	w0, .LBB15_8
// %bb.5:                               // %bb.next.outer
                                        //   in Loop: Header=BB15_2 Depth=1
    add	x19, x23, x19
    subs	x23, x20, x19
    b.ne	.LBB15_2
// %bb.6:
    mov	x19, x20
    b	.LBB15_8
.LBB15_7:
    mov	x19, xzr
.LBB15_8:                               // %bb.done
    mov	x0, x19
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.Lfunc_end15:
    .size	stream_write, .Lfunc_end15-stream_write
    .cfi_endproc
                                        // -- End function
    .globl	fwrite                          // -- Begin function fwrite
    .p2align	2
    .type	fwrite,@function
fwrite:                                 // @fwrite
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
    mov	x19, x1
    mov	x22, x0
    mov	x0, x1
    mov	x1, x2
    mov	x21, x3
    mov	x20, x2
    bl	asmx_size_product
    cbz	x0, .LBB16_9
// %bb.1:                               // %next.419
    ldr	w24, [x21]
    mov	x23, x0
    mov	x26, xzr
    mov	x25, x0
.LBB16_2:                               // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x26, x22
    mov	w0, #1                          // =0x1
    mov	x1, x24
    mov	x3, x25
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB16_2
// %bb.3:                               // %next.396.i
                                        //   in Loop: Header=BB16_2 Depth=1
    mov	x25, x0
    bl	asmx_linux_errno
    cbz	x25, .LBB16_6
// %bb.4:                               // %next.396.i
                                        //   in Loop: Header=BB16_2 Depth=1
    cbnz	w0, .LBB16_6
// %bb.5:                               // %bb.next.outer.i
                                        //   in Loop: Header=BB16_2 Depth=1
    add	x26, x25, x26
    subs	x25, x23, x26
    b.ne	.LBB16_2
    b	.LBB16_10
.LBB16_6:                               // %stream_write.exit
    cmp	x26, x23
    b.eq	.LBB16_10
// %bb.7:                               // %bb.partial
    movi	v0.2s, #1
    cmp	x19, #1
    str	s0, [x21, #4]
    b.eq	.LBB16_11
// %bb.8:                               // %next.255.i
    cmp	x26, x19
    b.hs	.LBB16_12
.LBB16_9:
    mov	x20, xzr
.LBB16_10:                              // %common.ret
    mov	x0, x20
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB16_11:
    mov	x20, x26
    b	.LBB16_10
.LBB16_12:                              // %bb.grow.preheader.i
    lsr	x9, x26, #1
    mov	w8, #1                          // =0x1
    cmp	x9, x19
    b.lo	.LBB16_14
.LBB16_13:                              // %next.268.i
                                        // =>This Inner Loop Header: Depth=1
    lsl	x19, x19, #1
    lsl	x8, x8, #1
    cmp	x19, x9
    b.ls	.LBB16_13
.LBB16_14:                              // %bb.step.i.preheader
    mov	x20, xzr
.LBB16_15:                              // %bb.step.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	x26, x19
    csel	x9, xzr, x8, lo
    lsr	x8, x8, #1
    csel	x10, xzr, x19, lo
    lsr	x19, x19, #1
    orr	x20, x9, x20
    sub	x26, x26, x10
    cbnz	x8, .LBB16_15
    b	.LBB16_10
.Lfunc_end16:
    .size	fwrite, .Lfunc_end16-fwrite
    .cfi_endproc
                                        // -- End function
    .globl	fputs                           // -- Begin function fputs
    .p2align	2
    .type	fputs,@function
fputs:                                  // @fputs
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
    mov	x20, x1
    mov	x21, x0
    bl	strlen
    mov	x19, x0
    mov	w0, #1                          // =0x1
    mov	x1, x19
    bl	asmx_size_product
    cbz	x0, .LBB17_6
// %bb.1:                               // %next.419.i
    ldr	w23, [x20]
    mov	x22, x0
    mov	x25, xzr
    mov	x26, x19
    mov	x24, x0
.LBB17_2:                               // %bb.next.i.i
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x25, x21
    mov	w0, #1                          // =0x1
    mov	x1, x23
    mov	x3, x24
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB17_2
// %bb.3:                               // %next.396.i.i
                                        //   in Loop: Header=BB17_2 Depth=1
    mov	x24, x0
    bl	asmx_linux_errno
    cbz	x24, .LBB17_7
// %bb.4:                               // %next.396.i.i
                                        //   in Loop: Header=BB17_2 Depth=1
    cbnz	w0, .LBB17_7
// %bb.5:                               // %bb.next.outer.i.i
                                        //   in Loop: Header=BB17_2 Depth=1
    add	x25, x24, x25
    subs	x24, x22, x25
    b.ne	.LBB17_2
    b	.LBB17_9
.LBB17_6:
    mov	x26, xzr
    b	.LBB17_9
.LBB17_7:                               // %stream_write.exit.i
    cmp	x25, x22
    b.eq	.LBB17_9
// %bb.8:                               // %bb.partial.i
    movi	v0.2s, #1
    mov	x26, x25
    str	s0, [x20, #4]
.LBB17_9:                               // %fwrite.exit
    cmp	x26, x19
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    csetm	w0, ne
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.Lfunc_end17:
    .size	fputs, .Lfunc_end17-fputs
    .cfi_endproc
                                        // -- End function
    .globl	puts                            // -- Begin function puts
    .p2align	2
    .type	puts,@function
puts:                                   // @puts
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
    bl	strlen
    mov	x19, x0
    mov	x22, xzr
    cbz	x0, .LBB18_6
// %bb.1:                               // %bb.next.outer.split.i.preheader
    mov	x21, x19
.LBB18_2:                               // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x22, x20
    mov	w0, #1                          // =0x1
    mov	w1, #1                          // =0x1
    mov	x3, x21
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB18_2
// %bb.3:                               // %next.396.i
                                        //   in Loop: Header=BB18_2 Depth=1
    mov	x21, x0
    bl	asmx_linux_errno
    cbz	x21, .LBB18_6
// %bb.4:                               // %next.396.i
                                        //   in Loop: Header=BB18_2 Depth=1
    cbnz	w0, .LBB18_6
// %bb.5:                               // %bb.next.outer.i
                                        //   in Loop: Header=BB18_2 Depth=1
    add	x22, x21, x22
    subs	x21, x19, x22
    b.ne	.LBB18_2
    b	.LBB18_7
.LBB18_6:                               // %stream_write.exit
    cmp	x22, x19
    b.ne	.LBB18_14
.LBB18_7:                               // %bb.next.outer.split.i4.preheader
    adrp	x21, :got:stream_newline
    mov	x20, xzr
    mov	w22, #1                         // =0x1
    ldr	x21, [x21, :got_lo12:stream_newline]
    mov	w19, #1                         // =0x1
.LBB18_8:                               // %bb.next.i8
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x20, x21
    mov	w0, #1                          // =0x1
    mov	w1, #1                          // =0x1
    mov	x3, x19
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB18_8
// %bb.9:                               // %next.396.i11
                                        //   in Loop: Header=BB18_8 Depth=1
    mov	x19, x0
    bl	asmx_linux_errno
    cbz	x19, .LBB18_12
// %bb.10:                              // %next.396.i11
                                        //   in Loop: Header=BB18_8 Depth=1
    cbnz	w0, .LBB18_12
// %bb.11:                              // %bb.next.outer.i16
                                        //   in Loop: Header=BB18_8 Depth=1
    add	x20, x19, x20
    cmp	x20, #1
    sub	x19, x22, x20
    b.ne	.LBB18_8
    b	.LBB18_13
.LBB18_12:                              // %stream_write.exit21
    cbz	x20, .LBB18_14
.LBB18_13:
    mov	w0, wzr
    b	.LBB18_15
.LBB18_14:                              // %bb.failed
    mov	w0, #-1                         // =0xffffffff
.LBB18_15:                              // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end18:
    .size	puts, .Lfunc_end18-puts
    .cfi_endproc
                                        // -- End function
    .globl	perror                          // -- Begin function perror
    .p2align	2
    .type	perror,@function
perror:                                 // @perror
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
    mov	x20, x0
    bl	__errno_location
    mov	x19, x0
    bl	asmx_host_big_endian
    mov	w3, w0
    mov	x0, x19
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    bl	asmx_elf_word
    adrp	x8, :got:stream_error_name
    cmp	x20, #0
    mov	x19, x0
    ldr	x8, [x8, :got_lo12:stream_error_name]
    csel	x20, x8, x20, eq
    mov	x0, x20
    bl	strlen
    cbz	x0, .LBB19_6
// %bb.1:                               // %bb.next.outer.split.i.preheader
    mov	x21, x0
    mov	x23, xzr
    mov	x22, x0
.LBB19_2:                               // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x23, x20
    mov	w0, #1                          // =0x1
    mov	w1, #2                          // =0x2
    mov	x3, x22
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB19_2
// %bb.3:                               // %next.396.i
                                        //   in Loop: Header=BB19_2 Depth=1
    mov	x22, x0
    bl	asmx_linux_errno
    cbz	x22, .LBB19_6
// %bb.4:                               // %next.396.i
                                        //   in Loop: Header=BB19_2 Depth=1
    cbnz	w0, .LBB19_6
// %bb.5:                               // %bb.next.outer.i
                                        //   in Loop: Header=BB19_2 Depth=1
    add	x23, x22, x23
    subs	x22, x21, x23
    b.ne	.LBB19_2
.LBB19_6:                               // %bb.next.outer.split.i9.preheader
    adrp	x22, :got:stream_error_label
    mov	x21, xzr
    mov	w23, #8                         // =0x8
    ldr	x22, [x22, :got_lo12:stream_error_label]
    mov	w20, #8                         // =0x8
.LBB19_7:                               // %bb.next.i13
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x21, x22
    mov	w0, #1                          // =0x1
    mov	w1, #2                          // =0x2
    mov	x3, x20
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB19_7
// %bb.8:                               // %next.396.i16
                                        //   in Loop: Header=BB19_7 Depth=1
    mov	x20, x0
    bl	asmx_linux_errno
    cbz	x20, .LBB19_11
// %bb.9:                               // %next.396.i16
                                        //   in Loop: Header=BB19_7 Depth=1
    cbnz	w0, .LBB19_11
// %bb.10:                              // %bb.next.outer.i21
                                        //   in Loop: Header=BB19_7 Depth=1
    add	x21, x20, x21
    cmp	x21, #8
    sub	x20, x23, x21
    b.ne	.LBB19_7
.LBB19_11:                              // %stream_write.exit26
    adrp	x20, :got:stream_diagnostic
    mov	x1, x19
    ldr	x20, [x20, :got_lo12:stream_diagnostic]
    mov	x0, x20
    bl	asmx_append_integer
    sub	x9, x0, x20
    mov	w8, #10                         // =0xa
    adds	x21, x9, #1
    strb	w8, [x0]
    b.hs	.LBB19_17
// %bb.12:                              // %bb.next.outer.split.i28.preheader
    mov	x22, xzr
    mov	x19, x21
.LBB19_13:                              // %bb.next.i32
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x22, x20
    mov	w0, #1                          // =0x1
    mov	w1, #2                          // =0x2
    mov	x3, x19
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB19_13
// %bb.14:                              // %next.396.i35
                                        //   in Loop: Header=BB19_13 Depth=1
    mov	x19, x0
    bl	asmx_linux_errno
    cbz	x19, .LBB19_17
// %bb.15:                              // %next.396.i35
                                        //   in Loop: Header=BB19_13 Depth=1
    cbnz	w0, .LBB19_17
// %bb.16:                              // %bb.next.outer.i40
                                        //   in Loop: Header=BB19_13 Depth=1
    add	x22, x19, x22
    subs	x19, x21, x22
    b.ne	.LBB19_13
.LBB19_17:                              // %stream_write.exit45
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.Lfunc_end19:
    .size	perror, .Lfunc_end19-perror
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function fgets
.LCPI20_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
.LCPI20_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI20_2:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI20_3:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI20_4:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	fgets
    .p2align	2
    .type	fgets,@function
fgets:                                  // @fgets
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #128
    str	d8, [sp, #64]                   // 8-byte Spill
    str	x30, [sp, #72]                  // 8-byte Spill
    stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 128
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w30, -56
    .cfi_offset b8, -64
    cbz	w1, .LBB20_15
// %bb.1:                               // %next.546
    mov	w8, w1
    mov	x19, x0
    subs	x23, x8, #1
    b.eq	.LBB20_11
// %bb.2:                               // %next.553.preheader
    adrp	x8, .LCPI20_1
    movi	d8, #0x000000ffffffff
    adrp	x9, .LCPI20_3
    ldr	q4, [x8, :lo12:.LCPI20_1]
    adrp	x8, .LCPI20_2
    adrp	x10, .LCPI20_4
    ldr	q5, [x8, :lo12:.LCPI20_2]
    ldr	q6, [x9, :lo12:.LCPI20_3]
    ldr	q7, [x10, :lo12:.LCPI20_4]
    mov	x20, x2
    mov	x22, xzr
    add	x24, x2, #24
    stp	q7, q6, [sp]                    // 32-byte Folded Spill
    stp	q5, q4, [sp, #32]               // 32-byte Folded Spill
.LBB20_3:                               // %next.553
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB20_5 Depth 2
    ldp	x8, x9, [x20, #8]
    cmp	x8, x9
    b.lo	.LBB20_9
// %bb.4:                               // %next.231.i
                                        //   in Loop: Header=BB20_3 Depth=1
    ldr	s0, [x20]
    and	v0.8b, v0.8b, v8.8b
    fmov	x21, d0
.LBB20_5:                               // %bb.retry.i.i
                                        //   Parent Loop BB20_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    add	x2, x20, #24
    mov	x0, xzr
    mov	x1, x21
    mov	w3, #4096                       // =0x1000
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB20_5
// %bb.6:                               // %next.205.i.i
                                        //   in Loop: Header=BB20_3 Depth=1
    mov	x21, x0
    bl	asmx_linux_errno
    cbnz	w0, .LBB20_13
// %bb.7:                               // %stream_refill.exit.i
                                        //   in Loop: Header=BB20_3 Depth=1
    dup	v0.2d, x21
    ldp	q5, q4, [sp, #32]               // 32-byte Folded Reload
    ldp	q7, q6, [sp]                    // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x20, #8]
    cbz	x21, .LBB20_14
// %bb.8:                               //   in Loop: Header=BB20_3 Depth=1
    mov	x8, xzr
.LBB20_9:                               // %stream_next.exit
                                        //   in Loop: Header=BB20_3 Depth=1
    add	x9, x8, #1
    ldrb	w8, [x8, x24]
    dup	v0.2d, x9
    cmp	w8, #10
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    strb	w8, [x22, x19]
    add	x22, x22, #1
    b.eq	.LBB20_12
// %bb.10:                              // %bb.next
                                        //   in Loop: Header=BB20_3 Depth=1
    cmp	x22, x23
    b.ne	.LBB20_3
.LBB20_11:
    mov	x22, x23
.LBB20_12:                              // %bb.terminate
    strb	wzr, [x22, x19]
    b	.LBB20_16
.LBB20_13:                              // %stream_refill.exit.thread.i
    dup	v0.4s, w0
    adrp	x8, .LCPI20_0
    ldr	q1, [x8, :lo12:.LCPI20_0]
    ushl	v0.4s, v0.4s, v1.4s
    xtn	v0.4h, v0.4s
    uzp1	v0.8b, v0.8b, v0.8b
    str	s0, [x20, #4]
.LBB20_14:                              // %bb.eof
    cbnz	x22, .LBB20_12
.LBB20_15:
    mov	x19, xzr
.LBB20_16:                              // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
    ldr	x30, [sp, #72]                  // 8-byte Reload
    ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
    ldr	d8, [sp, #64]                   // 8-byte Reload
    add	sp, sp, #128
    ret
.Lfunc_end20:
    .size	fgets, .Lfunc_end20-fgets
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function getline
.LCPI21_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
.LCPI21_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI21_2:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI21_3:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI21_4:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	getline
    .p2align	2
    .type	getline,@function
getline:                                // @getline
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #176
    str	d8, [sp, #64]                   // 8-byte Spill
    stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #96]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #112]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #128]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 176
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
    .cfi_offset b8, -112
    mov	x20, x2
    mov	x21, x1
    mov	x22, x0
    bl	asmx_host_big_endian
    mov	w23, w0
    mov	x0, x22
    mov	x1, xzr
    mov	w2, #8                          // =0x8
    mov	x3, x23
    bl	asmx_elf_word
    mov	x24, x0
    mov	x0, x21
    mov	x1, xzr
    mov	w2, #8                          // =0x8
    mov	x3, x23
    bl	asmx_elf_word
    adrp	x8, .LCPI21_1
    adrp	x9, .LCPI21_2
    movi	d8, #0x000000ffffffff
    ldr	q0, [x8, :lo12:.LCPI21_1]
    adrp	x8, .LCPI21_3
    cmp	x24, #0
    mov	x19, xzr
    csel	x25, xzr, x0, eq
    add	x27, x20, #24
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI21_2]
    adrp	x9, .LCPI21_4
    mov	w28, #128                       // =0x80
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI21_3]
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI21_4]
    str	q0, [sp]                        // 16-byte Spill
    b	.LBB21_2
.LBB21_1:                               // %bb.append
                                        //   in Loop: Header=BB21_2 Depth=1
    cmp	w29, #10
    strb	w29, [x24, x19]
    add	x19, x19, #1
    b.eq	.LBB21_15
.LBB21_2:                               // %bb.next
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB21_4 Depth 2
    ldp	x8, x9, [x20, #8]
    cmp	x8, x9
    b.lo	.LBB21_8
// %bb.3:                               // %next.231.i
                                        //   in Loop: Header=BB21_2 Depth=1
    ldr	s0, [x20]
    and	v0.8b, v0.8b, v8.8b
    fmov	x26, d0
.LBB21_4:                               // %bb.retry.i.i
                                        //   Parent Loop BB21_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    add	x2, x20, #24
    mov	x0, xzr
    mov	x1, x26
    mov	w3, #4096                       // =0x1000
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4
    b.eq	.LBB21_4
// %bb.5:                               // %next.205.i.i
                                        //   in Loop: Header=BB21_2 Depth=1
    mov	x26, x0
    bl	asmx_linux_errno
    cbnz	w0, .LBB21_13
// %bb.6:                               // %stream_refill.exit.i
                                        //   in Loop: Header=BB21_2 Depth=1
    dup	v0.2d, x26
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x20, #8]
    cbz	x26, .LBB21_14
// %bb.7:                               //   in Loop: Header=BB21_2 Depth=1
    mov	x8, xzr
.LBB21_8:                               // %stream_next.exit
                                        //   in Loop: Header=BB21_2 Depth=1
    add	x9, x8, #1
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    dup	v0.2d, x9
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    ldrb	w29, [x8, x27]
    cmn	x19, #2
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    b.eq	.LBB21_16
// %bb.9:                               // %next.613
                                        //   in Loop: Header=BB21_2 Depth=1
    add	x8, x19, #2
    cmp	x8, x25
    b.ls	.LBB21_1
// %bb.10:                              // %next.618
                                        //   in Loop: Header=BB21_2 Depth=1
    tbnz	x25, #63, .LBB21_16
// %bb.11:                              // %next.625
                                        //   in Loop: Header=BB21_2 Depth=1
    lsl	x9, x25, #1
    cmp	x9, x8
    csel	x8, x9, x8, hi
    cmp	x8, #128
    csel	x25, x8, x28, hi
    mov	x0, x25
    bl	malloc
    cbz	x0, .LBB21_16
// %bb.12:                              // %next.642
                                        //   in Loop: Header=BB21_2 Depth=1
    mov	x1, x24
    mov	x2, x19
    mov	x26, x0
    bl	memcpy
    mov	x0, x24
    bl	free
    mov	x0, x22
    mov	x1, x26
    mov	w2, #8                          // =0x8
    mov	x3, x23
    bl	append_host_pointer
    mov	x0, x21
    mov	x1, x25
    mov	w2, #8                          // =0x8
    mov	x3, x23
    bl	append_host_pointer
    mov	x24, x26
    b	.LBB21_1
.LBB21_13:                              // %stream_refill.exit.thread.i
    dup	v0.4s, w0
    adrp	x8, .LCPI21_0
    ldr	q1, [x8, :lo12:.LCPI21_0]
    ushl	v0.4s, v0.4s, v1.4s
    xtn	v0.4h, v0.4s
    uzp1	v0.8b, v0.8b, v0.8b
    str	s0, [x20, #4]
.LBB21_14:                              // %bb.eof
    cbz	x19, .LBB21_16
.LBB21_15:                              // %bb.terminate
    strb	wzr, [x24, x19]
    b	.LBB21_17
.LBB21_16:
    mov	x19, #-1                        // =0xffffffffffffffff
.LBB21_17:                              // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
    ldr	d8, [sp, #64]                   // 8-byte Reload
    ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #176
    ret
.Lfunc_end21:
    .size	getline, .Lfunc_end21-getline
    .cfi_endproc
                                        // -- End function
    .type	stream_temp_name,@object        // @stream_temp_name
    .section	.rodata,"a",@progbits
    .globl	stream_temp_name
stream_temp_name:
    .asciz	"asmx"
    .size	stream_temp_name, 5

    .type	stream_newline,@object          // @stream_newline
    .globl	stream_newline
stream_newline:
    .asciz	"\n"
    .size	stream_newline, 2

    .type	stream_error_label,@object      // @stream_error_label
    .globl	stream_error_label
stream_error_label:
    .asciz	": errno "
    .size	stream_error_label, 9

    .type	stream_error_name,@object       // @stream_error_name
    .globl	stream_error_name
stream_error_name:
    .asciz	"asmx"
    .size	stream_error_name, 5

    .type	stream_diagnostic,@object       // @stream_diagnostic
    .bss
    .globl	stream_diagnostic
stream_diagnostic:
    .zero	32
    .size	stream_diagnostic, 32

    .section	".note.GNU-stack","",@progbits
