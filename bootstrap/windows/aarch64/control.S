    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_emit_trap_if;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_trap_if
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
    .globl	asmx_emit_trap_if
    .p2align	2
asmx_emit_trap_if:                      // @asmx_emit_trap_if
.seh_proc asmx_emit_trap_if
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    cmp	x1, #2
    b.ne	.LBB0_2
// %bb.1:                               // %next.8
    mov	w8, #8224                       // =0x2020
    ldr	x0, [x0, #8]
    mov	x19, x3
    add	x21, x3, x8
    mov	x3, x4
    mov	x20, x2
    mov	x1, x21
    bl	asmx_read_operand
    cbz	w0, .LBB0_4
.LBB0_2:
    mov	w0, #1                          // =0x1
.LBB0_3:                                // %common.ret
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
.LBB0_4:                                // %next.25
    ldr	x8, [x20, #16]
    adrp	x9, .LCPI0_0
    dup	v0.2d, x21
    ldr	q3, [x9, :lo12:.LCPI0_0]
    adrp	x9, .LCPI0_3
    adrp	x1, ir_trap_branch
    add	x1, x1, :lo12:ir_trap_branch
    add	x10, x8, #1
    dup	v1.2d, x8
    adrp	x8, .LCPI0_1
    dup	v2.2d, x10
    adrp	x10, .LCPI0_2
    ldr	q4, [x8, :lo12:.LCPI0_1]
    ldr	q5, [x10, :lo12:.LCPI0_2]
    ldr	q6, [x9, :lo12:.LCPI0_3]
    ushl	v7.2d, v0.2d, v3.2d
    ushl	v16.2d, v1.2d, v3.2d
    mov	w8, #1                          // =0x1
    ushl	v3.2d, v2.2d, v3.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v18.2d, v2.2d, v5.2d
    ushl	v2.2d, v2.2d, v6.2d
    ushl	v19.2d, v1.2d, v4.2d
    ushl	v20.2d, v1.2d, v5.2d
    ushl	v1.2d, v1.2d, v6.2d
    ushl	v4.2d, v0.2d, v4.2d
    ushl	v5.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    uzp1	v3.4s, v17.4s, v3.4s
    add	x2, x19, #2, lsl #12            // =8192
    uzp1	v2.4s, v2.4s, v18.4s
    uzp1	v6.4s, v19.4s, v16.4s
    mov	x0, x19
    uzp1	v1.4s, v1.4s, v20.4s
    uzp1	v4.4s, v4.4s, v7.4s
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v5.4s
    str	x8, [x20, #168]
    uzp1	v2.8h, v3.8h, v2.8h
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v0.8h, v4.8h, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d2, [x20, #16]
    str	d1, [x19, #8192]
    str	d0, [x19, #8200]
    bl	asmx_render
    ldr	x1, [x20, #8]
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB0_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	control_target;
    .scl	2;
    .type	32;
    .endef
    .globl	control_target                  // -- Begin function control_target
    .p2align	2
control_target:                         // @control_target
.seh_proc control_target
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    mov	x19, x1
    add	x2, x1, #88
    add	x3, x1, #96
    add	x4, x1, #48
    mov	w1, wzr
    bl	asmx_reference_label
    cbz	x0, .LBB1_2
// %bb.1:                               // %next.81
    add	x2, x19, #48
    mov	w1, #16                         // =0x10
    bl	asmx_host_graph_item
.LBB1_2:                                // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_control;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_control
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
    .globl	asmx_emit_control
    .p2align	2
asmx_emit_control:                      // @asmx_emit_control
.seh_proc asmx_emit_control
// %bb.0:                               // %entry
    sub	sp, sp, #208
    .seh_stackalloc	208
    stp	x19, x20, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x19, 112
    stp	x21, x22, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x21, 128
    stp	x23, x24, [sp, #144]            // 16-byte Folded Spill
    .seh_save_regp	x23, 144
    stp	x25, x26, [sp, #160]            // 16-byte Folded Spill
    .seh_save_regp	x25, 160
    stp	x27, x28, [sp, #176]            // 16-byte Folded Spill
    .seh_save_regp	x27, 176
    str	x30, [sp, #192]                 // 8-byte Spill
    .seh_save_reg	x30, 192
    .seh_endprologue
    ldr	x25, [x0]
    ldr	x20, [x2, #8]
    mov	x22, x5
    mov	x27, x4
    mov	x19, x3
    mov	x21, x2
    mov	x24, x1
    mov	x23, x0
    cmp	x1, #2
    add	x28, x3, #2, lsl #12            // =8192
    b.ne	.LBB2_8
// %bb.1:                               // %next.110
    ldr	x8, [x23, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB2_9
// %bb.2:                               // %bb.label
    add	x2, x21, #88
    add	x3, x21, #96
    add	x4, x21, #48
    mov	x0, x25
    mov	w1, #1                          // =0x1
    bl	asmx_reference_label
    cbz	x0, .LBB2_30
// %bb.3:                               // %next.166
    ldrb	w9, [x22]
    mov	x8, x0
    mov	x0, x19
    cbnz	w9, .LBB2_6
// %bb.4:                               // %next.171
    add	x2, x21, #48
    mov	x0, x8
    mov	w1, #16                         // =0x10
    mov	x23, x8
    bl	asmx_host_graph_item
    cbz	x0, .LBB2_30
// %bb.5:                               // %next.179
    adrp	x1, ir_jump
    add	x1, x1, :lo12:ir_jump
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, x25
    bl	asmx_render
    mov	x8, x23
.LBB2_6:                                // %bb.bind_label
    dup	v0.2d, x8
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, ir_label
    add	x1, x1, :lo12:ir_label
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x25
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #80]
    bl	asmx_render
    strb	wzr, [x22]
.LBB2_7:                                // %bb.write
    mov	x0, x21
    bl	asmx_clear_defined
    b	.LBB2_13
.LBB2_8:                                // %bb.classify.thread
    adrp	x1, control_jump
    add	x1, x1, :lo12:control_jump
    mov	x0, x25
    bl	asmx_streq
    cbnz	x0, .LBB2_30
    b	.LBB2_14
.LBB2_9:                                // %bb.classify
    adrp	x1, control_jump
    add	x1, x1, :lo12:control_jump
    mov	x0, x25
    bl	asmx_streq
    cbz	x0, .LBB2_14
// %bb.10:                              // %next.210
    ldr	x23, [x23, #8]
    add	x2, x21, #88
    add	x3, x21, #96
    add	x4, x21, #48
    mov	w1, wzr
    mov	x0, x23
    bl	asmx_reference_label
    cbz	x0, .LBB2_30
// %bb.11:                              // %control_target.exit
    add	x2, x21, #48
    mov	w1, #16                         // =0x10
    bl	asmx_host_graph_item
    mov	x8, x0
    mov	w0, #1                          // =0x1
    cbz	x8, .LBB2_31
// %bb.12:                              // %next.219
    adrp	x1, ir_jump
    add	x1, x1, :lo12:ir_jump
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, x23
    mov	w21, #1                         // =0x1
    bl	asmx_render
    strb	w21, [x22]
.LBB2_13:                               // %bb.write
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB2_31
.LBB2_14:                               // %next.126
    mov	w8, #8224                       // =0x2020
    adrp	x1, control_branch
    add	x1, x1, :lo12:control_branch
    mov	x0, x25
    add	x26, x19, x8
    bl	asmx_streq
    cbnz	x0, .LBB2_16
// %bb.15:                              // %next.134
    adrp	x1, control_branch_zero
    add	x1, x1, :lo12:control_branch_zero
    mov	x0, x25
    bl	asmx_streq
    cbz	x0, .LBB2_24
.LBB2_16:                               // %bb.branch
    cmp	x24, #4
    b.ne	.LBB2_30
// %bb.17:                              // %next.235
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_30
// %bb.18:                              // %next.243
    ldr	x22, [x23, #24]
    add	x2, x21, #88
    add	x3, x21, #96
    add	x4, x21, #48
    mov	w1, wzr
    mov	x0, x22
    bl	asmx_reference_label
    cbz	x0, .LBB2_30
// %bb.19:                              // %control_target.exit172
    add	x2, x21, #48
    mov	w1, #16                         // =0x10
    bl	asmx_host_graph_item
    cbz	x0, .LBB2_30
// %bb.20:                              // %next.252
    ldr	x0, [x23, #8]
    mov	x1, x26
    mov	x2, x21
    mov	x3, x27
    bl	asmx_read_operand
    cbnz	w0, .LBB2_30
// %bb.21:                              // %next.265
    ldr	x23, [x21, #16]
    adrp	x9, .LCPI2_0
    adrp	x10, .LCPI2_1
    ldr	q1, [x9, :lo12:.LCPI2_0]
    adrp	x9, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    add	x8, x23, #1
    ldr	q4, [x9, :lo12:.LCPI2_3]
    adrp	x1, control_branch_zero
    add	x1, x1, :lo12:control_branch_zero
    dup	v0.2d, x8
    adrp	x8, .LCPI2_2
    ldr	q3, [x8, :lo12:.LCPI2_2]
    str	q1, [sp, #96]                   // 16-byte Spill
    mov	x0, x25
    str	q2, [sp, #80]                   // 16-byte Spill
    str	q3, [sp, #64]                   // 16-byte Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    str	q4, [sp, #48]                   // 16-byte Spill
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #16]
    bl	asmx_streq
    dup	v0.2d, x23
    ldp	q20, q19, [sp, #80]             // 32-byte Folded Reload
    ldp	q22, q21, [sp, #48]             // 32-byte Folded Reload
    adrp	x8, ir_branch_zero
    add	x8, x8, :lo12:ir_branch_zero
    adrp	x9, ir_branch_nonzero
    add	x9, x9, :lo12:ir_branch_nonzero
    cmp	x0, #0
    dup	v1.2d, x26
    ushl	v2.2d, v0.2d, v19.2d
    csel	x8, x9, x8, eq
    ushl	v3.2d, v0.2d, v20.2d
    ushl	v4.2d, v0.2d, v21.2d
    ushl	v0.2d, v0.2d, v22.2d
    dup	v5.2d, x8
    dup	v6.2d, x22
    ushl	v7.2d, v1.2d, v19.2d
    ushl	v16.2d, v1.2d, v20.2d
    ushl	v17.2d, v1.2d, v21.2d
    uzp1	v2.4s, v3.4s, v2.4s
    ushl	v1.2d, v1.2d, v22.2d
    adrp	x1, ir_branch
    add	x1, x1, :lo12:ir_branch
    uzp1	v0.4s, v0.4s, v4.4s
    ushl	v3.2d, v5.2d, v19.2d
    ushl	v4.2d, v5.2d, v20.2d
    ushl	v18.2d, v5.2d, v21.2d
    ushl	v5.2d, v5.2d, v22.2d
    ushl	v19.2d, v6.2d, v19.2d
    ushl	v20.2d, v6.2d, v20.2d
    ushl	v21.2d, v6.2d, v21.2d
    ushl	v6.2d, v6.2d, v22.2d
    uzp1	v1.4s, v1.4s, v17.4s
    uzp1	v7.4s, v16.4s, v7.4s
    uzp1	v5.4s, v5.4s, v18.4s
    uzp1	v3.4s, v4.4s, v3.4s
    add	x2, x19, #2, lsl #12            // =8192
    uzp1	v0.8h, v2.8h, v0.8h
    mov	x0, x19
    mov	x3, xzr
    uzp1	v4.4s, v6.4s, v21.4s
    uzp1	v6.4s, v20.4s, v19.4s
    uzp1	v1.8h, v7.8h, v1.8h
    uzp1	v2.8h, v3.8h, v5.8h
    xtn	v0.8b, v0.8h
    uzp1	v3.8h, v6.8h, v4.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    str	d0, [x19, #8192]
    xtn	v3.8b, v3.8h
    str	d1, [x19, #8208]
    str	d2, [x19, #8200]
    str	d3, [x19, #8216]
    bl	asmx_render
    add	x0, x21, #48
    bl	asmx_host_graph_block
    cbz	x0, .LBB2_30
// %bb.22:                              // %next.310
    add	x2, x21, #48
    mov	w1, #16                         // =0x10
    mov	x22, x0
    bl	asmx_host_graph_item
    cbz	x0, .LBB2_30
// %bb.23:                              // %next.318
    dup	v0.2d, x22
    ldp	q2, q1, [sp, #80]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #48]               // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #80]
    b	.LBB2_7
.LBB2_24:                               // %next.142
    adrp	x1, control_switch
    add	x1, x1, :lo12:control_switch
    mov	x0, x25
    bl	asmx_streq
    mov	x8, x0
    tst	x24, #0x3
    mov	w0, #1                          // =0x1
    b.ne	.LBB2_31
// %bb.25:                              // %next.142
    cmp	x24, #4
    b.lo	.LBB2_31
// %bb.26:                              // %next.142
    cbz	x8, .LBB2_31
// %bb.27:                              // %next.331
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_31
// %bb.28:                              // %next.339
    ldr	x25, [x23, #24]
    mov	x1, x21
    mov	x0, x25
    bl	control_target
    cbz	x0, .LBB2_30
// %bb.29:                              // %next.348
    ldr	x0, [x23, #8]
    mov	x1, x26
    mov	x2, x21
    mov	x3, x27
    bl	asmx_read_operand
    cbz	w0, .LBB2_32
.LBB2_30:
    mov	w0, #1                          // =0x1
.LBB2_31:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #192]                 // 8-byte Reload
    .seh_save_reg	x30, 192
    ldp	x27, x28, [sp, #176]            // 16-byte Folded Reload
    .seh_save_regp	x27, 176
    ldp	x25, x26, [sp, #160]            // 16-byte Folded Reload
    .seh_save_regp	x25, 160
    ldp	x23, x24, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x23, 144
    ldp	x21, x22, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x21, 128
    ldp	x19, x20, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x19, 112
    add	sp, sp, #208
    .seh_stackalloc	208
    .seh_endepilogue
    ret
.LBB2_32:                               // %next.361
    adrp	x8, .LCPI2_0
    dup	v0.2d, x26
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    adrp	x1, ir_switch_header
    add	x1, x1, :lo12:ir_switch_header
    add	x2, x19, #2, lsl #12            // =8192
    stp	q4, q3, [sp]                    // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    mov	x0, x19
    stp	q2, q1, [sp, #32]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, x25
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8200]
    bl	asmx_render
    cmp	x24, #5
    b.lo	.LBB2_43
// %bb.33:                              // %next.381.lr.ph
    mov	w8, #8256                       // =0x2040
    mov	x27, xzr
    mov	w9, #4                          // =0x4
    add	x25, x19, x8
    b	.LBB2_35
.LBB2_34:                               // %bb.new_case
                                        //   in Loop: Header=BB2_35 Depth=1
    dup	v0.2d, x8
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x3, [sp, #64]                   // 8-byte Reload
    adrp	x1, ir_switch_case
    add	x1, x1, :lo12:ir_switch_case
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x28]
    bl	asmx_render
    ldr	x9, [sp, #80]                   // 8-byte Reload
    add	x27, x27, #8
    add	x9, x9, #4
    cmp	x9, x24
    b.hs	.LBB2_43
.LBB2_35:                               // %next.381
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_41 Depth 2
    add	x10, x23, x9, lsl #3
    ldr	x8, [x10]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_30
// %bb.36:                              // %next.394
                                        //   in Loop: Header=BB2_35 Depth=1
    ldr	x8, [x10, #16]
    str	x9, [sp, #80]                   // 8-byte Spill
    str	x0, [sp, #96]                   // 8-byte Spill
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_30
// %bb.37:                              // %next.402
                                        //   in Loop: Header=BB2_35 Depth=1
    ldr	x0, [x10, #24]
    mov	x1, x21
    mov	x26, x10
    str	x0, [sp, #64]                   // 8-byte Spill
    bl	control_target
    cbz	x0, .LBB2_30
// %bb.38:                              // %next.411
                                        //   in Loop: Header=BB2_35 Depth=1
    ldr	x0, [x26, #8]
    add	x1, x27, x25
    bl	asmx_literal
    cbz	x0, .LBB2_30
// %bb.39:                              // %next.423
                                        //   in Loop: Header=BB2_35 Depth=1
    ldr	x8, [x27, x25]
    ldr	x0, [sp, #96]                   // 8-byte Reload
    cbz	x27, .LBB2_34
// %bb.40:                              // %next.430.preheader
                                        //   in Loop: Header=BB2_35 Depth=1
    mov	x9, xzr
.LBB2_41:                               // %next.430
                                        //   Parent Loop BB2_35 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x10, [x25, x9]
    cmp	x10, x8
    b.eq	.LBB2_30
// %bb.42:                              // %bb.duplicate
                                        //   in Loop: Header=BB2_41 Depth=2
    add	x9, x9, #8
    cmp	x9, x27
    b.lo	.LBB2_41
    b	.LBB2_34
.LBB2_43:                               // %bb.close_switch
    adrp	x1, ir_switch_end
    add	x1, x1, :lo12:ir_switch_end
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    mov	w8, #1                          // =0x1
    strb	w8, [x22]
    b	.LBB2_13
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	control_jump                    // @control_jump
control_jump:
    .asciz	"jmp"

    .globl	control_branch                  // @control_branch
control_branch:
    .asciz	"br"

    .globl	control_branch_zero             // @control_branch_zero
control_branch_zero:
    .asciz	"brz"

    .globl	control_switch                  // @control_switch
control_switch:
    .asciz	"switch"

    .globl	ir_jump                         // @ir_jump
ir_jump:
    .asciz	"  br label %bb.#s\n"

    .globl	ir_label                        // @ir_label
ir_label:
    .asciz	"bb.#s:\n"

    .globl	ir_branch                       // @ir_branch
ir_branch:
    .asciz	"  %cond.#0 = icmp #b i64 #c, 0\n  br i1 %cond.#0, label %bb.#d, label %next.#0\nnext.#0:\n"

    .globl	ir_branch_zero                  // @ir_branch_zero
ir_branch_zero:
    .asciz	"eq"

    .globl	ir_branch_nonzero               // @ir_branch_nonzero
ir_branch_nonzero:
    .asciz	"ne"

    .globl	ir_switch_header                // @ir_switch_header
ir_switch_header:
    .asciz	"  switch i64 #b, label %bb.#s [\n"

    .globl	ir_switch_case                  // @ir_switch_case
ir_switch_case:
    .asciz	"    i64 #0, label %bb.#s\n"

    .globl	ir_switch_end                   // @ir_switch_end
ir_switch_end:
    .asciz	"  ]\n"

    .globl	ir_trap_branch                  // @ir_trap_branch
ir_trap_branch:
    .asciz	"  %trap_cond.#0 = icmp ne i64 #b, 0\n  br i1 %trap_cond.#0, label %trap.#0, label %trap_next.#0\ntrap.#0:\n  call void @llvm.trap()\n  unreachable\ntrap_next.#0:\n"

