    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_configure_vectors;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_configure_vectors:                 // @asmx_configure_vectors
.seh_proc asmx_configure_vectors
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    ldrb	w8, [x1]
    cbz	w8, .LBB0_17
// %bb.1:                               // %next.6
    ldr	x19, [x0, #8]
    cbz	x19, .LBB0_24
// %bb.2:                               // %next.14
    ldrb	w23, [x1, #1]
    mov	x20, x0
    ldr	x21, [x0, #24]
    adrp	x1, transfer_linux
    add	x1, x1, :lo12:transfer_linux
    mov	x0, x19
    mov	x22, x2
    bl	strstr
    cbz	x0, .LBB0_24
// %bb.3:                               // %next.22
    adrp	x1, transfer_x64
    add	x1, x1, :lo12:transfer_x64
    mov	x0, x19
    mov	w2, #7                          // =0x7
    bl	strncmp
    cbz	w0, .LBB0_11
// %bb.4:                               // %next.31
    adrp	x1, transfer_arm
    add	x1, x1, :lo12:transfer_arm
    mov	x0, x19
    mov	w2, #8                          // =0x8
    bl	strncmp
    cbz	w0, .LBB0_15
// %bb.5:                               // %next.40
    adrp	x1, transfer_riscv
    add	x1, x1, :lo12:transfer_riscv
    mov	x0, x19
    mov	w2, #8                          // =0x8
    bl	strncmp
    cbz	w0, .LBB0_14
// %bb.6:                               // %next.49
    adrp	x1, transfer_loong
    add	x1, x1, :lo12:transfer_loong
    mov	x0, x19
    mov	w2, #12                         // =0xc
    bl	strncmp
    cbz	w0, .LBB0_14
// %bb.7:                               // %next.58
    ldrb	w8, [x20, #104]
    cmp	w8, #1
    b.eq	.LBB0_16
// %bb.8:                               // %next.58
    cmp	w8, #2
    b.ne	.LBB0_18
// %bb.9:                               // %bb.n64
    cbnz	w23, .LBB0_24
// %bb.10:                              // %next.113
    ldrb	w8, [x19, #6]
    mov	w9, #3                          // =0x3
    mov	w0, wzr
    strb	w9, [x22]
    cmp	w8, #45
    cset	w8, eq
    strb	w8, [x22, #1]
    b	.LBB0_25
.LBB0_11:                               // %bb.x64
    cbz	w23, .LBB0_17
// %bb.12:                              // %next.130
    cbnz	x21, .LBB0_24
// %bb.13:                              // %next.132
    adrp	x0, transfer_avx_cpu
    add	x0, x0, :lo12:transfer_avx_cpu
    b	.LBB0_21
.LBB0_14:                               // %bb.integer
    mov	w8, #1                          // =0x1
    mov	w9, #32                         // =0x20
    mov	w0, wzr
    strb	w8, [x22]
    strb	w9, [x22, #3]
    b	.LBB0_25
.LBB0_15:                               // %bb.arm
    mov	w8, #16                         // =0x10
    strb	w8, [x22, #3]
    b	.LBB0_25
.LBB0_16:                               // %bb.powerpc
    mov	w8, #32                         // =0x20
    adrp	x1, transfer_power_le
    add	x1, x1, :lo12:transfer_power_le
    mov	x0, x19
    mov	w2, #12                         // =0xc
    strb	w8, [x22, #3]
    bl	strncmp
    mov	w8, #2                          // =0x2
    cmp	w0, #0
    csel	w8, wzr, w8, eq
    strb	w8, [x22]
    cbz	x21, .LBB0_26
.LBB0_17:
    mov	w0, wzr
    b	.LBB0_25
.LBB0_18:                               // %next.68
    adrp	x1, transfer_s390
    add	x1, x1, :lo12:transfer_s390
    mov	x0, x19
    mov	w2, #6                          // =0x6
    bl	strncmp
    mov	w8, w0
    mov	w0, #1                          // =0x1
    cbnz	w8, .LBB0_25
// %bb.19:                              // %next.68
    cbnz	x21, .LBB0_25
// %bb.20:                              // %next.79
    mov	w8, #2                          // =0x2
    mov	w9, #8                          // =0x8
    adrp	x0, transfer_s390_cpu
    add	x0, x0, :lo12:transfer_s390_cpu
    strb	w8, [x22]
    strb	w9, [x22, #3]
.LBB0_21:                               // %bb.architecture
    mov	w1, wzr
.LBB0_22:                               // %bb.architecture
    bl	asmx_host_arch_flag
    mov	x8, x0
    cbz	x0, .LBB0_24
// %bb.23:                              // %next.139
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
    b	.LBB0_25
.LBB0_24:
    mov	w0, #1                          // =0x1
.LBB0_25:                               // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB0_26:                               // %next.106
    adrp	x0, transfer_power_cpu
    add	x0, x0, :lo12:transfer_power_cpu
    mov	w1, #1                          // =0x1
    b	.LBB0_22
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	vector_transfer_type;
    .scl	2;
    .type	32;
    .endef
    .globl	vector_transfer_type            // -- Begin function vector_transfer_type
    .p2align	2
vector_transfer_type:                   // @vector_transfer_type
// %bb.0:                               // %entry
    cmp	x0, #12
    ccmp	x1, #1, #0, ls
    b.eq	.LBB1_2
// %bb.1:                               // %bb.native
    b	asmx_llvm_type
.LBB1_2:                                // %common.ret
    adrp	x0, transfer_i128
    add	x0, x0, :lo12:transfer_i128
    ret
                                        // -- End function
    .def	vector_reverse_indices;
    .scl	2;
    .type	32;
    .endef
    .globl	vector_reverse_indices          // -- Begin function vector_reverse_indices
    .p2align	2
vector_reverse_indices:                 // @vector_reverse_indices
// %bb.0:                               // %entry
    sub	x8, x0, #7
    cmp	x8, #11
    b.hi	.LBB2_7
// %bb.1:                               // %entry
    adrp	x9, .LJTI2_0
    add	x9, x9, :lo12:.LJTI2_0
    adrp	x0, transfer_reverse2
    add	x0, x0, :lo12:transfer_reverse2
    adr	x10, .LBB2_2
    ldrb	w11, [x9, x8]
    add	x10, x10, x11, lsl #2
    br	x10
.LBB2_2:                                // %bb.lanes4
    adrp	x0, transfer_reverse4
    add	x0, x0, :lo12:transfer_reverse4
    ret
.LBB2_3:                                // %bb.lanes8
    adrp	x0, transfer_reverse8
    add	x0, x0, :lo12:transfer_reverse8
    ret
.LBB2_4:                                // %bb.lanes16
    adrp	x0, transfer_reverse16
    add	x0, x0, :lo12:transfer_reverse16
    ret
.LBB2_5:                                // %bb.lanes32
    adrp	x0, transfer_reverse32
    add	x0, x0, :lo12:transfer_reverse32
.LBB2_6:                                // %common.ret
    ret
.LBB2_7:                                // %bb.invalid
    mov	x0, xzr
    ret
    .section	.rdata,"dr"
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
    .def	vector_transfer_width;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	vector_transfer_width           // -- Begin function vector_transfer_width
    .p2align	2
vector_transfer_width:                  // @vector_transfer_width
// %bb.0:                               // %entry
    mov	w8, #128                        // =0x80
    cmp	x0, #12
    mov	w9, #256                        // =0x100
    csel	x0, x9, x8, hi
    ret
                                        // -- End function
    .def	asmx_receive_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_receive_vector:                    // @asmx_receive_vector
.seh_proc asmx_receive_vector
// %bb.0:                               // %entry
    sub	sp, sp, #224
    .seh_stackalloc	224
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
    stp	d8, d9, [sp, #200]              // 16-byte Folded Spill
    .seh_save_fregp	d8, 200
    .seh_endprologue
    ldrb	w25, [x6]
    ldr	x20, [sp, #224]
    mov	x19, x7
    mov	x28, x5
    mov	x26, x0
    cmp	w25, #3
    b.ne	.LBB4_2
// %bb.1:                               // %bb.n64_receive
    mov	x0, x26
    mov	x5, x28
    mov	x7, x19
    str	x20, [sp, #224]
    .seh_startepilogue
    ldp	d8, d9, [sp, #200]              // 16-byte Folded Reload
    .seh_save_fregp	d8, 200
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
    add	sp, sp, #224
    .seh_stackalloc	224
    .seh_endepilogue
    b	asmx_receive_n64_vector
.LBB4_2:                                // %next.202
    mov	x0, x1
    mov	x21, x3
    mov	x23, x6
    mov	x24, x2
    mov	x22, x1
    bl	asmx_is_identifier
    cbz	x0, .LBB4_25
// %bb.3:                               // %next.207
    cmp	x26, #12
    ccmp	w25, #1, #0, ls
    b.eq	.LBB4_5
// %bb.4:                               // %bb.native.i
    mov	x0, x26
    bl	asmx_llvm_type
    mov	x14, x0
    b	.LBB4_6
.LBB4_5:
    adrp	x14, transfer_i128
    add	x14, x14, :lo12:transfer_i128
.LBB4_6:                                // %vector_transfer_type.exit
    dup	v0.2d, x21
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
    mov	x8, x24
    mov	x9, x23
    csel	x21, x11, x10, hi
    ldr	x10, [x28, #8]
    cmp	x26, #13
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    stp	q20, q16, [sp, #48]             // 32-byte Folded Spill
    str	x10, [sp, #216]                 // 8-byte Spill
    mov	w10, #12320                     // =0x3020
    add	x24, x19, x10
    stp	q7, q6, [sp, #80]               // 32-byte Folded Spill
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    str	d8, [x19, #8192]
    b.lo	.LBB4_10
// %bb.7:                               // %next.231
    ldrb	w9, [x9, #3]
    cbz	w9, .LBB4_10
// %bb.8:                               // %next.235
    dup	v0.2d, x14
    dup	v1.2d, x8
    adrp	x1, transfer_load
    add	x1, x1, :lo12:transfer_load
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, xzr
    mov	x23, x14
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
    bl	asmx_render
    mov	x27, x0
    adrp	x1, transfer_loaded
    add	x1, x1, :lo12:transfer_loaded
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x24
    mov	x3, xzr
    bl	asmx_render
    ldp	q20, q16, [sp, #48]             // 32-byte Folded Reload
    mov	x14, x23
    ldp	q7, q6, [sp, #80]               // 32-byte Folded Reload
    mov	x0, x27
    mov	x8, x24
    cmp	w25, #2
    b.eq	.LBB4_11
.LBB4_9:                                // %bb.order.bb.unpack_crit_edge
    dup	v0.2d, x14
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
    cmp	w25, #2
    b.ne	.LBB4_9
.LBB4_11:                               // %next.267
    sub	x9, x26, #7
    cmp	x9, #11
    b.hi	.LBB4_17
// %bb.12:                              // %next.267
    adrp	x10, .LJTI4_0
    add	x10, x10, :lo12:.LJTI4_0
    adr	x11, .LBB4_13
    ldrb	w12, [x10, x9]
    add	x11, x11, x12, lsl #2
    adrp	x9, transfer_reverse2
    add	x9, x9, :lo12:transfer_reverse2
    br	x11
.LBB4_13:                               // %bb.lanes4.i
    adrp	x9, transfer_reverse4
    add	x9, x9, :lo12:transfer_reverse4
    b	.LBB4_18
.LBB4_14:                               // %bb.lanes8.i
    adrp	x9, transfer_reverse8
    add	x9, x9, :lo12:transfer_reverse8
    b	.LBB4_18
.LBB4_15:                               // %bb.lanes16.i
    adrp	x9, transfer_reverse16
    add	x9, x9, :lo12:transfer_reverse16
    b	.LBB4_18
.LBB4_16:                               // %bb.lanes32.i
    adrp	x9, transfer_reverse32
    add	x9, x9, :lo12:transfer_reverse32
    b	.LBB4_18
.LBB4_17:                               // %bb.invalid.i
    mov	x9, xzr
.LBB4_18:                               // %vector_reverse_indices.exit
    dup	v0.2d, x14
    dup	v1.2d, x8
    ldr	q19, [sp, #64]                  // 16-byte Reload
    dup	v2.2d, x9
    ldp	q18, q17, [sp, #80]             // 32-byte Folded Reload
    adrp	x1, transfer_shuffle
    add	x1, x1, :lo12:transfer_shuffle
    add	x2, x19, #2, lsl #12            // =8192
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
    mov	x3, xzr
    ushl	v2.2d, v2.2d, v20.2d
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v1.4s, v1.4s, v16.4s
    uzp1	v4.4s, v7.4s, v6.4s
    uzp1	v5.4s, v18.4s, v17.4s
    uzp1	v2.4s, v2.4s, v19.4s
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v1.8h, v4.8h, v1.8h
    uzp1	v2.8h, v5.8h, v2.8h
    xtn	v9.8b, v0.8h
    xtn	v0.8b, v1.8h
    xtn	v1.8b, v2.8h
    str	d9, [x19, #8200]
    str	d0, [x19, #8208]
    str	d1, [x19, #8216]
    bl	asmx_render
    mov	x25, x0
    adrp	x1, transfer_shuffled
    add	x1, x1, :lo12:transfer_shuffled
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x24
    mov	x3, xzr
    bl	asmx_render
    ldp	q20, q16, [sp, #48]             // 32-byte Folded Reload
    mov	x0, x25
    ldp	q7, q6, [sp, #80]               // 32-byte Folded Reload
.LBB4_19:                               // %bb.unpack
    dup	v0.2d, x24
    lsr	x8, x21, #8
    adrp	x1, transfer_unpack
    add	x1, x1, :lo12:transfer_unpack
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    str	d9, [x19, #8200]
    ushl	v1.2d, v0.2d, v6.2d
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v20.2d
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    uzp1	v0.4s, v0.4s, v3.4s
    mov	v2.b[0], w21
    uzp1	v0.8h, v1.8h, v0.8h
    mov	v2.b[1], w8
    xtn	v0.8b, v0.8h
    str	q2, [sp, #16]                   // 16-byte Spill
    str	d0, [x19, #8208]
    str	d2, [x19, #8216]
    bl	asmx_render
    ldr	x1, [sp, #216]                  // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_25
// %bb.20:                              // %next.325
    adrp	x8, .LCPI4_4
    lsr	x23, x21, #6
    mov	x25, x22
    ldr	q0, [x8, :lo12:.LCPI4_4]
    mov	x22, x28
    mov	x27, xzr
    mov	x28, xzr
    adrp	x24, transfer_slot
    add	x24, x24, :lo12:transfer_slot
    mov	w21, #8224                      // =0x2020
    adrp	x26, transfer_save
    add	x26, x26, :lo12:transfer_save
    str	q0, [sp]                        // 16-byte Spill
.LBB4_21:                               // %bb.word
                                        // =>This Inner Loop Header: Depth=1
    dup	v0.2d, x28
    ldp	q5, q1, [sp, #48]               // 32-byte Folded Reload
    add	x8, x19, #2, lsl #12            // =8192
    add	x0, x19, x21
    add	x2, x19, #2, lsl #12            // =8192
    mov	x1, x24
    mov	x3, x25
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #80]               // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp]                        // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    str	q0, [sp, #32]                   // 16-byte Spill
    str	d0, [x8]
    bl	asmx_render
    add	x0, x19, x21
    mov	x1, x22
    mov	x2, x20
    bl	asmx_write_register
    cbz	x0, .LBB4_25
// %bb.22:                              // %next.349
                                        //   in Loop: Header=BB4_21 Depth=1
    dup	v0.2d, x27
    ldp	q2, q1, [sp, #80]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #48]               // 32-byte Folded Reload
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    adrp	x1, transfer_extract
    add	x1, x1, :lo12:transfer_extract
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    mov	x3, xzr
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    str	d8, [x19, #8192]
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    ldp	q1, q2, [sp, #16]               // 32-byte Folded Reload
    str	d2, [x19, #8200]
    xtn	v0.8b, v0.8h
    str	d1, [x19, #8208]
    str	d0, [x19, #8216]
    bl	asmx_render
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x21
    mov	x1, x26
    bl	asmx_render
    ldr	x1, [sp, #216]                  // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_25
// %bb.23:                              // %next.391
                                        //   in Loop: Header=BB4_21 Depth=1
    add	x28, x28, #1
    add	x27, x27, #64
    cmp	x23, x28
    b.ne	.LBB4_21
// %bb.24:
    mov	w0, wzr
    b	.LBB4_26
.LBB4_25:
    mov	w0, #1                          // =0x1
.LBB4_26:                               // %common.ret
    .seh_startepilogue
    ldp	d8, d9, [sp, #200]              // 16-byte Folded Reload
    .seh_save_fregp	d8, 200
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
    add	sp, sp, #224
    .seh_stackalloc	224
    .seh_endepilogue
    ret
    .seh_endfunclet
    .section	.rdata,"dr"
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
    .text
    .seh_endproc
                                        // -- End function
    .def	asmx_send_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_send_vector:                       // @asmx_send_vector
.seh_proc asmx_send_vector
// %bb.0:                               // %entry
    sub	sp, sp, #240
    .seh_stackalloc	240
    stp	x19, x20, [sp, #144]            // 16-byte Folded Spill
    .seh_save_regp	x19, 144
    stp	x21, x22, [sp, #160]            // 16-byte Folded Spill
    .seh_save_regp	x21, 160
    stp	x23, x24, [sp, #176]            // 16-byte Folded Spill
    .seh_save_regp	x23, 176
    stp	x25, x26, [sp, #192]            // 16-byte Folded Spill
    .seh_save_regp	x25, 192
    stp	x27, x28, [sp, #208]            // 16-byte Folded Spill
    .seh_save_regp	x27, 208
    str	x30, [sp, #224]                 // 8-byte Spill
    .seh_save_reg	x30, 224
    str	d8, [sp, #232]                  // 8-byte Spill
    .seh_save_freg	d8, 232
    .seh_endprologue
    ldrb	w21, [x4]
    mov	x23, x6
    mov	x19, x5
    mov	x24, x3
    mov	x25, x1
    mov	x22, x0
    cmp	w21, #3
    b.ne	.LBB5_2
// %bb.1:                               // %bb.n64_send
    mov	x0, x22
    mov	x1, x25
    mov	x3, x24
    mov	x5, x19
    mov	x6, x23
    .seh_startepilogue
    ldr	d8, [sp, #232]                  // 8-byte Reload
    .seh_save_freg	d8, 232
    ldr	x30, [sp, #224]                 // 8-byte Reload
    .seh_save_reg	x30, 224
    ldp	x27, x28, [sp, #208]            // 16-byte Folded Reload
    .seh_save_regp	x27, 208
    ldp	x25, x26, [sp, #192]            // 16-byte Folded Reload
    .seh_save_regp	x25, 192
    ldp	x23, x24, [sp, #176]            // 16-byte Folded Reload
    .seh_save_regp	x23, 176
    ldp	x21, x22, [sp, #160]            // 16-byte Folded Reload
    .seh_save_regp	x21, 160
    ldp	x19, x20, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x19, 144
    add	sp, sp, #240
    .seh_stackalloc	240
    .seh_endepilogue
    b	asmx_send_n64_vector
.LBB5_2:                                // %next.434
    mov	x0, x25
    mov	x20, x2
    bl	asmx_is_identifier
    cbz	x0, .LBB5_7
// %bb.3:                               // %next.439
    cmp	x22, #12
    ccmp	w21, #1, #0, ls
    b.eq	.LBB5_5
// %bb.4:                               // %bb.native.i
    mov	x0, x22
    bl	asmx_llvm_type
    str	x0, [sp, #8]                    // 8-byte Spill
    b	.LBB5_6
.LBB5_5:
    adrp	x8, transfer_i128
    add	x8, x8, :lo12:transfer_i128
    str	x8, [sp, #8]                    // 8-byte Spill
.LBB5_6:                                // %vector_transfer_type.exit
    movi	v0.2d, #0000000000000000
    cmp	x22, #12
    mov	w8, #128                        // =0x80
    mov	w9, #256                        // =0x100
    mov	w27, #8224                      // =0x2020
    adrp	x1, transfer_slot
    add	x1, x1, :lo12:transfer_slot
    csel	x28, x9, x8, hi
    ldr	x8, [x24, #8]
    add	x0, x19, x27
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x25
    str	x8, [sp, #56]                   // 8-byte Spill
    mov	w26, #12320                     // =0x3020
    str	d0, [x19, #8192]
    bl	asmx_render
    add	x0, x19, x27
    add	x1, x19, x26
    mov	x2, x24
    mov	x3, x23
    bl	asmx_read_operand
    cbz	w0, .LBB5_9
.LBB5_7:
    mov	w0, #1                          // =0x1
.LBB5_8:                                // %common.ret
    .seh_startepilogue
    ldr	d8, [sp, #232]                  // 8-byte Reload
    .seh_save_freg	d8, 232
    ldr	x30, [sp, #224]                 // 8-byte Reload
    .seh_save_reg	x30, 224
    ldp	x27, x28, [sp, #208]            // 16-byte Folded Reload
    .seh_save_regp	x27, 208
    ldp	x25, x26, [sp, #192]            // 16-byte Folded Reload
    .seh_save_regp	x25, 192
    ldp	x23, x24, [sp, #176]            // 16-byte Folded Reload
    .seh_save_regp	x23, 176
    ldp	x21, x22, [sp, #160]            // 16-byte Folded Reload
    .seh_save_regp	x21, 160
    ldp	x19, x20, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x19, 144
    add	sp, sp, #240
    .seh_stackalloc	240
    .seh_endepilogue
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
    adrp	x1, transfer_place
    add	x1, x1, :lo12:transfer_place
    stp	q4, q3, [sp, #80]               // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    add	x2, x19, #2, lsl #12            // =8192
    stp	q2, q1, [sp, #112]              // 32-byte Folded Spill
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
    mov	w8, #12320                      // =0x3020
    xtn	v8.8b, v0.8h
    add	x3, x19, x8
    str	d1, [x19, #8200]
    str	d1, [x19, #8216]
    str	q2, [sp, #32]                   // 16-byte Spill
    str	d2, [x19, #8208]
    str	d8, [x19, #8192]
    bl	asmx_render
    movi	v0.2d, #0xffffffffffffffff
    adrp	x1, transfer_first
    add	x1, x1, :lo12:transfer_first
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    str	d0, [x19, #8216]
    bl	asmx_render
    ldr	x1, [sp, #56]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_7
// %bb.10:                              // %bb.word.preheader
    adrp	x8, .LCPI5_4
    str	x28, [sp]                       // 8-byte Spill
    lsr	x28, x28, #6
    ldr	q0, [x8, :lo12:.LCPI5_4]
    mov	w26, #1                         // =0x1
    mov	w20, #64                        // =0x40
    str	q0, [sp, #16]                   // 16-byte Spill
.LBB5_11:                               // %bb.word
                                        // =>This Inner Loop Header: Depth=1
    dup	v0.2d, x26
    ldp	q5, q1, [sp, #80]               // 32-byte Folded Reload
    add	x8, x19, #2, lsl #12            // =8192
    add	x0, x19, x27
    add	x2, x19, #2, lsl #12            // =8192
    adrp	x1, transfer_slot
    add	x1, x1, :lo12:transfer_slot
    mov	x3, x25
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #112]              // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp, #16]                   // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    str	q0, [sp, #64]                   // 16-byte Spill
    str	d0, [x8]
    bl	asmx_render
    add	x0, x19, x27
    mov	w27, #12320                     // =0x3020
    mov	x2, x24
    add	x1, x19, x27
    mov	x3, x23
    bl	asmx_read_operand
    cbnz	w0, .LBB5_7
// %bb.12:                              // %next.481
                                        //   in Loop: Header=BB5_11 Depth=1
    dup	v0.2d, x20
    ldp	q2, q1, [sp, #112]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #80]               // 32-byte Folded Reload
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x19, x27
    mov	x0, x19
    adrp	x1, transfer_place
    add	x1, x1, :lo12:transfer_place
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    str	d8, [x19, #8192]
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    ldr	q1, [sp, #64]                   // 16-byte Reload
    str	d1, [x19, #8200]
    ldr	q1, [sp, #32]                   // 16-byte Reload
    xtn	v0.8b, v0.8h
    str	d1, [x19, #8208]
    str	d0, [x19, #8216]
    bl	asmx_render
    sub	x26, x26, #1
    ldp	q2, q1, [sp, #112]              // 32-byte Folded Reload
    dup	v0.2d, x26
    ldp	q4, q3, [sp, #80]               // 32-byte Folded Reload
    add	x2, x19, #2, lsl #12            // =8192
    adrp	x1, transfer_merge
    add	x1, x1, :lo12:transfer_merge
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
    bl	asmx_render
    ldr	x1, [sp, #56]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_7
// %bb.13:                              // %next.533
                                        //   in Loop: Header=BB5_11 Depth=1
    add	x26, x26, #2
    add	x20, x20, #64
    mov	w27, #8224                      // =0x2020
    cmp	x26, x28
    b.ne	.LBB5_11
// %bb.14:                              // %next.540
    ldp	x9, x23, [sp]                   // 16-byte Folded Reload
    movi	v0.2d, #0000000000000000
    mov	w8, #-1                         // =0xffffffff
    ldr	q1, [sp, #32]                   // 16-byte Reload
    cmp	w21, #2
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    str	d8, [x19, #8192]
    add	x8, x8, x9, lsr #6
    adrp	x9, transfer_out_raw
    add	x9, x9, :lo12:transfer_out_raw
    mov	x3, x23
    str	d1, [x19, #8200]
    mov	v0.b[0], w8
    adrp	x8, transfer_out
    add	x8, x8, :lo12:transfer_out
    csel	x1, x9, x8, eq
    str	d0, [x19, #8208]
    bl	asmx_render
    ldr	x20, [sp, #56]                  // 8-byte Reload
    cmp	w21, #2
    b.ne	.LBB5_23
// %bb.15:                              // %next.570
    sub	x8, x22, #7
    cmp	x8, #11
    b.hi	.LBB5_21
// %bb.16:                              // %next.570
    adrp	x9, .LJTI5_0
    add	x9, x9, :lo12:.LJTI5_0
    adr	x10, .LBB5_17
    ldrb	w11, [x9, x8]
    add	x10, x10, x11, lsl #2
    ldp	q6, q5, [sp, #112]              // 32-byte Folded Reload
    ldp	q16, q7, [sp, #80]              // 32-byte Folded Reload
    adrp	x8, transfer_reverse2
    add	x8, x8, :lo12:transfer_reverse2
    br	x10
.LBB5_17:                               // %bb.lanes4.i
    adrp	x8, transfer_reverse4
    add	x8, x8, :lo12:transfer_reverse4
    b	.LBB5_22
.LBB5_18:                               // %bb.lanes8.i
    adrp	x8, transfer_reverse8
    add	x8, x8, :lo12:transfer_reverse8
    b	.LBB5_22
.LBB5_19:                               // %bb.lanes16.i
    adrp	x8, transfer_reverse16
    add	x8, x8, :lo12:transfer_reverse16
    b	.LBB5_22
.LBB5_20:                               // %bb.lanes32.i
    adrp	x8, transfer_reverse32
    add	x8, x8, :lo12:transfer_reverse32
    b	.LBB5_22
.LBB5_21:                               // %bb.invalid.i
    ldp	q6, q5, [sp, #112]              // 32-byte Folded Reload
    mov	x8, xzr
    ldp	q16, q7, [sp, #80]              // 32-byte Folded Reload
.LBB5_22:                               // %vector_reverse_indices.exit
    dup	v0.2d, x23
    dup	v1.2d, x8
    adrp	x1, transfer_out_shuffle
    add	x1, x1, :lo12:transfer_out_shuffle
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
    bl	asmx_render
.LBB5_23:                               // %bb.complete
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB5_8
    .seh_endfunclet
    .section	.rdata,"dr"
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
    .text
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	transfer_i128                   // @transfer_i128
transfer_i128:
    .asciz	"i128"

    .globl	transfer_linux                  // @transfer_linux
transfer_linux:
    .asciz	"linux-"

    .globl	transfer_x64                    // @transfer_x64
transfer_x64:
    .asciz	"x86_64-"

    .globl	transfer_arm                    // @transfer_arm
transfer_arm:
    .asciz	"aarch64-"

    .globl	transfer_riscv                  // @transfer_riscv
transfer_riscv:
    .asciz	"riscv64-"

    .globl	transfer_loong                  // @transfer_loong
transfer_loong:
    .asciz	"loongarch64-"

    .globl	transfer_s390                   // @transfer_s390
transfer_s390:
    .asciz	"s390x-"

    .globl	transfer_power_le               // @transfer_power_le
transfer_power_le:
    .asciz	"powerpc64le-"

    .globl	transfer_avx_cpu                // @transfer_avx_cpu
transfer_avx_cpu:
    .asciz	"haswell"

    .globl	transfer_s390_cpu               // @transfer_s390_cpu
transfer_s390_cpu:
    .asciz	"z13"

    .globl	transfer_power_cpu              // @transfer_power_cpu
transfer_power_cpu:
    .asciz	"pwr8"

    .globl	transfer_reverse2               // @transfer_reverse2
transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	transfer_reverse4               // @transfer_reverse4
transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_reverse8               // @transfer_reverse8
transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_reverse16              // @transfer_reverse16
transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_reverse32              // @transfer_reverse32
transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_slot                   // @transfer_slot
transfer_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	transfer_load                   // @transfer_load
transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"

    .globl	transfer_loaded                 // @transfer_loaded
transfer_loaded:
    .asciz	"%vecload.#0"

    .globl	transfer_shuffle                // @transfer_shuffle
transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"

    .globl	transfer_shuffled               // @transfer_shuffled
transfer_shuffled:
    .asciz	"%vecrev.#0"

    .globl	transfer_unpack                 // @transfer_unpack
transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"

    .globl	transfer_extract                // @transfer_extract
transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"

    .globl	transfer_save                   // @transfer_save
transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"

    .globl	transfer_place                  // @transfer_place
transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"

    .globl	transfer_first                  // @transfer_first
transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"

    .globl	transfer_merge                  // @transfer_merge
transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"

    .globl	transfer_out                    // @transfer_out
transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	transfer_out_raw                // @transfer_out_raw
transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	transfer_out_shuffle            // @transfer_out_shuffle
transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"

