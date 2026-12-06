    .file	"<stdin>"
    .text
    .globl	driver_diagnostic               // -- Begin function driver_diagnostic
    .p2align	2
    .type	driver_diagnostic,@function
driver_diagnostic:                      // @driver_diagnostic
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    adrp	x1, :got:driver_write_mode
    mov	x19, x0
    ldr	x1, [x1, :got_lo12:driver_write_mode]
    mov	w0, #2                          // =0x2
    bl	fdopen
    cbz	x0, .LBB0_2
// %bb.1:                               // %next.7
    mov	x20, x0
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    mov	x0, x20
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    b	fflush
.LBB0_2:                                // %bb.done
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	driver_diagnostic, .Lfunc_end0-driver_diagnostic
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_host_main
.LCPI1_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI1_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI1_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_host_main
    .p2align	2
    .type	asmx_host_main,@function
asmx_host_main:                         // @asmx_host_main
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #144
    str	x30, [sp, #64]                  // 8-byte Spill
    stp	x26, x25, [sp, #80]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 144
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w30, -80
    mov	x20, x4
    mov	x21, x2
    mov	x4, x3
    mov	x2, x20
    mov	x3, x21
    mov	x19, x5
    bl	asmx_cli
    cbz	x0, .LBB1_42
// %bb.1:                               // %entry
    cmp	x0, #2
    b.eq	.LBB1_4
// %bb.2:                               // %entry
    cmp	x0, #3
    b.ne	.LBB1_6
// %bb.3:                               // %bb.print_version
    adrp	x0, :got:driver_version
    ldr	x0, [x0, :got_lo12:driver_version]
    b	.LBB1_5
.LBB1_4:                                // %bb.print_help
    adrp	x0, :got:driver_usage
    ldr	x0, [x0, :got_lo12:driver_usage]
.LBB1_5:                                // %common.ret
    bl	puts
    mov	w0, wzr
    b	.LBB1_46
.LBB1_6:                                // %next.42
    ldrb	w22, [x20, #72]
    ldrb	w23, [x20, #73]
    bl	asmx_native_option_flags
    mov	w8, w0
    tbnz	w8, #0, .LBB1_10
// %bb.7:                               // %bb.positional_arity
    cmp	w22, #0
    cset	w9, ne
    cmp	w23, w9
    b.ne	.LBB1_42
// %bb.8:                               // %next.62
    cmp	w22, #1
    b.ne	.LBB1_25
// %bb.9:                               // %next.66
    ldr	x9, [x20, #64]
    cmp	x9, #6
    b.ls	.LBB1_12
    b	.LBB1_42
.LBB1_10:                               // %next.51
    cbnz	w23, .LBB1_42
// %bb.11:                              // %next.51
    cbz	w22, .LBB1_42
.LBB1_12:
    mov	w9, #1                          // =0x1
.LBB1_13:                               // %next.81
    tbz	w8, #1, .LBB1_16
// %bb.14:                              // %next.85
    cmp	w22, #16
    b.hi	.LBB1_42
// %bb.15:                              // %next.85
    mov	w8, #14                         // =0xe
    movk	w8, #1, lsl #16
    lsr	w8, w8, w22
    tbz	w8, #0, .LBB1_42
.LBB1_16:                               // %bb.source_arch
    ldr	x0, [x20, #32]
    cbz	x0, .LBB1_20
// %bb.17:                              // %next.100
    cbz	w9, .LBB1_42
// %bb.18:                              // %next.102
    and	w8, w22, #0xfe
    cmp	w22, #16
    ccmp	w8, #6, #4, ne
    cset	w1, eq
    bl	asmx_host_arch_flag
    cbz	x0, .LBB1_42
// %bb.19:                              // %next.118
    adrp	x8, .LCPI1_0
    dup	v0.2d, x0
    adrp	x9, .LCPI1_1
    adrp	x10, .LCPI1_2
    ldr	q1, [x8, :lo12:.LCPI1_0]
    adrp	x8, .LCPI1_3
    ldr	q2, [x9, :lo12:.LCPI1_1]
    ldr	q3, [x10, :lo12:.LCPI1_2]
    ldr	q4, [x8, :lo12:.LCPI1_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #96]
.LBB1_20:                               // %bb.paths
    ldr	x22, [x20]
    cbz	x22, .LBB1_42
// %bb.21:                              // %next.125
    ldr	x24, [x20, #56]
    adrp	x1, :got:driver_ir
    ldr	x23, [x20, #8]
    ldr	x1, [x1, :got_lo12:driver_ir]
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB1_27
// %bb.22:                              // %bb.target_flags
    ldr	x24, [x20, #24]
    cbnz	x23, .LBB1_31
// %bb.23:                              // %next.159
    cbnz	x24, .LBB1_42
// %bb.24:
    mov	x23, xzr
    b	.LBB1_36
.LBB1_25:                               // %bb.external_signatures
    cbnz	w22, .LBB1_13
// %bb.26:                              // %bb.external_signatures
    tbnz	w8, #2, .LBB1_42
    b	.LBB1_13
.LBB1_27:                               // %next.137
    cbz	x23, .LBB1_42
// %bb.28:                              // %next.139
    adrp	x1, :got:driver_obj
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:driver_obj]
    bl	asmx_streq
    cbnz	x0, .LBB1_30
// %bb.29:                              // %next.147
    adrp	x1, :got:driver_asm
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:driver_asm]
    bl	asmx_streq
    cbz	x0, .LBB1_42
.LBB1_30:                               // %bb.target_flags.thread
    ldr	x24, [x20, #24]
.LBB1_31:                               // %bb.normalize
    mov	x0, x23
    bl	asmx_target_triple
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    dup	v0.2d, x0
    adrp	x10, .LCPI1_2
    ldr	q1, [x8, :lo12:.LCPI1_0]
    adrp	x8, .LCPI1_3
    ldr	q2, [x9, :lo12:.LCPI1_1]
    ldr	q3, [x10, :lo12:.LCPI1_2]
    ldr	q4, [x8, :lo12:.LCPI1_3]
    ldrb	w8, [x20, #74]
    mov	x23, x0
    stp	q4, q3, [sp]                    // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    stp	q2, q1, [sp, #32]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    cbnz	w8, .LBB1_33
// %bb.32:                              // %next.171
    bl	asmx_set_system_os
.LBB1_33:                               // %bb.classify
    mov	x0, x23
    bl	asmx_target_class
    strb	w0, [x20, #104]
    cbz	x24, .LBB1_36
// %bb.34:                              // %next.179
    cmp	w0, #1
    ccmp	w0, #4, #4, ne
    mov	x0, x24
    cset	w1, eq
    bl	asmx_host_arch_flag
    cbz	x0, .LBB1_42
// %bb.35:                              // %next.193
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #88]
.LBB1_36:                               // %bb.open_input
    ldr	x24, [x20, #48]
    cbz	x24, .LBB1_39
// %bb.37:                              // %next.200
    mov	x0, x22
    mov	x1, x24
    bl	asmx_host_path_status
    cmn	w0, #1
    b.eq	.LBB1_42
// %bb.38:                              // %next.200
    cbnz	w0, .LBB1_47
.LBB1_39:                               // %bb.read_source
    adrp	x1, :got:driver_read_mode
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:driver_read_mode]
    bl	fopen
    cbz	x0, .LBB1_42
// %bb.40:                              // %next.219
    mov	x1, xzr
    mov	w2, wzr
    mov	x25, x0
    bl	fseek
    cbz	w0, .LBB1_49
// %bb.41:                              // %bb.close_input
    mov	x0, x25
    bl	fclose
.LBB1_42:                               // %bb.unsupported
    adrp	x0, :got:driver_quiet
    ldr	x0, [x0, :got_lo12:driver_quiet]
    bl	getenv
    cbnz	x0, .LBB1_45
// %bb.43:                              // %next.326
    adrp	x1, :got:driver_write_mode
    mov	w0, #2                          // =0x2
    ldr	x1, [x1, :got_lo12:driver_write_mode]
    bl	fdopen
    cbz	x0, .LBB1_45
// %bb.44:                              // %next.7.i
    mov	x19, x0
    adrp	x0, :got:driver_unsupported
    mov	w1, #76                         // =0x4c
    ldr	x0, [x0, :got_lo12:driver_unsupported]
    mov	w2, #1                          // =0x1
    mov	x3, x19
    bl	fwrite
    mov	x0, x19
    bl	fflush
.LBB1_45:
    mov	w0, #125                        // =0x7d
.LBB1_46:                               // %common.ret
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    ldr	x30, [sp, #64]                  // 8-byte Reload
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #144
    ret
.LBB1_47:                               // %bb.same_file
    adrp	x0, :got:driver_same_file
    ldr	x0, [x0, :got_lo12:driver_same_file]
.LBB1_48:                               // %next.314
    bl	driver_diagnostic
    mov	w0, #1                          // =0x1
    b	.LBB1_46
.LBB1_49:                               // %next.226
    mov	x0, x25
    mov	x1, x19
    mov	w2, #8192                       // =0x2000
    bl	asmx_host_snapshot
    mov	x26, x0
    mov	x0, x25
    bl	fclose
    cbz	x26, .LBB1_42
// %bb.50:                              // %next.237
    mov	x0, x26
    bl	asmx_host_compile_source
    cbz	x0, .LBB1_55
// %bb.51:                              // %next.242
    mov	x1, xzr
    mov	w2, wzr
    mov	x25, x0
    bl	fseek
    cbnz	w0, .LBB1_62
// %bb.52:                              // %next.249
    cbnz	x23, .LBB1_61
// %bb.53:                              // %bb.copy_ir
    adrp	x1, :got:driver_write_mode
    ldr	x1, [x1, :got_lo12:driver_write_mode]
    cbz	x24, .LBB1_57
// %bb.54:                              // %next.271
    mov	x0, x24
    bl	fopen
    b	.LBB1_58
.LBB1_55:                               // %bb.invalid_source
    adrp	x0, :got:driver_quiet
    ldr	x0, [x0, :got_lo12:driver_quiet]
    bl	getenv
    cbnz	x0, .LBB1_45
// %bb.56:                              // %next.311
    bl	asmx_host_compile_diagnostic
    cbnz	x0, .LBB1_48
    b	.LBB1_42
.LBB1_57:                               // %bb.stdout
    mov	w0, #1                          // =0x1
    bl	fdopen
.LBB1_58:                               // %bb.copy
    mov	x20, x0
    cbz	x0, .LBB1_62
// %bb.59:                              // %next.282
    mov	x0, x25
    mov	x1, x20
    mov	x2, x19
    mov	w3, #8192                       // =0x2000
    bl	asmx_host_copy_stream
    cbnz	w0, .LBB1_62
// %bb.60:                              // %next.292
    mov	x0, x20
    bl	fflush
    cbz	w0, .LBB1_46
    b	.LBB1_62
.LBB1_61:                               // %next.251
    ldr	x2, [x20, #88]
    add	x3, x20, #112
    mov	x0, x25
    mov	x1, x20
    mov	x4, x21
    bl	asmx_host_codegen
    ldr	x22, [x20, #16]
.LBB1_62:                               // %bb.io_error
    mov	x0, x22
    bl	perror
    mov	w0, #1                          // =0x1
    b	.LBB1_46
.Lfunc_end1:
    .size	asmx_host_main, .Lfunc_end1-asmx_host_main
    .cfi_endproc
                                        // -- End function
    .type	driver_usage,@object            // @driver_usage
    .section	.rodata,"a",@progbits
    .globl	driver_usage
driver_usage:
    .asciz	"usage: asmx INPUT [OPTIONS]\nCompile portable assembly or translate supported native assembly.\n\n  --target TRIPLE      target CPU or Clang target triple\n  --emit asm|obj|ir    output optimized assembly, object code, or LLVM IR\n  -o PATH              write output to a file\n  --from ARCH          source instruction set for native input\n  --args COUNT         positional integer signature for one native function\n  --signature DECL     declare NAME=COUNT, or NAME=TYPE(TYPES) for a typed function\n  --extern DECL        declare a separately linked function, using the same syntax\n  --extern-data NAME   declare an external data symbol\n  --indirect DECL      declare LINE=TYPE(TYPES) for a native indirect call\n  --source-march ISA   source architecture features for the input assembler\n  --march ISA          target architecture features for Clang\n  --clang PATH         select the Clang executable\n  --os-runtime MODE    select system or external OS bindings\n  --os-sysroot PATH    select a target sysroot for OS SDK bindings\n  --version            print the compiler version\n  -h, --help           show this help"
    .size	driver_usage, 1113

    .type	driver_version,@object          // @driver_version
    .globl	driver_version
driver_version:
    .asciz	"asmx 0.1.0"
    .size	driver_version, 11

    .type	driver_quiet,@object            // @driver_quiet
    .globl	driver_quiet
driver_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	driver_quiet, 24

    .type	driver_unsupported,@object      // @driver_unsupported
    .globl	driver_unsupported
driver_unsupported:
    .asciz	"asmx: input or options are outside the assembly compiler's supported subset\n"
    .size	driver_unsupported, 77

    .type	driver_same_file,@object        // @driver_same_file
    .globl	driver_same_file
driver_same_file:
    .asciz	"asmx: output would overwrite the input\n"
    .size	driver_same_file, 40

    .type	driver_read_mode,@object        // @driver_read_mode
    .globl	driver_read_mode
driver_read_mode:
    .asciz	"r"
    .size	driver_read_mode, 2

    .type	driver_write_mode,@object       // @driver_write_mode
    .globl	driver_write_mode
driver_write_mode:
    .asciz	"wb"
    .size	driver_write_mode, 3

    .type	driver_ir,@object               // @driver_ir
    .globl	driver_ir
driver_ir:
    .asciz	"ir"
    .size	driver_ir, 3

    .type	driver_asm,@object              // @driver_asm
    .globl	driver_asm
driver_asm:
    .asciz	"asm"
    .size	driver_asm, 4

    .type	driver_obj,@object              // @driver_obj
    .globl	driver_obj
driver_obj:
    .asciz	"obj"
    .size	driver_obj, 4

    .section	".note.GNU-stack","",@progbits
