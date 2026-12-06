    .file	"<stdin>"
    .text
    .globl	sdk_append_flags                // -- Begin function sdk_append_flags
    .p2align	2
    .type	sdk_append_flags,@function
sdk_append_flags:                       // @sdk_append_flags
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
    ldrb	w8, [x1]
    mov	x22, x0
    cbz	w8, .LBB0_3
// %bb.1:                               // %next.7.preheader
    mov	x19, x3
    mov	x20, x2
    mov	x21, x1
.LBB0_2:                                // %next.7
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    bl	append_host_pointer
    mov	x22, x0
    mov	x0, x21
    bl	strlen
    add	x21, x21, x0
    ldrb	w8, [x21, #1]!
    cbnz	w8, .LBB0_2
.LBB0_3:                                // %bb.done
    mov	x0, x22
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	sdk_append_flags, .Lfunc_end0-sdk_append_flags
    .cfi_endproc
                                        // -- End function
    .globl	sdk_run                         // -- Begin function sdk_run
    .p2align	2
    .type	sdk_run,@function
sdk_run:                                // @sdk_run
    .cfi_startproc
// %bb.0:                               // %entry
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
    mov	x23, x0
    adrp	x0, :got:sdk_quiet
    mov	x19, x4
    ldr	x0, [x0, :got_lo12:sdk_quiet]
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
    bl	getenv
    cbz	x0, .LBB1_3
// %bb.1:                               // %next.37
    adrp	x0, :got:sdk_null
    adrp	x1, :got:sdk_write
    ldr	x0, [x0, :got_lo12:sdk_null]
    ldr	x1, [x1, :got_lo12:sdk_write]
    bl	fopen
    cbz	x0, .LBB1_4
// %bb.2:                               // %bb.run
    mov	x24, x0
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x24
    mov	x5, x19
    bl	asmx_host_process
    mov	x19, x0
    mov	x0, x24
    bl	fclose
    mov	x0, x19
    b	.LBB1_5
.LBB1_3:                                // %bb.run.thread
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x5, x19
    mov	x4, xzr
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    b	asmx_host_process
.LBB1_4:                                // %common.ret
    mov	w0, #1                          // =0x1
.LBB1_5:                                // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end1:
    .size	sdk_run, .Lfunc_end1-sdk_run
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function sdk_emit_files
.LCPI2_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI2_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI2_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI2_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	sdk_emit_files
    .p2align	2
    .type	sdk_emit_files,@function
sdk_emit_files:                         // @sdk_emit_files
    .cfi_startproc
// %bb.0:                               // %entry
    str	d8, [sp, #-112]!                // 8-byte Folded Spill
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
    .cfi_offset b8, -112
    adrp	x8, .LCPI2_0
    dup	v0.2d, x0
    adrp	x9, .LCPI2_1
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_2
    adrp	x10, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x8, :lo12:.LCPI2_2]
    ldr	q4, [x10, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x20, x1
    adrp	x1, :got:sdk_path
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    adrp	x23, :got:sdk_names
    mov	x22, x3
    mov	x0, x20
    mov	x21, x4
    mov	x19, x2
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    str	d8, [x2, #8]
    ldr	x1, [x1, :got_lo12:sdk_path]
    ldr	x23, [x23, :got_lo12:sdk_names]
    mov	x3, x23
    bl	asmx_render
    adrp	x1, :got:sdk_write
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:sdk_write]
    bl	fopen
    cbz	x0, .LBB2_10
// %bb.1:                               // %next.103
    mov	x24, x0
    mov	x0, x22
    mov	x1, xzr
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    mov	x25, x0
    mov	x0, x22
    mov	w1, #8                          // =0x8
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    mov	x26, x0
    mov	x0, x25
    mov	w1, #1                          // =0x1
    mov	x2, x26
    mov	x3, x24
    mov	w25, #1                         // =0x1
    bl	fwrite
    mov	x27, x0
    mov	x0, x24
    bl	fclose
    cbnz	w0, .LBB2_11
// %bb.2:                               // %next.103
    cmp	x26, x27
    b.ne	.LBB2_11
// %bb.3:                               // %next.140
    mov	x0, x23
    bl	strlen
    str	d8, [x19, #8]
    adrp	x1, :got:sdk_path
    add	x29, x23, x0
    ldr	x1, [x1, :got_lo12:sdk_path]
    mov	x24, x0
    add	x0, x20, #1024
    add	x3, x29, #1
    mov	x2, x19
    bl	asmx_render
    adrp	x1, :got:sdk_write
    add	x0, x20, #1024
    ldr	x1, [x1, :got_lo12:sdk_write]
    bl	fopen
    cbz	x0, .LBB2_10
// %bb.4:                               // %next.103.1
    mov	x26, x0
    add	x0, x22, #16
    mov	x1, xzr
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    mov	x25, x0
    add	x0, x22, #16
    mov	w1, #8                          // =0x8
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    mov	x27, x0
    mov	x0, x25
    mov	w1, #1                          // =0x1
    mov	x2, x27
    mov	x3, x26
    mov	w25, #1                         // =0x1
    bl	fwrite
    mov	x28, x0
    mov	x0, x26
    bl	fclose
    cbnz	w0, .LBB2_11
// %bb.5:                               // %next.103.1
    cmp	x27, x28
    b.ne	.LBB2_11
// %bb.6:                               // %next.140.1
    add	x0, x29, #1
    bl	strlen
    add	x8, x23, x24
    str	d8, [x19, #8]
    adrp	x1, :got:sdk_path
    add	x8, x8, x0
    ldr	x1, [x1, :got_lo12:sdk_path]
    add	x0, x20, #2048
    add	x23, x8, #2
    mov	x2, x19
    mov	x3, x23
    bl	asmx_render
    adrp	x1, :got:sdk_write
    add	x0, x20, #2048
    ldr	x1, [x1, :got_lo12:sdk_write]
    bl	fopen
    cbz	x0, .LBB2_10
// %bb.7:                               // %next.103.2
    mov	x24, x0
    add	x0, x22, #32
    mov	x1, xzr
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    mov	x25, x0
    add	x0, x22, #32
    mov	w1, #8                          // =0x8
    mov	w2, #8                          // =0x8
    mov	x3, x21
    bl	asmx_elf_word
    mov	x21, x0
    mov	x0, x25
    mov	w1, #1                          // =0x1
    mov	x2, x21
    mov	x3, x24
    mov	w25, #1                         // =0x1
    bl	fwrite
    mov	x22, x0
    mov	x0, x24
    bl	fclose
    cbnz	w0, .LBB2_11
// %bb.8:                               // %next.103.2
    cmp	x21, x22
    b.ne	.LBB2_11
// %bb.9:                               // %next.140.2
    mov	x0, x23
    bl	strlen
    str	d8, [x19, #8]
    adrp	x1, :got:sdk_path
    add	x8, x23, x0
    ldr	x1, [x1, :got_lo12:sdk_path]
    add	x0, x20, #3072
    add	x3, x8, #1
    mov	x2, x19
    bl	asmx_render
    mov	x25, xzr
    b	.LBB2_11
.LBB2_10:
    mov	w25, #1                         // =0x1
.LBB2_11:                               // %common.ret
    mov	x0, x25
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
    ldr	d8, [sp], #112                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	sdk_emit_files, .Lfunc_end2-sdk_emit_files
    .cfi_endproc
                                        // -- End function
    .globl	sdk_compile                     // -- Begin function sdk_compile
    .p2align	2
    .type	sdk_compile,@function
sdk_compile:                            // @sdk_compile
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-96]!                // 8-byte Folded Spill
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
    .cfi_offset w30, -96
    ldp	x23, x20, [x0, #8]
    mov	x19, x3
    mov	x27, x0
    mov	x25, x2
    mov	x24, x1
    mov	x0, x3
    mov	x2, x4
    mov	x3, x5
    mov	x1, x20
    mov	x21, x5
    mov	x22, x4
    bl	append_host_pointer
    adrp	x1, :got:sdk_no_config
    mov	x2, x22
    mov	x3, x21
    ldr	x1, [x1, :got_lo12:sdk_no_config]
    bl	append_host_pointer
    adrp	x1, :got:sdk_target
    mov	x2, x22
    mov	x3, x21
    ldr	x1, [x1, :got_lo12:sdk_target]
    bl	append_host_pointer
    mov	x1, x23
    mov	x2, x22
    mov	x3, x21
    bl	append_host_pointer
    adrp	x23, :got:sdk_base_flags
    mov	x26, x0
    ldr	x23, [x23, :got_lo12:sdk_base_flags]
.LBB3_1:                                // %next.7.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x26
    mov	x1, x23
    mov	x2, x22
    mov	x3, x21
    bl	append_host_pointer
    mov	x26, x0
    mov	x0, x23
    bl	strlen
    add	x23, x23, x0
    ldrb	w8, [x23, #1]!
    cbnz	w8, .LBB3_1
// %bb.2:                               // %sdk_append_flags.exit
    ldr	x0, [x27, #40]
    cbz	x0, .LBB3_5
// %bb.3:                               // %next.216
    adrp	x1, :got:sdk_sysroot
    ldr	x1, [x1, :got_lo12:sdk_sysroot]
    bl	asmx_prefix_option
    cbz	x0, .LBB3_10
// %bb.4:                               // %next.224
    mov	x23, x0
    mov	x0, x26
    mov	x2, x22
    mov	x1, x23
    mov	x3, x21
    bl	append_host_pointer
    mov	x26, x0
    b	.LBB3_6
.LBB3_5:
    mov	x23, xzr
.LBB3_6:                                // %bb.abi
    ldrb	w8, [x27, #104]
    cmp	w8, #1
    b.eq	.LBB3_12
// %bb.7:                               // %bb.abi
    cmp	w8, #3
    b.eq	.LBB3_11
// %bb.8:                               // %bb.abi
    cmp	w8, #2
    b.ne	.LBB3_14
// %bb.9:                               // %bb.mips
    adrp	x1, :got:sdk_mips
    ldr	x1, [x1, :got_lo12:sdk_mips]
    b	.LBB3_13
.LBB3_10:
    mov	w19, #1                         // =0x1
    b	.LBB3_24
.LBB3_11:                               // %bb.thumb
    adrp	x1, :got:sdk_thumb
    ldr	x1, [x1, :got_lo12:sdk_thumb]
    b	.LBB3_13
.LBB3_12:
    adrp	x1, :got:sdk_power
    ldr	x1, [x1, :got_lo12:sdk_power]
.LBB3_13:                               // %bb.append_abi
    mov	x0, x26
    mov	x2, x22
    mov	x3, x21
    bl	append_host_pointer
    mov	x26, x0
.LBB3_14:                               // %bb.defines
    lsr	x27, x25, #13
    adrp	x25, :got:sdk_defines
    mov	w28, #13                        // =0xd
    ldr	x25, [x25, :got_lo12:sdk_defines]
    b	.LBB3_16
.LBB3_15:                               // %bb.advance
                                        //   in Loop: Header=BB3_16 Depth=1
    mov	x0, x25
    bl	strlen
    lsr	x27, x27, #1
    add	x8, x25, x0
    subs	x28, x28, #1
    add	x25, x8, #1
    b.eq	.LBB3_18
.LBB3_16:                               // %next.255
                                        // =>This Inner Loop Header: Depth=1
    tbz	w27, #0, .LBB3_15
// %bb.17:                              // %next.259
                                        //   in Loop: Header=BB3_16 Depth=1
    mov	x0, x26
    mov	x1, x25
    mov	x2, x22
    mov	x3, x21
    bl	append_host_pointer
    mov	x26, x0
    b	.LBB3_15
.LBB3_18:                               // %bb.compile
    adrp	x1, :got:sdk_output
    mov	x0, x26
    mov	x2, x22
    ldr	x1, [x1, :got_lo12:sdk_output]
    mov	x3, x21
    bl	append_host_pointer
    add	x1, x24, #3072
    mov	x2, x22
    mov	x3, x21
    bl	append_host_pointer
    mov	x1, x24
    mov	x2, x22
    mov	x3, x21
    bl	append_host_pointer
    mov	x1, xzr
    mov	x2, x22
    mov	x3, x21
    bl	append_host_pointer
    adrp	x0, :got:sdk_quiet
    ldr	x0, [x0, :got_lo12:sdk_quiet]
    bl	getenv
    cbz	x0, .LBB3_21
// %bb.19:                              // %next.37.i
    adrp	x0, :got:sdk_null
    adrp	x1, :got:sdk_write
    ldr	x0, [x0, :got_lo12:sdk_null]
    ldr	x1, [x1, :got_lo12:sdk_write]
    bl	fopen
    cbz	x0, .LBB3_22
// %bb.20:                              // %bb.run.i
    mov	x21, x0
    add	x5, x19, #448
    mov	x0, x20
    mov	x1, x19
    mov	x2, xzr
    mov	x3, xzr
    mov	x4, x21
    bl	asmx_host_process
    mov	x19, x0
    mov	x0, x21
    bl	fclose
    b	.LBB3_23
.LBB3_21:                               // %bb.run.thread.i
    add	x5, x19, #448
    mov	x0, x20
    mov	x1, x19
    mov	x2, xzr
    mov	x3, xzr
    mov	x4, xzr
    bl	asmx_host_process
    mov	x19, x0
    b	.LBB3_23
.LBB3_22:
    mov	w19, #1                         // =0x1
.LBB3_23:                               // %sdk_run.exit
    mov	x0, x23
    bl	free
.LBB3_24:                               // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.Lfunc_end3:
    .size	sdk_compile, .Lfunc_end3-sdk_compile
    .cfi_endproc
                                        // -- End function
    .globl	sdk_validate_imports            // -- Begin function sdk_validate_imports
    .p2align	2
    .type	sdk_validate_imports,@function
sdk_validate_imports:                   // @sdk_validate_imports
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
    mov	x21, x1
    adrp	x1, :got:sdk_read
    mov	x20, x2
    ldr	x1, [x1, :got_lo12:sdk_read]
    bl	fopen
    cbz	x0, .LBB4_11
// %bb.1:                               // %bb.next.preheader
    mov	x19, x0
    mov	x0, x20
    mov	w1, #8192                       // =0x2000
    mov	x2, x19
    bl	fgets
    cbz	x0, .LBB4_9
// %bb.2:                               // %next.351.preheader
    adrp	x22, :got:sdk_external
    adrp	x23, :got:sdk_symbol_end
    adrp	x24, :got:sdk_declare
    ldr	x22, [x22, :got_lo12:sdk_external]
    ldr	x23, [x23, :got_lo12:sdk_symbol_end]
    ldr	x24, [x24, :got_lo12:sdk_declare]
    mov	x25, x0
    mov	w26, #1                         // =0x1
    b	.LBB4_5
.LBB4_3:                                // %bb.declaration
                                        //   in Loop: Header=BB4_5 Depth=1
    mov	x1, x24
    mov	w2, #8                          // =0x8
    bl	strncmp
    cbz	w0, .LBB4_7
.LBB4_4:                                // %bb.next.backedge
                                        //   in Loop: Header=BB4_5 Depth=1
    mov	x0, x20
    mov	w1, #8192                       // =0x2000
    mov	x2, x19
    bl	fgets
    mov	x25, x0
    cbz	x0, .LBB4_9
.LBB4_5:                                // %next.351
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x25]
    mov	x0, x25
    cmp	w8, #64
    b.ne	.LBB4_3
// %bb.6:                               // %next.357
                                        //   in Loop: Header=BB4_5 Depth=1
    mov	x1, x22
    bl	strstr
    cbz	x0, .LBB4_4
.LBB4_7:                                // %bb.name
                                        //   in Loop: Header=BB4_5 Depth=1
    mov	x0, x25
    mov	w1, #64                         // =0x40
    bl	strchr
    cbz	x0, .LBB4_4
// %bb.8:                               // %next.380
                                        //   in Loop: Header=BB4_5 Depth=1
    add	x25, x0, #1
    mov	x1, x23
    mov	x0, x25
    bl	strcspn
    strb	wzr, [x25, x0]
    mov	x0, x25
    mov	x1, x21
    bl	asmx_symbols_find
    cbz	x0, .LBB4_4
    b	.LBB4_10
.LBB4_9:                                // %bb.eof
    mov	x0, x19
    bl	ferror
    mov	w26, w0
.LBB4_10:                               // %bb.close
    mov	x0, x19
    bl	fclose
    mov	w8, w0
    orr	x0, x26, x8
    b	.LBB4_12
.LBB4_11:
    mov	w0, #1                          // =0x1
.LBB4_12:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.Lfunc_end4:
    .size	sdk_validate_imports, .Lfunc_end4-sdk_validate_imports
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_link_sdk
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
    .globl	asmx_link_sdk
    .p2align	2
    .type	asmx_link_sdk,@function
asmx_link_sdk:                          // @asmx_link_sdk
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-96]!                // 8-byte Folded Spill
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
    .cfi_offset w30, -96
    mov	x26, x1
    adrp	x1, :got:sdk_folder_template
    mov	w28, #4128                      // =0x1020
    ldr	x1, [x1, :got_lo12:sdk_folder_template]
    mov	x22, x3
    mov	x21, x2
    mov	x23, x0
    add	x2, x5, x28
    mov	x0, x5
    mov	x3, xzr
    mov	x24, x7
    mov	x25, x6
    mov	x19, x5
    mov	x27, x4
    bl	asmx_render
    mov	x0, x19
    bl	mkdtemp
    cbz	x0, .LBB5_15
// %bb.1:                               // %next.440
    add	x1, x19, #32
    add	x2, x19, x28
    mov	x3, x27
    mov	x4, x24
    mov	x20, x0
    strb	wzr, [x19, #32]
    strb	wzr, [x19, #1056]
    strb	wzr, [x19, #2080]
    strb	wzr, [x19, #3104]
    bl	sdk_emit_files
    cbnz	x0, .LBB5_5
// %bb.2:                               // %next.461
    add	x1, x19, #32
    add	x3, x19, x28
    mov	x0, x26
    mov	x2, x22
    mov	x4, x25
    mov	x5, x24
    bl	sdk_compile
    cbnz	x0, .LBB5_5
// %bb.3:                               // %next.476
    mov	w8, #4584                       // =0x11e8
    add	x0, x19, #3104
    add	x1, x21, #104
    add	x2, x19, x8
    bl	sdk_validate_imports
    cbnz	x0, .LBB5_5
// %bb.4:                               // %next.489
    mov	x0, x23
    mov	x1, xzr
    mov	w2, wzr
    bl	fseek
    cbz	w0, .LBB5_17
.LBB5_5:                                // %bb.cleanup
    mov	x22, xzr
.LBB5_6:                                // %bb.cleanup
    ldurb	w8, [x19, #32]
    cbz	w8, .LBB5_8
// %bb.7:                               // %next.590
    add	x0, x19, #32
    bl	unlink
.LBB5_8:                                // %bb.next_path
    ldrb	w8, [x19, #1056]
    cbz	w8, .LBB5_10
// %bb.9:                               // %next.590.1
    add	x0, x19, #1056
    bl	unlink
.LBB5_10:                               // %bb.next_path.1
    ldrb	w8, [x19, #2080]
    cbz	w8, .LBB5_12
// %bb.11:                              // %next.590.2
    add	x0, x19, #2080
    bl	unlink
.LBB5_12:                               // %bb.next_path.2
    ldrb	w8, [x19, #3104]
    cbz	w8, .LBB5_14
// %bb.13:                              // %next.590.3
    add	x0, x19, #3104
    bl	unlink
.LBB5_14:                               // %bb.next_path.3
    mov	x0, x20
    bl	rmdir
    b	.LBB5_16
.LBB5_15:
    mov	x22, xzr
.LBB5_16:                               // %common.ret
    mov	x0, x22
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.LBB5_17:                               // %next.496
    bl	tmpfile
    mov	x22, x0
    cbz	x0, .LBB5_6
// %bb.18:                              // %next.499
    adrp	x26, :got:sdk_link_command
    add	x0, x19, x28
    mov	x2, x25
    ldr	x26, [x26, :got_lo12:sdk_link_command]
    mov	x3, x24
    mov	w27, #4576                      // =0x11e0
    mov	x1, x26
    bl	append_host_pointer
    adrp	x1, :got:sdk_link_flags
    mov	x2, x25
    mov	x3, x24
    ldr	x1, [x1, :got_lo12:sdk_link_flags]
    bl	sdk_append_flags
    add	x1, x19, #3104
    mov	x2, x25
    mov	x3, x24
    bl	append_host_pointer
    adrp	x1, :got:sdk_output
    mov	x2, x25
    mov	x3, x24
    ldr	x1, [x1, :got_lo12:sdk_output]
    bl	append_host_pointer
    adrp	x1, :got:sdk_stdio
    mov	x2, x25
    mov	x3, x24
    ldr	x1, [x1, :got_lo12:sdk_stdio]
    bl	append_host_pointer
    mov	x1, xzr
    mov	x2, x25
    mov	x3, x24
    bl	append_host_pointer
    add	x1, x19, x28
    add	x4, x19, x27
    mov	x0, x26
    mov	x2, x23
    mov	x3, x22
    bl	sdk_run
    cbz	x0, .LBB5_20
// %bb.19:                              // %bb.close_output
    mov	x0, x22
    bl	fclose
    b	.LBB5_5
.LBB5_20:                               // %next.569
    mov	x0, x23
    bl	fclose
    adrp	x8, .LCPI5_0
    dup	v0.2d, x22
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21]
    b	.LBB5_6
.Lfunc_end5:
    .size	asmx_link_sdk, .Lfunc_end5-asmx_link_sdk
    .cfi_endproc
                                        // -- End function
    .type	sdk_folder_template,@object     // @sdk_folder_template
    .section	.rodata,"a",@progbits
    .globl	sdk_folder_template
sdk_folder_template:
    .asciz	"/tmp/asmx-sdk.XXXXXX"
    .size	sdk_folder_template, 21

    .type	sdk_path,@object                // @sdk_path
    .globl	sdk_path
sdk_path:
    .asciz	"#b/#s"
    .size	sdk_path, 6

    .type	sdk_names,@object               // @sdk_names
    .globl	sdk_names
sdk_names:
    .asciz	"os_sdk.c\000os_sdk_posix.h\000os_sdk_windows.h\000sdk.ll"
    .size	sdk_names, 48

    .type	sdk_base_flags,@object          // @sdk_base_flags
    .globl	sdk_base_flags
sdk_base_flags:
    .asciz	"-std=c11\000-S\000-emit-llvm\000-O2\000-ffreestanding\000-fno-stack-protector\000-fno-ident\000"
    .size	sdk_base_flags, 75

    .type	sdk_defines,@object             // @sdk_defines
    .globl	sdk_defines
sdk_defines:
    .asciz	"-DASMX_OS_SPAWN=1\000-DASMX_OS_WAIT=1\000-DASMX_OS_PROCESS_TERMINATE=1\000-DASMX_OS_SEEK=1\000-DASMX_OS_STAT=1\000-DASMX_OS_FSTAT=1\000-DASMX_OS_MKDIR=1\000-DASMX_OS_RMDIR=1\000-DASMX_OS_UNLINK=1\000-DASMX_OS_RENAME=1\000-DASMX_OS_DIR_OPEN=1\000-DASMX_OS_DIR_NEXT=1\000-DASMX_OS_DIR_CLOSE=1"
    .size	sdk_defines, 255

    .type	sdk_no_config,@object           // @sdk_no_config
    .globl	sdk_no_config
sdk_no_config:
    .asciz	"--no-default-config"
    .size	sdk_no_config, 20

    .type	sdk_target,@object              // @sdk_target
    .globl	sdk_target
sdk_target:
    .asciz	"-target"
    .size	sdk_target, 8

    .type	sdk_output,@object              // @sdk_output
    .globl	sdk_output
sdk_output:
    .asciz	"-o"
    .size	sdk_output, 3

    .type	sdk_mips,@object                // @sdk_mips
    .globl	sdk_mips
sdk_mips:
    .asciz	"-mabi=64"
    .size	sdk_mips, 9

    .type	sdk_power,@object               // @sdk_power
    .globl	sdk_power
sdk_power:
    .asciz	"-mabi=elfv2"
    .size	sdk_power, 12

    .type	sdk_thumb,@object               // @sdk_thumb
    .globl	sdk_thumb
sdk_thumb:
    .asciz	"-mthumb"
    .size	sdk_thumb, 8

    .type	sdk_sysroot,@object             // @sdk_sysroot
    .globl	sdk_sysroot
sdk_sysroot:
    .asciz	"--sysroot="
    .size	sdk_sysroot, 11

    .type	sdk_link_command,@object        // @sdk_link_command
    .globl	sdk_link_command
sdk_link_command:
    .asciz	"llvm-link"
    .size	sdk_link_command, 10

    .type	sdk_link_flags,@object          // @sdk_link_flags
    .globl	sdk_link_flags
sdk_link_flags:
    .asciz	"-S\000--internalize\000-\000"
    .size	sdk_link_flags, 20

    .type	sdk_stdio,@object               // @sdk_stdio
    .globl	sdk_stdio
sdk_stdio:
    .asciz	"-"
    .size	sdk_stdio, 2

    .type	sdk_read,@object                // @sdk_read
    .globl	sdk_read
sdk_read:
    .asciz	"r"
    .size	sdk_read, 2

    .type	sdk_write,@object               // @sdk_write
    .globl	sdk_write
sdk_write:
    .asciz	"wb"
    .size	sdk_write, 3

    .type	sdk_quiet,@object               // @sdk_quiet
    .globl	sdk_quiet
sdk_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	sdk_quiet, 24

    .type	sdk_null,@object                // @sdk_null
    .globl	sdk_null
sdk_null:
    .asciz	"/dev/null"
    .size	sdk_null, 10

    .type	sdk_external,@object            // @sdk_external
    .globl	sdk_external
sdk_external:
    .asciz	" external "
    .size	sdk_external, 11

    .type	sdk_declare,@object             // @sdk_declare
    .globl	sdk_declare
sdk_declare:
    .asciz	"declare "
    .size	sdk_declare, 9

    .type	sdk_symbol_end,@object          // @sdk_symbol_end
    .globl	sdk_symbol_end
sdk_symbol_end:
    .asciz	" ()=,"
    .size	sdk_symbol_end, 6

    .section	".note.GNU-stack","",@progbits
