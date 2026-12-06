    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	append_host_pointer;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	append_host_pointer             // -- Begin function append_host_pointer
    .p2align	2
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
                                        // -- End function
    .def	asmx_verify_native;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_verify_native              // -- Begin function asmx_verify_native
    .p2align	2
asmx_verify_native:                     // @asmx_verify_native
.seh_proc asmx_verify_native
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x26, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x25, 64
    stp	x27, x28, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x27, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    .seh_endprologue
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
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x27, x28, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
.LBB1_3:                                // %next.44
    bl	tmpfile
    cbz	x0, .LBB1_1
// %bb.4:                               // %next.47
    mov	x22, x0
    adrp	x0, verify_null
    add	x0, x0, :lo12:verify_null
    adrp	x1, verify_write
    add	x1, x1, :lo12:verify_write
    str	x19, [sp]                       // 8-byte Spill
    bl	fopen
    cbz	x0, .LBB1_43
// %bb.5:                               // %next.56
    str	x0, [sp, #8]                    // 8-byte Spill
    mov	w0, #1                          // =0x1
    bl	htonl
    subs	x25, x26, #1
    mov	w27, w0
    mov	x8, xzr
    csinc	x19, x26, xzr, hi
    mov	x9, x25
    mov	x10, x24
.LBB1_6:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x11, x9, x8, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w10, [x11, x21]
    lsr	x10, x10, #8
    cmp	x19, x8
    b.ne	.LBB1_6
// %bb.7:                               // %append_host_pointer.exit
    mov	x9, xzr
    add	x8, x26, x21
    adrp	x10, verify_no_config
    add	x10, x10, :lo12:verify_no_config
    mov	x11, x25
.LBB1_8:                                // %bb.next.i72
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_8
// %bb.9:                               // %append_host_pointer.exit85
    mov	x9, xzr
    add	x8, x8, x26
    adrp	x10, verify_target
    add	x10, x10, :lo12:verify_target
    mov	x11, x25
    str	x22, [sp, #104]                 // 8-byte Spill
.LBB1_10:                               // %bb.next.i88
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_10
// %bb.11:                              // %append_host_pointer.exit101
    mov	x0, x20
    add	x22, x8, x26
    bl	asmx_native_triple
    mov	x8, xzr
    mov	x9, x25
.LBB1_12:                               // %bb.next.i104
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x10, x9, x8, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w0, [x10, x22]
    lsr	x0, x0, #8
    cmp	x19, x8
    b.ne	.LBB1_12
// %bb.13:                              // %append_host_pointer.exit117
    mov	x9, xzr
    add	x8, x22, x26
    adrp	x10, verify_object
    add	x10, x10, :lo12:verify_object
    mov	x11, x25
.LBB1_14:                               // %bb.next.i120
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_14
// %bb.15:                              // %append_host_pointer.exit133
    ldr	x22, [sp, #104]                 // 8-byte Reload
    mov	x9, xzr
    add	x8, x8, x26
    adrp	x10, verify_language
    add	x10, x10, :lo12:verify_language
    mov	x11, x25
.LBB1_16:                               // %bb.next.i136
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_16
// %bb.17:                              // %append_host_pointer.exit149
    mov	x9, xzr
    add	x8, x8, x26
    adrp	x10, verify_assembler
    add	x10, x10, :lo12:verify_assembler
    mov	x11, x25
.LBB1_18:                               // %bb.next.i152
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_18
// %bb.19:                              // %append_host_pointer.exit165
    mov	x9, xzr
    add	x8, x8, x26
    adrp	x10, verify_warnings
    add	x10, x10, :lo12:verify_warnings
    mov	x11, x25
.LBB1_20:                               // %bb.next.i168
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_20
// %bb.21:                              // %append_host_pointer.exit181
    cmp	x20, #5
    add	x8, x8, x26
    b.ne	.LBB1_23
// %bb.22:
    adrp	x9, verify_thumb
    add	x9, x9, :lo12:verify_thumb
    b	.LBB1_27
.LBB1_23:                               // %next.145
    and	x9, x20, #0xfffffffffffffffe
    cmp	x9, #6
    b.ne	.LBB1_25
// %bb.24:
    adrp	x9, verify_power
    add	x9, x9, :lo12:verify_power
    b	.LBB1_27
.LBB1_25:                               // %next.151
    and	x9, x20, #0xfffffffffffffffc
    cmp	x9, #12
    b.ne	.LBB1_30
// %bb.26:                              // %bb.mips_abi
    adrp	x9, verify_mips_o32
    add	x9, x9, :lo12:verify_mips_o32
    cmp	x20, #14
    adrp	x10, verify_mips
    add	x10, x10, :lo12:verify_mips
    csel	x9, x10, x9, lo
.LBB1_27:                               // %bb.next.i184.preheader
    mov	x10, xzr
    mov	x11, x25
.LBB1_28:                               // %bb.next.i184
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x10, eq
    add	x10, x10, #1
    sub	x11, x11, #1
    strb	w9, [x12, x8]
    lsr	x9, x9, #8
    cmp	x19, x10
    b.ne	.LBB1_28
// %bb.29:                              // %append_host_pointer.exit197
    add	x8, x8, x26
.LBB1_30:                               // %bb.cpu
    cbz	x28, .LBB1_34
// %bb.31:                              // %bb.next.i200.preheader
    mov	x9, xzr
    mov	x10, x25
.LBB1_32:                               // %bb.next.i200
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x11, x10, x9, eq
    add	x9, x9, #1
    sub	x10, x10, #1
    strb	w28, [x11, x8]
    lsr	x28, x28, #8
    cmp	x19, x9
    b.ne	.LBB1_32
// %bb.33:                              // %append_host_pointer.exit213
    add	x8, x8, x26
.LBB1_34:                               // %bb.files
    mov	x9, xzr
    adrp	x10, verify_output
    add	x10, x10, :lo12:verify_output
    mov	x11, x25
.LBB1_35:                               // %bb.next.i216
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_35
// %bb.36:                              // %append_host_pointer.exit229
    mov	x9, xzr
    add	x8, x8, x26
    adrp	x10, verify_stdio
    add	x10, x10, :lo12:verify_stdio
    mov	x11, x25
.LBB1_37:                               // %bb.next.i232
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_37
// %bb.38:                              // %append_host_pointer.exit245
    mov	x9, xzr
    add	x8, x8, x26
    adrp	x10, verify_stdio
    add	x10, x10, :lo12:verify_stdio
    mov	x11, x25
.LBB1_39:                               // %bb.next.i248
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x19, x9
    b.ne	.LBB1_39
// %bb.40:                              // %append_host_pointer.exit261
    mov	x9, xzr
    add	x8, x8, x26
.LBB1_41:                               // %bb.next.i264
                                        // =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x10, x25, x9, eq
    add	x9, x9, #1
    sub	x25, x25, #1
    cmp	x19, x9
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
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_codegen;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_codegen               // -- Begin function asmx_host_codegen
    .p2align	2
asmx_host_codegen:                      // @asmx_host_codegen
.seh_proc asmx_host_codegen
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x26, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x25, 64
    stp	x27, x28, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x27, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    .seh_endprologue
    ldp	x8, x27, [x1, #48]
    mov	x23, x4
    ldp	x25, x20, [x1, #8]
    mov	x19, x3
    mov	x24, x2
    mov	x26, x1
    stp	x8, x0, [sp]                    // 16-byte Folded Spill
    mov	w0, #1                          // =0x1
    bl	htonl
    subs	x28, x23, #1
    mov	w22, w0
    mov	x8, xzr
    csinc	x21, x23, xzr, hi
    mov	x9, x28
    mov	x10, x20
    str	x20, [sp, #104]                 // 8-byte Spill
.LBB2_1:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x9, x8, eq
    add	x8, x8, #1
    sub	x9, x9, #1
    strb	w10, [x11, x19]
    lsr	x10, x10, #8
    cmp	x21, x8
    b.ne	.LBB2_1
// %bb.2:                               // %append_host_pointer.exit
    mov	x9, xzr
    add	x8, x23, x19
    adrp	x10, verify_no_config
    add	x10, x10, :lo12:verify_no_config
    mov	x11, x28
.LBB2_3:                                // %bb.next.i119
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_3
// %bb.4:                               // %append_host_pointer.exit132
    mov	x9, xzr
    add	x8, x8, x23
    adrp	x10, verify_target
    add	x10, x10, :lo12:verify_target
    mov	x11, x28
.LBB2_5:                                // %bb.next.i135
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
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
    cmp	x21, x9
    b.ne	.LBB2_7
// %bb.8:                               // %append_host_pointer.exit164
    adrp	x1, output_object_mode
    add	x1, x1, :lo12:output_object_mode
    mov	x0, x27
    add	x20, x8, x23
    bl	asmx_streq
    mov	x8, xzr
    cbz	x0, .LBB2_11
// %bb.9:                               // %bb.next.i199.preheader
    adrp	x9, verify_object
    add	x9, x9, :lo12:verify_object
    mov	x10, x28
.LBB2_10:                               // %bb.next.i199
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x21, x8
    b.ne	.LBB2_10
    b	.LBB2_16
.LBB2_11:                               // %bb.next.i167.preheader
    adrp	x9, output_assembly
    add	x9, x9, :lo12:output_assembly
    mov	x10, x28
.LBB2_12:                               // %bb.next.i167
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x21, x8
    b.ne	.LBB2_12
// %bb.13:                              // %append_host_pointer.exit180
    adrp	x1, output_ir_mode
    add	x1, x1, :lo12:output_ir_mode
    mov	x0, x27
    add	x20, x20, x23
    bl	asmx_streq
    cbz	x0, .LBB2_17
// %bb.14:                              // %bb.next.i183.preheader
    mov	x8, xzr
    adrp	x9, output_llvm
    add	x9, x9, :lo12:output_llvm
    mov	x10, x28
.LBB2_15:                               // %bb.next.i183
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x21, x8
    b.ne	.LBB2_15
.LBB2_16:                               // %append_host_pointer.exit212
    add	x20, x20, x23
.LBB2_17:                               // %bb.flags
    mov	x8, xzr
    adrp	x9, verify_language
    add	x9, x9, :lo12:verify_language
    mov	x10, x28
.LBB2_18:                               // %bb.next.i215
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x20]
    lsr	x9, x9, #8
    cmp	x21, x8
    b.ne	.LBB2_18
// %bb.19:                              // %append_host_pointer.exit228
    mov	x9, xzr
    add	x8, x20, x23
    adrp	x10, output_ir_mode
    add	x10, x10, :lo12:output_ir_mode
    mov	x11, x28
.LBB2_20:                               // %bb.next.i231
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_20
// %bb.21:                              // %append_host_pointer.exit244
    mov	x9, xzr
    add	x8, x8, x23
    adrp	x10, output_optimization
    add	x10, x10, :lo12:output_optimization
    mov	x11, x28
.LBB2_22:                               // %bb.next.i247
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_22
// %bb.23:                              // %append_host_pointer.exit260
    mov	x9, xzr
    add	x8, x8, x23
    adrp	x10, output_warning
    add	x10, x10, :lo12:output_warning
    mov	x11, x28
.LBB2_24:                               // %bb.next.i263
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_24
// %bb.25:                              // %append_host_pointer.exit276
    mov	x9, xzr
    add	x8, x8, x23
    adrp	x10, output_significance
    add	x10, x10, :lo12:output_significance
    mov	x11, x28
.LBB2_26:                               // %bb.next.i279
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_26
// %bb.27:                              // %append_host_pointer.exit292
    mov	x9, xzr
    add	x8, x8, x23
    adrp	x10, output_identification
    add	x10, x10, :lo12:output_identification
    mov	x11, x28
.LBB2_28:                               // %bb.next.i295
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_28
// %bb.29:                              // %append_host_pointer.exit308
    ldrb	w9, [x26, #105]
    add	x26, x8, x23
    cbz	w9, .LBB2_35
// %bb.30:                              // %next.434
    adrp	x1, output_aarch64
    add	x1, x1, :lo12:output_aarch64
    mov	x0, x25
    mov	w2, #7                          // =0x7
    bl	strncmp
    cbz	w0, .LBB2_32
// %bb.31:                              // %next.443
    adrp	x1, output_arm64
    add	x1, x1, :lo12:output_arm64
    mov	x0, x25
    mov	w2, #5                          // =0x5
    bl	strncmp
    cbnz	w0, .LBB2_35
.LBB2_32:                               // %bb.next.i311.preheader
    mov	x8, xzr
    adrp	x9, output_atomic_inline
    add	x9, x9, :lo12:output_atomic_inline
    mov	x10, x28
.LBB2_33:                               // %bb.next.i311
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x21, x8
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
    mov	x8, xzr
    adrp	x9, verify_thumb
    add	x9, x9, :lo12:verify_thumb
    mov	x10, x28
.LBB2_39:                               // %bb.next.i407
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x21, x8
    b.ne	.LBB2_39
    b	.LBB2_51
.LBB2_40:                               // %bb.next.i343.preheader
    mov	x8, xzr
    adrp	x9, verify_mips
    add	x9, x9, :lo12:verify_mips
    mov	x10, x28
.LBB2_41:                               // %bb.next.i343
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x21, x8
    b.ne	.LBB2_41
// %bb.42:                              // %append_host_pointer.exit356
    mov	x9, xzr
    add	x8, x26, x23
    adrp	x10, output_mips_calls
    add	x10, x10, :lo12:output_mips_calls
    mov	x11, x28
.LBB2_43:                               // %bb.next.i359
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_43
// %bb.44:                              // %append_host_pointer.exit372
    mov	x9, xzr
    add	x8, x8, x23
    adrp	x10, output_mips_pic
    add	x10, x10, :lo12:output_mips_pic
    mov	x11, x28
.LBB2_45:                               // %bb.next.i375
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_45
// %bb.46:                              // %append_host_pointer.exit388
    mov	x9, xzr
    add	x8, x8, x23
    adrp	x10, output_mips_data
    add	x10, x10, :lo12:output_mips_data
    mov	x11, x28
.LBB2_47:                               // %bb.next.i391
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x9, eq
    add	x9, x9, #1
    sub	x11, x11, #1
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    cmp	x21, x9
    b.ne	.LBB2_47
// %bb.48:                              // %append_host_pointer.exit404
    add	x26, x8, x23
    b	.LBB2_52
.LBB2_49:                               // %bb.next.i327.preheader
    mov	x8, xzr
    adrp	x9, verify_power
    add	x9, x9, :lo12:verify_power
    mov	x10, x28
.LBB2_50:                               // %bb.next.i327
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    add	x8, x8, #1
    sub	x10, x10, #1
    strb	w9, [x11, x26]
    lsr	x9, x9, #8
    cmp	x21, x8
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
    cmp	x21, x8
    b.ne	.LBB2_54
// %bb.55:                              // %append_host_pointer.exit436
    add	x26, x26, x23
.LBB2_56:                               // %bb.paths
    adrp	x8, verify_stdio
    add	x8, x8, :lo12:verify_stdio
    mov	x9, xzr
    mov	x10, x28
    mov	x11, x8
.LBB2_57:                               // %bb.next.i439
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    add	x9, x9, #1
    sub	x10, x10, #1
    strb	w11, [x12, x26]
    lsr	x11, x11, #8
    cmp	x21, x9
    b.ne	.LBB2_57
// %bb.58:                              // %append_host_pointer.exit452
    mov	x10, xzr
    add	x9, x26, x23
    adrp	x11, verify_output
    add	x11, x11, :lo12:verify_output
    mov	x12, x28
.LBB2_59:                               // %bb.next.i455
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x13, x12, x10, eq
    add	x10, x10, #1
    sub	x12, x12, #1
    strb	w11, [x13, x9]
    lsr	x11, x11, #8
    cmp	x21, x10
    b.ne	.LBB2_59
// %bb.60:                              // %append_host_pointer.exit468
    ldr	x11, [sp]                       // 8-byte Reload
    mov	x10, xzr
    add	x9, x9, x23
    cmp	x11, #0
    csel	x8, x8, x11, eq
    mov	x11, x28
.LBB2_61:                               // %bb.next.i471
                                        // =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x10, eq
    add	x10, x10, #1
    sub	x11, x11, #1
    strb	w8, [x12, x9]
    lsr	x8, x8, #8
    cmp	x21, x10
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
    cmp	x21, x8
    strb	wzr, [x9, x10]
    b.ne	.LBB2_63
// %bb.64:                              // %append_host_pointer.exit500
    ldr	x0, [sp, #104]                  // 8-byte Reload
    ldr	x2, [sp, #8]                    // 8-byte Reload
    add	x3, x19, #256
    mov	x1, x19
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x27, x28, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    b	asmx_host_replace
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	verify_no_config                // @verify_no_config
verify_no_config:
    .asciz	"--no-default-config"

    .globl	verify_target                   // @verify_target
verify_target:
    .asciz	"-target"

    .globl	verify_object                   // @verify_object
verify_object:
    .asciz	"-c"

    .globl	verify_language                 // @verify_language
verify_language:
    .asciz	"-x"

    .globl	verify_assembler                // @verify_assembler
verify_assembler:
    .asciz	"assembler"

    .globl	verify_warnings                 // @verify_warnings
verify_warnings:
    .asciz	"-Wa,--fatal-warnings,-L"

    .globl	verify_thumb                    // @verify_thumb
verify_thumb:
    .asciz	"-mthumb"

    .globl	verify_power                    // @verify_power
verify_power:
    .asciz	"-mabi=elfv2"

    .globl	verify_mips                     // @verify_mips
verify_mips:
    .asciz	"-mabi=64"

    .globl	verify_mips_o32                 // @verify_mips_o32
verify_mips_o32:
    .asciz	"-mabi=32"

    .globl	verify_output                   // @verify_output
verify_output:
    .asciz	"-o"

    .globl	verify_stdio                    // @verify_stdio
verify_stdio:
    .asciz	"-"

    .globl	verify_null                     // @verify_null
verify_null:
    .asciz	"/dev/null"

    .globl	verify_write                    // @verify_write
verify_write:
    .asciz	"wb"

    .globl	output_assembly                 // @output_assembly
output_assembly:
    .asciz	"-S"

    .globl	output_llvm                     // @output_llvm
output_llvm:
    .asciz	"-emit-llvm"

    .globl	output_object_mode              // @output_object_mode
output_object_mode:
    .asciz	"obj"

    .globl	output_ir_mode                  // @output_ir_mode
output_ir_mode:
    .asciz	"ir"

    .globl	output_optimization             // @output_optimization
output_optimization:
    .asciz	"-O2"

    .globl	output_warning                  // @output_warning
output_warning:
    .asciz	"-Wno-override-module"

    .globl	output_significance             // @output_significance
output_significance:
    .asciz	"-fno-addrsig"

    .globl	output_identification           // @output_identification
output_identification:
    .asciz	"-fno-ident"

    .globl	output_mips_calls               // @output_mips_calls
output_mips_calls:
    .asciz	"-mno-abicalls"

    .globl	output_mips_pic                 // @output_mips_pic
output_mips_pic:
    .asciz	"-fno-pic"

    .globl	output_mips_data                // @output_mips_data
output_mips_data:
    .asciz	"-G0"

    .globl	output_atomic_inline            // @output_atomic_inline
output_atomic_inline:
    .asciz	"-mno-outline-atomics"

    .globl	output_aarch64                  // @output_aarch64
output_aarch64:
    .asciz	"aarch64"

    .globl	output_arm64                    // @output_arm64
output_arm64:
    .asciz	"arm64"

