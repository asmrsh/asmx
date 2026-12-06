    .file	"<stdin>"
    .text
    .globl	append_host_pointer             // -- Begin function append_host_pointer
    .p2align	2
    .type	append_host_pointer,@function
append_host_pointer:                    // @append_host_pointer
// %bb.0:                               // %entry
    subs	x9, x2, #1
    mov	x8, xzr
    csinc	x10, x2, xzr, hi
.LBB0_1:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    cmp	x3, #0
    csel	x11, x8, x9, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w1, [x11, x0]
    lsr	x1, x1, #8
    cmp	x10, x8
    b.ne	.LBB0_1
// %bb.2:                               // %next.25
    add	x0, x2, x0
    ret
.Lfunc_end0:
    .size	append_host_pointer, .Lfunc_end0-append_host_pointer
                                        // -- End function
    .globl	asmx_verify_native              // -- Begin function asmx_verify_native
    .p2align	2
    .type	asmx_verify_native,@function
asmx_verify_native:                     // @asmx_verify_native
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #112
    stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 112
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
    mov	x20, x2
    mov	x24, x1
    mov	x1, xzr
    mov	w2, wzr
    mov	x19, x6
    mov	x26, x5
    mov	x21, x4
    mov	x28, x3
    mov	x23, x0
    bl	fseek
    cbz	w0, .LBB1_3
.LBB1_1:
    mov	w0, #1                          // =0x1
.LBB1_2:                                // %common.ret
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
    add	sp, sp, #112
    ret
.LBB1_3:                                // %next.44
    bl	tmpfile
    cbz	x0, .LBB1_1
// %bb.4:                               // %next.47
    mov	x22, x0
    str	x19, [sp]                       // 8-byte Spill
    adrp	x0, :got:verify_null
    adrp	x1, :got:verify_write
    ldr	x0, [x0, :got_lo12:verify_null]
    ldr	x1, [x1, :got_lo12:verify_write]
    bl	fopen
    cbz	x0, .LBB1_43
// %bb.5:                               // %next.56
    str	x0, [sp, #8]                    // 8-byte Spill
    mov	w0, #1                          // =0x1
    bl	htonl
    subs	x29, x26, #1
    mov	w27, w0
    mov	x8, xzr
    csinc	x25, x26, xzr, hi
    mov	x9, x29
    mov	x10, x24
.LBB1_6:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x11, x9, x8, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w10, [x11, x21]
    lsr	x10, x10, #8
    cmp	x25, x8
    b.ne	.LBB1_6
// %bb.7:                               // %append_host_pointer.exit
    adrp	x10, :got:verify_no_config
    mov	x9, xzr
    add	x8, x26, x21
    ldr	x10, [x10, :got_lo12:verify_no_config]
    mov	x11, x29
.LBB1_8:                                // %bb.next.i72
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_8
// %bb.9:                               // %append_host_pointer.exit85
    adrp	x10, :got:verify_target
    mov	x9, xzr
    add	x8, x8, x26
    ldr	x10, [x10, :got_lo12:verify_target]
    mov	x11, x29
.LBB1_10:                               // %bb.next.i88
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_10
// %bb.11:                              // %append_host_pointer.exit101
    mov	x0, x20
    add	x19, x8, x26
    bl	asmx_native_triple
    mov	x8, xzr
    mov	x9, x29
.LBB1_12:                               // %bb.next.i104
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x10, x9, x8, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w0, [x10, x19]
    lsr	x0, x0, #8
    cmp	x25, x8
    b.ne	.LBB1_12
// %bb.13:                              // %append_host_pointer.exit117
    adrp	x10, :got:verify_object
    mov	x9, xzr
    add	x8, x19, x26
    ldr	x10, [x10, :got_lo12:verify_object]
    mov	x11, x29
.LBB1_14:                               // %bb.next.i120
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_14
// %bb.15:                              // %append_host_pointer.exit133
    adrp	x10, :got:verify_language
    mov	x9, xzr
    add	x8, x8, x26
    ldr	x10, [x10, :got_lo12:verify_language]
    mov	x11, x29
.LBB1_16:                               // %bb.next.i136
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_16
// %bb.17:                              // %append_host_pointer.exit149
    adrp	x10, :got:verify_assembler
    mov	x9, xzr
    add	x8, x8, x26
    ldr	x10, [x10, :got_lo12:verify_assembler]
    mov	x11, x29
.LBB1_18:                               // %bb.next.i152
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_18
// %bb.19:                              // %append_host_pointer.exit165
    adrp	x10, :got:verify_warnings
    mov	x9, xzr
    add	x8, x8, x26
    ldr	x10, [x10, :got_lo12:verify_warnings]
    mov	x11, x29
.LBB1_20:                               // %bb.next.i168
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_20
// %bb.21:                              // %append_host_pointer.exit181
    cmp	x20, #5
    add	x8, x8, x26
    b.ne	.LBB1_23
// %bb.22:
    adrp	x9, :got:verify_thumb
    ldr	x9, [x9, :got_lo12:verify_thumb]
    b	.LBB1_27
.LBB1_23:                               // %next.145
    and	x9, x20, #0xfffffffffffffffe
    cmp	x9, #6
    b.ne	.LBB1_25
// %bb.24:
    adrp	x9, :got:verify_power
    ldr	x9, [x9, :got_lo12:verify_power]
    b	.LBB1_27
.LBB1_25:                               // %next.151
    and	x9, x20, #0xfffffffffffffffc
    cmp	x9, #12
    b.ne	.LBB1_30
// %bb.26:                              // %bb.mips_abi
    adrp	x9, :got:verify_mips_o32
    adrp	x10, :got:verify_mips
    cmp	x20, #14
    ldr	x9, [x9, :got_lo12:verify_mips_o32]
    ldr	x10, [x10, :got_lo12:verify_mips]
    csel	x9, x10, x9, lo
.LBB1_27:                               // %bb.next.i184.preheader
    mov	x10, xzr
    mov	x11, x29
.LBB1_28:                               // %bb.next.i184
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x10, eq
    add	x10, x10, #1
    sub	x11, x11, #1
    strb	w9, [x12, x8]
    lsr	x9, x9, #8
    cmp	x25, x10
    b.ne	.LBB1_28
// %bb.29:                              // %append_host_pointer.exit197
    add	x8, x8, x26
.LBB1_30:                               // %bb.cpu
    cbz	x28, .LBB1_34
// %bb.31:                              // %bb.next.i200.preheader
    mov	x9, xzr
    mov	x10, x29
.LBB1_32:                               // %bb.next.i200
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x11, x10, x9, eq
    add	x9, x9, #1
    sub	x10, x10, #1
    strb	w28, [x11, x8]
    lsr	x28, x28, #8
    cmp	x25, x9
    b.ne	.LBB1_32
// %bb.33:                              // %append_host_pointer.exit213
    add	x8, x8, x26
.LBB1_34:                               // %bb.files
    adrp	x10, :got:verify_output
    mov	x9, xzr
    mov	x11, x29
    ldr	x10, [x10, :got_lo12:verify_output]
.LBB1_35:                               // %bb.next.i216
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_35
// %bb.36:                              // %append_host_pointer.exit229
    adrp	x10, :got:verify_stdio
    mov	x9, xzr
    add	x8, x8, x26
    ldr	x10, [x10, :got_lo12:verify_stdio]
    mov	x11, x29
.LBB1_37:                               // %bb.next.i232
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_37
// %bb.38:                              // %append_host_pointer.exit245
    adrp	x10, :got:verify_stdio
    mov	x9, xzr
    add	x8, x8, x26
    ldr	x10, [x10, :got_lo12:verify_stdio]
    mov	x11, x29
.LBB1_39:                               // %bb.next.i248
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x25, x9
    b.ne	.LBB1_39
// %bb.40:                              // %append_host_pointer.exit261
    mov	x9, xzr
    add	x8, x8, x26
.LBB1_41:                               // %bb.next.i264
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x10, x29, x9, eq
    add	x9, x9, #1
    sub	x29, x29, #1
    cmp	x25, x9
    strb	wzr, [x8, x10]
    b.ne	.LBB1_41
// %bb.42:                              // %append_host_pointer.exit277
    ldr	x19, [sp, #8]                   // 8-byte Reload
    add	x5, x21, #128
    mov	x0, x24
    mov	x1, x21
    mov	x2, x23
    mov	x3, x22
    mov	x4, x19
    bl	asmx_host_process
    mov	x23, x0
    mov	x0, x19
    bl	fclose
    cbz	x23, .LBB1_44
.LBB1_43:                               // %bb.close_failed
    mov	x0, x22
    bl	fclose
    mov	w0, #1                          // =0x1
    b	.LBB1_2
.LBB1_44:                               // %next.242
    ldr	x4, [sp]                        // 8-byte Reload
    add	x2, x21, #136
    add	x3, x21, #208
    mov	x0, x22
    mov	x1, x20
    bl	asmx_host_validate_object
    mov	w19, w0
    mov	x0, x22
    bl	fclose
    orr	w0, w0, w19
    b	.LBB1_2
.Lfunc_end1:
    .size	asmx_verify_native, .Lfunc_end1-asmx_verify_native
    .cfi_endproc
                                        // -- End function
    .globl	asmx_host_codegen               // -- Begin function asmx_host_codegen
    .p2align	2
    .type	asmx_host_codegen,@function
asmx_host_codegen:                      // @asmx_host_codegen
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #112
    stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 112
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
    ldp	x25, x20, [x1, #8]
    mov	x23, x4
    ldp	x21, x27, [x1, #48]
    mov	x19, x3
    str	x0, [sp]                        // 8-byte Spill
    mov	w0, #1                          // =0x1
    mov	x24, x2
    mov	x26, x1
    bl	htonl
    subs	x28, x23, #1
    mov	w22, w0
    mov	x8, xzr
    csinc	x29, x23, xzr, hi
    mov	x9, x28
    mov	x10, x20
    str	x20, [sp, #8]                   // 8-byte Spill
.LBB2_1:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x9, x8, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w10, [x11, x19]
    lsr	x10, x10, #8
    cmp	x29, x8
    b.ne	.LBB2_1
// %bb.2:                               // %append_host_pointer.exit
    adrp	x10, :got:verify_no_config
    mov	x9, xzr
    add	x8, x23, x19
    ldr	x10, [x10, :got_lo12:verify_no_config]
    mov	x11, x28
.LBB2_3:                                // %bb.next.i119
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_3
// %bb.4:                               // %append_host_pointer.exit132
    adrp	x10, :got:verify_target
    mov	x9, xzr
    add	x8, x8, x23
    ldr	x10, [x10, :got_lo12:verify_target]
    mov	x11, x28
.LBB2_5:                                // %bb.next.i135
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_5
// %bb.6:                               // %append_host_pointer.exit148
    mov	x9, xzr
    add	x8, x8, x23
    mov	x10, x28
    mov	x11, x25
.LBB2_7:                                // %bb.next.i151
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    add	x9, x9, #1
    sub	x10, x10, #1
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    cmp	x29, x9
    b.ne	.LBB2_7
// %bb.8:                               // %append_host_pointer.exit164
    adrp	x1, :got:output_object_mode
    mov	x0, x27
    add	x20, x8, x23
    ldr	x1, [x1, :got_lo12:output_object_mode]
    bl	asmx_streq
    mov	x8, xzr
    cbz	x0, .LBB2_11
// %bb.9:                               // %bb.next.i199.preheader
    adrp	x9, :got:verify_object
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:verify_object]
.LBB2_10:                               // %bb.next.i199
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_10
    b	.LBB2_16
.LBB2_11:                               // %bb.next.i167.preheader
    adrp	x9, :got:output_assembly
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:output_assembly]
.LBB2_12:                               // %bb.next.i167
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_12
// %bb.13:                              // %append_host_pointer.exit180
    adrp	x1, :got:output_ir_mode
    mov	x0, x27
    add	x20, x20, x23
    ldr	x1, [x1, :got_lo12:output_ir_mode]
    bl	asmx_streq
    cbz	x0, .LBB2_17
// %bb.14:                              // %bb.next.i183.preheader
    adrp	x9, :got:output_llvm
    mov	x8, xzr
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:output_llvm]
.LBB2_15:                               // %bb.next.i183
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_15
.LBB2_16:                               // %append_host_pointer.exit212
    add	x20, x20, x23
.LBB2_17:                               // %bb.flags
    adrp	x9, :got:verify_language
    mov	x8, xzr
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:verify_language]
.LBB2_18:                               // %bb.next.i215
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_18
// %bb.19:                              // %append_host_pointer.exit228
    adrp	x10, :got:output_ir_mode
    mov	x9, xzr
    add	x8, x20, x23
    ldr	x10, [x10, :got_lo12:output_ir_mode]
    mov	x11, x28
.LBB2_20:                               // %bb.next.i231
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_20
// %bb.21:                              // %append_host_pointer.exit244
    adrp	x10, :got:output_optimization
    mov	x9, xzr
    add	x8, x8, x23
    ldr	x10, [x10, :got_lo12:output_optimization]
    mov	x11, x28
.LBB2_22:                               // %bb.next.i247
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_22
// %bb.23:                              // %append_host_pointer.exit260
    adrp	x10, :got:output_warning
    mov	x9, xzr
    add	x8, x8, x23
    ldr	x10, [x10, :got_lo12:output_warning]
    mov	x11, x28
.LBB2_24:                               // %bb.next.i263
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_24
// %bb.25:                              // %append_host_pointer.exit276
    adrp	x10, :got:output_significance
    mov	x9, xzr
    add	x8, x8, x23
    ldr	x10, [x10, :got_lo12:output_significance]
    mov	x11, x28
.LBB2_26:                               // %bb.next.i279
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_26
// %bb.27:                              // %append_host_pointer.exit292
    adrp	x10, :got:output_identification
    mov	x9, xzr
    add	x8, x8, x23
    ldr	x10, [x10, :got_lo12:output_identification]
    mov	x11, x28
.LBB2_28:                               // %bb.next.i295
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_28
// %bb.29:                              // %append_host_pointer.exit308
    ldrb	w9, [x26, #105]
    add	x26, x8, x23
    cbz	w9, .LBB2_35
// %bb.30:                              // %next.434
    adrp	x1, :got:output_aarch64
    mov	x0, x25
    mov	w2, #7                          // =0x7
    ldr	x1, [x1, :got_lo12:output_aarch64]
    bl	strncmp
    cbz	w0, .LBB2_32
// %bb.31:                              // %next.443
    adrp	x1, :got:output_arm64
    mov	x0, x25
    mov	w2, #5                          // =0x5
    ldr	x1, [x1, :got_lo12:output_arm64]
    bl	strncmp
    cbnz	w0, .LBB2_35
.LBB2_32:                               // %bb.next.i311.preheader
    adrp	x9, :got:output_atomic_inline
    mov	x8, xzr
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:output_atomic_inline]
.LBB2_33:                               // %bb.next.i311
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_33
// %bb.34:                              // %append_host_pointer.exit324
    add	x26, x26, x23
.LBB2_35:                               // %bb.target_class
    mov	x0, x25
    bl	asmx_target_class
    cmp	w0, #1
    b.eq	.LBB2_49
// %bb.36:                              // %bb.target_class
    cmp	w0, #2
    b.eq	.LBB2_40
// %bb.37:                              // %bb.target_class
    cmp	w0, #3
    b.ne	.LBB2_52
// %bb.38:                              // %bb.next.i407.preheader
    adrp	x9, :got:verify_thumb
    mov	x8, xzr
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:verify_thumb]
.LBB2_39:                               // %bb.next.i407
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_39
    b	.LBB2_51
.LBB2_40:                               // %bb.next.i343.preheader
    adrp	x9, :got:verify_mips
    mov	x8, xzr
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:verify_mips]
.LBB2_41:                               // %bb.next.i343
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_41
// %bb.42:                              // %append_host_pointer.exit356
    adrp	x10, :got:output_mips_calls
    mov	x9, xzr
    add	x8, x26, x23
    ldr	x10, [x10, :got_lo12:output_mips_calls]
    mov	x11, x28
.LBB2_43:                               // %bb.next.i359
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_43
// %bb.44:                              // %append_host_pointer.exit372
    adrp	x10, :got:output_mips_pic
    mov	x9, xzr
    add	x8, x8, x23
    ldr	x10, [x10, :got_lo12:output_mips_pic]
    mov	x11, x28
.LBB2_45:                               // %bb.next.i375
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_45
// %bb.46:                              // %append_host_pointer.exit388
    adrp	x10, :got:output_mips_data
    mov	x9, xzr
    add	x8, x8, x23
    ldr	x10, [x10, :got_lo12:output_mips_data]
    mov	x11, x28
.LBB2_47:                               // %bb.next.i391
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x29, x9
    b.ne	.LBB2_47
// %bb.48:                              // %append_host_pointer.exit404
    add	x26, x8, x23
    b	.LBB2_52
.LBB2_49:                               // %bb.next.i327.preheader
    adrp	x9, :got:verify_power
    mov	x8, xzr
    mov	x10, x28
    ldr	x9, [x9, :got_lo12:verify_power]
.LBB2_50:                               // %bb.next.i327
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x29, x8
    b.ne	.LBB2_50
.LBB2_51:                               // %append_host_pointer.exit420
    add	x26, x26, x23
.LBB2_52:                               // %bb.cpu
    cbz	x24, .LBB2_56
// %bb.53:                              // %bb.next.i423.preheader
    mov	x8, xzr
    mov	x9, x28
.LBB2_54:                               // %bb.next.i423
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x10, x9, x8, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w24, [x10, x26]
    lsr	x24, x24, #8
    cmp	x29, x8
    b.ne	.LBB2_54
// %bb.55:                              // %append_host_pointer.exit436
    add	x26, x26, x23
.LBB2_56:                               // %bb.paths
    adrp	x8, :got:verify_stdio
    mov	x9, xzr
    mov	x10, x28
    ldr	x8, [x8, :got_lo12:verify_stdio]
    mov	x11, x8
.LBB2_57:                               // %bb.next.i439
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    add	x9, x9, #1
    sub	x10, x10, #1
    strb	w11, [x12, x26]
    lsr	x11, x11, #8
    cmp	x29, x9
    b.ne	.LBB2_57
// %bb.58:                              // %append_host_pointer.exit452
    adrp	x11, :got:verify_output
    mov	x10, xzr
    add	x9, x26, x23
    ldr	x11, [x11, :got_lo12:verify_output]
    mov	x12, x28
.LBB2_59:                               // %bb.next.i455
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x13, x12, x10, eq
    add	x10, x10, #1
    sub	x12, x12, #1
    strb	w11, [x13, x9]
    lsr	x11, x11, #8
    cmp	x29, x10
    b.ne	.LBB2_59
// %bb.60:                              // %append_host_pointer.exit468
    cmp	x21, #0
    mov	x10, xzr
    add	x9, x9, x23
    csel	x8, x8, x21, eq
    mov	x11, x28
.LBB2_61:                               // %bb.next.i471
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x10, eq
    add	x10, x10, #1
    sub	x11, x11, #1
    strb	w8, [x12, x9]
    lsr	x8, x8, #8
    cmp	x29, x10
    b.ne	.LBB2_61
// %bb.62:                              // %append_host_pointer.exit484
    mov	x8, xzr
    add	x9, x9, x23
.LBB2_63:                               // %bb.next.i487
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x10, x28, x8, eq
    add	x8, x8, #1
    sub	x28, x28, #1
    cmp	x29, x8
    strb	wzr, [x9, x10]
    b.ne	.LBB2_63
// %bb.64:                              // %append_host_pointer.exit500
    add	x3, x19, #256
    ldp	x2, x0, [sp]                    // 16-byte Folded Reload
    mov	x1, x19
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
    add	sp, sp, #112
    b	asmx_host_replace
.Lfunc_end2:
    .size	asmx_host_codegen, .Lfunc_end2-asmx_host_codegen
    .cfi_endproc
                                        // -- End function
    .type	verify_no_config,@object        // @verify_no_config
    .section	.rodata,"a",@progbits
    .globl	verify_no_config
verify_no_config:
    .asciz	"--no-default-config"
    .size	verify_no_config, 20

    .type	verify_target,@object           // @verify_target
    .globl	verify_target
verify_target:
    .asciz	"-target"
    .size	verify_target, 8

    .type	verify_object,@object           // @verify_object
    .globl	verify_object
verify_object:
    .asciz	"-c"
    .size	verify_object, 3

    .type	verify_language,@object         // @verify_language
    .globl	verify_language
verify_language:
    .asciz	"-x"
    .size	verify_language, 3

    .type	verify_assembler,@object        // @verify_assembler
    .globl	verify_assembler
verify_assembler:
    .asciz	"assembler"
    .size	verify_assembler, 10

    .type	verify_warnings,@object         // @verify_warnings
    .globl	verify_warnings
verify_warnings:
    .asciz	"-Wa,--fatal-warnings,-L"
    .size	verify_warnings, 24

    .type	verify_thumb,@object            // @verify_thumb
    .globl	verify_thumb
verify_thumb:
    .asciz	"-mthumb"
    .size	verify_thumb, 8

    .type	verify_power,@object            // @verify_power
    .globl	verify_power
verify_power:
    .asciz	"-mabi=elfv2"
    .size	verify_power, 12

    .type	verify_mips,@object             // @verify_mips
    .globl	verify_mips
verify_mips:
    .asciz	"-mabi=64"
    .size	verify_mips, 9

    .type	verify_mips_o32,@object         // @verify_mips_o32
    .globl	verify_mips_o32
verify_mips_o32:
    .asciz	"-mabi=32"
    .size	verify_mips_o32, 9

    .type	verify_output,@object           // @verify_output
    .globl	verify_output
verify_output:
    .asciz	"-o"
    .size	verify_output, 3

    .type	verify_stdio,@object            // @verify_stdio
    .globl	verify_stdio
verify_stdio:
    .asciz	"-"
    .size	verify_stdio, 2

    .type	verify_null,@object             // @verify_null
    .globl	verify_null
verify_null:
    .asciz	"/dev/null"
    .size	verify_null, 10

    .type	verify_write,@object            // @verify_write
    .globl	verify_write
verify_write:
    .asciz	"wb"
    .size	verify_write, 3

    .type	output_assembly,@object         // @output_assembly
    .globl	output_assembly
output_assembly:
    .asciz	"-S"
    .size	output_assembly, 3

    .type	output_llvm,@object             // @output_llvm
    .globl	output_llvm
output_llvm:
    .asciz	"-emit-llvm"
    .size	output_llvm, 11

    .type	output_object_mode,@object      // @output_object_mode
    .globl	output_object_mode
output_object_mode:
    .asciz	"obj"
    .size	output_object_mode, 4

    .type	output_ir_mode,@object          // @output_ir_mode
    .globl	output_ir_mode
output_ir_mode:
    .asciz	"ir"
    .size	output_ir_mode, 3

    .type	output_optimization,@object     // @output_optimization
    .globl	output_optimization
output_optimization:
    .asciz	"-O2"
    .size	output_optimization, 4

    .type	output_warning,@object          // @output_warning
    .globl	output_warning
output_warning:
    .asciz	"-Wno-override-module"
    .size	output_warning, 21

    .type	output_significance,@object     // @output_significance
    .globl	output_significance
output_significance:
    .asciz	"-fno-addrsig"
    .size	output_significance, 13

    .type	output_identification,@object   // @output_identification
    .globl	output_identification
output_identification:
    .asciz	"-fno-ident"
    .size	output_identification, 11

    .type	output_mips_calls,@object       // @output_mips_calls
    .globl	output_mips_calls
output_mips_calls:
    .asciz	"-mno-abicalls"
    .size	output_mips_calls, 14

    .type	output_mips_pic,@object         // @output_mips_pic
    .globl	output_mips_pic
output_mips_pic:
    .asciz	"-fno-pic"
    .size	output_mips_pic, 9

    .type	output_mips_data,@object        // @output_mips_data
    .globl	output_mips_data
output_mips_data:
    .asciz	"-G0"
    .size	output_mips_data, 4

    .type	output_atomic_inline,@object    // @output_atomic_inline
    .globl	output_atomic_inline
output_atomic_inline:
    .asciz	"-mno-outline-atomics"
    .size	output_atomic_inline, 21

    .type	output_aarch64,@object          // @output_aarch64
    .globl	output_aarch64
output_aarch64:
    .asciz	"aarch64"
    .size	output_aarch64, 8

    .type	output_arm64,@object            // @output_arm64
    .globl	output_arm64
output_arm64:
    .asciz	"arm64"
    .size	output_arm64, 6

    .section	".note.GNU-stack","",@progbits
