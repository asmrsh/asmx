    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_posix_start
.LCPI0_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI0_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_posix_start
    .p2align	2
    .type	asmx_posix_start,@function
asmx_posix_start:                       // @asmx_posix_start
    .cfi_startproc
// %bb.0:                               // %entry
    adrp	x8, .LCPI0_0
    adrp	x9, .LCPI0_1
    dup	v0.2d, x2
    adrp	x10, .LCPI0_2
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_3
    ldr	q2, [x9, :lo12:.LCPI0_1]
    ldr	q3, [x10, :lo12:.LCPI0_2]
    ldr	q4, [x8, :lo12:.LCPI0_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x8, :got:linux_environment
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x8, [x8, :got_lo12:linux_environment]
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8]
    b	main
.Lfunc_end0:
    .size	asmx_posix_start, .Lfunc_end0-asmx_posix_start
    .cfi_endproc
                                        // -- End function
    .globl	__errno_location                // -- Begin function __errno_location
    .p2align	2
    .type	__errno_location,@function
__errno_location:                       // @__errno_location
// %bb.0:                               // %entry
    adrp	x0, :got:linux_errno
    ldr	x0, [x0, :got_lo12:linux_errno]
    ret
.Lfunc_end1:
    .size	__errno_location, .Lfunc_end1-__errno_location
                                        // -- End function
    .globl	linux_set_errno                 // -- Begin function linux_set_errno
    .p2align	2
    .type	linux_set_errno,@function
linux_set_errno:                        // @linux_set_errno
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x19, x0
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    mov	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
    mov	x0, xzr
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end2:
    .size	linux_set_errno, .Lfunc_end2-linux_set_errno
    .cfi_endproc
                                        // -- End function
    .globl	asmx_linux_errno                // -- Begin function asmx_linux_errno
    .p2align	2
    .type	asmx_linux_errno,@function
asmx_linux_errno:                       // @asmx_linux_errno
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    cmn	x0, #1, lsl #12                 // =4096
    b.hi	.LBB3_2
// %bb.1:
    mov	w19, wzr
    b	.LBB3_3
.LBB3_2:                                // %next.33
    neg	x19, x0
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    mov	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
.LBB3_3:                                // %common.ret
    mov	w0, w19
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end3:
    .size	asmx_linux_errno, .Lfunc_end3-asmx_linux_errno
    .cfi_endproc
                                        // -- End function
    .globl	fork                            // -- Begin function fork
    .p2align	2
    .type	fork,@function
fork:                                   // @fork
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	w0, #7                          // =0x7
    mov	w1, #17                         // =0x11
    mov	x2, xzr
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #1, lsl #12                 // =4096
    b.ls	.LBB4_2
// %bb.1:                               // %asmx_linux_errno.exit
    neg	x19, x0
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    mov	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
    mov	w0, #-1                         // =0xffffffff
.LBB4_2:
                                        // kill: def $w0 killed $w0 killed $x0
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end4:
    .size	fork, .Lfunc_end4-fork
    .cfi_endproc
                                        // -- End function
    .globl	waitpid                         // -- Begin function waitpid
    .p2align	2
    .type	waitpid,@function
waitpid:                                // @waitpid
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x8, x1
    mov	w1, w0
    mov	w3, w2
    mov	w0, #8                          // =0x8
    mov	x2, x8
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #1, lsl #12                 // =4096
    b.ls	.LBB5_2
// %bb.1:                               // %asmx_linux_errno.exit
    neg	x19, x0
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    mov	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
    mov	w0, #-1                         // =0xffffffff
.LBB5_2:
                                        // kill: def $w0 killed $w0 killed $x0
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end5:
    .size	waitpid, .Lfunc_end5-waitpid
    .cfi_endproc
                                        // -- End function
    .globl	dup2                            // -- Begin function dup2
    .p2align	2
    .type	dup2,@function
dup2:                                   // @dup2
    .cfi_startproc
// %bb.0:                               // %entry
                                        // kill: def $w0 killed $w0 def $x0
    cmp	w0, w1
    b.eq	.LBB6_4
// %bb.1:                               // %next.86
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	w2, w1
    mov	w1, w0
    mov	w0, #9                          // =0x9
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #1, lsl #12                 // =4096
    b.ls	.LBB6_3
// %bb.2:                               // %asmx_linux_errno.exit
    neg	x19, x0
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    mov	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
    mov	w0, #-1                         // =0xffffffff
.LBB6_3:
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
.LBB6_4:                                // %common.ret
                                        // kill: def $w0 killed $w0 killed $x0
    ret
.Lfunc_end6:
    .size	dup2, .Lfunc_end6-dup2
    .cfi_endproc
                                        // -- End function
    .globl	_exit                           // -- Begin function _exit
    .p2align	2
    .type	_exit,@function
_exit:                                  // @_exit
    .cfi_startproc
// %bb.0:                               // %entry
    mov	w8, w0
    mov	w0, #11                         // =0xb
    mov	x2, xzr
    mov	w1, w8
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    b	asmx_linux_call
.Lfunc_end7:
    .size	_exit, .Lfunc_end7-_exit
    .cfi_endproc
                                        // -- End function
    .globl	getenv                          // -- Begin function getenv
    .p2align	2
    .type	getenv,@function
getenv:                                 // @getenv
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
    mov	x19, x0
    bl	strlen
    adrp	x8, :got:linux_environment
    mov	x20, x0
    ldr	x8, [x8, :got_lo12:linux_environment]
    ldr	x22, [x8]
    bl	asmx_host_big_endian
    mov	w21, w0
    mov	x0, x22
    mov	x1, xzr
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    cbz	x0, .LBB8_6
// %bb.1:                               // %next.133.preheader
    mov	x23, x0
    add	x22, x22, #8
    b	.LBB8_3
.LBB8_2:                                // %bb.next.backedge
                                        //   in Loop: Header=BB8_3 Depth=1
    mov	x0, x22
    mov	x1, xzr
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    mov	x23, x0
    add	x22, x22, #8
    cbz	x0, .LBB8_6
.LBB8_3:                                // %next.133
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x19
    mov	x2, x20
    bl	strncmp
    cbnz	w0, .LBB8_2
// %bb.4:                               // %next.144
                                        //   in Loop: Header=BB8_3 Depth=1
    add	x8, x23, x20
    ldrb	w9, [x8]
    cmp	w9, #61
    b.ne	.LBB8_2
// %bb.5:                               // %next.151
    add	x0, x8, #1
.LBB8_6:                                // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.Lfunc_end8:
    .size	getenv, .Lfunc_end8-getenv
    .cfi_endproc
                                        // -- End function
    .globl	execvp                          // -- Begin function execvp
    .p2align	2
    .type	execvp,@function
execvp:                                 // @execvp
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
    adrp	x8, :got:linux_environment
    mov	x19, x1
    mov	w1, #47                         // =0x2f
    ldr	x8, [x8, :got_lo12:linux_environment]
    mov	x21, x0
    ldr	x20, [x8]
    bl	strchr
    cbz	x0, .LBB9_3
// %bb.1:                               // %bb.direct
    mov	w0, #10                         // =0xa
    mov	x1, x21
    mov	x2, x19
    mov	x3, x20
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4095
    b.lo	.LBB9_18
// %bb.2:                               // %next.33.i42
    neg	x27, x0
    b	.LBB9_17
.LBB9_3:                                // %next.170
    adrp	x0, :got:linux_path_name
    ldr	x0, [x0, :got_lo12:linux_path_name]
    bl	getenv
    adrp	x8, :got:linux_default_path
    cmp	x0, #0
    ldr	x8, [x8, :got_lo12:linux_default_path]
    csel	x23, x8, x0, eq
    mov	x0, x23
    bl	strlen
    mov	x22, x0
    mov	x0, x21
    bl	strlen
    add	x24, x0, #1
    add	x8, x22, x24
    add	x0, x8, #1
    bl	malloc
    cbz	x0, .LBB9_18
// %bb.4:                               // %bb.entry.preheader
    mov	x22, x0
    mov	x29, xzr
.LBB9_5:                                // %bb.entry
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB9_6 Depth 2
    mov	x26, xzr
    ldrb	w25, [x23, x26]
    cbz	w25, .LBB9_8
.LBB9_6:                                // %bb.scan
                                        //   Parent Loop BB9_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    cmp	w25, #58
    b.eq	.LBB9_8
// %bb.7:                               // %next.206
                                        //   in Loop: Header=BB9_6 Depth=2
    add	x26, x26, #1
    ldrb	w25, [x23, x26]
    cbnz	w25, .LBB9_6
.LBB9_8:                                // %bb.candidate
                                        //   in Loop: Header=BB9_5 Depth=1
    mov	x0, x22
    cbz	x26, .LBB9_10
// %bb.9:                               // %next.211
                                        //   in Loop: Header=BB9_5 Depth=1
    mov	x0, x22
    mov	x1, x23
    mov	x2, x26
    bl	memcpy
    add	x0, x22, x26
    mov	w8, #47                         // =0x2f
    strb	w8, [x0], #1
.LBB9_10:                               // %bb.append
                                        //   in Loop: Header=BB9_5 Depth=1
    mov	x1, x21
    mov	x2, x24
    bl	memcpy
    mov	w0, #10                         // =0xa
    mov	x1, x22
    mov	x2, x19
    mov	x3, x20
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmn	x0, #4095
    b.lo	.LBB9_15
// %bb.11:                              // %asmx_linux_errno.exit
                                        //   in Loop: Header=BB9_5 Depth=1
    mov	x28, x0
    neg	x27, x0
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    neg	x1, x28
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
    cmp	x27, #20
    b.hi	.LBB9_16
// %bb.12:                              // %asmx_linux_errno.exit
                                        //   in Loop: Header=BB9_5 Depth=1
    mov	w8, #8196                       // =0x2004
    movk	w8, #16, lsl #16
    lsr	w8, w8, w27
    tbz	w8, #0, .LBB9_16
// %bb.13:                              // %bb.next
                                        //   in Loop: Header=BB9_5 Depth=1
    cmn	x28, #13
    add	x9, x23, x26
    cset	w8, eq
    add	x23, x9, #1
    orr	x29, x29, x8
    cbnz	w25, .LBB9_5
// %bb.14:                              // %bb.exhausted
    cmp	x29, #0
    mov	w8, #13                         // =0xd
    mov	w9, #2                          // =0x2
    csel	x27, x9, x8, eq
    b	.LBB9_16
.LBB9_15:
    mov	x27, xzr
.LBB9_16:                               // %bb.release
    mov	x0, x22
    bl	free
.LBB9_17:                               // %bb.failed.sink.split
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    mov	x1, x27
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
.LBB9_18:                               // %bb.failed
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    mov	w0, #-1                         // =0xffffffff
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
    ret
.Lfunc_end9:
    .size	execvp, .Lfunc_end9-execvp
    .cfi_endproc
                                        // -- End function
    .globl	stat                            // -- Begin function stat
    .p2align	2
    .type	stat,@function
stat:                                   // @stat
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x3, x1
    mov	x2, x0
    mov	w0, #12                         // =0xc
    mov	x1, #-100                       // =0xffffffffffffff9c
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x19, x0
    cmn	x0, #4095
    b.lo	.LBB10_2
// %bb.1:                               // %next.33.i
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    neg	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
.LBB10_2:                               // %asmx_linux_errno.exit
    cmn	x19, #1, lsl #12                // =4096
    csetm	w0, hi
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end10:
    .size	stat, .Lfunc_end10-stat
    .cfi_endproc
                                        // -- End function
    .globl	unlink                          // -- Begin function unlink
    .p2align	2
    .type	unlink,@function
unlink:                                 // @unlink
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x2, x0
    mov	w0, #13                         // =0xd
    mov	x1, #-100                       // =0xffffffffffffff9c
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x19, x0
    cmn	x0, #4095
    b.lo	.LBB11_2
// %bb.1:                               // %next.33.i
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    neg	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
.LBB11_2:                               // %asmx_linux_errno.exit
    cmn	x19, #1, lsl #12                // =4096
    csetm	w0, hi
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end11:
    .size	unlink, .Lfunc_end11-unlink
    .cfi_endproc
                                        // -- End function
    .globl	rmdir                           // -- Begin function rmdir
    .p2align	2
    .type	rmdir,@function
rmdir:                                  // @rmdir
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x2, x0
    mov	w0, #13                         // =0xd
    mov	x1, #-100                       // =0xffffffffffffff9c
    mov	w3, #512                        // =0x200
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x19, x0
    cmn	x0, #4095
    b.lo	.LBB12_2
// %bb.1:                               // %next.33.i
    bl	asmx_host_big_endian
    mov	w3, w0
    adrp	x0, :got:linux_errno
    neg	x1, x19
    ldr	x0, [x0, :got_lo12:linux_errno]
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
.LBB12_2:                               // %asmx_linux_errno.exit
    cmn	x19, #1, lsl #12                // =4096
    csetm	w0, hi
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end12:
    .size	rmdir, .Lfunc_end12-rmdir
    .cfi_endproc
                                        // -- End function
    .globl	mkdtemp                         // -- Begin function mkdtemp
    .p2align	2
    .type	mkdtemp,@function
mkdtemp:                                // @mkdtemp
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
    mov	x19, x0
    bl	strlen
    cmp	x0, #6
    b.hs	.LBB13_3
.LBB13_1:
    mov	x0, xzr
.LBB13_2:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.LBB13_3:                               // %next.352
    adrp	x20, :got:linux_random
    adrp	x23, :got:linux_temp_alphabet
    adrp	x21, :got:linux_errno
    ldr	x20, [x20, :got_lo12:linux_random]
    ldr	x23, [x23, :got_lo12:linux_temp_alphabet]
    add	x8, x19, x0
    ldr	x21, [x21, :got_lo12:linux_errno]
    sub	x24, x8, #6
    mov	w25, #127                       // =0x7f
.LBB13_4:                               // %next.363
                                        // =>This Inner Loop Header: Depth=1
    mov	w0, #16                         // =0x10
    mov	x1, x20
    mov	w2, #8                          // =0x8
    mov	x3, xzr
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    bl	asmx_linux_call
    cmp	x0, #8
    b.ne	.LBB13_8
// %bb.5:                               // %bb.randomize
                                        //   in Loop: Header=BB13_4 Depth=1
    ldr	x8, [x20]
    mov	w0, #14                         // =0xe
    mov	x1, #-100                       // =0xffffffffffffff9c
    mov	x2, x19
    mov	w3, #448                        // =0x1c0
    mov	x4, xzr
    and	x9, x8, #0x3f
    ubfx	x10, x8, #6, #6
    mov	x5, xzr
    ldrb	w9, [x9, x23]
    mov	x6, xzr
    strb	w9, [x24]
    ldrb	w9, [x10, x23]
    ubfx	x10, x8, #12, #6
    strb	w9, [x24, #1]
    ldrb	w9, [x10, x23]
    ubfx	x10, x8, #18, #6
    strb	w9, [x24, #2]
    ldrb	w9, [x10, x23]
    ubfx	x10, x8, #24, #6
    ubfx	x8, x8, #30, #6
    strb	w9, [x24, #3]
    ldrb	w9, [x10, x23]
    strb	w9, [x24, #4]
    ldrb	w8, [x8, x23]
    strb	w8, [x24, #5]
    bl	asmx_linux_call
    cbz	x0, .LBB13_12
// %bb.6:                               // %next.415
                                        //   in Loop: Header=BB13_4 Depth=1
    mov	x22, x0
    cmn	x0, #4095
    b.lo	.LBB13_1
// %bb.7:                               // %asmx_linux_errno.exit25
                                        //   in Loop: Header=BB13_4 Depth=1
    bl	asmx_host_big_endian
    mov	w3, w0
    neg	x1, x22
    mov	x0, x21
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
    cmn	x22, #17
    mov	x0, xzr
    b.eq	.LBB13_10
    b	.LBB13_2
.LBB13_8:                               // %next.378
                                        //   in Loop: Header=BB13_4 Depth=1
    mov	x22, x0
    cmn	x0, #4095
    b.lo	.LBB13_1
// %bb.9:                               // %asmx_linux_errno.exit
                                        //   in Loop: Header=BB13_4 Depth=1
    bl	asmx_host_big_endian
    mov	w3, w0
    neg	x1, x22
    mov	x0, x21
    mov	w2, #4                          // =0x4
    bl	append_host_pointer
    cmn	x22, #4
    mov	x0, xzr
    b.ne	.LBB13_2
.LBB13_10:                              // %asmx_linux_errno.exit
                                        //   in Loop: Header=BB13_4 Depth=1
    cbz	x25, .LBB13_2
// %bb.11:                              // %next.363.backedge
                                        //   in Loop: Header=BB13_4 Depth=1
    sub	x25, x25, #1
    b	.LBB13_4
.LBB13_12:
    mov	x0, x19
    b	.LBB13_2
.Lfunc_end13:
    .size	mkdtemp, .Lfunc_end13-mkdtemp
    .cfi_endproc
                                        // -- End function
    .type	linux_environment,@object       // @linux_environment
    .bss
    .globl	linux_environment
linux_environment:
    .zero	8
    .size	linux_environment, 8

    .type	linux_errno,@object             // @linux_errno
    .globl	linux_errno
linux_errno:
    .zero	4
    .size	linux_errno, 4

    .type	linux_random,@object            // @linux_random
    .globl	linux_random
linux_random:
    .zero	8
    .size	linux_random, 8

    .type	linux_path_name,@object         // @linux_path_name
    .section	.rodata,"a",@progbits
    .globl	linux_path_name
linux_path_name:
    .asciz	"PATH"
    .size	linux_path_name, 5

    .type	linux_default_path,@object      // @linux_default_path
    .globl	linux_default_path
linux_default_path:
    .asciz	"/bin:/usr/bin"
    .size	linux_default_path, 14

    .type	linux_temp_alphabet,@object     // @linux_temp_alphabet
    .globl	linux_temp_alphabet
linux_temp_alphabet:
    .asciz	"0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_-"
    .size	linux_temp_alphabet, 65

    .section	".note.GNU-stack","",@progbits
