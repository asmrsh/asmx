    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function compiler_register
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
    .globl	compiler_register
    .p2align	2
    .type	compiler_register,@function
compiler_register:                      // @compiler_register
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
    mov	x19, x2
    mov	x20, x1
    mov	x22, x0
    bl	asmx_is_identifier
    cbz	x0, .LBB0_7
// %bb.1:                               // %next.7
    add	x1, x20, #24
    mov	x0, x22
    bl	asmx_symbols_find
    cbz	x0, .LBB0_3
// %bb.2:                               // %bb.found
    ldr	x0, [x0]
    b	.LBB0_8
.LBB0_3:                                // %next.16
    mov	x0, x22
    bl	strlen
    mov	x23, x0
    add	x0, x0, #9
    bl	malloc
    cbz	x0, .LBB0_7
// %bb.4:                               // %next.28
    mov	x21, x0
    add	x24, x0, #8
    add	x0, x0, #8
    add	x2, x23, #1
    mov	x1, x22
    bl	memcpy
    add	x0, x21, #8
    add	x1, x20, #24
    bl	asmx_symbols_insert
    cbz	x0, .LBB0_6
// %bb.5:                               // %next.44
    ldr	x8, [x20, #48]
    adrp	x9, .LCPI0_0
    adrp	x1, :got:new_register_ir
    ldr	q0, [x9, :lo12:.LCPI0_0]
    adrp	x9, .LCPI0_1
    add	x2, x19, #2, lsl #12            // =8192
    dup	v2.2d, x8
    add	x8, x8, #1
    ldr	q1, [x9, :lo12:.LCPI0_1]
    adrp	x9, .LCPI0_2
    dup	v3.2d, x8
    adrp	x8, .LCPI0_3
    ldr	q4, [x9, :lo12:.LCPI0_2]
    ldr	q5, [x8, :lo12:.LCPI0_3]
    mov	x0, x19
    ushl	v6.2d, v2.2d, v0.2d
    ushl	v7.2d, v2.2d, v1.2d
    mov	x3, x24
    ushl	v16.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    ushl	v0.2d, v3.2d, v0.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v2.4s, v2.4s, v16.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v5.8h, v2.8h
    uzp1	v0.8h, v0.8h, v3.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d1, [x21]
    str	d0, [x20, #48]
    ldr	x1, [x1, :got_lo12:new_register_ir]
    bl	asmx_render
    ldr	x1, [x20]
    mov	x0, x19
    bl	fputs
    mov	w8, w0
    mov	x0, x24
    cmn	w8, #1
    b.ne	.LBB0_8
    b	.LBB0_7
.LBB0_6:                                // %bb.free_key
    mov	x0, x21
    bl	free
.LBB0_7:                                // %bb.invalid
    mov	x0, xzr
.LBB0_8:                                // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	compiler_register, .Lfunc_end0-compiler_register
    .cfi_endproc
                                        // -- End function
    .globl	asmx_write_register             // -- Begin function asmx_write_register
    .p2align	2
    .type	asmx_write_register,@function
asmx_write_register:                    // @asmx_write_register
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov	x19, x1
    bl	compiler_register
    cbz	x0, .LBB1_2
// %bb.1:                               // %next.98
    add	x1, x19, #32
    mov	x20, x0
    bl	asmx_symbols_find
    cbz	x0, .LBB1_3
.LBB1_2:                                // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.LBB1_3:                                // %next.107
    add	x1, x19, #32
    mov	x0, x20
    bl	asmx_symbols_insert
    cbz	x0, .LBB1_2
// %bb.4:                               // %next.114
    add	x1, x19, #40
    mov	x0, x20
    bl	asmx_symbols_remove
    ldur	x0, [x20, #-8]
    add	x2, x19, #48
    mov	x1, xzr
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    b	asmx_host_graph_effect
.Lfunc_end1:
    .size	asmx_write_register, .Lfunc_end1-asmx_write_register
    .cfi_endproc
                                        // -- End function
    .globl	asmx_kill_register              // -- Begin function asmx_kill_register
    .p2align	2
    .type	asmx_kill_register,@function
asmx_kill_register:                     // @asmx_kill_register
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov	x19, x1
    bl	compiler_register
    cbz	x0, .LBB2_3
// %bb.1:                               // %next.149
    add	x1, x19, #32
    mov	x20, x0
    bl	asmx_symbols_remove
    add	x1, x19, #40
    mov	x0, x20
    bl	asmx_symbols_insert
    cbz	x0, .LBB2_3
// %bb.2:                               // %next.164
    ldur	x0, [x20, #-8]
    add	x2, x19, #48
    mov	w1, #1                          // =0x1
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    b	asmx_host_graph_effect
.LBB2_3:                                // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    mov	x0, xzr
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_kill_register, .Lfunc_end2-asmx_kill_register
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_read_operand
.LCPI3_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI3_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI3_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI3_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_read_operand
    .p2align	2
    .type	asmx_read_operand,@function
asmx_read_operand:                      // @asmx_read_operand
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
    mov	x19, x1
    add	x1, x3, #2, lsl #12             // =8192
    mov	x21, x3
    mov	x22, x2
    mov	x23, x0
    add	x20, x3, #2, lsl #12            // =8192
    bl	asmx_literal
    cbz	x0, .LBB3_2
// %bb.1:                               // %bb.literal_value
    ldr	x1, [x20]
    mov	x0, x19
    bl	asmx_append_integer
    mov	x8, x0
    mov	w0, wzr
    strb	wzr, [x8]
    b	.LBB3_10
.LBB3_2:                                // %next.192
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    bl	compiler_register
    cbz	x0, .LBB3_9
// %bb.3:                               // %next.201
    mov	x24, x0
    add	x1, x22, #32
    mov	x0, x23
    bl	asmx_symbols_find
    adrp	x25, .LCPI3_0
    adrp	x26, .LCPI3_1
    adrp	x27, .LCPI3_2
    adrp	x28, .LCPI3_3
    cbnz	x0, .LBB3_7
// %bb.4:                               // %next.210
    add	x1, x22, #40
    mov	x0, x23
    bl	asmx_symbols_find
    cbz	x0, .LBB3_6
// %bb.5:                               // %next.219
    dup	v0.2d, x24
    ldr	q1, [x25, :lo12:.LCPI3_0]
    ldr	q2, [x26, :lo12:.LCPI3_1]
    ldr	q3, [x27, :lo12:.LCPI3_2]
    ldr	q4, [x28, :lo12:.LCPI3_3]
    ldr	x8, [x22, #80]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8, #48]
    b	.LBB3_7
.LBB3_6:                                // %bb.require_register
    ldur	x0, [x24, #-8]
    add	x2, x22, #48
    mov	x1, x24
    bl	asmx_host_graph_read
    cbz	x0, .LBB3_9
.LBB3_7:                                // %bb.emit_read
    ldr	x8, [x22, #16]
    ldr	q2, [x25, :lo12:.LCPI3_0]
    adrp	x1, :got:read_register_ir
    ldr	q3, [x26, :lo12:.LCPI3_1]
    ldr	q4, [x27, :lo12:.LCPI3_2]
    add	x2, x21, #2, lsl #12            // =8192
    add	x9, x8, #1
    dup	v0.2d, x8
    ldr	q5, [x28, :lo12:.LCPI3_3]
    dup	v1.2d, x9
    mov	x0, x21
    mov	x3, x23
    ushl	v6.2d, v0.2d, v2.2d
    ushl	v2.2d, v1.2d, v2.2d
    ushl	v7.2d, v1.2d, v3.2d
    ushl	v16.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v4.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    uzp1	v2.4s, v7.4s, v2.4s
    uzp1	v1.4s, v1.4s, v16.4s
    uzp1	v3.4s, v3.4s, v6.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v1.8h, v2.8h, v1.8h
    uzp1	v0.8h, v3.8h, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d1, [x22, #16]
    str	d0, [x21, #8192]
    ldr	x1, [x1, :got_lo12:read_register_ir]
    bl	asmx_render
    ldr	x1, [x22, #8]
    mov	x0, x21
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_9
// %bb.8:                               // %next.270
    adrp	x1, :got:temporary_ir
    mov	x0, x19
    mov	x2, x20
    ldr	x1, [x1, :got_lo12:temporary_ir]
    mov	x3, xzr
    bl	asmx_render
    mov	w0, wzr
    b	.LBB3_10
.LBB3_9:
    mov	w0, #1                          // =0x1
.LBB3_10:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.Lfunc_end3:
    .size	asmx_read_operand, .Lfunc_end3-asmx_read_operand
    .cfi_endproc
                                        // -- End function
    .globl	asmx_clear_defined              // -- Begin function asmx_clear_defined
    .p2align	2
    .type	asmx_clear_defined,@function
asmx_clear_defined:                     // @asmx_clear_defined
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x19, x0
    add	x0, x0, #32
    mov	x1, #-1                         // =0xffffffffffffffff
    bl	asmx_symbols_discard
    add	x0, x19, #40
    mov	x1, #-1                         // =0xffffffffffffffff
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    b	asmx_symbols_discard
.Lfunc_end4:
    .size	asmx_clear_defined, .Lfunc_end4-asmx_clear_defined
    .cfi_endproc
                                        // -- End function
    .type	new_register_ir,@object         // @new_register_ir
    .section	.rodata,"a",@progbits
    .globl	new_register_ir
new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"
    .size	new_register_ir, 22

    .type	read_register_ir,@object        // @read_register_ir
    .globl	read_register_ir
read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"
    .size	read_register_ir, 31

    .type	temporary_ir,@object            // @temporary_ir
    .globl	temporary_ir
temporary_ir:
    .asciz	"%t.#0"
    .size	temporary_ir, 6

    .section	".note.GNU-stack","",@progbits
