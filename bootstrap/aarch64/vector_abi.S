    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_configure_vectors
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
    .globl	asmx_configure_vectors
    .p2align	2
    .type	asmx_configure_vectors,@function
asmx_configure_vectors:                 // @asmx_configure_vectors
    .cfi_startproc
// %bb.0:                               // %entry
    ldrb	w8, [x1]
    cbz	w8, .LBB0_11
// %bb.1:                               // %next.6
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
    ldr	x19, [x0, #8]
    cbz	x19, .LBB0_25
// %bb.2:                               // %next.14
    ldrb	w23, [x1, #1]
    adrp	x1, :got:transfer_linux
    ldr	x21, [x0, #24]
    ldr	x1, [x1, :got_lo12:transfer_linux]
    mov	x20, x0
    mov	x0, x19
    mov	x22, x2
    bl	strstr
    cbz	x0, .LBB0_25
// %bb.3:                               // %next.22
    adrp	x1, :got:transfer_x64
    mov	x0, x19
    mov	w2, #7                          // =0x7
    ldr	x1, [x1, :got_lo12:transfer_x64]
    bl	strncmp
    cbz	w0, .LBB0_12
// %bb.4:                               // %next.31
    adrp	x1, :got:transfer_arm
    mov	x0, x19
    mov	w2, #8                          // =0x8
    ldr	x1, [x1, :got_lo12:transfer_arm]
    bl	strncmp
    cbz	w0, .LBB0_16
// %bb.5:                               // %next.40
    adrp	x1, :got:transfer_riscv
    mov	x0, x19
    mov	w2, #8                          // =0x8
    ldr	x1, [x1, :got_lo12:transfer_riscv]
    bl	strncmp
    cbz	w0, .LBB0_15
// %bb.6:                               // %next.49
    adrp	x1, :got:transfer_loong
    mov	x0, x19
    mov	w2, #12                         // =0xc
    ldr	x1, [x1, :got_lo12:transfer_loong]
    bl	strncmp
    cbz	w0, .LBB0_15
// %bb.7:                               // %next.58
    ldrb	w8, [x20, #104]
    cmp	w8, #1
    b.eq	.LBB0_17
// %bb.8:                               // %next.58
    cmp	w8, #2
    b.ne	.LBB0_19
// %bb.9:                               // %bb.n64
    cbnz	w23, .LBB0_25
// %bb.10:                              // %next.113
    ldrb	w8, [x19, #6]
    mov	w0, wzr
    mov	w9, #3                          // =0x3
    strb	w9, [x22]
    cmp	w8, #45
    cset	w8, eq
    strb	w8, [x22, #1]
    b	.LBB0_26
.LBB0_11:
    mov	w0, wzr
    ret
.LBB0_12:                               // %bb.x64
    cbz	w23, .LBB0_18
// %bb.13:                              // %next.130
    cbnz	x21, .LBB0_25
// %bb.14:                              // %next.132
    adrp	x0, :got:transfer_avx_cpu
    ldr	x0, [x0, :got_lo12:transfer_avx_cpu]
    b	.LBB0_22
.LBB0_15:                               // %bb.integer
    mov	w8, #1                          // =0x1
    mov	w9, #32                         // =0x20
    mov	w0, wzr
    strb	w8, [x22]
    strb	w9, [x22, #3]
    b	.LBB0_26
.LBB0_16:                               // %bb.arm
    mov	w8, #16                         // =0x10
    strb	w8, [x22, #3]
    b	.LBB0_26
.LBB0_17:                               // %bb.powerpc
    mov	w8, #32                         // =0x20
    adrp	x1, :got:transfer_power_le
    mov	x0, x19
    strb	w8, [x22, #3]
    mov	w2, #12                         // =0xc
    ldr	x1, [x1, :got_lo12:transfer_power_le]
    bl	strncmp
    mov	w8, #2                          // =0x2
    cmp	w0, #0
    csel	w8, wzr, w8, eq
    strb	w8, [x22]
    cbz	x21, .LBB0_27
.LBB0_18:
    mov	w0, wzr
    b	.LBB0_26
.LBB0_19:                               // %next.68
    adrp	x1, :got:transfer_s390
    mov	x0, x19
    mov	w2, #6                          // =0x6
    ldr	x1, [x1, :got_lo12:transfer_s390]
    bl	strncmp
    mov	w8, w0
    mov	w0, #1                          // =0x1
    cbnz	w8, .LBB0_26
// %bb.20:                              // %next.68
    cbnz	x21, .LBB0_26
// %bb.21:                              // %next.79
    mov	w8, #2                          // =0x2
    mov	w9, #8                          // =0x8
    adrp	x0, :got:transfer_s390_cpu
    strb	w8, [x22]
    strb	w9, [x22, #3]
    ldr	x0, [x0, :got_lo12:transfer_s390_cpu]
.LBB0_22:                               // %bb.architecture
    mov	w1, wzr
.LBB0_23:                               // %bb.architecture
    bl	asmx_host_arch_flag
    mov	x8, x0
    cbz	x0, .LBB0_25
// %bb.24:                              // %next.139
    dup	v0.2d, x8
    adrp	x8, .LCPI0_0
    adrp	x9, .LCPI0_1
    adrp	x10, .LCPI0_2
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_3
    ldr	q2, [x9, :lo12:.LCPI0_1]
    ldr	q3, [x10, :lo12:.LCPI0_2]
    ldr	q4, [x8, :lo12:.LCPI0_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w0, wzr
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #88]
    b	.LBB0_26
.LBB0_25:
    mov	w0, #1                          // =0x1
.LBB0_26:
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.LBB0_27:                               // %next.106
    adrp	x0, :got:transfer_power_cpu
    mov	w1, #1                          // =0x1
    ldr	x0, [x0, :got_lo12:transfer_power_cpu]
    b	.LBB0_23
.Lfunc_end0:
    .size	asmx_configure_vectors, .Lfunc_end0-asmx_configure_vectors
    .cfi_endproc
                                        // -- End function
    .globl	vector_transfer_type            // -- Begin function vector_transfer_type
    .p2align	2
    .type	vector_transfer_type,@function
vector_transfer_type:                   // @vector_transfer_type
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x0, #12
    ccmp	x1, #1, #0, ls
    b.eq	.LBB1_2
// %bb.1:                               // %bb.native
    b	asmx_llvm_type
.LBB1_2:                                // %common.ret
    adrp	x0, :got:transfer_i128
    ldr	x0, [x0, :got_lo12:transfer_i128]
    ret
.Lfunc_end1:
    .size	vector_transfer_type, .Lfunc_end1-vector_transfer_type
    .cfi_endproc
                                        // -- End function
    .globl	vector_reverse_indices          // -- Begin function vector_reverse_indices
    .p2align	2
    .type	vector_reverse_indices,@function
vector_reverse_indices:                 // @vector_reverse_indices
// %bb.0:                               // %entry
    sub	x8, x0, #7
    cmp	x8, #11
    b.hi	.LBB2_7
// %bb.1:                               // %entry
    adrp	x0, :got:transfer_reverse2
    adrp	x9, .LJTI2_0
    add	x9, x9, :lo12:.LJTI2_0
    ldr	x0, [x0, :got_lo12:transfer_reverse2]
    adr	x10, .LBB2_2
    ldrb	w11, [x9, x8]
    add	x10, x10, x11, lsl #2
    br	x10
.LBB2_2:                                // %bb.lanes4
    adrp	x0, :got:transfer_reverse4
    ldr	x0, [x0, :got_lo12:transfer_reverse4]
    ret
.LBB2_3:                                // %bb.lanes8
    adrp	x0, :got:transfer_reverse8
    ldr	x0, [x0, :got_lo12:transfer_reverse8]
    ret
.LBB2_4:                                // %bb.lanes16
    adrp	x0, :got:transfer_reverse16
    ldr	x0, [x0, :got_lo12:transfer_reverse16]
    ret
.LBB2_5:                                // %bb.lanes32
    adrp	x0, :got:transfer_reverse32
    ldr	x0, [x0, :got_lo12:transfer_reverse32]
.LBB2_6:                                // %common.ret
    ret
.LBB2_7:                                // %bb.invalid
    mov	x0, xzr
    ret
.Lfunc_end2:
    .size	vector_reverse_indices, .Lfunc_end2-vector_reverse_indices
    .section	.rodata,"a",@progbits
.LJTI2_0:
    .byte	(.LBB2_4-.LBB2_2)>>2
    .byte	(.LBB2_3-.LBB2_2)>>2
    .byte	(.LBB2_2-.LBB2_2)>>2
    .byte	(.LBB2_6-.LBB2_2)>>2
    .byte	(.LBB2_2-.LBB2_2)>>2
    .byte	(.LBB2_6-.LBB2_2)>>2
    .byte	(.LBB2_5-.LBB2_2)>>2
    .byte	(.LBB2_4-.LBB2_2)>>2
    .byte	(.LBB2_3-.LBB2_2)>>2
    .byte	(.LBB2_2-.LBB2_2)>>2
    .byte	(.LBB2_3-.LBB2_2)>>2
    .byte	(.LBB2_2-.LBB2_2)>>2
                                        // -- End function
    .text
    .globl	vector_transfer_width           // -- Begin function vector_transfer_width
    .p2align	2
    .type	vector_transfer_width,@function
vector_transfer_width:                  // @vector_transfer_width
// %bb.0:                               // %entry
    mov	w8, #128                        // =0x80
    cmp	x0, #12
    mov	w9, #256                        // =0x100
    csel	x0, x9, x8, hi
    ret
.Lfunc_end3:
    .size	vector_transfer_width, .Lfunc_end3-vector_transfer_width
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_receive_vector
.LCPI4_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI4_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI4_4:
    .byte	0                               // 0x0
    .byte	8                               // 0x8
    .byte	16                              // 0x10
    .byte	24                              // 0x18
    .byte	32                              // 0x20
    .byte	40                              // 0x28
    .byte	48                              // 0x30
    .byte	56                              // 0x38
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .text
    .globl	asmx_receive_vector
    .p2align	2
    .type	asmx_receive_vector,@function
asmx_receive_vector:                    // @asmx_receive_vector
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #240
    stp	d9, d8, [sp, #128]              // 16-byte Folded Spill
    stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #160]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #176]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #192]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #208]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #224]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 240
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
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    ldrb	w28, [x6]
    ldr	x21, [sp, #240]
    mov	x19, x7
    mov	x20, x5
    mov	x22, x1
    mov	x26, x0
    cmp	w28, #3
    b.ne	.LBB4_2
// %bb.1:                               // %bb.n64_receive
    mov	x0, x26
    mov	x1, x22
    mov	x5, x20
    mov	x7, x19
    str	x21, [sp, #240]
    ldp	x20, x19, [sp, #224]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #208]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #192]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #176]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #160]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
    ldp	d9, d8, [sp, #128]              // 16-byte Folded Reload
    add	sp, sp, #240
    b	asmx_receive_n64_vector
.LBB4_2:                                // %next.202
    mov	x0, x22
    mov	x23, x3
    mov	x24, x6
    mov	x27, x2
    bl	asmx_is_identifier
    cbz	x0, .LBB4_25
// %bb.3:                               // %next.207
    cmp	x26, #12
    ccmp	w28, #1, #0, ls
    b.eq	.LBB4_5
// %bb.4:                               // %bb.native.i
    mov	x0, x26
    bl	asmx_llvm_type
    mov	x25, x0
    b	.LBB4_6
.LBB4_5:
    adrp	x25, :got:transfer_i128
    ldr	x25, [x25, :got_lo12:transfer_i128]
.LBB4_6:                                // %vector_transfer_type.exit
    dup	v0.2d, x23
    adrp	x10, .LCPI4_0
    adrp	x11, .LCPI4_1
    adrp	x12, .LCPI4_2
    adrp	x13, .LCPI4_3
    ldr	q6, [x10, :lo12:.LCPI4_0]
    ldr	q7, [x11, :lo12:.LCPI4_1]
    ldr	q16, [x12, :lo12:.LCPI4_2]
    ldr	q20, [x13, :lo12:.LCPI4_3]
    ushl	v1.2d, v0.2d, v6.2d
    cmp	x26, #12
    mov	w10, #128                       // =0x80
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v20.2d
    mov	w11, #256                       // =0x100
    mov	x8, x27
    mov	x9, x24
    csel	x29, x11, x10, hi
    ldr	x10, [x20, #8]
    cmp	x26, #13
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    stp	q20, q16, [sp, #64]             // 32-byte Folded Spill
    str	x10, [sp, #40]                  // 8-byte Spill
    mov	w10, #12320                     // =0x3020
    add	x24, x19, x10
    stp	q7, q6, [sp, #96]               // 32-byte Folded Spill
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    str	d8, [x19, #8192]
    b.lo	.LBB4_10
// %bb.7:                               // %next.231
    ldrb	w9, [x9, #3]
    cbz	w9, .LBB4_10
// %bb.8:                               // %next.235
    dup	v0.2d, x25
    dup	v1.2d, x8
    adrp	x1, :got:transfer_load
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, xzr
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v3.2d, v0.2d, v7.2d
    ushl	v4.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v20.2d
    ushl	v5.2d, v1.2d, v6.2d
    ushl	v6.2d, v1.2d, v7.2d
    ushl	v7.2d, v1.2d, v16.2d
    ushl	v1.2d, v1.2d, v20.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    movi	v2.2d, #0000000000000000
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    mov	v2.b[0], w9
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8200]
    str	d1, [x19, #8208]
    str	d2, [x19, #8216]
    ldr	x1, [x1, :got_lo12:transfer_load]
    bl	asmx_render
    adrp	x1, :got:transfer_loaded
    mov	x27, x0
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:transfer_loaded]
    mov	x0, x24
    mov	x3, xzr
    bl	asmx_render
    ldp	q20, q16, [sp, #64]             // 32-byte Folded Reload
    mov	x0, x27
    ldp	q7, q6, [sp, #96]               // 32-byte Folded Reload
    mov	x8, x24
    cmp	w28, #2
    b.eq	.LBB4_11
.LBB4_9:                                // %bb.order.bb.unpack_crit_edge
    dup	v0.2d, x25
    mov	x24, x8
    ushl	v1.2d, v0.2d, v6.2d
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v20.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v9.8b, v0.8h
    b	.LBB4_19
.LBB4_10:
    mov	x0, x19
    cmp	w28, #2
    b.ne	.LBB4_9
.LBB4_11:                               // %next.267
    sub	x10, x26, #7
    cmp	x10, #11
    b.hi	.LBB4_17
// %bb.12:                              // %next.267
    adrp	x9, :got:transfer_reverse2
    adrp	x11, .LJTI4_0
    add	x11, x11, :lo12:.LJTI4_0
    ldr	x9, [x9, :got_lo12:transfer_reverse2]
    adr	x12, .LBB4_13
    ldrb	w13, [x11, x10]
    add	x12, x12, x13, lsl #2
    br	x12
.LBB4_13:                               // %bb.lanes4.i
    adrp	x9, :got:transfer_reverse4
    ldr	x9, [x9, :got_lo12:transfer_reverse4]
    b	.LBB4_18
.LBB4_14:                               // %bb.lanes8.i
    adrp	x9, :got:transfer_reverse8
    ldr	x9, [x9, :got_lo12:transfer_reverse8]
    b	.LBB4_18
.LBB4_15:                               // %bb.lanes16.i
    adrp	x9, :got:transfer_reverse16
    ldr	x9, [x9, :got_lo12:transfer_reverse16]
    b	.LBB4_18
.LBB4_16:                               // %bb.lanes32.i
    adrp	x9, :got:transfer_reverse32
    ldr	x9, [x9, :got_lo12:transfer_reverse32]
    b	.LBB4_18
.LBB4_17:                               // %bb.invalid.i
    mov	x9, xzr
.LBB4_18:                               // %vector_reverse_indices.exit
    dup	v0.2d, x25
    dup	v1.2d, x8
    ldr	q19, [sp, #80]                  // 16-byte Reload
    dup	v2.2d, x9
    ldp	q18, q17, [sp, #96]             // 32-byte Folded Reload
    adrp	x1, :got:transfer_shuffle
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v5.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v20.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v16.2d, v1.2d, v16.2d
    ushl	v1.2d, v1.2d, v20.2d
    ushl	v17.2d, v2.2d, v17.2d
    ushl	v18.2d, v2.2d, v18.2d
    ushl	v19.2d, v2.2d, v19.2d
    ushl	v2.2d, v2.2d, v20.2d
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v4.4s, v7.4s, v6.4s
    uzp1	v1.4s, v1.4s, v16.4s
    uzp1	v2.4s, v2.4s, v19.4s
    uzp1	v5.4s, v18.4s, v17.4s
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v1.8h, v4.8h, v1.8h
    uzp1	v2.8h, v5.8h, v2.8h
    xtn	v9.8b, v0.8h
    xtn	v0.8b, v1.8h
    xtn	v1.8b, v2.8h
    str	d9, [x19, #8200]
    str	d0, [x19, #8208]
    str	d1, [x19, #8216]
    ldr	x1, [x1, :got_lo12:transfer_shuffle]
    bl	asmx_render
    adrp	x1, :got:transfer_shuffled
    mov	x25, x0
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:transfer_shuffled]
    mov	x0, x24
    mov	x3, xzr
    bl	asmx_render
    ldp	q20, q16, [sp, #64]             // 32-byte Folded Reload
    mov	x0, x25
    ldp	q7, q6, [sp, #96]               // 32-byte Folded Reload
.LBB4_19:                               // %bb.unpack
    dup	v0.2d, x24
    lsr	x8, x29, #8
    str	d9, [x19, #8200]
    adrp	x1, :got:transfer_unpack
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v6.2d
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v20.2d
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    uzp1	v0.4s, v0.4s, v3.4s
    mov	v2.b[0], w29
    uzp1	v0.8h, v1.8h, v0.8h
    mov	v2.b[1], w8
    xtn	v0.8b, v0.8h
    str	q2, [sp, #16]                   // 16-byte Spill
    str	d0, [x19, #8208]
    str	d2, [x19, #8216]
    ldr	x1, [x1, :got_lo12:transfer_unpack]
    bl	asmx_render
    ldr	x1, [sp, #40]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_25
// %bb.20:                              // %next.325
    adrp	x8, .LCPI4_4
    adrp	x24, :got:transfer_slot
    adrp	x25, :got:transfer_extract
    ldr	q0, [x8, :lo12:.LCPI4_4]
    ldr	x24, [x24, :got_lo12:transfer_slot]
    ldr	x25, [x25, :got_lo12:transfer_extract]
    adrp	x26, :got:transfer_save
    lsr	x29, x29, #6
    mov	x27, xzr
    str	q0, [sp]                        // 16-byte Spill
    mov	x28, xzr
    mov	w23, #8224                      // =0x2020
    ldr	x26, [x26, :got_lo12:transfer_save]
.LBB4_21:                               // %bb.word
                                        // =>This Inner Loop Header: Depth=1
    dup	v0.2d, x28
    ldp	q5, q1, [sp, #64]               // 32-byte Folded Reload
    add	x8, x19, #2, lsl #12            // =8192
    add	x0, x19, x23
    add	x2, x19, #2, lsl #12            // =8192
    mov	x1, x24
    mov	x3, x22
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #96]               // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp]                        // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    str	q0, [sp, #48]                   // 16-byte Spill
    str	d0, [x8]
    bl	asmx_render
    add	x0, x19, x23
    mov	x1, x20
    mov	x2, x21
    bl	asmx_write_register
    cbz	x0, .LBB4_25
// %bb.22:                              // %next.349
                                        //   in Loop: Header=BB4_21 Depth=1
    dup	v0.2d, x27
    ldp	q2, q1, [sp, #96]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #64]               // 32-byte Folded Reload
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x1, x25
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    str	d8, [x19, #8192]
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    ldr	q1, [sp, #48]                   // 16-byte Reload
    str	d1, [x19, #8200]
    ldr	q1, [sp, #16]                   // 16-byte Reload
    xtn	v0.8b, v0.8h
    str	d1, [x19, #8208]
    str	d0, [x19, #8216]
    bl	asmx_render
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x23
    mov	x1, x26
    bl	asmx_render
    ldr	x1, [sp, #40]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_25
// %bb.23:                              // %next.391
                                        //   in Loop: Header=BB4_21 Depth=1
    add	x28, x28, #1
    add	x27, x27, #64
    cmp	x29, x28
    b.ne	.LBB4_21
// %bb.24:
    mov	w0, wzr
    b	.LBB4_26
.LBB4_25:
    mov	w0, #1                          // =0x1
.LBB4_26:                               // %common.ret
    ldp	x20, x19, [sp, #224]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #208]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #192]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #176]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #160]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
    ldp	d9, d8, [sp, #128]              // 16-byte Folded Reload
    add	sp, sp, #240
    ret
.Lfunc_end4:
    .size	asmx_receive_vector, .Lfunc_end4-asmx_receive_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
.LJTI4_0:
    .byte	(.LBB4_15-.LBB4_13)>>2
    .byte	(.LBB4_14-.LBB4_13)>>2
    .byte	(.LBB4_13-.LBB4_13)>>2
    .byte	(.LBB4_18-.LBB4_13)>>2
    .byte	(.LBB4_13-.LBB4_13)>>2
    .byte	(.LBB4_18-.LBB4_13)>>2
    .byte	(.LBB4_16-.LBB4_13)>>2
    .byte	(.LBB4_15-.LBB4_13)>>2
    .byte	(.LBB4_14-.LBB4_13)>>2
    .byte	(.LBB4_13-.LBB4_13)>>2
    .byte	(.LBB4_14-.LBB4_13)>>2
    .byte	(.LBB4_13-.LBB4_13)>>2
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_send_vector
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
.LCPI5_4:
    .byte	0                               // 0x0
    .byte	8                               // 0x8
    .byte	16                              // 0x10
    .byte	24                              // 0x18
    .byte	32                              // 0x20
    .byte	40                              // 0x28
    .byte	48                              // 0x30
    .byte	56                              // 0x38
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .text
    .globl	asmx_send_vector
    .p2align	2
    .type	asmx_send_vector,@function
asmx_send_vector:                       // @asmx_send_vector
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #240
    str	d8, [sp, #128]                  // 8-byte Spill
    stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #160]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #176]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #192]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #208]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #224]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 240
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
    ldrb	w29, [x4]
    mov	x23, x6
    mov	x19, x5
    mov	x24, x3
    mov	x25, x1
    mov	x22, x0
    cmp	w29, #3
    b.ne	.LBB5_2
// %bb.1:                               // %bb.n64_send
    mov	x0, x22
    mov	x1, x25
    mov	x3, x24
    mov	x5, x19
    mov	x6, x23
    ldr	d8, [sp, #128]                  // 8-byte Reload
    ldp	x20, x19, [sp, #224]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #208]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #192]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #176]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #160]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
    add	sp, sp, #240
    b	asmx_send_n64_vector
.LBB5_2:                                // %next.434
    mov	x0, x25
    mov	x20, x2
    bl	asmx_is_identifier
    cbz	x0, .LBB5_7
// %bb.3:                               // %next.439
    cmp	x22, #12
    ccmp	w29, #1, #0, ls
    b.eq	.LBB5_5
// %bb.4:                               // %bb.native.i
    mov	x0, x22
    bl	asmx_llvm_type
    str	x0, [sp, #8]                    // 8-byte Spill
    b	.LBB5_6
.LBB5_5:
    adrp	x8, :got:transfer_i128
    ldr	x8, [x8, :got_lo12:transfer_i128]
    str	x8, [sp, #8]                    // 8-byte Spill
.LBB5_6:                                // %vector_transfer_type.exit
    movi	v0.2d, #0000000000000000
    ldr	x27, [x24, #8]
    adrp	x1, :got:transfer_slot
    mov	w21, #8224                      // =0x2020
    cmp	x22, #12
    mov	w8, #128                        // =0x80
    mov	w9, #256                        // =0x100
    add	x0, x19, x21
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x25
    csel	x28, x9, x8, hi
    mov	w26, #12320                     // =0x3020
    str	d0, [x19, #8192]
    ldr	x1, [x1, :got_lo12:transfer_slot]
    bl	asmx_render
    add	x0, x19, x21
    add	x1, x19, x26
    mov	x2, x24
    mov	x3, x23
    bl	asmx_read_operand
    cbz	w0, .LBB5_9
.LBB5_7:
    mov	w0, #1                          // =0x1
.LBB5_8:                                // %common.ret
    ldp	x20, x19, [sp, #224]            // 16-byte Folded Reload
    ldr	d8, [sp, #128]                  // 8-byte Reload
    ldp	x22, x21, [sp, #208]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #192]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #176]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #160]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
    add	sp, sp, #240
    ret
.LBB5_9:                                // %next.481.peel
    adrp	x8, .LCPI5_0
    dup	v0.2d, x20
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    lsr	x8, x28, #8
    adrp	x1, :got:transfer_place
    add	x2, x19, #2, lsl #12            // =8192
    stp	q4, q3, [sp, #64]               // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    add	x3, x19, x26
    stp	q2, q1, [sp, #96]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x0, x19
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    uzp1	v0.4s, v0.4s, v3.4s
    mov	v2.b[0], w28
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    mov	v2.b[1], w8
    xtn	v8.8b, v0.8h
    str	d1, [x19, #8200]
    str	d1, [x19, #8216]
    str	q2, [sp, #32]                   // 16-byte Spill
    str	d2, [x19, #8208]
    str	d8, [x19, #8192]
    ldr	x1, [x1, :got_lo12:transfer_place]
    bl	asmx_render
    movi	v0.2d, #0xffffffffffffffff
    adrp	x1, :got:transfer_first
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    str	d0, [x19, #8216]
    ldr	x1, [x1, :got_lo12:transfer_first]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x27
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_7
// %bb.10:                              // %bb.word.preheader
    adrp	x8, .LCPI5_4
    lsr	x26, x28, #6
    str	x28, [sp]                       // 8-byte Spill
    ldr	q0, [x8, :lo12:.LCPI5_4]
    mov	w20, #1                         // =0x1
    mov	w28, #64                        // =0x40
    str	x27, [sp, #136]                 // 8-byte Spill
    str	q0, [sp, #16]                   // 16-byte Spill
.LBB5_11:                               // %bb.word
                                        // =>This Inner Loop Header: Depth=1
    dup	v0.2d, x20
    ldp	q5, q1, [sp, #64]               // 32-byte Folded Reload
    add	x8, x19, #2, lsl #12            // =8192
    adrp	x1, :got:transfer_slot
    add	x0, x19, x21
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x25
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #96]               // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp, #16]                   // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    str	q0, [sp, #48]                   // 16-byte Spill
    str	d0, [x8]
    ldr	x1, [x1, :got_lo12:transfer_slot]
    bl	asmx_render
    mov	w27, #12320                     // =0x3020
    add	x0, x19, x21
    mov	x2, x24
    add	x1, x19, x27
    mov	x3, x23
    bl	asmx_read_operand
    cbnz	w0, .LBB5_7
// %bb.12:                              // %next.481
                                        //   in Loop: Header=BB5_11 Depth=1
    dup	v0.2d, x28
    ldp	q2, q1, [sp, #96]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #64]               // 32-byte Folded Reload
    adrp	x1, :got:transfer_place
    str	d8, [x19, #8192]
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x27
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    mov	x0, x19
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    ldp	q1, q2, [sp, #32]               // 32-byte Folded Reload
    str	d2, [x19, #8200]
    xtn	v0.8b, v0.8h
    str	d1, [x19, #8208]
    str	d0, [x19, #8216]
    ldr	x1, [x1, :got_lo12:transfer_place]
    bl	asmx_render
    sub	x20, x20, #1
    ldp	q2, q1, [sp, #96]               // 32-byte Folded Reload
    dup	v0.2d, x20
    ldp	q4, q3, [sp, #64]               // 32-byte Folded Reload
    adrp	x1, :got:transfer_merge
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8216]
    ldr	x1, [x1, :got_lo12:transfer_merge]
    bl	asmx_render
    ldr	x1, [sp, #136]                  // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_7
// %bb.13:                              // %next.533
                                        //   in Loop: Header=BB5_11 Depth=1
    add	x20, x20, #2
    add	x28, x28, #64
    cmp	x20, x26
    b.ne	.LBB5_11
// %bb.14:                              // %next.540
    ldp	x9, x20, [sp]                   // 16-byte Folded Reload
    movi	v0.2d, #0000000000000000
    mov	w8, #-1                         // =0xffffffff
    cmp	w29, #2
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    add	x8, x8, x9, lsr #6
    adrp	x9, :got:transfer_out_raw
    mov	x3, x20
    mov	v0.b[0], w8
    adrp	x8, :got:transfer_out
    ldr	x8, [x8, :got_lo12:transfer_out]
    str	d8, [x19, #8192]
    ldr	x9, [x9, :got_lo12:transfer_out_raw]
    ldr	q1, [sp, #32]                   // 16-byte Reload
    csel	x1, x9, x8, eq
    str	d1, [x19, #8200]
    str	d0, [x19, #8208]
    bl	asmx_render
    ldr	x27, [sp, #136]                 // 8-byte Reload
    cmp	w29, #2
    b.ne	.LBB5_23
// %bb.15:                              // %next.570
    sub	x9, x22, #7
    cmp	x9, #11
    b.hi	.LBB5_21
// %bb.16:                              // %next.570
    adrp	x8, :got:transfer_reverse2
    adrp	x10, .LJTI5_0
    add	x10, x10, :lo12:.LJTI5_0
    ldr	x8, [x8, :got_lo12:transfer_reverse2]
    adr	x11, .LBB5_17
    ldrb	w12, [x10, x9]
    add	x11, x11, x12, lsl #2
    ldp	q6, q5, [sp, #96]               // 32-byte Folded Reload
    ldp	q16, q7, [sp, #64]              // 32-byte Folded Reload
    br	x11
.LBB5_17:                               // %bb.lanes4.i
    adrp	x8, :got:transfer_reverse4
    ldr	x8, [x8, :got_lo12:transfer_reverse4]
    b	.LBB5_22
.LBB5_18:                               // %bb.lanes8.i
    adrp	x8, :got:transfer_reverse8
    ldr	x8, [x8, :got_lo12:transfer_reverse8]
    b	.LBB5_22
.LBB5_19:                               // %bb.lanes16.i
    adrp	x8, :got:transfer_reverse16
    ldr	x8, [x8, :got_lo12:transfer_reverse16]
    b	.LBB5_22
.LBB5_20:                               // %bb.lanes32.i
    adrp	x8, :got:transfer_reverse32
    ldr	x8, [x8, :got_lo12:transfer_reverse32]
    b	.LBB5_22
.LBB5_21:                               // %bb.invalid.i
    ldp	q6, q5, [sp, #96]               // 32-byte Folded Reload
    mov	x8, xzr
    ldp	q16, q7, [sp, #64]              // 32-byte Folded Reload
.LBB5_22:                               // %vector_reverse_indices.exit
    dup	v0.2d, x20
    dup	v1.2d, x8
    adrp	x1, :got:transfer_out_shuffle
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8200]
    str	d1, [x19, #8208]
    ldr	x1, [x1, :got_lo12:transfer_out_shuffle]
    bl	asmx_render
.LBB5_23:                               // %bb.complete
    mov	x0, x19
    mov	x1, x27
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB5_8
.Lfunc_end5:
    .size	asmx_send_vector, .Lfunc_end5-asmx_send_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
.LJTI5_0:
    .byte	(.LBB5_19-.LBB5_17)>>2
    .byte	(.LBB5_18-.LBB5_17)>>2
    .byte	(.LBB5_17-.LBB5_17)>>2
    .byte	(.LBB5_22-.LBB5_17)>>2
    .byte	(.LBB5_17-.LBB5_17)>>2
    .byte	(.LBB5_22-.LBB5_17)>>2
    .byte	(.LBB5_20-.LBB5_17)>>2
    .byte	(.LBB5_19-.LBB5_17)>>2
    .byte	(.LBB5_18-.LBB5_17)>>2
    .byte	(.LBB5_17-.LBB5_17)>>2
    .byte	(.LBB5_18-.LBB5_17)>>2
    .byte	(.LBB5_17-.LBB5_17)>>2
                                        // -- End function
    .type	transfer_i128,@object           // @transfer_i128
    .globl	transfer_i128
transfer_i128:
    .asciz	"i128"
    .size	transfer_i128, 5

    .type	transfer_linux,@object          // @transfer_linux
    .globl	transfer_linux
transfer_linux:
    .asciz	"linux-"
    .size	transfer_linux, 7

    .type	transfer_x64,@object            // @transfer_x64
    .globl	transfer_x64
transfer_x64:
    .asciz	"x86_64-"
    .size	transfer_x64, 8

    .type	transfer_arm,@object            // @transfer_arm
    .globl	transfer_arm
transfer_arm:
    .asciz	"aarch64-"
    .size	transfer_arm, 9

    .type	transfer_riscv,@object          // @transfer_riscv
    .globl	transfer_riscv
transfer_riscv:
    .asciz	"riscv64-"
    .size	transfer_riscv, 9

    .type	transfer_loong,@object          // @transfer_loong
    .globl	transfer_loong
transfer_loong:
    .asciz	"loongarch64-"
    .size	transfer_loong, 13

    .type	transfer_s390,@object           // @transfer_s390
    .globl	transfer_s390
transfer_s390:
    .asciz	"s390x-"
    .size	transfer_s390, 7

    .type	transfer_power_le,@object       // @transfer_power_le
    .globl	transfer_power_le
transfer_power_le:
    .asciz	"powerpc64le-"
    .size	transfer_power_le, 13

    .type	transfer_avx_cpu,@object        // @transfer_avx_cpu
    .globl	transfer_avx_cpu
transfer_avx_cpu:
    .asciz	"haswell"
    .size	transfer_avx_cpu, 8

    .type	transfer_s390_cpu,@object       // @transfer_s390_cpu
    .globl	transfer_s390_cpu
transfer_s390_cpu:
    .asciz	"z13"
    .size	transfer_s390_cpu, 4

    .type	transfer_power_cpu,@object      // @transfer_power_cpu
    .globl	transfer_power_cpu
transfer_power_cpu:
    .asciz	"pwr8"
    .size	transfer_power_cpu, 5

    .type	transfer_reverse2,@object       // @transfer_reverse2
    .globl	transfer_reverse2
transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	transfer_reverse2, 25

    .type	transfer_reverse4,@object       // @transfer_reverse4
    .globl	transfer_reverse4
transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse4, 39

    .type	transfer_reverse8,@object       // @transfer_reverse8
    .globl	transfer_reverse8
transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse8, 67

    .type	transfer_reverse16,@object      // @transfer_reverse16
    .globl	transfer_reverse16
transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse16, 130

    .type	transfer_reverse32,@object      // @transfer_reverse32
    .globl	transfer_reverse32
transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse32, 258

    .type	transfer_slot,@object           // @transfer_slot
    .globl	transfer_slot
transfer_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	transfer_slot, 15

    .type	transfer_load,@object           // @transfer_load
    .globl	transfer_load
transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"
    .size	transfer_load, 43

    .type	transfer_loaded,@object         // @transfer_loaded
    .globl	transfer_loaded
transfer_loaded:
    .asciz	"%vecload.#0"
    .size	transfer_loaded, 12

    .type	transfer_shuffle,@object        // @transfer_shuffle
    .globl	transfer_shuffle
transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"
    .size	transfer_shuffle, 51

    .type	transfer_shuffled,@object       // @transfer_shuffled
    .globl	transfer_shuffled
transfer_shuffled:
    .asciz	"%vecrev.#0"
    .size	transfer_shuffled, 11

    .type	transfer_unpack,@object         // @transfer_unpack
    .globl	transfer_unpack
transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"
    .size	transfer_unpack, 36

    .type	transfer_extract,@object        // @transfer_extract
    .globl	transfer_extract
transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"
    .size	transfer_extract, 96

    .type	transfer_save,@object           // @transfer_save
    .globl	transfer_save
transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"
    .size	transfer_save, 39

    .type	transfer_place,@object          // @transfer_place
    .globl	transfer_place
transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"
    .size	transfer_place, 86

    .type	transfer_first,@object          // @transfer_first
    .globl	transfer_first
transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"
    .size	transfer_first, 44

    .type	transfer_merge,@object          // @transfer_merge
    .globl	transfer_merge
transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"
    .size	transfer_merge, 57

    .type	transfer_out,@object            // @transfer_out
    .globl	transfer_out
transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out, 45

    .type	transfer_out_raw,@object        // @transfer_out_raw
    .globl	transfer_out_raw
transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out_raw, 45

    .type	transfer_out_shuffle,@object    // @transfer_out_shuffle
    .globl	transfer_out_shuffle
transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"
    .size	transfer_out_shuffle, 53

    .section	".note.GNU-stack","",@progbits
