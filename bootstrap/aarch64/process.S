    .file	"<stdin>"
    .text
    .globl	asmx_host_replace               // -- Begin function asmx_host_replace
    .p2align	2
    .type	asmx_host_replace,@function
asmx_host_replace:                      // @asmx_host_replace
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov	x20, x0
    mov	x0, x2
    mov	x19, x1
    bl	fileno
    mov	w1, wzr
    bl	dup2
    cmn	w0, #1
    b.eq	.LBB0_2
// %bb.1:                               // %next.14
    mov	x0, x20
    mov	x1, x19
    bl	execvp
.LBB0_2:                                // %bb.error
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    mov	w0, #1                          // =0x1
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_host_replace, .Lfunc_end0-asmx_host_replace
    .cfi_endproc
                                        // -- End function
    .globl	asmx_host_process               // -- Begin function asmx_host_process
    .p2align	2
    .type	asmx_host_process,@function
asmx_host_process:                      // @asmx_host_process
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
    mov	x20, x0
    mov	w0, #1                          // =0x1
    mov	x22, x5
    mov	x21, x4
    mov	x24, x3
    mov	x26, x2
    mov	x19, x1
    bl	htonl
    cmp	w0, #1
    cset	w23, eq
    bl	fork
    cmn	w0, #1
    b.eq	.LBB1_10
// %bb.1:                               // %entry
    mov	w25, w0
    cbnz	w0, .LBB1_12
// %bb.2:                               // %bb.redirect_input
    cbz	x26, .LBB1_4
// %bb.3:                               // %next.72
    mov	x0, x26
    bl	fileno
    mov	w1, wzr
    bl	dup2
    cmn	w0, #1
    b.eq	.LBB1_9
.LBB1_4:                                // %bb.redirect_output
    cbz	x24, .LBB1_6
// %bb.5:                               // %next.85
    mov	x0, x24
    bl	fileno
    mov	w1, #1                          // =0x1
    bl	dup2
    cmn	w0, #1
    b.eq	.LBB1_9
.LBB1_6:                                // %bb.redirect_errors
    cbz	x21, .LBB1_8
// %bb.7:                               // %next.98
    mov	x0, x21
    bl	fileno
    mov	w1, #2                          // =0x2
    bl	dup2
    cmn	w0, #1
    b.eq	.LBB1_9
.LBB1_8:                                // %bb.execute
    mov	x0, x20
    mov	x1, x19
    bl	execvp
.LBB1_9:                                // %bb.child_error
    mov	w0, #1                          // =0x1
    bl	_exit
.LBB1_10:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	x0, #-1                         // =0xffffffffffffffff
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB1_11:                               // %next.48
                                        //   in Loop: Header=BB1_12 Depth=1
    bl	__errno_location
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    mov	x3, x23
    bl	asmx_elf_word
    cmp	x0, #4
    b.ne	.LBB1_10
.LBB1_12:                               // %bb.wait
                                        // =>This Inner Loop Header: Depth=1
    mov	w0, w25
    mov	x1, x22
    mov	w2, wzr
    bl	waitpid
    cmp	w0, w25
    b.ne	.LBB1_11
// %bb.13:                              // %bb.result
    mov	x0, x22
    mov	x3, x23
    mov	x1, xzr
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	w2, #4                          // =0x4
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	asmx_elf_word
.Lfunc_end1:
    .size	asmx_host_process, .Lfunc_end1-asmx_host_process
    .cfi_endproc
                                        // -- End function
    .section	".note.GNU-stack","",@progbits
