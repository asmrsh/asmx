    .file	"<stdin>"
    .text
    .globl	sparc_register                  // -- Begin function sparc_register
    .p2align	2
    .type	sparc_register,@function
sparc_register:                         // @sparc_register
// %bb.0:                               // %entry
    ldrb	w8, [x0]
    cmp	w8, #37
    b.ne	.LBB0_3
// %bb.1:                               // %next.7
    ldrb	w8, [x0, #3]
    cbnz	w8, .LBB0_3
// %bb.2:                               // %next.15
    ldrb	w9, [x0, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.ls	.LBB0_4
.LBB0_3:                                // %bb.invalid
    mov	x0, xzr
    ret
.LBB0_4:                                // %next.21
    ldrb	w10, [x0, #1]
    cmp	w10, #107
    b.gt	.LBB0_9
// %bb.5:                               // %next.21
    cmp	w10, #103
    b.eq	.LBB0_13
// %bb.6:                               // %next.21
    cmp	w10, #105
    b.ne	.LBB0_3
// %bb.7:                               // %bb.incoming
    cmp	w9, #53
    ccmp	x1, #0, #4, ls
    b.eq	.LBB0_3
// %bb.8:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB0_18
.LBB0_9:                                // %next.21
    cmp	w10, #108
    b.eq	.LBB0_16
// %bb.10:                              // %next.21
    cmp	w10, #111
    b.ne	.LBB0_3
// %bb.11:                              // %bb.outgoing
    cmp	w9, #53
    b.hi	.LBB0_3
// %bb.12:                              // %next.50
    adrp	x9, :got:sparc_window_out
    adrp	x10, :got:sparc_out
    cmp	x1, #0
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    ldr	x10, [x10, :got_lo12:sparc_out]
    csel	x9, x10, x9, eq
    b	.LBB0_18
.LBB0_13:                               // %bb.global
    cbz	x8, .LBB0_19
// %bb.14:                              // %bb.global
    cmp	x8, #1
    b.ne	.LBB0_3
// %bb.15:
    adrp	x0, :got:sparc_g1
    ldr	x0, [x0, :got_lo12:sparc_g1]
    ret
.LBB0_16:                               // %bb.local
    cbz	x1, .LBB0_3
// %bb.17:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB0_18:                               // %bb.selected
    lsl	x8, x8, #3
    add	x0, x9, x8
    ret
.LBB0_19:                               // %bb.zero
    adrp	x0, :got:sparc_zero
    ldr	x0, [x0, :got_lo12:sparc_zero]
    ret
.Lfunc_end0:
    .size	sparc_register, .Lfunc_end0-sparc_register
                                        // -- End function
    .globl	sparc_operand                   // -- Begin function sparc_operand
    .p2align	2
    .type	sparc_operand,@function
sparc_operand:                          // @sparc_operand
    .cfi_startproc
// %bb.0:                               // %entry
    ldrb	w8, [x0]
    cmp	w8, #37
    b.ne	.LBB1_4
// %bb.1:                               // %next.7.i
    ldrb	w8, [x0, #3]
    cbnz	w8, .LBB1_3
// %bb.2:                               // %next.15.i
    ldrb	w9, [x0, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.ls	.LBB1_5
.LBB1_3:                                // %bb.invalid.i
    mov	x0, xzr
    ret
.LBB1_4:                                // %next.71
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x1, x2
    mov	x19, x0
    bl	asmx_literal
    cmp	x0, #0
    csel	x0, xzr, x19, eq
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB1_5:                                // %next.21.i
    ldrb	w10, [x0, #1]
    cmp	w10, #107
    b.gt	.LBB1_10
// %bb.6:                               // %next.21.i
    cmp	w10, #103
    b.eq	.LBB1_14
// %bb.7:                               // %next.21.i
    cmp	w10, #105
    b.ne	.LBB1_3
// %bb.8:                               // %bb.incoming.i
    cmp	w9, #53
    ccmp	x1, #0, #4, ls
    b.eq	.LBB1_3
// %bb.9:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB1_19
.LBB1_10:                               // %next.21.i
    cmp	w10, #108
    b.eq	.LBB1_17
// %bb.11:                              // %next.21.i
    cmp	w10, #111
    b.ne	.LBB1_3
// %bb.12:                              // %bb.outgoing.i
    cmp	w9, #53
    b.hi	.LBB1_3
// %bb.13:                              // %next.50.i
    adrp	x9, :got:sparc_window_out
    adrp	x10, :got:sparc_out
    cmp	x1, #0
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    ldr	x10, [x10, :got_lo12:sparc_out]
    csel	x9, x10, x9, eq
    b	.LBB1_19
.LBB1_14:                               // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB1_20
// %bb.15:                              // %bb.global.i
    cbnz	x8, .LBB1_3
// %bb.16:                              // %bb.zero.i
    adrp	x0, :got:sparc_zero
    ldr	x0, [x0, :got_lo12:sparc_zero]
    ret
.LBB1_17:                               // %bb.local.i
    cbz	x1, .LBB1_3
// %bb.18:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB1_19:                               // %bb.selected.i
    lsl	x8, x8, #3
    add	x0, x9, x8
    ret
.LBB1_20:
    adrp	x0, :got:sparc_g1
    ldr	x0, [x0, :got_lo12:sparc_g1]
    ret
.Lfunc_end1:
    .size	sparc_operand, .Lfunc_end1-sparc_operand
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function sparc_memory_address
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
    .globl	sparc_memory_address
    .p2align	2
    .type	sparc_memory_address,@function
sparc_memory_address:                   // @sparc_memory_address
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov	x8, x0
    ldr	x0, [x0]
    cmp	x1, #1
    mov	x10, x0
    ldrb	w9, [x0, #3]!
    b.ne	.LBB2_8
// %bb.1:                               // %next.100
    ands	w8, w9, #0xff
    b.eq	.LBB2_30
// %bb.2:                               // %next.100
    cmp	w8, #45
    b.eq	.LBB2_4
// %bb.3:                               // %next.100
    cmp	w8, #43
    b.ne	.LBB2_104
.LBB2_4:                                // %next.111
    ldrb	w8, [x10]
    fmov	s0, w9
    strb	wzr, [x10, #3]
    cmp	w8, #37
    b.ne	.LBB2_6
// %bb.5:                               // %next.15.i
    ldrb	w11, [x10, #2]
    sub	x8, x11, #48
    cmp	x8, #7
    b.ls	.LBB2_39
.LBB2_6:                                // %bb.invalid.i
    mov	x19, xzr
.LBB2_7:                                // %sparc_register.exit
    str	b0, [x0]
    b	.LBB2_15
.LBB2_8:                                // %bb.spaced
    ldrb	w11, [x10]
    cmp	w11, #37
    b.ne	.LBB2_11
// %bb.9:                               // %next.7.i105
    tst	w9, #0xff
    b.ne	.LBB2_11
// %bb.10:                              // %next.15.i113
    ldrb	w11, [x10, #2]
    sub	x9, x11, #48
    cmp	x9, #7
    b.ls	.LBB2_45
.LBB2_11:                               // %bb.invalid.i103
    mov	x19, xzr
.LBB2_12:                               // %sparc_register.exit138
    ldr	x0, [x8, #8]
    ldrb	w9, [x0]
    cmp	w9, #45
    b.eq	.LBB2_14
// %bb.13:                              // %sparc_register.exit138
    cmp	w9, #43
    b.ne	.LBB2_104
.LBB2_14:                               // %next.147
    cmp	x1, #2
    b.ne	.LBB2_26
.LBB2_15:                               // %bb.displacement
    and	w8, w9, #0xff
    cmp	w8, #43
    b.ne	.LBB2_52
// %bb.16:                              // %bb.displacement
    mov	x8, x0
    ldrb	w9, [x8, #1]!
    cmp	w9, #37
    b.ne	.LBB2_52
// %bb.17:
    mov	x0, x8
.LBB2_18:                               // %next.7.i144
    ldrb	w8, [x0, #3]
    cbnz	w8, .LBB2_104
// %bb.19:                              // %next.15.i152
    ldrb	w9, [x0, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	.LBB2_104
// %bb.20:                              // %next.21.i159
    ldrb	w10, [x0, #1]
    mov	x0, xzr
    cmp	w10, #107
    b.gt	.LBB2_65
// %bb.21:                              // %next.21.i159
    cmp	w10, #103
    b.eq	.LBB2_81
// %bb.22:                              // %next.21.i159
    cmp	w10, #105
    b.ne	.LBB2_105
// %bb.23:                              // %bb.incoming.i171
    mov	x0, xzr
    cbz	x2, .LBB2_105
// %bb.24:                              // %bb.incoming.i171
    cmp	w9, #53
    b.hi	.LBB2_105
// %bb.25:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB2_86
.LBB2_26:                               // %next.151
    ldrb	w10, [x0, #1]
    cbnz	w10, .LBB2_104
// %bb.27:                              // %next.155
    ldr	x0, [x8, #16]
    cmp	w9, #45
    b.ne	.LBB2_51
// %bb.28:                              // %next.159
    mov	x1, x3
    mov	x20, x3
    bl	asmx_literal
    cbz	x0, .LBB2_105
// %bb.29:                              // %next.166
    ldr	x8, [x20]
    mov	x3, x20
    neg	x8, x8
    b	.LBB2_54
.LBB2_30:                               // %bb.bare
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	.LBB2_104
// %bb.31:                              // %next.7.i66
    tst	w9, #0xff
    b.ne	.LBB2_104
// %bb.32:                              // %next.15.i74
    ldrb	w9, [x10, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	.LBB2_104
// %bb.33:                              // %next.21.i81
    ldrb	w10, [x10, #1]
    mov	x0, xzr
    cmp	w10, #107
    b.gt	.LBB2_90
// %bb.34:                              // %next.21.i81
    cmp	w10, #103
    b.eq	.LBB2_97
// %bb.35:                              // %next.21.i81
    cmp	w10, #105
    b.ne	.LBB2_105
// %bb.36:                              // %bb.incoming.i93
    mov	x0, xzr
    cbz	x2, .LBB2_105
// %bb.37:                              // %bb.incoming.i93
    cmp	w9, #53
    b.hi	.LBB2_105
// %bb.38:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB2_102
.LBB2_39:                               // %next.21.i
    ldrb	w10, [x10, #1]
    cmp	w10, #107
    b.gt	.LBB2_57
// %bb.40:                              // %next.21.i
    cmp	w10, #103
    b.eq	.LBB2_69
// %bb.41:                              // %next.21.i
    cmp	w10, #105
    b.ne	.LBB2_6
// %bb.42:                              // %bb.incoming.i
    cbz	x2, .LBB2_6
// %bb.43:                              // %bb.incoming.i
    cmp	w11, #53
    b.hi	.LBB2_6
// %bb.44:
    adrp	x10, :got:sparc_out
    ldr	x10, [x10, :got_lo12:sparc_out]
    b	.LBB2_74
.LBB2_45:                               // %next.21.i120
    ldrb	w10, [x10, #1]
    cmp	w10, #107
    b.gt	.LBB2_61
// %bb.46:                              // %next.21.i120
    cmp	w10, #103
    b.eq	.LBB2_75
// %bb.47:                              // %next.21.i120
    cmp	w10, #105
    b.ne	.LBB2_11
// %bb.48:                              // %bb.incoming.i132
    cbz	x2, .LBB2_11
// %bb.49:                              // %bb.incoming.i132
    cmp	w11, #53
    b.hi	.LBB2_11
// %bb.50:
    adrp	x10, :got:sparc_out
    ldr	x10, [x10, :got_lo12:sparc_out]
    b	.LBB2_80
.LBB2_51:                               // %bb.index_operand
    ldrb	w8, [x0]
    cmp	w8, #37
    b.eq	.LBB2_18
.LBB2_52:                               // %bb.immediate
    mov	x1, x3
    mov	x20, x3
    bl	asmx_literal
    cbz	x0, .LBB2_105
// %bb.53:                              // %next.189
    ldr	x8, [x20]
    mov	x3, x20
.LBB2_54:                               // %bb.number_range
    sub	x9, x8, #1, lsl #12             // =4096
    cmn	x9, #2, lsl #12                 // =8192
    b.lo	.LBB2_104
// %bb.55:                              // %next.213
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
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x3, #24]
    cbz	x19, .LBB2_104
// %bb.56:
    mov	w0, #2                          // =0x2
    mov	w9, #16                         // =0x10
    b	.LBB2_89
.LBB2_57:                               // %next.21.i
    cmp	w10, #108
    b.eq	.LBB2_72
// %bb.58:                              // %next.21.i
    cmp	w10, #111
    b.ne	.LBB2_6
// %bb.59:                              // %bb.outgoing.i
    cmp	w11, #53
    b.hi	.LBB2_6
// %bb.60:                              // %next.50.i
    adrp	x10, :got:sparc_window_out
    adrp	x11, :got:sparc_out
    cmp	x2, #0
    ldr	x10, [x10, :got_lo12:sparc_window_out]
    ldr	x11, [x11, :got_lo12:sparc_out]
    csel	x10, x11, x10, eq
    b	.LBB2_74
.LBB2_61:                               // %next.21.i120
    cmp	w10, #108
    b.eq	.LBB2_78
// %bb.62:                              // %next.21.i120
    cmp	w10, #111
    b.ne	.LBB2_11
// %bb.63:                              // %bb.outgoing.i122
    cmp	w11, #53
    b.hi	.LBB2_11
// %bb.64:                              // %next.50.i124
    adrp	x10, :got:sparc_window_out
    adrp	x11, :got:sparc_out
    cmp	x2, #0
    ldr	x10, [x10, :got_lo12:sparc_window_out]
    ldr	x11, [x11, :got_lo12:sparc_out]
    csel	x10, x11, x10, eq
    b	.LBB2_80
.LBB2_65:                               // %next.21.i159
    cmp	w10, #108
    b.eq	.LBB2_84
// %bb.66:                              // %next.21.i159
    cmp	w10, #111
    b.ne	.LBB2_105
// %bb.67:                              // %bb.outgoing.i161
    cmp	w9, #53
    b.hi	.LBB2_104
// %bb.68:                              // %next.50.i163
    adrp	x9, :got:sparc_window_out
    adrp	x10, :got:sparc_out
    cmp	x2, #0
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    ldr	x10, [x10, :got_lo12:sparc_out]
    csel	x9, x10, x9, eq
    b	.LBB2_86
.LBB2_69:                               // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB2_94
// %bb.70:                              // %bb.global.i
    cbnz	x8, .LBB2_6
// %bb.71:                              // %bb.zero.i
    adrp	x19, :got:sparc_zero
    ldr	x19, [x19, :got_lo12:sparc_zero]
    b	.LBB2_7
.LBB2_72:                               // %bb.local.i
    cbz	x2, .LBB2_6
// %bb.73:
    adrp	x10, :got:sparc_local
    ldr	x10, [x10, :got_lo12:sparc_local]
.LBB2_74:                               // %bb.selected.i
    lsl	x8, x8, #3
    add	x19, x10, x8
    b	.LBB2_7
.LBB2_75:                               // %bb.global.i136
    cmp	x9, #1
    b.eq	.LBB2_95
// %bb.76:                              // %bb.global.i136
    cbnz	x9, .LBB2_11
// %bb.77:                              // %bb.zero.i137
    adrp	x19, :got:sparc_zero
    ldr	x19, [x19, :got_lo12:sparc_zero]
    b	.LBB2_12
.LBB2_78:                               // %bb.local.i130
    cbz	x2, .LBB2_11
// %bb.79:
    adrp	x10, :got:sparc_local
    ldr	x10, [x10, :got_lo12:sparc_local]
.LBB2_80:                               // %bb.selected.i127
    lsl	x9, x9, #3
    add	x19, x10, x9
    b	.LBB2_12
.LBB2_81:                               // %bb.global.i175
    cmp	x8, #1
    b.eq	.LBB2_96
// %bb.82:                              // %bb.global.i175
    cbnz	x8, .LBB2_104
// %bb.83:                              // %bb.zero.i176
    adrp	x8, :got:sparc_zero
    ldr	x8, [x8, :got_lo12:sparc_zero]
    mov	x0, xzr
    cbnz	x8, .LBB2_87
    b	.LBB2_105
.LBB2_84:                               // %bb.local.i169
    cbz	x2, .LBB2_104
// %bb.85:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB2_86:                               // %bb.selected.i166
    lsl	x8, x8, #3
    add	x8, x9, x8
    mov	x0, xzr
    cbz	x8, .LBB2_105
.LBB2_87:                               // %sparc_register.exit177
    cbz	x19, .LBB2_105
.LBB2_88:                               // %next.224
    adrp	x9, .LCPI2_0
    dup	v0.2d, x19
    adrp	x10, .LCPI2_1
    adrp	x11, .LCPI2_2
    ldr	q1, [x9, :lo12:.LCPI2_0]
    adrp	x9, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    ldr	q3, [x11, :lo12:.LCPI2_2]
    ldr	q4, [x9, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w0, #1                          // =0x1
    mov	w9, #24                         // =0x18
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x19, x8
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x3, #16]
.LBB2_89:                               // %common.ret.sink.split
    adrp	x8, .LCPI2_0
    dup	v0.2d, x19
    adrp	x10, .LCPI2_1
    adrp	x11, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    ldr	q3, [x11, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x3, x9]
    b	.LBB2_105
.LBB2_90:                               // %next.21.i81
    cmp	w10, #108
    b.eq	.LBB2_100
// %bb.91:                              // %next.21.i81
    cmp	w10, #111
    b.ne	.LBB2_105
// %bb.92:                              // %bb.outgoing.i83
    cmp	w9, #53
    b.hi	.LBB2_104
// %bb.93:                              // %next.50.i85
    adrp	x9, :got:sparc_window_out
    adrp	x10, :got:sparc_out
    cmp	x2, #0
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    ldr	x10, [x10, :got_lo12:sparc_out]
    csel	x9, x10, x9, eq
    b	.LBB2_102
.LBB2_94:
    adrp	x19, :got:sparc_g1
    ldr	x19, [x19, :got_lo12:sparc_g1]
    b	.LBB2_7
.LBB2_95:
    adrp	x19, :got:sparc_g1
    ldr	x19, [x19, :got_lo12:sparc_g1]
    b	.LBB2_12
.LBB2_96:
    adrp	x8, :got:sparc_g1
    ldr	x8, [x8, :got_lo12:sparc_g1]
    mov	x0, xzr
    cbnz	x8, .LBB2_87
    b	.LBB2_105
.LBB2_97:                               // %bb.global.i97
    cmp	x8, #1
    b.eq	.LBB2_106
// %bb.98:                              // %bb.global.i97
    cbnz	x8, .LBB2_104
// %bb.99:                              // %bb.zero.i98
    adrp	x8, :got:sparc_zero
    ldr	x8, [x8, :got_lo12:sparc_zero]
    mov	x19, x8
    b	.LBB2_88
.LBB2_100:                              // %bb.local.i91
    cbz	x2, .LBB2_104
// %bb.101:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB2_102:                              // %sparc_register.exit99
    lsl	x8, x8, #3
    adds	x19, x9, x8
    b.eq	.LBB2_104
// %bb.103:
    adrp	x8, :got:sparc_zero
    ldr	x8, [x8, :got_lo12:sparc_zero]
    b	.LBB2_88
.LBB2_104:
    mov	x0, xzr
.LBB2_105:                              // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.LBB2_106:
    adrp	x19, :got:sparc_g1
    adrp	x8, :got:sparc_zero
    ldr	x19, [x19, :got_lo12:sparc_g1]
    ldr	x8, [x8, :got_lo12:sparc_zero]
    b	.LBB2_88
.Lfunc_end2:
    .size	sparc_memory_address, .Lfunc_end2-sparc_memory_address
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function sparc_memory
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
    .globl	sparc_memory
    .p2align	2
    .type	sparc_memory,@function
sparc_memory:                           // @sparc_memory
    .cfi_startproc
// %bb.0:                               // %entry
    sub	x8, x3, #9
    cmn	x8, #3
    b.hs	.LBB3_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB3_2:                                // %next.246
    sub	sp, sp, #176
    str	d8, [sp, #64]                   // 8-byte Spill
    stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #96]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #112]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #128]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 176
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
    mov	x19, x1
    str	x0, [sp, #48]                   // 8-byte Spill
    ldr	x24, [x2]
    adrp	x1, :got:sparc_memory_ops
    mov	x23, x2
    mov	w2, #7                          // =0x7
    ldr	x1, [x1, :got_lo12:sparc_memory_ops]
    mov	x0, x24
    mov	x21, x4
    mov	x22, x3
    bl	asmx_x86_find
    cbz	x0, .LBB3_7
// %bb.3:                               // %next.291
    ldrb	w28, [x0, #6]
    lsl	x26, x22, #3
    mov	w8, #8                          // =0x8
    ldrb	w25, [x0, #5]
    cmp	x28, #2
    sub	x20, x26, #8
    cset	w29, lo
    cmp	w28, #2
    csel	x8, x20, x8, lo
    ldr	x27, [x8, x23]
    ldrb	w8, [x27]
    cmp	w8, #37
    b.ne	.LBB3_6
// %bb.4:                               // %next.7.i
    ldrb	w8, [x27, #3]
    cbnz	w8, .LBB3_6
// %bb.5:                               // %next.15.i
    ldrb	w9, [x27, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.ls	.LBB3_23
.LBB3_6:                                // %bb.single_operand
    adrp	x8, :got:sparc_st
    adrp	x9, :got:sparc_ld
    cmp	w28, #2
    ldr	x8, [x8, :got_lo12:sparc_st]
    ldr	x9, [x9, :got_lo12:sparc_ld]
    mov	x0, x24
    csel	x1, x9, x8, lo
    bl	asmx_streq
    cbnz	x0, .LBB3_12
    b	.LBB3_52
.LBB3_7:                                // %bb.double_memory
    adrp	x1, :got:sparc_ldd
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:sparc_ldd]
    bl	asmx_streq
    cmp	x0, #0
    cset	w29, ne
    cbz	x0, .LBB3_9
// %bb.8:
    mov	x28, xzr
    b	.LBB3_11
.LBB3_9:                                // %next.269
    adrp	x1, :got:sparc_std
    mov	x20, x0
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:sparc_std]
    bl	asmx_streq
    cbz	x0, .LBB3_52
// %bb.10:
    mov	w28, #2                         // =0x2
    mov	x0, x20
.LBB3_11:                               // %bb.direction.thread
    lsl	x26, x22, #3
    cmp	x0, #0
    mov	w8, #8                          // =0x8
    mov	w25, #64                        // =0x40
    sub	x20, x26, #8
    csel	x8, x20, x8, ne
    ldr	x27, [x8, x23]
.LBB3_12:                               // %bb.float_operand
    mov	x0, x27
    mov	x1, x25
    mov	x2, x19
    mov	x27, x25
    bl	asmx_sparc_fp_register
    cmn	x0, #1
    b.eq	.LBB3_51
// %bb.13:                              // %next.333
    adrp	x25, :got:sparc_float_memory_value
    mov	x24, x0
    ldr	x25, [x25, :got_lo12:sparc_float_memory_value]
    tbz	w29, #0, .LBB3_15
// %bb.14:
    ldr	x0, [sp, #48]                   // 8-byte Reload
    mov	w29, #1                         // =0x1
    b	.LBB3_16
.LBB3_15:                               // %next.336
    ldr	x0, [sp, #48]                   // 8-byte Reload
    mov	x1, x19
    mov	x2, x24
    mov	x3, x27
    mov	x4, x25
    bl	asmx_sparc_float_read
    mov	w29, wzr
.LBB3_16:                               // %bb.operands
    sub	x8, x26, #16
    cmp	w29, #0
    mov	w9, #16                         // =0x10
    csel	x8, x8, x9, ne
    sub	x9, x26, #24
    mov	w11, #8                         // =0x8
    ldr	x8, [x8, x23]
    csel	x9, x9, x20, ne
    ldrb	w10, [x8]
    mov	w8, #24                         // =0x18
    csel	x8, x11, x8, ne
    cmp	w10, #44
    b.ne	.LBB3_51
// %bb.17:                              // %next.369
    ldr	x10, [x8, x23]
    ldrb	w10, [x10]
    cmp	w10, #91
    b.ne	.LBB3_51
// %bb.18:                              // %next.378
    ldr	x9, [x9, x23]
    ldrb	w9, [x9]
    cmp	w9, #93
    b.ne	.LBB3_51
// %bb.19:                              // %next.387
    add	x8, x23, x8
    mov	x20, x0
    sub	x1, x22, #5
    add	x0, x8, #8
    mov	x2, x21
    mov	x3, x19
    bl	sparc_memory_address
    cbz	x0, .LBB3_52
// %bb.20:                              // %next.405
    mov	x8, x0
    tbz	w28, #1, .LBB3_39
// %bb.21:                              // %next.405
    cmp	x27, #8
    mov	x0, x20
    b.eq	.LBB3_40
// %bb.22:                              // %next.414
    mov	x1, x19
    mov	x2, x25
    mov	x3, x27
    mov	x20, x8
    bl	asmx_native_byte_swap
    adrp	x25, :got:sparc_endian_value
    mov	x8, x20
    ldr	x25, [x25, :got_lo12:sparc_endian_value]
    b	.LBB3_40
.LBB3_23:                               // %next.21.i
    ldrb	w10, [x27, #1]
    cmp	w10, #107
    b.gt	.LBB3_29
// %bb.24:                              // %next.21.i
    cmp	w10, #103
    b.eq	.LBB3_33
// %bb.25:                              // %next.21.i
    cmp	w10, #105
    b.ne	.LBB3_6
// %bb.26:                              // %bb.incoming.i
    cbz	x21, .LBB3_6
// %bb.27:                              // %bb.incoming.i
    cmp	w9, #53
    b.hi	.LBB3_6
// %bb.28:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB3_38
.LBB3_29:                               // %next.21.i
    cmp	w10, #108
    b.eq	.LBB3_36
// %bb.30:                              // %next.21.i
    cmp	w10, #111
    b.ne	.LBB3_6
// %bb.31:                              // %bb.outgoing.i
    cmp	w9, #53
    b.hi	.LBB3_6
// %bb.32:                              // %next.50.i
    adrp	x9, :got:sparc_window_out
    adrp	x10, :got:sparc_out
    cmp	x21, #0
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    ldr	x10, [x10, :got_lo12:sparc_out]
    csel	x9, x10, x9, eq
    b	.LBB3_38
.LBB3_33:                               // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB3_48
// %bb.34:                              // %bb.global.i
    cbnz	x8, .LBB3_6
// %bb.35:                              // %bb.zero.i
    adrp	x8, :got:sparc_zero
    ldr	x8, [x8, :got_lo12:sparc_zero]
    b	.LBB3_49
.LBB3_36:                               // %bb.local.i
    cbz	x21, .LBB3_6
// %bb.37:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB3_38:                               // %sparc_register.exit
    lsl	x8, x8, #3
    adds	x8, x9, x8
    b.ne	.LBB3_49
    b	.LBB3_6
.LBB3_39:
    mov	x0, x20
.LBB3_40:                               // %bb.emit
    dup	v0.2d, x25
    adrp	x9, .LCPI3_0
    adrp	x10, .LCPI3_1
    adrp	x11, .LCPI3_2
    adrp	x12, .LCPI3_3
    ldr	q1, [x9, :lo12:.LCPI3_0]
    ldr	q2, [x10, :lo12:.LCPI3_1]
    ldr	q3, [x11, :lo12:.LCPI3_2]
    ldr	q4, [x12, :lo12:.LCPI3_3]
    adrp	x9, :got:sparc_access_store
    adrp	x10, :got:sparc_access_load
    adrp	x11, :got:sparc_access_store_immediate
    stp	q4, q3, [sp]                    // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    adrp	x12, :got:sparc_access_load_immediate
    stp	q2, q1, [sp, #32]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x9, [x9, :got_lo12:sparc_access_store]
    ldr	x10, [x10, :got_lo12:sparc_access_load]
    ldr	x11, [x11, :got_lo12:sparc_access_store_immediate]
    ldr	x12, [x12, :got_lo12:sparc_access_load_immediate]
    cmp	w29, #0
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    csel	x9, x10, x9, ne
    uzp1	v0.4s, v0.4s, v3.4s
    csel	x10, x12, x11, ne
    cmp	x8, #2
    csel	x1, x10, x9, eq
    mov	x2, x19
    mov	x3, xzr
    mov	v2.b[0], w27
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    stp	d2, d8, [x19]
    bl	asmx_render
    cbz	w29, .LBB3_56
// %bb.41:                              // %next.454
    cmp	x27, #8
    b.eq	.LBB3_43
// %bb.42:                              // %next.457
    adrp	x2, :got:sparc_memory_value
    mov	x1, x19
    mov	x3, x27
    ldr	x2, [x2, :got_lo12:sparc_memory_value]
    bl	asmx_native_byte_swap
    adrp	x4, :got:sparc_endian_value
    ldr	x4, [x4, :got_lo12:sparc_endian_value]
    b	.LBB3_44
.LBB3_43:
    adrp	x4, :got:sparc_memory_value
    ldr	x4, [x4, :got_lo12:sparc_memory_value]
.LBB3_44:                               // %bb.extend
    cmn	x24, #1
    b.eq	.LBB3_46
// %bb.45:                              // %bb.result_float
    mov	x1, x19
    mov	x2, x24
    mov	x3, x27
    bl	asmx_sparc_float_write
    b	.LBB3_56
.LBB3_46:                               // %next.471
    cbz	x28, .LBB3_54
// %bb.47:                              // %next.476
    mov	w8, #64                         // =0x40
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    sub	x8, x8, x27
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    dup	v0.2d, x8
    adrp	x1, :got:sparc_memory_extend
    ldr	x1, [x1, :got_lo12:sparc_memory_extend]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    b	.LBB3_55
.LBB3_48:
    adrp	x8, :got:sparc_g1
    ldr	x8, [x8, :got_lo12:sparc_g1]
.LBB3_49:                               // %next.298
    ldr	x0, [sp, #48]                   // 8-byte Reload
    cmp	w28, #1
    mov	x24, #-1                        // =0xffffffffffffffff
    mov	x27, x25
    b.hi	.LBB3_53
// %bb.50:                              // %next.298
    mov	x25, x8
    ldrb	w8, [x8]
    cmp	w8, #48
    b.ne	.LBB3_16
.LBB3_51:
    mov	x0, xzr
.LBB3_52:
    ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
    ldr	d8, [sp, #64]                   // 8-byte Reload
    ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #176
    ret
.LBB3_53:
    mov	x25, x8
    b	.LBB3_16
.LBB3_54:
    adrp	x1, :got:sparc_memory_move
    ldr	x1, [x1, :got_lo12:sparc_memory_move]
.LBB3_55:                               // %bb.result
    mov	x2, x19
    mov	x3, x4
    str	d8, [x19]
    bl	asmx_render
.LBB3_56:
    mov	w0, #1                          // =0x1
    b	.LBB3_52
.Lfunc_end3:
    .size	sparc_memory, .Lfunc_end3-sparc_memory
    .cfi_endproc
                                        // -- End function
    .globl	sparc_direct_call               // -- Begin function sparc_direct_call
    .p2align	2
    .type	sparc_direct_call,@function
sparc_direct_call:                      // @sparc_direct_call
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x5, #0
    ccmp	x3, #2, #0, ne
    b.eq	.LBB4_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB4_2:                                // %next.520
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
    ldr	x21, [x2, #8]
    mov	x19, x1
    mov	x23, x0
    mov	x1, x4
    mov	x22, x6
    mov	x0, x21
    bl	asmx_get_native_call_signature
    cbz	x0, .LBB4_23
// %bb.3:                               // %next.529
    ldr	x8, [x0, #8]
    mov	x20, x0
    cmp	x8, #2
    b.ls	.LBB4_5
// %bb.4:
    mov	x0, xzr
    b	.LBB4_23
.LBB4_5:                                // %next.535
    mov	x0, x20
    mov	w1, #16                         // =0x10
    bl	asmx_native_word_contract
    cbz	x0, .LBB4_23
// %bb.6:                               // %next.541
    ldr	x24, [x20, #16]
    ldr	x26, [x20]
    mov	x0, x22
    and	x25, x24, #0xfffffffffffffffe
    cbz	x24, .LBB4_12
// %bb.7:                               // %next.541
    cbz	x26, .LBB4_12
// %bb.8:                               // %next.559.lr.ph
    mov	x22, xzr
    add	x27, x20, #24
    b	.LBB4_10
.LBB4_9:                                // %bb.next_prepared
                                        //   in Loop: Header=BB4_10 Depth=1
    add	x22, x22, #1
    cmp	x26, x22
    b.eq	.LBB4_12
.LBB4_10:                               // %next.559
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w3, [x27, x22]
    cmp	x3, #4
    b.lo	.LBB4_9
// %bb.11:                              // %next.568
                                        //   in Loop: Header=BB4_10 Depth=1
    mov	x1, x19
    mov	x2, x22
    bl	asmx_sparc_fp_call_argument
    b	.LBB4_9
.LBB4_12:                               // %bb.call_format
    adrp	x8, :got:sparc_call_value
    adrp	x9, :got:sparc_call_float
    adrp	x10, :got:sparc_call_void
    ldr	x8, [x8, :got_lo12:sparc_call_value]
    ldr	x9, [x9, :got_lo12:sparc_call_float]
    cmp	x25, #4
    ldr	x10, [x10, :got_lo12:sparc_call_void]
    mov	x2, x19
    mov	x3, x21
    csel	x8, x9, x8, eq
    cmp	x24, #6
    csel	x1, x10, x8, eq
    bl	asmx_render
    cbz	x26, .LBB4_18
// %bb.13:                              // %next.605.lr.ph
    adrp	x27, :got:sparc_window_out
    adrp	x22, :got:sparc_call_argument
    mov	x21, xzr
    ldr	x27, [x27, :got_lo12:sparc_window_out]
    ldr	x22, [x22, :got_lo12:sparc_call_argument]
    add	x20, x20, #24
    b	.LBB4_15
.LBB4_14:                               // %bb.render_parameter
                                        //   in Loop: Header=BB4_15 Depth=1
    mov	x1, x22
    mov	x2, x19
    bl	asmx_render
    add	x21, x21, #1
    add	x27, x27, #8
    cmp	x26, x21
    b.eq	.LBB4_18
.LBB4_15:                               // %next.605
                                        // =>This Inner Loop Header: Depth=1
    mov	x3, x27
    cbz	x24, .LBB4_14
// %bb.16:                              // %next.607
                                        //   in Loop: Header=BB4_15 Depth=1
    ldrb	w8, [x20, x21]
    mov	x3, x27
    cmp	w8, #4
    b.lo	.LBB4_14
// %bb.17:                              // %bb.float_parameter
                                        //   in Loop: Header=BB4_15 Depth=1
    mov	x28, x0
    mov	x0, x21
    bl	asmx_sparc_fp_call_name
    mov	x3, x0
    mov	x0, x28
    b	.LBB4_14
.LBB4_18:                               // %bb.clobbers
    sub	x8, x24, #7
    cmn	x8, #3
    b.lo	.LBB4_20
// %bb.19:                              // %next.641
    adrp	x1, :got:sparc_call_void_clobber
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:sparc_call_void_clobber]
    bl	asmx_render
.LBB4_20:                               // %bb.finish
    adrp	x1, :got:sparc_call_clobbers
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:sparc_call_clobbers]
    bl	asmx_render
    mov	x1, x19
    bl	asmx_sparc_float_clobbers
    cmp	x25, #4
    b.ne	.LBB4_22
// %bb.21:                              // %next.666
    adrp	x4, :got:sparc_call_result
    cmp	x24, #4
    mov	w8, #64                         // =0x40
    mov	w9, #32                         // =0x20
    ldr	x4, [x4, :got_lo12:sparc_call_result]
    mov	x1, x19
    csel	x3, x9, x8, eq
    mov	x2, xzr
    bl	asmx_sparc_float_write
.LBB4_22:                               // %bb.saved
    mov	w0, #6                          // =0x6
    strb	wzr, [x23]
.LBB4_23:
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.Lfunc_end4:
    .size	sparc_direct_call, .Lfunc_end4-sparc_direct_call
    .cfi_endproc
                                        // -- End function
    .globl	asmx_sparc_metadata             // -- Begin function asmx_sparc_metadata
    .p2align	2
    .type	asmx_sparc_metadata,@function
asmx_sparc_metadata:                    // @asmx_sparc_metadata
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    adrp	x1, :got:sparc_register_directive
    mov	x19, x0
    ldr	x1, [x1, :got_lo12:sparc_register_directive]
    bl	asmx_streq
    cbz	x0, .LBB5_2
// %bb.1:                               // %bb.known
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB5_2:                                // %next.694
    adrp	x1, :got:sparc_window_directive
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:sparc_window_directive]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    b	asmx_streq
.Lfunc_end5:
    .size	asmx_sparc_metadata, .Lfunc_end5-asmx_sparc_metadata
    .cfi_endproc
                                        // -- End function
    .globl	sparc_stack_register            // -- Begin function sparc_stack_register
    .p2align	2
    .type	sparc_stack_register,@function
sparc_stack_register:                   // @sparc_stack_register
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    adrp	x1, :got:sparc_sp
    mov	x19, x0
    ldr	x1, [x1, :got_lo12:sparc_sp]
    bl	asmx_streq
    cbz	x0, .LBB6_2
// %bb.1:                               // %bb.known
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB6_2:                                // %next.711
    adrp	x1, :got:sparc_o6
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:sparc_o6]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    b	asmx_streq
.Lfunc_end6:
    .size	sparc_stack_register, .Lfunc_end6-sparc_stack_register
    .cfi_endproc
                                        // -- End function
    .globl	sparc_save_window               // -- Begin function sparc_save_window
    .p2align	2
    .type	sparc_save_window,@function
sparc_save_window:                      // @sparc_save_window
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x4, #6
    cset	w8, ne
    orr	x8, x5, x8
    cbz	x8, .LBB7_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB7_2:                                // %next.732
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
    mov	x19, x1
    ldr	x21, [x2, #8]
    adrp	x1, :got:sparc_sp
    ldr	x1, [x1, :got_lo12:sparc_sp]
    mov	x22, x0
    mov	x20, x2
    mov	x0, x21
    mov	x23, x3
    bl	asmx_streq
    cbnz	x0, .LBB7_4
// %bb.3:                               // %sparc_stack_register.exit
    adrp	x1, :got:sparc_o6
    mov	x0, x21
    ldr	x1, [x1, :got_lo12:sparc_o6]
    bl	asmx_streq
    cbz	x0, .LBB7_10
.LBB7_4:                                // %next.739
    ldr	x21, [x20, #40]
    adrp	x1, :got:sparc_sp
    ldr	x1, [x1, :got_lo12:sparc_sp]
    mov	x0, x21
    bl	asmx_streq
    cbnz	x0, .LBB7_6
// %bb.5:                               // %sparc_stack_register.exit25
    adrp	x1, :got:sparc_o6
    mov	x0, x21
    ldr	x1, [x1, :got_lo12:sparc_o6]
    bl	asmx_streq
    cbz	x0, .LBB7_10
.LBB7_6:                                // %next.746
    ldr	x0, [x20, #24]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB7_10
// %bb.7:                               // %next.755
    ldr	x8, [x19]
    add	x9, x8, #175
    and	x8, x8, #0xf
    cmn	x9, #3921
    cset	w9, lo
    orr	x8, x8, x9
    cbz	x8, .LBB7_9
// %bb.8:
    mov	x0, xzr
    b	.LBB7_10
.LBB7_9:                                // %next.771
    mov	w0, #1                          // =0x1
    str	x0, [x23, #160]
    strb	wzr, [x22]
.LBB7_10:
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.Lfunc_end7:
    .size	sparc_save_window, .Lfunc_end7-sparc_save_window
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_sparc_restore
.LCPI8_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI8_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI8_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI8_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_sparc_restore
    .p2align	2
    .type	asmx_sparc_restore,@function
asmx_sparc_restore:                     // @asmx_sparc_restore
    .cfi_startproc
// %bb.0:                               // %entry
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
    mov	x20, x1
    ldr	x8, [x2]
    adrp	x1, :got:sparc_restore
    ldr	x1, [x1, :got_lo12:sparc_restore]
    mov	x21, x0
    mov	x19, x4
    mov	x0, x8
    mov	x22, x3
    mov	x23, x2
    bl	asmx_streq
    cbz	x0, .LBB8_37
// %bb.1:                               // %next.792
    cmp	x22, #1
    strb	wzr, [x21]
    b.eq	.LBB8_4
// %bb.2:                               // %next.792
    cmp	x22, #6
    b.ne	.LBB8_36
// %bb.3:                               // %next.802
    ldr	x22, [x23, #40]
    adrp	x1, :got:sparc_g0_name
    ldr	x1, [x1, :got_lo12:sparc_g0_name]
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB8_5
.LBB8_4:                                // %bb.restored
    movi	v0.2d, #0000000000000000
    mov	w0, #1                          // =0x1
    str	d0, [x19, #160]
    b	.LBB8_37
.LBB8_5:                                // %next.812
    adrp	x1, :got:sparc_o0
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:sparc_o0]
    bl	asmx_streq
    cbz	x0, .LBB8_37
// %bb.6:                               // %next.820
    ldr	x22, [x23, #8]
    ldrb	w8, [x22]
    cmp	w8, #37
    b.ne	.LBB8_14
// %bb.7:                               // %next.7.i.i
    ldrb	w8, [x22, #3]
    cbnz	w8, .LBB8_36
// %bb.8:                               // %next.15.i.i
    ldrb	w9, [x22, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	.LBB8_36
// %bb.9:                               // %next.21.i.i
    ldrb	w10, [x22, #1]
    mov	x0, xzr
    cmp	w10, #107
    b.gt	.LBB8_27
// %bb.10:                              // %next.21.i.i
    cmp	w10, #103
    b.eq	.LBB8_31
// %bb.11:                              // %next.21.i.i
    cmp	w10, #105
    b.ne	.LBB8_37
// %bb.12:                              // %bb.incoming.i.i
    cmp	w9, #53
    b.hi	.LBB8_36
// %bb.13:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB8_35
.LBB8_14:                               // %next.71.i
    mov	x0, x22
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB8_37
// %bb.15:                              // %sparc_operand.exit
    cbz	x22, .LBB8_36
.LBB8_16:                               // %next.830
    ldr	x23, [x23, #24]
    ldrb	w8, [x23]
    cmp	w8, #37
    b.ne	.LBB8_24
// %bb.17:                              // %next.7.i.i34
    ldrb	w8, [x23, #3]
    cbnz	w8, .LBB8_36
// %bb.18:                              // %next.15.i.i43
    ldrb	w9, [x23, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	.LBB8_36
// %bb.19:                              // %next.21.i.i50
    ldrb	w10, [x23, #1]
    mov	x0, xzr
    cmp	w10, #107
    b.gt	.LBB8_38
// %bb.20:                              // %next.21.i.i50
    cmp	w10, #103
    b.eq	.LBB8_43
// %bb.21:                              // %next.21.i.i50
    cmp	w10, #105
    b.ne	.LBB8_37
// %bb.22:                              // %bb.incoming.i.i59
    cmp	w9, #53
    b.hi	.LBB8_36
// %bb.23:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB8_47
.LBB8_24:                               // %next.71.i29
    mov	x0, x23
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB8_37
// %bb.25:                              // %sparc_operand.exit63
    cbz	x23, .LBB8_36
.LBB8_26:                               // %next.840
    adrp	x8, .LCPI8_0
    adrp	x9, .LCPI8_1
    dup	v0.2d, x22
    ldr	q1, [x8, :lo12:.LCPI8_0]
    ldr	q2, [x9, :lo12:.LCPI8_1]
    adrp	x8, .LCPI8_2
    dup	v3.2d, x23
    adrp	x9, .LCPI8_3
    ldr	q4, [x8, :lo12:.LCPI8_2]
    ldr	q5, [x9, :lo12:.LCPI8_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x1, :got:sparc_restore_add
    mov	x0, x21
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x2, x20
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x20, #16]
    ldr	x1, [x1, :got_lo12:sparc_restore_add]
    bl	asmx_render
    b	.LBB8_4
.LBB8_27:                               // %next.21.i.i
    cmp	w10, #108
    b.eq	.LBB8_34
// %bb.28:                              // %next.21.i.i
    cmp	w10, #111
    b.ne	.LBB8_37
// %bb.29:                              // %bb.outgoing.i.i
    cmp	w9, #53
    b.hi	.LBB8_36
// %bb.30:
    adrp	x9, :got:sparc_window_out
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    b	.LBB8_35
.LBB8_31:                               // %bb.global.i.i
    cmp	x8, #1
    b.eq	.LBB8_42
// %bb.32:                              // %bb.global.i.i
    cbnz	x8, .LBB8_36
// %bb.33:                              // %bb.zero.i.i
    adrp	x22, :got:sparc_zero
    ldr	x22, [x22, :got_lo12:sparc_zero]
    b	.LBB8_16
.LBB8_34:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB8_35:                               // %bb.selected.i.i
    lsl	x8, x8, #3
    add	x22, x9, x8
    cbnz	x22, .LBB8_16
.LBB8_36:
    mov	x0, xzr
.LBB8_37:                               // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.LBB8_38:                               // %next.21.i.i50
    cmp	w10, #108
    b.eq	.LBB8_46
// %bb.39:                              // %next.21.i.i50
    cmp	w10, #111
    b.ne	.LBB8_37
// %bb.40:                              // %bb.outgoing.i.i52
    cmp	w9, #53
    b.hi	.LBB8_36
// %bb.41:
    adrp	x9, :got:sparc_window_out
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    b	.LBB8_47
.LBB8_42:
    adrp	x22, :got:sparc_g1
    ldr	x22, [x22, :got_lo12:sparc_g1]
    b	.LBB8_16
.LBB8_43:                               // %bb.global.i.i61
    cmp	x8, #1
    b.eq	.LBB8_48
// %bb.44:                              // %bb.global.i.i61
    cbnz	x8, .LBB8_36
// %bb.45:                              // %bb.zero.i.i62
    adrp	x23, :got:sparc_zero
    ldr	x23, [x23, :got_lo12:sparc_zero]
    b	.LBB8_26
.LBB8_46:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB8_47:                               // %bb.selected.i.i55
    lsl	x8, x8, #3
    add	x23, x9, x8
    cbnz	x23, .LBB8_26
    b	.LBB8_36
.LBB8_48:
    adrp	x23, :got:sparc_g1
    ldr	x23, [x23, :got_lo12:sparc_g1]
    b	.LBB8_26
.Lfunc_end8:
    .size	asmx_sparc_restore, .Lfunc_end8-asmx_sparc_restore
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function sparc_branch_operands
.LCPI9_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI9_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI9_2:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI9_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	sparc_branch_operands
    .p2align	2
    .type	sparc_branch_operands,@function
sparc_branch_operands:                  // @sparc_branch_operands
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
    ldr	x26, [x2]
    mov	x19, x6
    mov	x24, x5
    mov	x25, x4
    mov	x23, x3
    mov	x22, x2
    mov	x20, x1
    subs	x27, x3, #2
    mov	x21, x0
    b.ne	.LBB9_5
// %bb.1:                               // %bb.jump
    adrp	x1, :got:sparc_ba
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:sparc_ba]
    bl	asmx_streq
    cbnz	x0, .LBB9_3
// %bb.2:                               // %next.1036
    adrp	x1, :got:sparc_b
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:sparc_b]
    bl	asmx_streq
    cbz	x0, .LBB9_5
.LBB9_3:                                // %bb.jump_target
    ldr	x0, [x22, #8]
    adrp	x22, :got:sparc_jump
    ldr	x22, [x22, :got_lo12:sparc_jump]
    strb	wzr, [x21]
    bl	asmx_native_label
    cbz	x0, .LBB9_33
.LBB9_4:                                // %next.1054
    mov	x3, x0
    mov	x0, x19
    mov	x1, x22
    mov	x2, x20
    bl	asmx_render
    mov	w8, #5                          // =0x5
    b	.LBB9_34
.LBB9_5:                                // %bb.conditional
    adrp	x1, :got:sparc_branches
    mov	x0, x26
    mov	w2, #17                         // =0x11
    ldr	x1, [x1, :got_lo12:sparc_branches]
    bl	asmx_x86_find
    cbz	x0, .LBB9_33
// %bb.6:                               // %next.881
    ldrb	w26, [x0, #16]
    cmp	x23, #4
    b.lo	.LBB9_11
// %bb.7:                               // %next.893
    ldr	x8, [x22, #8]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB9_11
// %bb.8:                               // %next.901
    ldr	x23, [x22, #16]!
    adrp	x1, :got:sparc_taken
    ldr	x1, [x1, :got_lo12:sparc_taken]
    mov	x28, x0
    mov	x0, x23
    bl	asmx_streq
    cbnz	x0, .LBB9_10
// %bb.9:                               // %next.911
    adrp	x1, :got:sparc_not_taken
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:sparc_not_taken]
    bl	asmx_streq
    cbz	x0, .LBB9_33
.LBB9_10:                               // %bb.skip_hint
    mov	x23, x27
    mov	x0, x28
.LBB9_11:                               // %bb.compare_register
    tbnz	w26, #1, .LBB9_16
// %bb.12:                              // %bb.compare_flags
    ldrb	w8, [x25, #40]
    cbz	w8, .LBB9_33
// %bb.13:                              // %next.943
    cmp	x23, #2
    b.ne	.LBB9_26
.LBB9_14:                               // %bb.narrow_compare
    adrp	x8, :got:sparc_cmp_left
    adrp	x9, :got:sparc_cmp_right
    adrp	x10, .LCPI9_0
    ldr	x8, [x8, :got_lo12:sparc_cmp_left]
    ldr	x9, [x9, :got_lo12:sparc_cmp_right]
    ldr	q1, [x10, :lo12:.LCPI9_0]
    adrp	x10, .LCPI9_1
    tst	x26, #0x1
    mov	x24, x0
    dup	v0.2d, x8
    dup	v2.2d, x9
    ldr	q4, [x10, :lo12:.LCPI9_1]
    mov	x0, x21
    mov	x2, x20
    mov	x3, xzr
    ushl	v3.2d, v0.2d, v1.2d
    ushl	v1.2d, v2.2d, v1.2d
    ushl	v0.2d, v0.2d, v4.2d
    ushl	v2.2d, v2.2d, v4.2d
    fmov	d4, x8
    adrp	x8, :got:sparc_narrow_signed
    ldr	x8, [x8, :got_lo12:sparc_narrow_signed]
    xtn	v3.2s, v3.2d
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    xtn	v2.2s, v2.2d
    mov	w10, v3.s[1]
    mov	w11, v1.s[1]
    mov	v3.b[1], w10
    mov	v1.b[1], w11
    mov	w10, v0.s[1]
    mov	w11, v2.s[1]
    mov	v3.b[2], v0.b[0]
    mov	v1.b[2], v2.b[0]
    mov	v3.b[3], w10
    mov	v1.b[3], w11
    zip1	v3.2s, v4.2s, v3.2s
    fmov	d4, x9
    adrp	x9, :got:sparc_narrow_unsigned
    ldr	x9, [x9, :got_lo12:sparc_narrow_unsigned]
    zip1	v1.2s, v4.2s, v1.2s
    csel	x1, x9, x8, eq
    stp	d3, d1, [x20, #16]
    bl	asmx_render
    adrp	x9, :got:sparc_narrow_left
    adrp	x8, :got:sparc_narrow_right
    cmp	x23, #2
    ldr	x9, [x9, :got_lo12:sparc_narrow_left]
    ldr	x8, [x8, :got_lo12:sparc_narrow_right]
    mov	x21, x0
    b.ne	.LBB9_29
// %bb.15:                              // %bb.default_target
    add	x10, x22, #8
    mov	x0, x24
    b	.LBB9_32
.LBB9_16:                               // %next.925
    cmp	x23, #4
    b.ne	.LBB9_33
// %bb.17:                              // %next.929
    ldr	x8, [x22, #8]
    ldrb	w9, [x8]
    cmp	w9, #37
    b.ne	.LBB9_33
// %bb.18:                              // %next.7.i
    ldrb	w9, [x8, #3]
    cbnz	w9, .LBB9_33
// %bb.19:                              // %next.15.i
    ldrb	w10, [x8, #2]
    sub	x9, x10, #48
    cmp	x9, #7
    b.hi	.LBB9_33
// %bb.20:                              // %next.21.i
    ldrb	w11, [x8, #1]
    mov	x8, xzr
    cmp	w11, #107
    b.gt	.LBB9_36
// %bb.21:                              // %next.21.i
    cmp	w11, #103
    b.eq	.LBB9_40
// %bb.22:                              // %next.21.i
    cmp	w11, #105
    b.ne	.LBB9_34
// %bb.23:                              // %bb.incoming.i
    mov	x8, xzr
    cbz	x24, .LBB9_34
// %bb.24:                              // %bb.incoming.i
    cmp	w10, #53
    b.hi	.LBB9_34
// %bb.25:
    adrp	x8, :got:sparc_out
    ldr	x8, [x8, :got_lo12:sparc_out]
    b	.LBB9_45
.LBB9_26:                               // %next.949
    cmp	x23, #4
    b.ne	.LBB9_33
// %bb.27:                              // %next.953
    ldr	x24, [x22, #8]
    adrp	x1, :got:sparc_xcc
    mov	x25, x0
    ldr	x1, [x1, :got_lo12:sparc_xcc]
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB9_35
// %bb.28:
    adrp	x9, :got:sparc_cmp_left
    adrp	x8, :got:sparc_cmp_right
    mov	x0, x25
    ldr	x9, [x9, :got_lo12:sparc_cmp_left]
    ldr	x8, [x8, :got_lo12:sparc_cmp_right]
    b	.LBB9_30
.LBB9_29:
    mov	x0, x24
.LBB9_30:                               // %bb.explicit_target
    ldr	x10, [x22, #16]
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB9_33
// %bb.31:                              // %next.1003
    add	x10, x22, #24
.LBB9_32:                               // %bb.condition
    add	x11, x0, #8
    adrp	x12, .LCPI9_2
    adrp	x13, .LCPI9_0
    ldr	q0, [x12, :lo12:.LCPI9_2]
    adrp	x12, .LCPI9_1
    fmov	s5, w11
    dup	v2.2d, x11
    ldr	q3, [x12, :lo12:.LCPI9_1]
    lsr	w12, w11, #8
    dup	v4.2d, x9
    adrp	x9, .LCPI9_3
    dup	v7.2d, x8
    ldr	q1, [x13, :lo12:.LCPI9_0]
    ldr	q6, [x9, :lo12:.LCPI9_3]
    mov	v5.s[1], w12
    ushl	v16.2d, v2.2d, v0.2d
    ldr	x22, [x10]
    adrp	x1, :got:sparc_branch_condition
    ushl	v17.2d, v2.2d, v1.2d
    ushl	v2.2d, v2.2d, v3.2d
    ushl	v18.2d, v4.2d, v0.2d
    ushl	v19.2d, v4.2d, v6.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v1.2d
    ushl	v0.2d, v7.2d, v0.2d
    ushl	v6.2d, v7.2d, v6.2d
    ushl	v3.2d, v7.2d, v3.2d
    ushl	v1.2d, v7.2d, v1.2d
    uzp1	v2.4s, v17.4s, v2.4s
    xtn2	v5.4s, v16.2d
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v7.4s, v19.4s, v18.4s
    mov	x0, x21
    uzp1	v0.4s, v6.4s, v0.4s
    mov	x2, x20
    mov	x3, xzr
    uzp1	v1.4s, v1.4s, v3.4s
    uzp1	v2.8h, v5.8h, v2.8h
    uzp1	v3.8h, v7.8h, v4.8h
    uzp1	v0.8h, v0.8h, v1.8h
    xtn	v1.8b, v2.8h
    xtn	v2.8b, v3.8h
    xtn	v0.8b, v0.8h
    str	d1, [x20]
    stp	d2, d0, [x20, #16]
    ldr	x1, [x1, :got_lo12:sparc_branch_condition]
    bl	asmx_render
    mov	x0, x22
    adrp	x22, :got:sparc_branch
    ldr	x22, [x22, :got_lo12:sparc_branch]
    bl	asmx_native_label
    cbnz	x0, .LBB9_4
.LBB9_33:
    mov	x8, xzr
.LBB9_34:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    mov	x0, x8
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.LBB9_35:                               // %next.963
    adrp	x1, :got:sparc_icc
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:sparc_icc]
    bl	asmx_streq
    mov	x8, x0
    mov	x0, x25
    cbnz	x8, .LBB9_14
    b	.LBB9_34
.LBB9_36:                               // %next.21.i
    cmp	w11, #108
    b.eq	.LBB9_43
// %bb.37:                              // %next.21.i
    cmp	w11, #111
    b.ne	.LBB9_34
// %bb.38:                              // %bb.outgoing.i
    cmp	w10, #53
    b.hi	.LBB9_33
// %bb.39:                              // %next.50.i
    adrp	x8, :got:sparc_window_out
    adrp	x10, :got:sparc_out
    cmp	x24, #0
    ldr	x8, [x8, :got_lo12:sparc_window_out]
    ldr	x10, [x10, :got_lo12:sparc_out]
    csel	x8, x10, x8, eq
    b	.LBB9_45
.LBB9_40:                               // %bb.global.i
    cmp	x9, #1
    b.eq	.LBB9_47
// %bb.41:                              // %bb.global.i
    cbnz	x9, .LBB9_33
// %bb.42:                              // %bb.zero.i
    adrp	x8, :got:sparc_zero
    ldr	x8, [x8, :got_lo12:sparc_zero]
    mov	x9, x8
    b	.LBB9_30
.LBB9_43:                               // %bb.local.i
    cbz	x24, .LBB9_33
// %bb.44:
    adrp	x8, :got:sparc_local
    ldr	x8, [x8, :got_lo12:sparc_local]
.LBB9_45:                               // %sparc_register.exit
    lsl	x9, x9, #3
    adds	x9, x8, x9
    b.eq	.LBB9_33
// %bb.46:
    adrp	x8, :got:sparc_zero
    ldr	x8, [x8, :got_lo12:sparc_zero]
    b	.LBB9_30
.LBB9_47:
    adrp	x9, :got:sparc_g1
    adrp	x8, :got:sparc_zero
    ldr	x9, [x9, :got_lo12:sparc_g1]
    ldr	x8, [x8, :got_lo12:sparc_zero]
    b	.LBB9_30
.Lfunc_end9:
    .size	sparc_branch_operands, .Lfunc_end9-sparc_branch_operands
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_sparc
.LCPI10_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI10_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI10_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI10_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_sparc
    .p2align	2
    .type	asmx_lower_sparc,@function
asmx_lower_sparc:                       // @asmx_lower_sparc
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #112
    str	x30, [sp, #32]                  // 8-byte Spill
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
    .cfi_offset w30, -80
    ldr	x25, [x2]
    ldr	x22, [x4, #160]
    mov	x21, x4
    mov	x23, x2
    mov	x24, x3
    mov	x19, x1
    mov	x20, x0
    cbz	x5, .LBB10_4
.LBB10_1:                               // %bb.ordinary
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    bl	asmx_lower_sparc_float
    cbnz	x0, .LBB10_71
// %bb.2:                               // %next.1197
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x22
    bl	sparc_memory
    cbz	x0, .LBB10_10
.LBB10_3:
    mov	w0, #1                          // =0x1
    b	.LBB10_71
.LBB10_4:                               // %next.1078
    adrp	x1, :got:sparc_save
    mov	x0, x25
    mov	x26, x6
    ldr	x1, [x1, :got_lo12:sparc_save]
    bl	asmx_streq
    cbz	x0, .LBB10_6
// %bb.5:                               // %bb.save
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x21
    mov	x4, x24
    mov	x5, x22
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldr	x30, [sp, #32]                  // 8-byte Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    add	sp, sp, #112
    b	sparc_save_window
.LBB10_6:                               // %next.1086
    cmp	x24, #1
    b.ne	.LBB10_18
// %bb.7:                               // %next.1090
    adrp	x1, :got:sparc_retl
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:sparc_retl]
    bl	asmx_streq
    cbz	x0, .LBB10_29
// %bb.8:                               // %bb.leaf_return
    cbnz	x22, .LBB10_70
// %bb.9:
    mov	w0, #3                          // =0x3
    b	.LBB10_71
.LBB10_10:                              // %next.1210
    cmp	x24, #6
    b.hi	.LBB10_70
// %bb.11:                              // %next.1210
    mov	w8, #84                         // =0x54
    lsr	x8, x8, x24
    tbz	w8, #0, .LBB10_70
// %bb.12:                              // %next.1224
    cmp	x24, #4
    b.ne	.LBB10_20
// %bb.13:                              // %next.1226
    adrp	x1, :got:sparc_cmp
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:sparc_cmp]
    bl	asmx_streq
    cbz	x0, .LBB10_20
// %bb.14:                              // %bb.capture_compare
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB10_70
// %bb.15:                              // %next.1448
    ldr	x0, [x23, #8]
    mov	x1, x22
    mov	x2, x19
    bl	sparc_operand
    cbz	x0, .LBB10_70
// %bb.16:                              // %next.1459
    mov	x24, x0
    ldr	x0, [x23, #24]
    mov	x1, x22
    mov	x2, x19
    bl	sparc_operand
    cbz	x0, .LBB10_70
// %bb.17:                              // %next.1470
    adrp	x8, .LCPI10_0
    adrp	x9, .LCPI10_1
    dup	v0.2d, x24
    ldr	q1, [x8, :lo12:.LCPI10_0]
    ldr	q2, [x9, :lo12:.LCPI10_1]
    adrp	x8, .LCPI10_2
    dup	v3.2d, x0
    adrp	x9, .LCPI10_3
    ldr	q4, [x8, :lo12:.LCPI10_2]
    ldr	q5, [x9, :lo12:.LCPI10_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x1, :got:sparc_cmp_capture
    mov	x0, x20
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x2, x19
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #16]
    ldr	x1, [x1, :got_lo12:sparc_cmp_capture]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    strb	w0, [x21, #40]
    b	.LBB10_71
.LBB10_18:                              // %bb.branch
    adrp	x1, :got:sparc_call
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:sparc_call]
    bl	asmx_streq
    cbz	x0, .LBB10_32
// %bb.19:                              // %bb.direct_call
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x21
    mov	x5, x22
    mov	x6, x26
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldr	x30, [sp, #32]                  // 8-byte Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    add	sp, sp, #112
    b	sparc_direct_call
.LBB10_20:                              // %bb.result_operand
    add	x8, x23, x24, lsl #3
    ldur	x10, [x8, #-8]
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	.LBB10_70
// %bb.21:                              // %next.7.i
    ldrb	w8, [x10, #3]
    cbnz	w8, .LBB10_70
// %bb.22:                              // %next.15.i
    ldrb	w9, [x10, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	.LBB10_70
// %bb.23:                              // %next.21.i
    ldrb	w10, [x10, #1]
    cmp	w10, #107
    b.gt	.LBB10_35
// %bb.24:                              // %next.21.i
    cmp	w10, #103
    b.eq	.LBB10_39
// %bb.25:                              // %next.21.i
    cmp	w10, #105
    b.ne	.LBB10_70
// %bb.26:                              // %bb.incoming.i
    cbz	x22, .LBB10_70
// %bb.27:                              // %bb.incoming.i
    cmp	w9, #53
    b.hi	.LBB10_70
// %bb.28:
    adrp	x9, :got:sparc_out
    ldr	x9, [x9, :got_lo12:sparc_out]
    b	.LBB10_44
.LBB10_29:                              // %next.1098
    adrp	x1, :got:sparc_ret
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:sparc_ret]
    bl	asmx_streq
    cbz	x0, .LBB10_70
// %bb.30:                              // %next.1098
    cbz	x22, .LBB10_70
// %bb.31:
    mov	w0, #4                          // =0x4
    b	.LBB10_71
.LBB10_32:                              // %next.1135
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x26
    bl	asmx_sparc_float_branch
    cbnz	x0, .LBB10_71
// %bb.33:                              // %next.1148
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x21
    mov	x5, x22
    mov	x6, x26
    bl	sparc_branch_operands
    cbnz	x0, .LBB10_71
// %bb.34:                              // %next.1165
    ldr	x25, [x23]
    b	.LBB10_1
.LBB10_35:                              // %next.21.i
    cmp	w10, #108
    b.eq	.LBB10_42
// %bb.36:                              // %next.21.i
    cmp	w10, #111
    b.ne	.LBB10_70
// %bb.37:                              // %bb.outgoing.i
    cmp	w9, #53
    b.hi	.LBB10_70
// %bb.38:                              // %next.50.i
    adrp	x9, :got:sparc_window_out
    adrp	x10, :got:sparc_out
    cmp	x22, #0
    ldr	x9, [x9, :got_lo12:sparc_window_out]
    ldr	x10, [x10, :got_lo12:sparc_out]
    csel	x9, x10, x9, eq
    b	.LBB10_44
.LBB10_39:                              // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB10_45
// %bb.40:                              // %bb.global.i
    cbnz	x8, .LBB10_70
// %bb.41:                              // %bb.zero.i
    adrp	x21, :got:sparc_zero
    ldr	x21, [x21, :got_lo12:sparc_zero]
    b	.LBB10_46
.LBB10_42:                              // %bb.local.i
    cbz	x22, .LBB10_70
// %bb.43:
    adrp	x9, :got:sparc_local
    ldr	x9, [x9, :got_lo12:sparc_local]
.LBB10_44:                              // %sparc_register.exit
    lsl	x8, x8, #3
    adds	x21, x9, x8
    b.ne	.LBB10_46
    b	.LBB10_70
.LBB10_45:
    adrp	x21, :got:sparc_g1
    ldr	x21, [x21, :got_lo12:sparc_g1]
.LBB10_46:                              // %next.1248
    ldrb	w26, [x21]
    cmp	x24, #2
    b.ne	.LBB10_51
// %bb.47:                              // %bb.clear
    adrp	x1, :got:sparc_clr
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:sparc_clr]
    bl	asmx_streq
    cbz	x0, .LBB10_70
// %bb.48:
    adrp	x0, :got:sparc_zero
    ldr	x0, [x0, :got_lo12:sparc_zero]
.LBB10_49:                              // %bb.move
    cmp	w26, #48
    b.ne	.LBB10_57
.LBB10_50:                              // %bb.skip
    strb	wzr, [x20]
    mov	w0, #1                          // =0x1
    b	.LBB10_71
.LBB10_51:                              // %next.1254
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB10_70
// %bb.52:                              // %next.1262
    cmp	x24, #4
    b.ne	.LBB10_60
// %bb.53:                              // %bb.two_operands
    adrp	x1, :got:sparc_sethi
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:sparc_sethi]
    bl	asmx_streq
    cbz	x0, .LBB10_68
// %bb.54:                              // %bb.sethi
    ldr	x0, [x23, #8]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB10_70
// %bb.55:                              // %next.1415
    cmp	w26, #48
    b.eq	.LBB10_50
// %bb.56:                              // %next.1417
    ldr	x8, [x19]
    movi	v0.2d, #0000000000000000
    adrp	x1, :got:sparc_high_value
    mov	x0, x20
    mov	x2, x19
    mov	x3, x21
    lsl	w9, w8, #2
    mov	v0.b[1], w9
    lsr	x9, x8, #6
    lsr	x8, x8, #14
    mov	v0.b[2], w9
    mov	v0.b[3], w8
    str	d0, [x19]
    ldr	x1, [x1, :got_lo12:sparc_high_value]
    b	.LBB10_59
.LBB10_57:                              // %next.1390
    adrp	x1, :got:sparc_unary
    add	x9, x19, #8
    mov	w8, #16                         // =0x10
    ldr	x1, [x1, :got_lo12:sparc_unary]
    mov	x10, x21
    mov	x21, x0
.LBB10_58:                              // %bb.emit
    adrp	x11, .LCPI10_0
    dup	v0.2d, x10
    adrp	x10, .LCPI10_1
    ldr	q1, [x11, :lo12:.LCPI10_0]
    adrp	x11, .LCPI10_2
    ldr	q2, [x10, :lo12:.LCPI10_1]
    adrp	x10, .LCPI10_3
    ldr	q3, [x11, :lo12:.LCPI10_2]
    dup	v5.2d, x21
    ldr	q4, [x10, :lo12:.LCPI10_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v3.2d
    mov	x0, x20
    mov	x2, x19
    ushl	v0.2d, v0.2d, v4.2d
    ushl	v1.2d, v5.2d, v1.2d
    ushl	v2.2d, v5.2d, v2.2d
    ushl	v3.2d, v5.2d, v3.2d
    ushl	v4.2d, v5.2d, v4.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x9]
    str	d1, [x19, x8]
.LBB10_59:                              // %common.ret
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB10_71
.LBB10_60:                              // %next.1264
    adrp	x1, :got:sparc_operations
    mov	x0, x25
    mov	w2, #17                         // =0x11
    ldr	x1, [x1, :got_lo12:sparc_operations]
    bl	asmx_x86_find
    cbz	x0, .LBB10_70
// %bb.61:                              // %next.1273
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB10_70
// %bb.62:                              // %next.1281
    mov	x24, x0
    ldr	x0, [x23, #8]
    mov	x1, x22
    mov	x2, x19
    bl	sparc_operand
    cbz	x0, .LBB10_70
// %bb.63:                              // %next.1292
    mov	x25, x0
    ldr	x0, [x23, #24]
    mov	x1, x22
    mov	x2, x19
    bl	sparc_operand
    cbz	x0, .LBB10_70
// %bb.64:                              // %next.1303
    adrp	x8, .LCPI10_0
    adrp	x9, .LCPI10_1
    dup	v0.2d, x25
    ldr	q1, [x8, :lo12:.LCPI10_0]
    ldr	q2, [x9, :lo12:.LCPI10_1]
    adrp	x8, .LCPI10_2
    dup	v3.2d, x0
    adrp	x9, .LCPI10_3
    ldr	q7, [x8, :lo12:.LCPI10_2]
    ldr	q16, [x9, :lo12:.LCPI10_3]
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v5.2d, v0.2d, v2.2d
    ushl	v6.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    stp	q16, q7, [sp]                   // 32-byte Folded Spill
    ushl	v7.2d, v3.2d, v7.2d
    ushl	v3.2d, v3.2d, v16.2d
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v0.4s, v0.4s, v6.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v7.4s
    uzp1	v0.8h, v4.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #16]
    ldrb	w8, [x24, #16]
    cbz	w8, .LBB10_73
// %bb.65:                              // %next.1303
    cmp	w8, #2
    b.ne	.LBB10_72
// %bb.66:                              // %bb.divide
    adrp	x1, :got:sparc_div_guard
    mov	x0, x20
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:sparc_div_guard]
    mov	x3, xzr
    bl	asmx_render
    cmp	w26, #48
    b.eq	.LBB10_3
// %bb.67:
    mov	x20, x0
    b	.LBB10_74
.LBB10_68:                              // %next.1369
    adrp	x1, :got:sparc_mov
    mov	x0, x25
    ldr	x1, [x1, :got_lo12:sparc_mov]
    bl	asmx_streq
    cbz	x0, .LBB10_70
// %bb.69:                              // %next.1377
    ldr	x0, [x23, #8]
    mov	x1, x22
    mov	x2, x19
    bl	sparc_operand
    cbnz	x0, .LBB10_49
.LBB10_70:                              // %bb.invalid
    mov	x0, xzr
.LBB10_71:                              // %common.ret
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldr	x30, [sp, #32]                  // 8-byte Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    add	sp, sp, #112
    ret
.LBB10_72:                              // %next.1317
    adrp	x1, :got:sparc_negate_rhs
    mov	x0, x20
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:sparc_negate_rhs]
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, :got:sparc_inverted
    mov	x20, x0
    ldr	x8, [x8, :got_lo12:sparc_inverted]
    ldp	q1, q2, [sp]                    // 32-byte Folded Reload
    dup	v0.2d, x8
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    fmov	d2, x8
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w9, v1.s[1]
    mov	v1.b[1], w9
    mov	w9, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w9
    zip1	v1.2s, v2.2s, v1.2s
    str	d1, [x19, #24]
.LBB10_73:                              // %bb.binary
    cmp	w26, #48
    b.eq	.LBB10_50
.LBB10_74:                              // %next.1343
    adrp	x1, :got:sparc_binary
    add	x10, x24, #8
    mov	w8, #8                          // =0x8
    ldr	x1, [x1, :got_lo12:sparc_binary]
    mov	x9, x19
    b	.LBB10_58
.Lfunc_end10:
    .size	asmx_lower_sparc, .Lfunc_end10-asmx_lower_sparc
    .cfi_endproc
                                        // -- End function
    .type	sparc_operations,@object        // @sparc_operations
    .section	.rodata,"a",@progbits
    .globl	sparc_operations
sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"
    .size	sparc_operations, 290

    .type	sparc_out,@object               // @sparc_out
    .globl	sparc_out
sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"
    .size	sparc_out, 64

    .type	sparc_window_out,@object        // @sparc_window_out
    .globl	sparc_window_out
sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"
    .size	sparc_window_out, 64

    .type	sparc_local,@object             // @sparc_local
    .globl	sparc_local
sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"
    .size	sparc_local, 64

    .type	sparc_g1,@object                // @sparc_g1
    .globl	sparc_g1
sparc_g1:
    .asciz	"g1"
    .size	sparc_g1, 3

    .type	sparc_zero,@object              // @sparc_zero
    .globl	sparc_zero
sparc_zero:
    .asciz	"0"
    .size	sparc_zero, 2

    .type	sparc_sp,@object                // @sparc_sp
    .globl	sparc_sp
sparc_sp:
    .asciz	"%sp"
    .size	sparc_sp, 4

    .type	sparc_o6,@object                // @sparc_o6
    .globl	sparc_o6
sparc_o6:
    .asciz	"%o6"
    .size	sparc_o6, 4

    .type	sparc_o0,@object                // @sparc_o0
    .globl	sparc_o0
sparc_o0:
    .asciz	"%o0"
    .size	sparc_o0, 4

    .type	sparc_g0_name,@object           // @sparc_g0_name
    .globl	sparc_g0_name
sparc_g0_name:
    .asciz	"%g0"
    .size	sparc_g0_name, 4

    .type	sparc_save,@object              // @sparc_save
    .globl	sparc_save
sparc_save:
    .asciz	"save"
    .size	sparc_save, 5

    .type	sparc_restore,@object           // @sparc_restore
    .globl	sparc_restore
sparc_restore:
    .asciz	"restore"
    .size	sparc_restore, 8

    .type	sparc_retl,@object              // @sparc_retl
    .globl	sparc_retl
sparc_retl:
    .asciz	"retl"
    .size	sparc_retl, 5

    .type	sparc_ret,@object               // @sparc_ret
    .globl	sparc_ret
sparc_ret:
    .asciz	"ret"
    .size	sparc_ret, 4

    .type	sparc_mov,@object               // @sparc_mov
    .globl	sparc_mov
sparc_mov:
    .asciz	"mov"
    .size	sparc_mov, 4

    .type	sparc_clr,@object               // @sparc_clr
    .globl	sparc_clr
sparc_clr:
    .asciz	"clr"
    .size	sparc_clr, 4

    .type	sparc_sethi,@object             // @sparc_sethi
    .globl	sparc_sethi
sparc_sethi:
    .asciz	"sethi"
    .size	sparc_sethi, 6

    .type	sparc_register_directive,@object // @sparc_register_directive
    .globl	sparc_register_directive
sparc_register_directive:
    .asciz	".register"
    .size	sparc_register_directive, 10

    .type	sparc_window_directive,@object  // @sparc_window_directive
    .globl	sparc_window_directive
sparc_window_directive:
    .asciz	".cfi_window_save"
    .size	sparc_window_directive, 17

    .type	sparc_binary,@object            // @sparc_binary
    .globl	sparc_binary
sparc_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	sparc_binary, 19

    .type	sparc_unary,@object             // @sparc_unary
    .globl	sparc_unary
sparc_unary:
    .asciz	"    mov #b, #c\n"
    .size	sparc_unary, 16

    .type	sparc_high_value,@object        // @sparc_high_value
    .globl	sparc_high_value
sparc_high_value:
    .asciz	"    mov #s, #0\n"
    .size	sparc_high_value, 16

    .type	sparc_negate_rhs,@object        // @sparc_negate_rhs
    .globl	sparc_negate_rhs
sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"
    .size	sparc_negate_rhs, 34

    .type	sparc_inverted,@object          // @sparc_inverted
    .globl	sparc_inverted
sparc_inverted:
    .asciz	"__asmx_sparc_not"
    .size	sparc_inverted, 17

    .type	sparc_div_guard,@object         // @sparc_div_guard
    .globl	sparc_div_guard
sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"
    .size	sparc_div_guard, 77

    .type	sparc_restore_add,@object       // @sparc_restore_add
    .globl	sparc_restore_add
sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"
    .size	sparc_restore_add, 20

    .type	sparc_cmp,@object               // @sparc_cmp
    .globl	sparc_cmp
sparc_cmp:
    .asciz	"cmp"
    .size	sparc_cmp, 4

    .type	sparc_icc,@object               // @sparc_icc
    .globl	sparc_icc
sparc_icc:
    .asciz	"%icc"
    .size	sparc_icc, 5

    .type	sparc_xcc,@object               // @sparc_xcc
    .globl	sparc_xcc
sparc_xcc:
    .asciz	"%xcc"
    .size	sparc_xcc, 5

    .type	sparc_ba,@object                // @sparc_ba
    .globl	sparc_ba
sparc_ba:
    .asciz	"ba"
    .size	sparc_ba, 3

    .type	sparc_b,@object                 // @sparc_b
    .globl	sparc_b
sparc_b:
    .asciz	"b"
    .size	sparc_b, 2

    .type	sparc_taken,@object             // @sparc_taken
    .globl	sparc_taken
sparc_taken:
    .asciz	"pt"
    .size	sparc_taken, 3

    .type	sparc_not_taken,@object         // @sparc_not_taken
    .globl	sparc_not_taken
sparc_not_taken:
    .asciz	"pn"
    .size	sparc_not_taken, 3

    .type	sparc_cmp_left,@object          // @sparc_cmp_left
    .globl	sparc_cmp_left
sparc_cmp_left:
    .asciz	"__asmx_sparc_left"
    .size	sparc_cmp_left, 18

    .type	sparc_cmp_right,@object         // @sparc_cmp_right
    .globl	sparc_cmp_right
sparc_cmp_right:
    .asciz	"__asmx_sparc_right"
    .size	sparc_cmp_right, 19

    .type	sparc_cmp_capture,@object       // @sparc_cmp_capture
    .globl	sparc_cmp_capture
sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"
    .size	sparc_cmp_capture, 62

    .type	sparc_narrow_signed,@object     // @sparc_narrow_signed
    .globl	sparc_narrow_signed
sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_signed, 67

    .type	sparc_narrow_unsigned,@object   // @sparc_narrow_unsigned
    .globl	sparc_narrow_unsigned
sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_unsigned, 65

    .type	sparc_narrow_left,@object       // @sparc_narrow_left
    .globl	sparc_narrow_left
sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"
    .size	sparc_narrow_left, 18

    .type	sparc_narrow_right,@object      // @sparc_narrow_right
    .globl	sparc_narrow_right
sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"
    .size	sparc_narrow_right, 18

    .type	sparc_branch_condition,@object  // @sparc_branch_condition
    .globl	sparc_branch_condition
sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"
    .size	sparc_branch_condition, 36

    .type	sparc_branch,@object            // @sparc_branch
    .globl	sparc_branch
sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"
    .size	sparc_branch, 40

    .type	sparc_jump,@object              // @sparc_jump
    .globl	sparc_jump
sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	sparc_jump, 20

    .type	sparc_branches,@object          // @sparc_branches
    .globl	sparc_branches
sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"
    .size	sparc_branches, 341

    .type	sparc_memory_ops,@object        // @sparc_memory_ops
    .globl	sparc_memory_ops
sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"
    .size	sparc_memory_ops, 92

    .type	sparc_access_load,@object       // @sparc_access_load
    .globl	sparc_access_load
sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"
    .size	sparc_access_load, 40

    .type	sparc_access_store,@object      // @sparc_access_store
    .globl	sparc_access_store
sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"
    .size	sparc_access_store, 24

    .type	sparc_access_load_immediate,@object // @sparc_access_load_immediate
    .globl	sparc_access_load_immediate
sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"
    .size	sparc_access_load_immediate, 40

    .type	sparc_access_store_immediate,@object // @sparc_access_store_immediate
    .globl	sparc_access_store_immediate
sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"
    .size	sparc_access_store_immediate, 24

    .type	sparc_memory_value,@object      // @sparc_memory_value
    .globl	sparc_memory_value
sparc_memory_value:
    .asciz	"__asmx_sparc_memory"
    .size	sparc_memory_value, 20

    .type	sparc_endian_value,@object      // @sparc_endian_value
    .globl	sparc_endian_value
sparc_endian_value:
    .asciz	"__asmx_endian_value"
    .size	sparc_endian_value, 20

    .type	sparc_memory_extend,@object     // @sparc_memory_extend
    .globl	sparc_memory_extend
sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"
    .size	sparc_memory_extend, 40

    .type	sparc_memory_move,@object       // @sparc_memory_move
    .globl	sparc_memory_move
sparc_memory_move:
    .asciz	"    mov #a, #s\n"
    .size	sparc_memory_move, 16

    .type	sparc_float_memory_value,@object // @sparc_float_memory_value
    .globl	sparc_float_memory_value
sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"
    .size	sparc_float_memory_value, 23

    .type	sparc_ld,@object                // @sparc_ld
    .globl	sparc_ld
sparc_ld:
    .asciz	"ld"
    .size	sparc_ld, 3

    .type	sparc_ldd,@object               // @sparc_ldd
    .globl	sparc_ldd
sparc_ldd:
    .asciz	"ldd"
    .size	sparc_ldd, 4

    .type	sparc_st,@object                // @sparc_st
    .globl	sparc_st
sparc_st:
    .asciz	"st"
    .size	sparc_st, 3

    .type	sparc_std,@object               // @sparc_std
    .globl	sparc_std
sparc_std:
    .asciz	"std"
    .size	sparc_std, 4

    .type	sparc_call,@object              // @sparc_call
    .globl	sparc_call
sparc_call:
    .asciz	"call"
    .size	sparc_call, 5

    .type	sparc_call_value,@object        // @sparc_call_value
    .globl	sparc_call_value
sparc_call_value:
    .asciz	"    call out0, #s"
    .size	sparc_call_value, 18

    .type	sparc_call_void,@object         // @sparc_call_void
    .globl	sparc_call_void
sparc_call_void:
    .asciz	"    call_void #s"
    .size	sparc_call_void, 17

    .type	sparc_call_float,@object        // @sparc_call_float
    .globl	sparc_call_float
sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"
    .size	sparc_call_float, 37

    .type	sparc_call_result,@object       // @sparc_call_result
    .globl	sparc_call_result
sparc_call_result:
    .asciz	"__asmx_sparc_call_value"
    .size	sparc_call_result, 24

    .type	sparc_call_argument,@object     // @sparc_call_argument
    .globl	sparc_call_argument
sparc_call_argument:
    .asciz	", #s"
    .size	sparc_call_argument, 5

    .type	sparc_call_void_clobber,@object // @sparc_call_void_clobber
    .globl	sparc_call_void_clobber
sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"
    .size	sparc_call_void_clobber, 21

    .type	sparc_call_clobbers,@object     // @sparc_call_clobbers
    .globl	sparc_call_clobbers
sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"
    .size	sparc_call_clobbers, 120

    .section	".note.GNU-stack","",@progbits
