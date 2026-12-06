    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	sparc_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	sparc_register                  // -- Begin function sparc_register
    .p2align	2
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
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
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
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    cmp	x1, #0
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    csel	x9, x10, x9, eq
    b	.LBB0_18
.LBB0_13:                               // %bb.global
    cbz	x8, .LBB0_19
// %bb.14:                              // %bb.global
    cmp	x8, #1
    b.ne	.LBB0_3
// %bb.15:
    adrp	x0, sparc_g1
    add	x0, x0, :lo12:sparc_g1
    ret
.LBB0_16:                               // %bb.local
    cbz	x1, .LBB0_3
// %bb.17:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB0_18:                               // %bb.selected
    lsl	x8, x8, #3
    add	x0, x9, x8
    ret
.LBB0_19:                               // %bb.zero
    adrp	x0, sparc_zero
    add	x0, x0, :lo12:sparc_zero
    ret
                                        // -- End function
    .def	sparc_operand;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_operand                   // -- Begin function sparc_operand
    .p2align	2
sparc_operand:                          // @sparc_operand
.seh_proc sparc_operand
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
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
    b.ls	.LBB1_6
.LBB1_3:                                // %bb.invalid.i
    mov	x0, xzr
    b	.LBB1_5
.LBB1_4:                                // %next.71
    mov	x1, x2
    mov	x19, x0
    bl	asmx_literal
    cmp	x0, #0
    csel	x0, xzr, x19, eq
.LBB1_5:                                // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
.LBB1_6:                                // %next.21.i
    ldrb	w10, [x0, #1]
    cmp	w10, #107
    b.gt	.LBB1_11
// %bb.7:                               // %next.21.i
    cmp	w10, #103
    b.eq	.LBB1_15
// %bb.8:                               // %next.21.i
    cmp	w10, #105
    b.ne	.LBB1_3
// %bb.9:                               // %bb.incoming.i
    cmp	w9, #53
    ccmp	x1, #0, #4, ls
    b.eq	.LBB1_3
// %bb.10:
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
    b	.LBB1_20
.LBB1_11:                               // %next.21.i
    cmp	w10, #108
    b.eq	.LBB1_18
// %bb.12:                              // %next.21.i
    cmp	w10, #111
    b.ne	.LBB1_3
// %bb.13:                              // %bb.outgoing.i
    cmp	w9, #53
    b.hi	.LBB1_3
// %bb.14:                              // %next.50.i
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    cmp	x1, #0
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    csel	x9, x10, x9, eq
    b	.LBB1_20
.LBB1_15:                               // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB1_21
// %bb.16:                              // %bb.global.i
    cbnz	x8, .LBB1_3
// %bb.17:                              // %bb.zero.i
    adrp	x0, sparc_zero
    add	x0, x0, :lo12:sparc_zero
    b	.LBB1_5
.LBB1_18:                               // %bb.local.i
    cbz	x1, .LBB1_3
// %bb.19:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB1_20:                               // %bb.selected.i
    lsl	x8, x8, #3
    add	x0, x9, x8
    b	.LBB1_5
.LBB1_21:
    adrp	x0, sparc_g1
    add	x0, x0, :lo12:sparc_g1
    b	.LBB1_5
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_memory_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
sparc_memory_address:                   // @sparc_memory_address
.seh_proc sparc_memory_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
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
    b.ne	.LBB2_101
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
    b.ne	.LBB2_101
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
    cbnz	w8, .LBB2_101
// %bb.19:                              // %next.15.i152
    ldrb	w9, [x0, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	.LBB2_101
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
    b.ne	.LBB2_102
// %bb.23:                              // %bb.incoming.i171
    mov	x0, xzr
    cbz	x2, .LBB2_102
// %bb.24:                              // %bb.incoming.i171
    cmp	w9, #53
    b.hi	.LBB2_102
// %bb.25:
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
    b	.LBB2_86
.LBB2_26:                               // %next.151
    ldrb	w10, [x0, #1]
    cbnz	w10, .LBB2_101
// %bb.27:                              // %next.155
    ldr	x0, [x8, #16]
    cmp	w9, #45
    b.ne	.LBB2_51
// %bb.28:                              // %next.159
    mov	x1, x3
    mov	x20, x3
    bl	asmx_literal
    cbz	x0, .LBB2_102
// %bb.29:                              // %next.166
    ldr	x8, [x20]
    mov	x3, x20
    neg	x8, x8
    b	.LBB2_54
.LBB2_30:                               // %bb.bare
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	.LBB2_101
// %bb.31:                              // %next.7.i66
    tst	w9, #0xff
    b.ne	.LBB2_101
// %bb.32:                              // %next.15.i74
    ldrb	w9, [x10, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	.LBB2_101
// %bb.33:                              // %next.21.i81
    ldrb	w10, [x10, #1]
    mov	x0, xzr
    cmp	w10, #107
    b.gt	.LBB2_88
// %bb.34:                              // %next.21.i81
    cmp	w10, #103
    b.eq	.LBB2_95
// %bb.35:                              // %next.21.i81
    cmp	w10, #105
    b.ne	.LBB2_102
// %bb.36:                              // %bb.incoming.i93
    mov	x0, xzr
    cbz	x2, .LBB2_102
// %bb.37:                              // %bb.incoming.i93
    cmp	w9, #53
    b.hi	.LBB2_102
// %bb.38:
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
    b	.LBB2_100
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
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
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
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    b	.LBB2_80
.LBB2_51:                               // %bb.index_operand
    ldrb	w8, [x0]
    cmp	w8, #37
    b.eq	.LBB2_18
.LBB2_52:                               // %bb.immediate
    mov	x1, x3
    mov	x20, x3
    bl	asmx_literal
    cbz	x0, .LBB2_102
// %bb.53:                              // %next.189
    ldr	x8, [x20]
    mov	x3, x20
.LBB2_54:                               // %bb.number_range
    sub	x9, x8, #1, lsl #12             // =4096
    cmn	x9, #2, lsl #12                 // =8192
    b.lo	.LBB2_101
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
    cbz	x19, .LBB2_101
// %bb.56:
    mov	w0, #2                          // =0x2
    mov	w9, #16                         // =0x10
    b	.LBB2_106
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
    adrp	x10, sparc_window_out
    add	x10, x10, :lo12:sparc_window_out
    cmp	x2, #0
    adrp	x11, sparc_out
    add	x11, x11, :lo12:sparc_out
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
    adrp	x10, sparc_window_out
    add	x10, x10, :lo12:sparc_window_out
    cmp	x2, #0
    adrp	x11, sparc_out
    add	x11, x11, :lo12:sparc_out
    csel	x10, x11, x10, eq
    b	.LBB2_80
.LBB2_65:                               // %next.21.i159
    cmp	w10, #108
    b.eq	.LBB2_84
// %bb.66:                              // %next.21.i159
    cmp	w10, #111
    b.ne	.LBB2_102
// %bb.67:                              // %bb.outgoing.i161
    cmp	w9, #53
    b.hi	.LBB2_101
// %bb.68:                              // %next.50.i163
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    cmp	x2, #0
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    csel	x9, x10, x9, eq
    b	.LBB2_86
.LBB2_69:                               // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB2_92
// %bb.70:                              // %bb.global.i
    cbnz	x8, .LBB2_6
// %bb.71:                              // %bb.zero.i
    adrp	x19, sparc_zero
    add	x19, x19, :lo12:sparc_zero
    b	.LBB2_7
.LBB2_72:                               // %bb.local.i
    cbz	x2, .LBB2_6
// %bb.73:
    adrp	x10, sparc_local
    add	x10, x10, :lo12:sparc_local
.LBB2_74:                               // %bb.selected.i
    lsl	x8, x8, #3
    add	x19, x10, x8
    b	.LBB2_7
.LBB2_75:                               // %bb.global.i136
    cmp	x9, #1
    b.eq	.LBB2_93
// %bb.76:                              // %bb.global.i136
    cbnz	x9, .LBB2_11
// %bb.77:                              // %bb.zero.i137
    adrp	x19, sparc_zero
    add	x19, x19, :lo12:sparc_zero
    b	.LBB2_12
.LBB2_78:                               // %bb.local.i130
    cbz	x2, .LBB2_11
// %bb.79:
    adrp	x10, sparc_local
    add	x10, x10, :lo12:sparc_local
.LBB2_80:                               // %bb.selected.i127
    lsl	x9, x9, #3
    add	x19, x10, x9
    b	.LBB2_12
.LBB2_81:                               // %bb.global.i175
    cmp	x8, #1
    b.eq	.LBB2_94
// %bb.82:                              // %bb.global.i175
    cbnz	x8, .LBB2_101
// %bb.83:                              // %bb.zero.i176
    adrp	x8, sparc_zero
    add	x8, x8, :lo12:sparc_zero
    mov	x0, xzr
    cbnz	x8, .LBB2_87
    b	.LBB2_102
.LBB2_84:                               // %bb.local.i169
    cbz	x2, .LBB2_101
// %bb.85:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB2_86:                               // %bb.selected.i166
    lsl	x8, x8, #3
    add	x8, x9, x8
    mov	x0, xzr
    cbz	x8, .LBB2_102
.LBB2_87:                               // %sparc_register.exit177
    cbnz	x19, .LBB2_105
    b	.LBB2_102
.LBB2_88:                               // %next.21.i81
    cmp	w10, #108
    b.eq	.LBB2_98
// %bb.89:                              // %next.21.i81
    cmp	w10, #111
    b.ne	.LBB2_102
// %bb.90:                              // %bb.outgoing.i83
    cmp	w9, #53
    b.hi	.LBB2_101
// %bb.91:                              // %next.50.i85
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    cmp	x2, #0
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    csel	x9, x10, x9, eq
    b	.LBB2_100
.LBB2_92:
    adrp	x19, sparc_g1
    add	x19, x19, :lo12:sparc_g1
    b	.LBB2_7
.LBB2_93:
    adrp	x19, sparc_g1
    add	x19, x19, :lo12:sparc_g1
    b	.LBB2_12
.LBB2_94:
    adrp	x8, sparc_g1
    add	x8, x8, :lo12:sparc_g1
    mov	x0, xzr
    cbnz	x8, .LBB2_87
    b	.LBB2_102
.LBB2_95:                               // %bb.global.i97
    cmp	x8, #1
    b.eq	.LBB2_103
// %bb.96:                              // %bb.global.i97
    cbnz	x8, .LBB2_101
// %bb.97:                              // %bb.zero.i98
    adrp	x8, sparc_zero
    add	x8, x8, :lo12:sparc_zero
    mov	x19, x8
    b	.LBB2_105
.LBB2_98:                               // %bb.local.i91
    cbz	x2, .LBB2_101
// %bb.99:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB2_100:                              // %sparc_register.exit99
    lsl	x8, x8, #3
    adds	x19, x9, x8
    b.ne	.LBB2_104
.LBB2_101:
    mov	x0, xzr
.LBB2_102:                              // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
.LBB2_103:
    adrp	x19, sparc_g1
    add	x19, x19, :lo12:sparc_g1
.LBB2_104:
    adrp	x8, sparc_zero
    add	x8, x8, :lo12:sparc_zero
.LBB2_105:                              // %next.224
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
.LBB2_106:                              // %common.ret.sink.split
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
    b	.LBB2_102
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
sparc_memory:                           // @sparc_memory
.seh_proc sparc_memory
// %bb.0:                               // %entry
    sub	sp, sp, #160
    .seh_stackalloc	160
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    stp	x27, x28, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x27, 128
    str	x30, [sp, #144]                 // 8-byte Spill
    .seh_save_reg	x30, 144
    str	d8, [sp, #152]                  // 8-byte Spill
    .seh_save_freg	d8, 152
    .seh_endprologue
    sub	x8, x3, #9
    cmn	x8, #3
    b.lo	.LBB3_50
// %bb.1:                               // %next.246
    ldr	x24, [x2]
    mov	x23, x2
    mov	x19, x1
    str	x0, [sp, #48]                   // 8-byte Spill
    adrp	x1, sparc_memory_ops
    add	x1, x1, :lo12:sparc_memory_ops
    mov	x0, x24
    mov	w2, #7                          // =0x7
    mov	x21, x4
    mov	x22, x3
    bl	asmx_x86_find
    str	x21, [sp, #32]                  // 8-byte Spill
    cbz	x0, .LBB3_6
// %bb.2:                               // %next.291
    ldrb	w28, [x0, #6]
    lsl	x20, x22, #3
    mov	w8, #8                          // =0x8
    ldrb	w21, [x0, #5]
    cmp	x28, #2
    sub	x25, x20, #8
    cset	w26, lo
    cmp	w28, #2
    csel	x8, x25, x8, lo
    ldr	x27, [x8, x23]
    ldrb	w8, [x27]
    cmp	w8, #37
    b.ne	.LBB3_5
// %bb.3:                               // %next.7.i
    ldrb	w8, [x27, #3]
    cbnz	w8, .LBB3_5
// %bb.4:                               // %next.15.i
    ldrb	w9, [x27, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.ls	.LBB3_22
.LBB3_5:                                // %bb.single_operand
    adrp	x8, sparc_st
    add	x8, x8, :lo12:sparc_st
    cmp	w28, #2
    adrp	x9, sparc_ld
    add	x9, x9, :lo12:sparc_ld
    mov	x0, x24
    csel	x1, x9, x8, lo
    bl	asmx_streq
    cbnz	x0, .LBB3_11
    b	.LBB3_51
.LBB3_6:                                // %bb.double_memory
    adrp	x1, sparc_ldd
    add	x1, x1, :lo12:sparc_ldd
    mov	x0, x24
    bl	asmx_streq
    cmp	x0, #0
    cset	w26, ne
    cbz	x0, .LBB3_8
// %bb.7:
    mov	x28, xzr
    b	.LBB3_10
.LBB3_8:                                // %next.269
    mov	x20, x0
    adrp	x1, sparc_std
    add	x1, x1, :lo12:sparc_std
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB3_51
// %bb.9:
    mov	w28, #2                         // =0x2
    mov	x0, x20
.LBB3_10:                               // %bb.direction.thread
    lsl	x20, x22, #3
    cmp	x0, #0
    mov	w8, #8                          // =0x8
    mov	w21, #64                        // =0x40
    sub	x25, x20, #8
    csel	x8, x25, x8, ne
    ldr	x27, [x8, x23]
.LBB3_11:                               // %bb.float_operand
    mov	x0, x27
    mov	x1, x21
    mov	x2, x19
    mov	x27, x21
    bl	asmx_sparc_fp_register
    cmn	x0, #1
    b.eq	.LBB3_50
// %bb.12:                              // %next.333
    mov	x24, x0
    adrp	x21, sparc_float_memory_value
    add	x21, x21, :lo12:sparc_float_memory_value
    tbz	w26, #0, .LBB3_14
// %bb.13:
    ldr	x0, [sp, #48]                   // 8-byte Reload
    mov	w26, #1                         // =0x1
    b	.LBB3_15
.LBB3_14:                               // %next.336
    ldr	x0, [sp, #48]                   // 8-byte Reload
    mov	x1, x19
    mov	x2, x24
    mov	x3, x27
    mov	x4, x21
    bl	asmx_sparc_float_read
    mov	w26, wzr
.LBB3_15:                               // %bb.operands
    sub	x8, x20, #16
    cmp	w26, #0
    mov	w9, #16                         // =0x10
    csel	x8, x8, x9, ne
    sub	x9, x20, #24
    mov	w11, #8                         // =0x8
    ldr	x8, [x8, x23]
    csel	x9, x9, x25, ne
    ldrb	w10, [x8]
    mov	w8, #24                         // =0x18
    csel	x8, x11, x8, ne
    cmp	w10, #44
    b.ne	.LBB3_50
// %bb.16:                              // %next.369
    ldr	x10, [x8, x23]
    ldrb	w10, [x10]
    cmp	w10, #91
    b.ne	.LBB3_50
// %bb.17:                              // %next.378
    ldr	x9, [x9, x23]
    ldrb	w9, [x9]
    cmp	w9, #93
    b.ne	.LBB3_50
// %bb.18:                              // %next.387
    add	x8, x23, x8
    ldr	x2, [sp, #32]                   // 8-byte Reload
    mov	x20, x0
    sub	x1, x22, #5
    add	x0, x8, #8
    mov	x3, x19
    bl	sparc_memory_address
    cbz	x0, .LBB3_51
// %bb.19:                              // %next.405
    tbz	w28, #1, .LBB3_38
// %bb.20:                              // %next.405
    cmp	x27, #8
    mov	x8, x20
    b.eq	.LBB3_39
// %bb.21:                              // %next.414
    mov	x20, x0
    mov	x0, x8
    mov	x1, x19
    mov	x2, x21
    mov	x3, x27
    bl	asmx_native_byte_swap
    mov	x8, x0
    mov	x0, x20
    adrp	x21, sparc_endian_value
    add	x21, x21, :lo12:sparc_endian_value
    b	.LBB3_39
.LBB3_22:                               // %next.21.i
    ldrb	w10, [x27, #1]
    cmp	w10, #107
    b.gt	.LBB3_28
// %bb.23:                              // %next.21.i
    cmp	w10, #103
    b.eq	.LBB3_32
// %bb.24:                              // %next.21.i
    cmp	w10, #105
    b.ne	.LBB3_5
// %bb.25:                              // %bb.incoming.i
    ldr	x10, [sp, #32]                  // 8-byte Reload
    cbz	x10, .LBB3_5
// %bb.26:                              // %bb.incoming.i
    cmp	w9, #53
    b.hi	.LBB3_5
// %bb.27:
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
    b	.LBB3_37
.LBB3_28:                               // %next.21.i
    cmp	w10, #108
    b.eq	.LBB3_35
// %bb.29:                              // %next.21.i
    cmp	w10, #111
    b.ne	.LBB3_5
// %bb.30:                              // %bb.outgoing.i
    cmp	w9, #53
    b.hi	.LBB3_5
// %bb.31:                              // %next.50.i
    ldr	x10, [sp, #32]                  // 8-byte Reload
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    cmp	x10, #0
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    csel	x9, x10, x9, eq
    b	.LBB3_37
.LBB3_32:                               // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB3_47
// %bb.33:                              // %bb.global.i
    cbnz	x8, .LBB3_5
// %bb.34:                              // %bb.zero.i
    adrp	x8, sparc_zero
    add	x8, x8, :lo12:sparc_zero
    b	.LBB3_48
.LBB3_35:                               // %bb.local.i
    ldr	x9, [sp, #32]                   // 8-byte Reload
    cbz	x9, .LBB3_5
// %bb.36:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB3_37:                               // %sparc_register.exit
    lsl	x8, x8, #3
    adds	x8, x9, x8
    b.ne	.LBB3_48
    b	.LBB3_5
.LBB3_38:
    mov	x8, x20
.LBB3_39:                               // %bb.emit
    adrp	x9, .LCPI3_0
    dup	v0.2d, x21
    adrp	x10, .LCPI3_1
    adrp	x11, .LCPI3_2
    ldr	q1, [x9, :lo12:.LCPI3_0]
    adrp	x9, .LCPI3_3
    ldr	q2, [x10, :lo12:.LCPI3_1]
    ldr	q3, [x11, :lo12:.LCPI3_2]
    ldr	q4, [x9, :lo12:.LCPI3_3]
    adrp	x9, sparc_access_store
    add	x9, x9, :lo12:sparc_access_store
    adrp	x10, sparc_access_load
    add	x10, x10, :lo12:sparc_access_load
    stp	q4, q3, [sp]                    // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    stp	q2, q1, [sp, #32]               // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v4.2d
    cmp	w26, #0
    adrp	x11, sparc_access_store_immediate
    add	x11, x11, :lo12:sparc_access_store_immediate
    csel	x9, x10, x9, ne
    adrp	x10, sparc_access_load_immediate
    add	x10, x10, :lo12:sparc_access_load_immediate
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    uzp1	v0.4s, v0.4s, v3.4s
    csel	x10, x10, x11, ne
    cmp	x0, #2
    csel	x1, x10, x9, eq
    mov	x0, x8
    mov	x2, x19
    mov	x3, xzr
    mov	v2.b[0], w27
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v8.8b, v0.8h
    stp	d2, d8, [x19]
    bl	asmx_render
    cbz	w26, .LBB3_55
// %bb.40:                              // %next.454
    cmp	x27, #8
    b.eq	.LBB3_42
// %bb.41:                              // %next.457
    adrp	x2, sparc_memory_value
    add	x2, x2, :lo12:sparc_memory_value
    mov	x1, x19
    mov	x3, x27
    bl	asmx_native_byte_swap
    adrp	x4, sparc_endian_value
    add	x4, x4, :lo12:sparc_endian_value
    b	.LBB3_43
.LBB3_42:
    adrp	x4, sparc_memory_value
    add	x4, x4, :lo12:sparc_memory_value
.LBB3_43:                               // %bb.extend
    cmn	x24, #1
    b.eq	.LBB3_45
// %bb.44:                              // %bb.result_float
    mov	x1, x19
    mov	x2, x24
    mov	x3, x27
    bl	asmx_sparc_float_write
    b	.LBB3_55
.LBB3_45:                               // %next.471
    cbz	x28, .LBB3_53
// %bb.46:                              // %next.476
    mov	w8, #64                         // =0x40
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    sub	x8, x8, x27
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    dup	v0.2d, x8
    adrp	x1, sparc_memory_extend
    add	x1, x1, :lo12:sparc_memory_extend
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    b	.LBB3_54
.LBB3_47:
    adrp	x8, sparc_g1
    add	x8, x8, :lo12:sparc_g1
.LBB3_48:                               // %next.298
    ldr	x0, [sp, #48]                   // 8-byte Reload
    cmp	w28, #1
    mov	x24, #-1                        // =0xffffffffffffffff
    mov	x27, x21
    b.hi	.LBB3_52
// %bb.49:                              // %next.298
    mov	x21, x8
    ldrb	w8, [x8]
    cmp	w8, #48
    b.ne	.LBB3_15
.LBB3_50:
    mov	x0, xzr
.LBB3_51:                               // %common.ret
    .seh_startepilogue
    ldr	d8, [sp, #152]                  // 8-byte Reload
    .seh_save_freg	d8, 152
    ldr	x30, [sp, #144]                 // 8-byte Reload
    .seh_save_reg	x30, 144
    ldp	x27, x28, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x27, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #160
    .seh_stackalloc	160
    .seh_endepilogue
    ret
.LBB3_52:
    mov	x21, x8
    b	.LBB3_15
.LBB3_53:
    adrp	x1, sparc_memory_move
    add	x1, x1, :lo12:sparc_memory_move
.LBB3_54:                               // %bb.result
    mov	x2, x19
    mov	x3, x4
    str	d8, [x19]
    bl	asmx_render
.LBB3_55:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB3_51
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_direct_call;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_direct_call               // -- Begin function sparc_direct_call
    .p2align	2
sparc_direct_call:                      // @sparc_direct_call
.seh_proc sparc_direct_call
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
    cmp	x5, #0
    ccmp	x3, #2, #0, ne
    b.ne	.LBB4_3
// %bb.1:                               // %next.520
    ldr	x21, [x2, #8]
    mov	x19, x1
    mov	x23, x0
    mov	x1, x4
    mov	x22, x6
    mov	x0, x21
    bl	asmx_get_native_call_signature
    cbz	x0, .LBB4_4
// %bb.2:                               // %next.529
    ldr	x8, [x0, #8]
    mov	x20, x0
    cmp	x8, #2
    b.ls	.LBB4_5
.LBB4_3:
    mov	x0, xzr
.LBB4_4:                                // %common.ret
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
.LBB4_5:                                // %next.535
    mov	x0, x20
    mov	w1, #16                         // =0x10
    bl	asmx_native_word_contract
    cbz	x0, .LBB4_4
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
    adrp	x8, sparc_call_value
    add	x8, x8, :lo12:sparc_call_value
    adrp	x9, sparc_call_float
    add	x9, x9, :lo12:sparc_call_float
    cmp	x25, #4
    mov	x2, x19
    csel	x8, x9, x8, eq
    cmp	x24, #6
    adrp	x9, sparc_call_void
    add	x9, x9, :lo12:sparc_call_void
    mov	x3, x21
    csel	x1, x9, x8, eq
    bl	asmx_render
    cbz	x26, .LBB4_18
// %bb.13:                              // %next.605.lr.ph
    mov	x21, xzr
    adrp	x22, sparc_window_out
    add	x22, x22, :lo12:sparc_window_out
    add	x27, x20, #24
    adrp	x20, sparc_call_argument
    add	x20, x20, :lo12:sparc_call_argument
    b	.LBB4_15
.LBB4_14:                               // %bb.render_parameter
                                        //   in Loop: Header=BB4_15 Depth=1
    mov	x1, x20
    mov	x2, x19
    bl	asmx_render
    add	x21, x21, #1
    add	x22, x22, #8
    cmp	x26, x21
    b.eq	.LBB4_18
.LBB4_15:                               // %next.605
                                        // =>This Inner Loop Header: Depth=1
    mov	x3, x22
    cbz	x24, .LBB4_14
// %bb.16:                              // %next.607
                                        //   in Loop: Header=BB4_15 Depth=1
    ldrb	w8, [x27, x21]
    mov	x3, x22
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
    adrp	x1, sparc_call_void_clobber
    add	x1, x1, :lo12:sparc_call_void_clobber
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
.LBB4_20:                               // %bb.finish
    adrp	x1, sparc_call_clobbers
    add	x1, x1, :lo12:sparc_call_clobbers
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x1, x19
    bl	asmx_sparc_float_clobbers
    cmp	x25, #4
    b.ne	.LBB4_22
// %bb.21:                              // %next.666
    cmp	x24, #4
    mov	w8, #64                         // =0x40
    mov	w9, #32                         // =0x20
    csel	x3, x9, x8, eq
    adrp	x4, sparc_call_result
    add	x4, x4, :lo12:sparc_call_result
    mov	x1, x19
    mov	x2, xzr
    bl	asmx_sparc_float_write
.LBB4_22:                               // %bb.saved
    mov	w0, #6                          // =0x6
    strb	wzr, [x23]
    b	.LBB4_4
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_sparc_metadata;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_metadata             // -- Begin function asmx_sparc_metadata
    .p2align	2
asmx_sparc_metadata:                    // @asmx_sparc_metadata
.seh_proc asmx_sparc_metadata
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    adrp	x1, sparc_register_directive
    add	x1, x1, :lo12:sparc_register_directive
    mov	x19, x0
    bl	asmx_streq
    cbz	x0, .LBB5_2
// %bb.1:                               // %bb.known
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
.LBB5_2:                                // %next.694
    adrp	x1, sparc_window_directive
    add	x1, x1, :lo12:sparc_window_directive
    mov	x0, x19
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    b	asmx_streq
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_stack_register;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_stack_register            // -- Begin function sparc_stack_register
    .p2align	2
sparc_stack_register:                   // @sparc_stack_register
.seh_proc sparc_stack_register
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    adrp	x1, sparc_sp
    add	x1, x1, :lo12:sparc_sp
    mov	x19, x0
    bl	asmx_streq
    cbz	x0, .LBB6_2
// %bb.1:                               // %bb.known
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
.LBB6_2:                                // %next.711
    adrp	x1, sparc_o6
    add	x1, x1, :lo12:sparc_o6
    mov	x0, x19
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    b	asmx_streq
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_save_window;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_save_window               // -- Begin function sparc_save_window
    .p2align	2
sparc_save_window:                      // @sparc_save_window
.seh_proc sparc_save_window
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    cmp	x4, #6
    cset	w8, ne
    orr	x8, x5, x8
    cbz	x8, .LBB7_3
.LBB7_1:
    mov	x0, xzr
.LBB7_2:                                // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB7_3:                                // %next.732
    ldr	x21, [x2, #8]
    mov	x19, x1
    mov	x22, x0
    adrp	x1, sparc_sp
    add	x1, x1, :lo12:sparc_sp
    mov	x20, x2
    mov	x0, x21
    mov	x23, x3
    bl	asmx_streq
    cbnz	x0, .LBB7_5
// %bb.4:                               // %sparc_stack_register.exit
    adrp	x1, sparc_o6
    add	x1, x1, :lo12:sparc_o6
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB7_2
.LBB7_5:                                // %next.739
    ldr	x21, [x20, #40]
    adrp	x1, sparc_sp
    add	x1, x1, :lo12:sparc_sp
    mov	x0, x21
    bl	asmx_streq
    cbnz	x0, .LBB7_7
// %bb.6:                               // %sparc_stack_register.exit25
    adrp	x1, sparc_o6
    add	x1, x1, :lo12:sparc_o6
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB7_2
.LBB7_7:                                // %next.746
    ldr	x0, [x20, #24]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB7_2
// %bb.8:                               // %next.755
    ldr	x8, [x19]
    add	x9, x8, #175
    and	x8, x8, #0xf
    cmn	x9, #3921
    cset	w9, lo
    orr	x8, x8, x9
    cbnz	x8, .LBB7_1
// %bb.9:                               // %next.771
    mov	w0, #1                          // =0x1
    str	x0, [x23, #160]
    strb	wzr, [x22]
    b	.LBB7_2
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_sparc_restore;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_sparc_restore:                     // @asmx_sparc_restore
.seh_proc asmx_sparc_restore
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    ldr	x8, [x2]
    mov	x20, x1
    mov	x21, x0
    adrp	x1, sparc_restore
    add	x1, x1, :lo12:sparc_restore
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
    adrp	x1, sparc_g0_name
    add	x1, x1, :lo12:sparc_g0_name
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB8_5
.LBB8_4:                                // %bb.restored
    movi	v0.2d, #0000000000000000
    mov	w0, #1                          // =0x1
    str	d0, [x19, #160]
    b	.LBB8_37
.LBB8_5:                                // %next.812
    adrp	x1, sparc_o0
    add	x1, x1, :lo12:sparc_o0
    mov	x0, x22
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
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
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
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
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
    adrp	x1, sparc_restore_add
    add	x1, x1, :lo12:sparc_restore_add
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x0, x21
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
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    b	.LBB8_35
.LBB8_31:                               // %bb.global.i.i
    cmp	x8, #1
    b.eq	.LBB8_42
// %bb.32:                              // %bb.global.i.i
    cbnz	x8, .LBB8_36
// %bb.33:                              // %bb.zero.i.i
    adrp	x22, sparc_zero
    add	x22, x22, :lo12:sparc_zero
    b	.LBB8_16
.LBB8_34:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB8_35:                               // %bb.selected.i.i
    lsl	x8, x8, #3
    add	x22, x9, x8
    cbnz	x22, .LBB8_16
.LBB8_36:
    mov	x0, xzr
.LBB8_37:                               // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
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
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    b	.LBB8_47
.LBB8_42:
    adrp	x22, sparc_g1
    add	x22, x22, :lo12:sparc_g1
    b	.LBB8_16
.LBB8_43:                               // %bb.global.i.i61
    cmp	x8, #1
    b.eq	.LBB8_48
// %bb.44:                              // %bb.global.i.i61
    cbnz	x8, .LBB8_36
// %bb.45:                              // %bb.zero.i.i62
    adrp	x23, sparc_zero
    add	x23, x23, :lo12:sparc_zero
    b	.LBB8_26
.LBB8_46:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB8_47:                               // %bb.selected.i.i55
    lsl	x8, x8, #3
    add	x23, x9, x8
    cbnz	x23, .LBB8_26
    b	.LBB8_36
.LBB8_48:
    adrp	x23, sparc_g1
    add	x23, x23, :lo12:sparc_g1
    b	.LBB8_26
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	sparc_branch_operands;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
sparc_branch_operands:                  // @sparc_branch_operands
.seh_proc sparc_branch_operands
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
    adrp	x1, sparc_ba
    add	x1, x1, :lo12:sparc_ba
    mov	x0, x26
    bl	asmx_streq
    cbnz	x0, .LBB9_3
// %bb.2:                               // %next.1036
    adrp	x1, sparc_b
    add	x1, x1, :lo12:sparc_b
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_5
.LBB9_3:                                // %bb.jump_target
    ldr	x0, [x22, #8]
    strb	wzr, [x21]
    adrp	x21, sparc_jump
    add	x21, x21, :lo12:sparc_jump
    bl	asmx_native_label
    cbz	x0, .LBB9_33
.LBB9_4:                                // %next.1054
    mov	x3, x0
    mov	x0, x19
    mov	x1, x21
    mov	x2, x20
    bl	asmx_render
    mov	w8, #5                          // =0x5
    b	.LBB9_34
.LBB9_5:                                // %bb.conditional
    adrp	x1, sparc_branches
    add	x1, x1, :lo12:sparc_branches
    mov	x0, x26
    mov	w2, #17                         // =0x11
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
    mov	x28, x0
    adrp	x1, sparc_taken
    add	x1, x1, :lo12:sparc_taken
    mov	x0, x23
    bl	asmx_streq
    cbnz	x0, .LBB9_10
// %bb.9:                               // %next.911
    adrp	x1, sparc_not_taken
    add	x1, x1, :lo12:sparc_not_taken
    mov	x0, x23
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
    adrp	x8, sparc_cmp_left
    add	x8, x8, :lo12:sparc_cmp_left
    adrp	x9, .LCPI9_0
    dup	v0.2d, x8
    ldr	q1, [x9, :lo12:.LCPI9_0]
    adrp	x9, sparc_cmp_right
    add	x9, x9, :lo12:sparc_cmp_right
    adrp	x10, .LCPI9_1
    tst	x26, #0x1
    dup	v2.2d, x9
    ldr	q4, [x10, :lo12:.LCPI9_1]
    mov	x24, x0
    ushl	v3.2d, v0.2d, v1.2d
    mov	x0, x21
    mov	x2, x20
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, xzr
    ushl	v1.2d, v2.2d, v1.2d
    ushl	v2.2d, v2.2d, v4.2d
    fmov	d4, x8
    xtn	v3.2s, v3.2d
    adrp	x8, sparc_narrow_signed
    add	x8, x8, :lo12:sparc_narrow_signed
    xtn	v0.2s, v0.2d
    xtn	v1.2s, v1.2d
    xtn	v2.2s, v2.2d
    mov	w10, v3.s[1]
    mov	w11, v1.s[1]
    mov	v3.b[1], w10
    mov	w10, v0.s[1]
    mov	v1.b[1], w11
    mov	w11, v2.s[1]
    mov	v3.b[2], v0.b[0]
    mov	v1.b[2], v2.b[0]
    mov	v3.b[3], w10
    mov	v1.b[3], w11
    zip1	v3.2s, v4.2s, v3.2s
    fmov	d4, x9
    adrp	x9, sparc_narrow_unsigned
    add	x9, x9, :lo12:sparc_narrow_unsigned
    csel	x1, x9, x8, eq
    zip1	v1.2s, v4.2s, v1.2s
    stp	d3, d1, [x20, #16]
    bl	asmx_render
    cmp	x23, #2
    mov	x21, x0
    adrp	x9, sparc_narrow_left
    add	x9, x9, :lo12:sparc_narrow_left
    b.ne	.LBB9_29
// %bb.15:                              // %bb.default_target
    add	x10, x22, #8
    adrp	x8, sparc_narrow_right
    add	x8, x8, :lo12:sparc_narrow_right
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
    adrp	x8, sparc_out
    add	x8, x8, :lo12:sparc_out
    b	.LBB9_45
.LBB9_26:                               // %next.949
    cmp	x23, #4
    b.ne	.LBB9_33
// %bb.27:                              // %next.953
    ldr	x24, [x22, #8]
    mov	x25, x0
    adrp	x1, sparc_xcc
    add	x1, x1, :lo12:sparc_xcc
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB9_35
// %bb.28:
    adrp	x9, sparc_cmp_left
    add	x9, x9, :lo12:sparc_cmp_left
    adrp	x8, sparc_cmp_right
    add	x8, x8, :lo12:sparc_cmp_right
    mov	x0, x25
    b	.LBB9_30
.LBB9_29:
    adrp	x8, sparc_narrow_right
    add	x8, x8, :lo12:sparc_narrow_right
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
    adrp	x1, sparc_branch_condition
    add	x1, x1, :lo12:sparc_branch_condition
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
    uzp1	v7.4s, v19.4s, v18.4s
    mov	x0, x21
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v0.4s, v6.4s, v0.4s
    mov	x2, x20
    uzp1	v1.4s, v1.4s, v3.4s
    mov	x3, xzr
    uzp1	v2.8h, v5.8h, v2.8h
    uzp1	v3.8h, v7.8h, v4.8h
    uzp1	v0.8h, v0.8h, v1.8h
    xtn	v1.8b, v2.8h
    xtn	v2.8b, v3.8h
    xtn	v0.8b, v0.8h
    str	d1, [x20]
    stp	d2, d0, [x20, #16]
    bl	asmx_render
    mov	x0, x22
    adrp	x21, sparc_branch
    add	x21, x21, :lo12:sparc_branch
    bl	asmx_native_label
    cbnz	x0, .LBB9_4
.LBB9_33:
    mov	x8, xzr
.LBB9_34:                               // %common.ret
    mov	x0, x8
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
.LBB9_35:                               // %next.963
    adrp	x1, sparc_icc
    add	x1, x1, :lo12:sparc_icc
    mov	x0, x24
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
    adrp	x8, sparc_window_out
    add	x8, x8, :lo12:sparc_window_out
    cmp	x24, #0
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    csel	x8, x10, x8, eq
    b	.LBB9_45
.LBB9_40:                               // %bb.global.i
    cmp	x9, #1
    b.eq	.LBB9_46
// %bb.41:                              // %bb.global.i
    cbnz	x9, .LBB9_33
// %bb.42:                              // %bb.zero.i
    adrp	x8, sparc_zero
    add	x8, x8, :lo12:sparc_zero
    mov	x9, x8
    b	.LBB9_30
.LBB9_43:                               // %bb.local.i
    cbz	x24, .LBB9_33
// %bb.44:
    adrp	x8, sparc_local
    add	x8, x8, :lo12:sparc_local
.LBB9_45:                               // %sparc_register.exit
    lsl	x9, x9, #3
    adds	x9, x8, x9
    b.ne	.LBB9_47
    b	.LBB9_33
.LBB9_46:
    adrp	x9, sparc_g1
    add	x9, x9, :lo12:sparc_g1
.LBB9_47:
    adrp	x8, sparc_zero
    add	x8, x8, :lo12:sparc_zero
    b	.LBB9_30
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_sparc;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_lower_sparc:                       // @asmx_lower_sparc
.seh_proc asmx_lower_sparc
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x19, 32
    stp	x21, x22, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x21, 48
    stp	x23, x24, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x23, 64
    stp	x25, x26, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x25, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    .seh_endprologue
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
    adrp	x1, sparc_save
    add	x1, x1, :lo12:sparc_save
    mov	x0, x25
    mov	x26, x6
    bl	asmx_streq
    cbz	x0, .LBB10_6
// %bb.5:                               // %bb.save
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x21
    mov	x4, x24
    mov	x5, x22
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x25, x26, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x25, 80
    ldp	x23, x24, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x23, 64
    ldp	x21, x22, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x21, 48
    ldp	x19, x20, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x19, 32
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    b	sparc_save_window
.LBB10_6:                               // %next.1086
    cmp	x24, #1
    b.ne	.LBB10_18
// %bb.7:                               // %next.1090
    adrp	x1, sparc_retl
    add	x1, x1, :lo12:sparc_retl
    mov	x0, x25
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
    adrp	x1, sparc_cmp
    add	x1, x1, :lo12:sparc_cmp
    mov	x0, x25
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
    adrp	x1, sparc_cmp_capture
    add	x1, x1, :lo12:sparc_cmp_capture
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x0, x20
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
    bl	asmx_render
    mov	w0, #1                          // =0x1
    strb	w0, [x21, #40]
    b	.LBB10_71
.LBB10_18:                              // %bb.branch
    adrp	x1, sparc_call
    add	x1, x1, :lo12:sparc_call
    mov	x0, x25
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
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x25, x26, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x25, 80
    ldp	x23, x24, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x23, 64
    ldp	x21, x22, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x21, 48
    ldp	x19, x20, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x19, 32
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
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
    adrp	x9, sparc_out
    add	x9, x9, :lo12:sparc_out
    b	.LBB10_44
.LBB10_29:                              // %next.1098
    adrp	x1, sparc_ret
    add	x1, x1, :lo12:sparc_ret
    mov	x0, x25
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
    adrp	x9, sparc_window_out
    add	x9, x9, :lo12:sparc_window_out
    cmp	x22, #0
    adrp	x10, sparc_out
    add	x10, x10, :lo12:sparc_out
    csel	x9, x10, x9, eq
    b	.LBB10_44
.LBB10_39:                              // %bb.global.i
    cmp	x8, #1
    b.eq	.LBB10_45
// %bb.40:                              // %bb.global.i
    cbnz	x8, .LBB10_70
// %bb.41:                              // %bb.zero.i
    adrp	x21, sparc_zero
    add	x21, x21, :lo12:sparc_zero
    b	.LBB10_46
.LBB10_42:                              // %bb.local.i
    cbz	x22, .LBB10_70
// %bb.43:
    adrp	x9, sparc_local
    add	x9, x9, :lo12:sparc_local
.LBB10_44:                              // %sparc_register.exit
    lsl	x8, x8, #3
    adds	x21, x9, x8
    b.ne	.LBB10_46
    b	.LBB10_70
.LBB10_45:
    adrp	x21, sparc_g1
    add	x21, x21, :lo12:sparc_g1
.LBB10_46:                              // %next.1248
    ldrb	w26, [x21]
    cmp	x24, #2
    b.ne	.LBB10_51
// %bb.47:                              // %bb.clear
    adrp	x1, sparc_clr
    add	x1, x1, :lo12:sparc_clr
    mov	x0, x25
    bl	asmx_streq
    cbz	x0, .LBB10_70
// %bb.48:
    adrp	x0, sparc_zero
    add	x0, x0, :lo12:sparc_zero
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
    adrp	x1, sparc_sethi
    add	x1, x1, :lo12:sparc_sethi
    mov	x0, x25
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
    adrp	x1, sparc_high_value
    add	x1, x1, :lo12:sparc_high_value
    mov	x0, x20
    mov	x2, x19
    lsl	w9, w8, #2
    mov	x3, x21
    mov	v0.b[1], w9
    lsr	x9, x8, #6
    lsr	x8, x8, #14
    mov	v0.b[2], w9
    mov	v0.b[3], w8
    str	d0, [x19]
    b	.LBB10_59
.LBB10_57:                              // %next.1390
    add	x9, x19, #8
    adrp	x1, sparc_unary
    add	x1, x1, :lo12:sparc_unary
    mov	w8, #16                         // =0x10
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
    adrp	x1, sparc_operations
    add	x1, x1, :lo12:sparc_operations
    mov	x0, x25
    mov	w2, #17                         // =0x11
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
    adrp	x1, sparc_div_guard
    add	x1, x1, :lo12:sparc_div_guard
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    cmp	w26, #48
    b.eq	.LBB10_3
// %bb.67:
    mov	x20, x0
    b	.LBB10_74
.LBB10_68:                              // %next.1369
    adrp	x1, sparc_mov
    add	x1, x1, :lo12:sparc_mov
    mov	x0, x25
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
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x25, x26, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x25, 80
    ldp	x23, x24, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x23, 64
    ldp	x21, x22, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x21, 48
    ldp	x19, x20, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x19, 32
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
.LBB10_72:                              // %next.1317
    adrp	x1, sparc_negate_rhs
    add	x1, x1, :lo12:sparc_negate_rhs
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, sparc_inverted
    add	x8, x8, :lo12:sparc_inverted
    mov	x20, x0
    dup	v0.2d, x8
    ldp	q1, q2, [sp]                    // 32-byte Folded Reload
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
    adrp	x1, sparc_binary
    add	x1, x1, :lo12:sparc_binary
    add	x10, x24, #8
    mov	w8, #8                          // =0x8
    mov	x9, x19
    b	.LBB10_58
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	sparc_operations                // @sparc_operations
sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"

    .globl	sparc_out                       // @sparc_out
sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"

    .globl	sparc_window_out                // @sparc_window_out
sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"

    .globl	sparc_local                     // @sparc_local
sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"

    .globl	sparc_g1                        // @sparc_g1
sparc_g1:
    .asciz	"g1"

    .globl	sparc_zero                      // @sparc_zero
sparc_zero:
    .asciz	"0"

    .globl	sparc_sp                        // @sparc_sp
sparc_sp:
    .asciz	"%sp"

    .globl	sparc_o6                        // @sparc_o6
sparc_o6:
    .asciz	"%o6"

    .globl	sparc_o0                        // @sparc_o0
sparc_o0:
    .asciz	"%o0"

    .globl	sparc_g0_name                   // @sparc_g0_name
sparc_g0_name:
    .asciz	"%g0"

    .globl	sparc_save                      // @sparc_save
sparc_save:
    .asciz	"save"

    .globl	sparc_restore                   // @sparc_restore
sparc_restore:
    .asciz	"restore"

    .globl	sparc_retl                      // @sparc_retl
sparc_retl:
    .asciz	"retl"

    .globl	sparc_ret                       // @sparc_ret
sparc_ret:
    .asciz	"ret"

    .globl	sparc_mov                       // @sparc_mov
sparc_mov:
    .asciz	"mov"

    .globl	sparc_clr                       // @sparc_clr
sparc_clr:
    .asciz	"clr"

    .globl	sparc_sethi                     // @sparc_sethi
sparc_sethi:
    .asciz	"sethi"

    .globl	sparc_register_directive        // @sparc_register_directive
sparc_register_directive:
    .asciz	".register"

    .globl	sparc_window_directive          // @sparc_window_directive
sparc_window_directive:
    .asciz	".cfi_window_save"

    .globl	sparc_binary                    // @sparc_binary
sparc_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	sparc_unary                     // @sparc_unary
sparc_unary:
    .asciz	"    mov #b, #c\n"

    .globl	sparc_high_value                // @sparc_high_value
sparc_high_value:
    .asciz	"    mov #s, #0\n"

    .globl	sparc_negate_rhs                // @sparc_negate_rhs
sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"

    .globl	sparc_inverted                  // @sparc_inverted
sparc_inverted:
    .asciz	"__asmx_sparc_not"

    .globl	sparc_div_guard                 // @sparc_div_guard
sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"

    .globl	sparc_restore_add               // @sparc_restore_add
sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"

    .globl	sparc_cmp                       // @sparc_cmp
sparc_cmp:
    .asciz	"cmp"

    .globl	sparc_icc                       // @sparc_icc
sparc_icc:
    .asciz	"%icc"

    .globl	sparc_xcc                       // @sparc_xcc
sparc_xcc:
    .asciz	"%xcc"

    .globl	sparc_ba                        // @sparc_ba
sparc_ba:
    .asciz	"ba"

    .globl	sparc_b                         // @sparc_b
sparc_b:
    .asciz	"b"

    .globl	sparc_taken                     // @sparc_taken
sparc_taken:
    .asciz	"pt"

    .globl	sparc_not_taken                 // @sparc_not_taken
sparc_not_taken:
    .asciz	"pn"

    .globl	sparc_cmp_left                  // @sparc_cmp_left
sparc_cmp_left:
    .asciz	"__asmx_sparc_left"

    .globl	sparc_cmp_right                 // @sparc_cmp_right
sparc_cmp_right:
    .asciz	"__asmx_sparc_right"

    .globl	sparc_cmp_capture               // @sparc_cmp_capture
sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"

    .globl	sparc_narrow_signed             // @sparc_narrow_signed
sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"

    .globl	sparc_narrow_unsigned           // @sparc_narrow_unsigned
sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"

    .globl	sparc_narrow_left               // @sparc_narrow_left
sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"

    .globl	sparc_narrow_right              // @sparc_narrow_right
sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"

    .globl	sparc_branch_condition          // @sparc_branch_condition
sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"

    .globl	sparc_branch                    // @sparc_branch
sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"

    .globl	sparc_jump                      // @sparc_jump
sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	sparc_branches                  // @sparc_branches
sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"

    .globl	sparc_memory_ops                // @sparc_memory_ops
sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"

    .globl	sparc_access_load               // @sparc_access_load
sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"

    .globl	sparc_access_store              // @sparc_access_store
sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"

    .globl	sparc_access_load_immediate     // @sparc_access_load_immediate
sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"

    .globl	sparc_access_store_immediate    // @sparc_access_store_immediate
sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"

    .globl	sparc_memory_value              // @sparc_memory_value
sparc_memory_value:
    .asciz	"__asmx_sparc_memory"

    .globl	sparc_endian_value              // @sparc_endian_value
sparc_endian_value:
    .asciz	"__asmx_endian_value"

    .globl	sparc_memory_extend             // @sparc_memory_extend
sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"

    .globl	sparc_memory_move               // @sparc_memory_move
sparc_memory_move:
    .asciz	"    mov #a, #s\n"

    .globl	sparc_float_memory_value        // @sparc_float_memory_value
sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"

    .globl	sparc_ld                        // @sparc_ld
sparc_ld:
    .asciz	"ld"

    .globl	sparc_ldd                       // @sparc_ldd
sparc_ldd:
    .asciz	"ldd"

    .globl	sparc_st                        // @sparc_st
sparc_st:
    .asciz	"st"

    .globl	sparc_std                       // @sparc_std
sparc_std:
    .asciz	"std"

    .globl	sparc_call                      // @sparc_call
sparc_call:
    .asciz	"call"

    .globl	sparc_call_value                // @sparc_call_value
sparc_call_value:
    .asciz	"    call out0, #s"

    .globl	sparc_call_void                 // @sparc_call_void
sparc_call_void:
    .asciz	"    call_void #s"

    .globl	sparc_call_float                // @sparc_call_float
sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"

    .globl	sparc_call_result               // @sparc_call_result
sparc_call_result:
    .asciz	"__asmx_sparc_call_value"

    .globl	sparc_call_argument             // @sparc_call_argument
sparc_call_argument:
    .asciz	", #s"

    .globl	sparc_call_void_clobber         // @sparc_call_void_clobber
sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"

    .globl	sparc_call_clobbers             // @sparc_call_clobbers
sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"

