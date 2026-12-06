    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	compiler_register;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
compiler_register:                      // @compiler_register
.seh_proc compiler_register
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
    adrp	x1, new_register_ir
    add	x1, x1, :lo12:new_register_ir
    ldr	q0, [x9, :lo12:.LCPI0_0]
    adrp	x9, .LCPI0_1
    dup	v2.2d, x8
    add	x8, x8, #1
    ldr	q1, [x9, :lo12:.LCPI0_1]
    adrp	x9, .LCPI0_2
    dup	v3.2d, x8
    adrp	x8, .LCPI0_3
    ldr	q4, [x9, :lo12:.LCPI0_2]
    ldr	q5, [x8, :lo12:.LCPI0_3]
    add	x2, x19, #2, lsl #12            // =8192
    ushl	v6.2d, v2.2d, v0.2d
    ushl	v7.2d, v2.2d, v1.2d
    mov	x0, x19
    ushl	v16.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    ushl	v0.2d, v3.2d, v0.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x3, x24
    uzp1	v2.4s, v2.4s, v16.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v5.8h, v2.8h
    uzp1	v0.8h, v0.8h, v3.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d1, [x21]
    str	d0, [x20, #48]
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
    .def	asmx_write_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_write_register             // -- Begin function asmx_write_register
    .p2align	2
asmx_write_register:                    // @asmx_write_register
.seh_proc asmx_write_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x19, x1
    bl	compiler_register
    cbz	x0, .LBB1_2
// %bb.1:                               // %next.98
    add	x1, x19, #32
    mov	x20, x0
    bl	asmx_symbols_find
    cbz	x0, .LBB1_3
.LBB1_2:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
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
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	asmx_host_graph_effect
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_kill_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_kill_register              // -- Begin function asmx_kill_register
    .p2align	2
asmx_kill_register:                     // @asmx_kill_register
.seh_proc asmx_kill_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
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
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	asmx_host_graph_effect
.LBB2_3:                                // %common.ret
    mov	x0, xzr
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_read_operand;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_read_operand:                      // @asmx_read_operand
.seh_proc asmx_read_operand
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
    adrp	x1, read_register_ir
    add	x1, x1, :lo12:read_register_ir
    ldr	q3, [x26, :lo12:.LCPI3_1]
    ldr	q4, [x27, :lo12:.LCPI3_2]
    add	x9, x8, #1
    dup	v0.2d, x8
    ldr	q5, [x28, :lo12:.LCPI3_3]
    dup	v1.2d, x9
    add	x2, x21, #2, lsl #12            // =8192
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
    bl	asmx_render
    ldr	x1, [x22, #8]
    mov	x0, x21
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_9
// %bb.8:                               // %next.270
    adrp	x1, temporary_ir
    add	x1, x1, :lo12:temporary_ir
    mov	x0, x19
    mov	x2, x20
    mov	x3, xzr
    bl	asmx_render
    mov	w0, wzr
    b	.LBB3_10
.LBB3_9:
    mov	w0, #1                          // =0x1
.LBB3_10:                               // %common.ret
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
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_clear_defined;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_clear_defined              // -- Begin function asmx_clear_defined
    .p2align	2
asmx_clear_defined:                     // @asmx_clear_defined
.seh_proc asmx_clear_defined
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    mov	x19, x0
    add	x0, x0, #32
    mov	x1, #-1                         // =0xffffffffffffffff
    bl	asmx_symbols_discard
    add	x0, x19, #40
    mov	x1, #-1                         // =0xffffffffffffffff
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    b	asmx_symbols_discard
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	new_register_ir                 // @new_register_ir
new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"

    .globl	read_register_ir                // @read_register_ir
read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"

    .globl	temporary_ir                    // @temporary_ir
temporary_ir:
    .asciz	"%t.#0"

