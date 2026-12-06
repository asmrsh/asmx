    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_register                 ; -- Begin function sparc_register
    .p2align	2
_sparc_register:                        ; @sparc_register
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    cmp	w8, #37
    b.ne	LBB0_3
; %bb.1:                                ; %next.7
    ldrb	w8, [x0, #3]
    cbnz	w8, LBB0_3
; %bb.2:                                ; %next.15
    ldrb	w9, [x0, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.ls	LBB0_4
LBB0_3:                                 ; %bb.invalid
    mov	x0, #0                          ; =0x0
    ret
LBB0_4:                                 ; %next.21
    ldrb	w10, [x0, #1]
    cmp	w10, #107
    b.gt	LBB0_9
; %bb.5:                                ; %next.21
    cmp	w10, #103
    b.eq	LBB0_13
; %bb.6:                                ; %next.21
    cmp	w10, #105
    b.ne	LBB0_3
; %bb.7:                                ; %bb.incoming
    cmp	w9, #53
    ccmp	x1, #0, #4, ls
    b.eq	LBB0_3
; %bb.8:
Lloh0:
    adrp	x9, _sparc_out@PAGE
Lloh1:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB0_18
LBB0_9:                                 ; %next.21
    cmp	w10, #108
    b.eq	LBB0_16
; %bb.10:                               ; %next.21
    cmp	w10, #111
    b.ne	LBB0_3
; %bb.11:                               ; %bb.outgoing
    cmp	w9, #53
    b.hi	LBB0_3
; %bb.12:                               ; %next.50
Lloh2:
    adrp	x9, _sparc_window_out@PAGE
Lloh3:
    add	x9, x9, _sparc_window_out@PAGEOFF
Lloh4:
    adrp	x10, _sparc_out@PAGE
Lloh5:
    add	x10, x10, _sparc_out@PAGEOFF
    cmp	x1, #0
    csel	x9, x10, x9, eq
    b	LBB0_18
LBB0_13:                                ; %bb.global
    cbz	x8, LBB0_19
; %bb.14:                               ; %bb.global
    cmp	x8, #1
    b.ne	LBB0_3
; %bb.15:
Lloh6:
    adrp	x0, _sparc_g1@PAGE
Lloh7:
    add	x0, x0, _sparc_g1@PAGEOFF
    ret
LBB0_16:                                ; %bb.local
    cbz	x1, LBB0_3
; %bb.17:
Lloh8:
    adrp	x9, _sparc_local@PAGE
Lloh9:
    add	x9, x9, _sparc_local@PAGEOFF
LBB0_18:                                ; %bb.selected
    lsl	x8, x8, #3
    add	x0, x9, x8
    ret
LBB0_19:                                ; %bb.zero
Lloh10:
    adrp	x0, _sparc_zero@PAGE
Lloh11:
    add	x0, x0, _sparc_zero@PAGEOFF
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
                                        ; -- End function
    .globl	_sparc_operand                  ; -- Begin function sparc_operand
    .p2align	2
_sparc_operand:                         ; @sparc_operand
    .cfi_startproc
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    cmp	w8, #37
    b.ne	LBB1_4
; %bb.1:                                ; %next.7.i
    ldrb	w8, [x0, #3]
    cbnz	w8, LBB1_3
; %bb.2:                                ; %next.15.i
    ldrb	w9, [x0, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.ls	LBB1_5
LBB1_3:                                 ; %bb.invalid.i
    mov	x0, #0                          ; =0x0
    ret
LBB1_4:                                 ; %next.71
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
    mov	x1, x2
    bl	_asmx_literal
    cmp	x0, #0
    csel	x0, xzr, x19, eq
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB1_5:                                 ; %next.21.i
    ldrb	w10, [x0, #1]
    cmp	w10, #107
    b.gt	LBB1_10
; %bb.6:                                ; %next.21.i
    cmp	w10, #103
    b.eq	LBB1_14
; %bb.7:                                ; %next.21.i
    cmp	w10, #105
    b.ne	LBB1_3
; %bb.8:                                ; %bb.incoming.i
    cmp	w9, #53
    ccmp	x1, #0, #4, ls
    b.eq	LBB1_3
; %bb.9:
Lloh12:
    adrp	x9, _sparc_out@PAGE
Lloh13:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB1_19
LBB1_10:                                ; %next.21.i
    cmp	w10, #108
    b.eq	LBB1_17
; %bb.11:                               ; %next.21.i
    cmp	w10, #111
    b.ne	LBB1_3
; %bb.12:                               ; %bb.outgoing.i
    cmp	w9, #53
    b.hi	LBB1_3
; %bb.13:                               ; %next.50.i
Lloh14:
    adrp	x9, _sparc_window_out@PAGE
Lloh15:
    add	x9, x9, _sparc_window_out@PAGEOFF
Lloh16:
    adrp	x10, _sparc_out@PAGE
Lloh17:
    add	x10, x10, _sparc_out@PAGEOFF
    cmp	x1, #0
    csel	x9, x10, x9, eq
    b	LBB1_19
LBB1_14:                                ; %bb.global.i
    cmp	x8, #1
    b.eq	LBB1_20
; %bb.15:                               ; %bb.global.i
    cbnz	x8, LBB1_3
; %bb.16:                               ; %bb.zero.i
Lloh18:
    adrp	x0, _sparc_zero@PAGE
Lloh19:
    add	x0, x0, _sparc_zero@PAGEOFF
    ret
LBB1_17:                                ; %bb.local.i
    cbz	x1, LBB1_3
; %bb.18:
Lloh20:
    adrp	x9, _sparc_local@PAGE
Lloh21:
    add	x9, x9, _sparc_local@PAGEOFF
LBB1_19:                                ; %bb.selected.i
    lsl	x8, x8, #3
    add	x0, x9, x8
    ret
LBB1_20:
Lloh22:
    adrp	x0, _sparc_g1@PAGE
Lloh23:
    add	x0, x0, _sparc_g1@PAGEOFF
    ret
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sparc_memory_address
lCPI2_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI2_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI2_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI2_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_memory_address
    .p2align	2
_sparc_memory_address:                  ; @sparc_memory_address
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x8, x0
    ldr	x0, [x0]
    mov	x10, x0
    ldrb	w9, [x0, #3]!
    cmp	x1, #1
    b.ne	LBB2_8
; %bb.1:                                ; %next.100
    ands	w8, w9, #0xff
    b.eq	LBB2_30
; %bb.2:                                ; %next.100
    cmp	w8, #45
    b.eq	LBB2_4
; %bb.3:                                ; %next.100
    cmp	w8, #43
    b.ne	LBB2_99
LBB2_4:                                 ; %next.111
    fmov	s0, w9
    strb	wzr, [x10, #3]
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	LBB2_6
; %bb.5:                                ; %next.15.i
    ldrb	w11, [x10, #2]
    sub	x8, x11, #48
    cmp	x8, #7
    b.ls	LBB2_39
LBB2_6:                                 ; %bb.invalid.i
    mov	x19, #0                         ; =0x0
LBB2_7:                                 ; %sparc_register.exit
    str	b0, [x0]
    b	LBB2_15
LBB2_8:                                 ; %bb.spaced
    ldrb	w11, [x10]
    cmp	w11, #37
    b.ne	LBB2_11
; %bb.9:                                ; %next.7.i105
    tst	w9, #0xff
    b.ne	LBB2_11
; %bb.10:                               ; %next.15.i113
    ldrb	w11, [x10, #2]
    sub	x9, x11, #48
    cmp	x9, #7
    b.ls	LBB2_44
LBB2_11:                                ; %bb.invalid.i103
    mov	x19, #0                         ; =0x0
LBB2_12:                                ; %sparc_register.exit138
    ldr	x0, [x8, #8]
    ldrb	w9, [x0]
    cmp	w9, #45
    b.eq	LBB2_14
; %bb.13:                               ; %sparc_register.exit138
    cmp	w9, #43
    b.ne	LBB2_99
LBB2_14:                                ; %next.147
    cmp	x1, #2
    b.ne	LBB2_26
LBB2_15:                                ; %bb.displacement
    and	w8, w9, #0xff
    cmp	w8, #43
    b.ne	LBB2_50
; %bb.16:                               ; %bb.displacement
    mov	x8, x0
    ldrb	w9, [x8, #1]!
    cmp	w9, #37
    b.ne	LBB2_50
; %bb.17:
    mov	x0, x8
LBB2_18:                                ; %next.7.i144
    ldrb	w8, [x0, #3]
    cbnz	w8, LBB2_99
; %bb.19:                               ; %next.15.i152
    ldrb	w9, [x0, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	LBB2_99
; %bb.20:                               ; %next.21.i159
    mov	x10, #0                         ; =0x0
    ldrb	w11, [x0, #1]
    cmp	w11, #107
    b.gt	LBB2_63
; %bb.21:                               ; %next.21.i159
    cmp	w11, #103
    b.eq	LBB2_79
; %bb.22:                               ; %next.21.i159
    cmp	w11, #105
    mov	x0, x10
    b.ne	LBB2_100
; %bb.23:                               ; %bb.incoming.i171
    mov	x0, #0                          ; =0x0
    cbz	x2, LBB2_100
; %bb.24:                               ; %bb.incoming.i171
    cmp	w9, #53
    b.hi	LBB2_100
; %bb.25:
Lloh24:
    adrp	x9, _sparc_out@PAGE
Lloh25:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB2_84
LBB2_26:                                ; %next.151
    ldrb	w10, [x0, #1]
    cbnz	w10, LBB2_99
; %bb.27:                               ; %next.155
    ldr	x0, [x8, #16]
    cmp	w9, #45
    b.ne	LBB2_49
; %bb.28:                               ; %next.159
    mov	x20, x3
    mov	x1, x3
    bl	_asmx_literal
    cbz	x0, LBB2_100
; %bb.29:                               ; %next.166
    mov	x3, x20
    ldr	x8, [x20]
    neg	x8, x8
    b	LBB2_52
LBB2_30:                                ; %bb.bare
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	LBB2_99
; %bb.31:                               ; %next.7.i66
    tst	w9, #0xff
    b.ne	LBB2_99
; %bb.32:                               ; %next.15.i74
    ldrb	w9, [x10, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	LBB2_99
; %bb.33:                               ; %next.21.i81
    mov	x0, #0                          ; =0x0
    ldrb	w10, [x10, #1]
    cmp	w10, #107
    b.gt	LBB2_86
; %bb.34:                               ; %next.21.i81
    cmp	w10, #103
    b.eq	LBB2_93
; %bb.35:                               ; %next.21.i81
    cmp	w10, #105
    b.ne	LBB2_100
; %bb.36:                               ; %bb.incoming.i93
    mov	x0, #0                          ; =0x0
    cbz	x2, LBB2_100
; %bb.37:                               ; %bb.incoming.i93
    cmp	w9, #53
    b.hi	LBB2_100
; %bb.38:
Lloh26:
    adrp	x9, _sparc_out@PAGE
Lloh27:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB2_98
LBB2_39:                                ; %next.21.i
    ldrb	w10, [x10, #1]
    cmp	w10, #107
    b.gt	LBB2_55
; %bb.40:                               ; %next.21.i
    cmp	w10, #103
    b.eq	LBB2_67
; %bb.41:                               ; %next.21.i
    cmp	w10, #105
    ccmp	x2, #0, #4, eq
    b.eq	LBB2_6
; %bb.42:                               ; %bb.incoming.i
    cmp	w11, #53
    b.hi	LBB2_6
; %bb.43:
Lloh28:
    adrp	x10, _sparc_out@PAGE
Lloh29:
    add	x10, x10, _sparc_out@PAGEOFF
    b	LBB2_72
LBB2_44:                                ; %next.21.i120
    ldrb	w10, [x10, #1]
    cmp	w10, #107
    b.gt	LBB2_59
; %bb.45:                               ; %next.21.i120
    cmp	w10, #103
    b.eq	LBB2_73
; %bb.46:                               ; %next.21.i120
    cmp	w10, #105
    ccmp	x2, #0, #4, eq
    b.eq	LBB2_11
; %bb.47:                               ; %bb.incoming.i132
    cmp	w11, #53
    b.hi	LBB2_11
; %bb.48:
Lloh30:
    adrp	x10, _sparc_out@PAGE
Lloh31:
    add	x10, x10, _sparc_out@PAGEOFF
    b	LBB2_78
LBB2_49:                                ; %bb.index_operand
    ldrb	w8, [x0]
    cmp	w8, #37
    b.eq	LBB2_18
LBB2_50:                                ; %bb.immediate
    mov	x20, x3
    mov	x1, x3
    bl	_asmx_literal
    cbz	x0, LBB2_100
; %bb.51:                               ; %next.189
    mov	x3, x20
    ldr	x8, [x20]
LBB2_52:                                ; %bb.number_range
    sub	x9, x8, #1, lsl #12             ; =4096
    cmn	x9, #2, lsl #12                 ; =8192
    b.lo	LBB2_99
; %bb.53:                               ; %next.213
    dup.2d	v0, x8
Lloh32:
    adrp	x8, lCPI2_0@PAGE
Lloh33:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh34:
    adrp	x8, lCPI2_1@PAGE
Lloh35:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh36:
    adrp	x8, lCPI2_2@PAGE
Lloh37:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh38:
    adrp	x8, lCPI2_3@PAGE
Lloh39:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x3, #24]
    cbz	x19, LBB2_99
; %bb.54:
    mov	w0, #2                          ; =0x2
    mov	w9, #16                         ; =0x10
    b	LBB2_104
LBB2_55:                                ; %next.21.i
    cmp	w10, #108
    b.eq	LBB2_70
; %bb.56:                               ; %next.21.i
    cmp	w10, #111
    b.ne	LBB2_6
; %bb.57:                               ; %bb.outgoing.i
    cmp	w11, #53
    b.hi	LBB2_6
; %bb.58:                               ; %next.50.i
Lloh40:
    adrp	x10, _sparc_window_out@PAGE
Lloh41:
    add	x10, x10, _sparc_window_out@PAGEOFF
Lloh42:
    adrp	x11, _sparc_out@PAGE
Lloh43:
    add	x11, x11, _sparc_out@PAGEOFF
    cmp	x2, #0
    csel	x10, x11, x10, eq
    b	LBB2_72
LBB2_59:                                ; %next.21.i120
    cmp	w10, #108
    b.eq	LBB2_76
; %bb.60:                               ; %next.21.i120
    cmp	w10, #111
    b.ne	LBB2_11
; %bb.61:                               ; %bb.outgoing.i122
    cmp	w11, #53
    b.hi	LBB2_11
; %bb.62:                               ; %next.50.i124
Lloh44:
    adrp	x10, _sparc_window_out@PAGE
Lloh45:
    add	x10, x10, _sparc_window_out@PAGEOFF
Lloh46:
    adrp	x11, _sparc_out@PAGE
Lloh47:
    add	x11, x11, _sparc_out@PAGEOFF
    cmp	x2, #0
    csel	x10, x11, x10, eq
    b	LBB2_78
LBB2_63:                                ; %next.21.i159
    cmp	w11, #108
    b.eq	LBB2_82
; %bb.64:                               ; %next.21.i159
    cmp	w11, #111
    mov	x0, x10
    b.ne	LBB2_100
; %bb.65:                               ; %bb.outgoing.i161
    cmp	w9, #53
    b.hi	LBB2_99
; %bb.66:                               ; %next.50.i163
Lloh48:
    adrp	x9, _sparc_window_out@PAGE
Lloh49:
    add	x9, x9, _sparc_window_out@PAGEOFF
Lloh50:
    adrp	x10, _sparc_out@PAGE
Lloh51:
    add	x10, x10, _sparc_out@PAGEOFF
    cmp	x2, #0
    csel	x9, x10, x9, eq
    b	LBB2_84
LBB2_67:                                ; %bb.global.i
    cmp	x8, #1
    b.eq	LBB2_90
; %bb.68:                               ; %bb.global.i
    cbnz	x8, LBB2_6
; %bb.69:                               ; %bb.zero.i
Lloh52:
    adrp	x19, _sparc_zero@PAGE
Lloh53:
    add	x19, x19, _sparc_zero@PAGEOFF
    b	LBB2_7
LBB2_70:                                ; %bb.local.i
    cbz	x2, LBB2_6
; %bb.71:
Lloh54:
    adrp	x10, _sparc_local@PAGE
Lloh55:
    add	x10, x10, _sparc_local@PAGEOFF
LBB2_72:                                ; %bb.selected.i
    lsl	x8, x8, #3
    add	x19, x10, x8
    b	LBB2_7
LBB2_73:                                ; %bb.global.i136
    cmp	x9, #1
    b.eq	LBB2_91
; %bb.74:                               ; %bb.global.i136
    cbnz	x9, LBB2_11
; %bb.75:                               ; %bb.zero.i137
Lloh56:
    adrp	x19, _sparc_zero@PAGE
Lloh57:
    add	x19, x19, _sparc_zero@PAGEOFF
    b	LBB2_12
LBB2_76:                                ; %bb.local.i130
    cbz	x2, LBB2_11
; %bb.77:
Lloh58:
    adrp	x10, _sparc_local@PAGE
Lloh59:
    add	x10, x10, _sparc_local@PAGEOFF
LBB2_78:                                ; %bb.selected.i127
    lsl	x9, x9, #3
    add	x19, x10, x9
    b	LBB2_12
LBB2_79:                                ; %bb.global.i175
    cmp	x8, #1
    b.eq	LBB2_92
; %bb.80:                               ; %bb.global.i175
    cbnz	x8, LBB2_99
; %bb.81:                               ; %bb.zero.i176
Lloh60:
    adrp	x8, _sparc_zero@PAGE
Lloh61:
    add	x8, x8, _sparc_zero@PAGEOFF
    mov	x0, #0                          ; =0x0
    cbnz	x8, LBB2_85
    b	LBB2_100
LBB2_82:                                ; %bb.local.i169
    cbz	x2, LBB2_99
; %bb.83:
Lloh62:
    adrp	x9, _sparc_local@PAGE
Lloh63:
    add	x9, x9, _sparc_local@PAGEOFF
LBB2_84:                                ; %bb.selected.i166
    lsl	x8, x8, #3
    add	x8, x9, x8
    mov	x0, #0                          ; =0x0
    cbz	x8, LBB2_100
LBB2_85:                                ; %sparc_register.exit177
    cbnz	x19, LBB2_103
    b	LBB2_100
LBB2_86:                                ; %next.21.i81
    cmp	w10, #108
    b.eq	LBB2_96
; %bb.87:                               ; %next.21.i81
    cmp	w10, #111
    b.ne	LBB2_100
; %bb.88:                               ; %bb.outgoing.i83
    cmp	w9, #53
    b.hi	LBB2_99
; %bb.89:                               ; %next.50.i85
Lloh64:
    adrp	x9, _sparc_window_out@PAGE
Lloh65:
    add	x9, x9, _sparc_window_out@PAGEOFF
Lloh66:
    adrp	x10, _sparc_out@PAGE
Lloh67:
    add	x10, x10, _sparc_out@PAGEOFF
    cmp	x2, #0
    csel	x9, x10, x9, eq
    b	LBB2_98
LBB2_90:
Lloh68:
    adrp	x19, _sparc_g1@PAGE
Lloh69:
    add	x19, x19, _sparc_g1@PAGEOFF
    b	LBB2_7
LBB2_91:
Lloh70:
    adrp	x19, _sparc_g1@PAGE
Lloh71:
    add	x19, x19, _sparc_g1@PAGEOFF
    b	LBB2_12
LBB2_92:
Lloh72:
    adrp	x8, _sparc_g1@PAGE
Lloh73:
    add	x8, x8, _sparc_g1@PAGEOFF
    mov	x0, #0                          ; =0x0
    cbnz	x8, LBB2_85
    b	LBB2_100
LBB2_93:                                ; %bb.global.i97
    cmp	x8, #1
    b.eq	LBB2_101
; %bb.94:                               ; %bb.global.i97
    cbnz	x8, LBB2_99
; %bb.95:                               ; %bb.zero.i98
Lloh74:
    adrp	x8, _sparc_zero@PAGE
Lloh75:
    add	x8, x8, _sparc_zero@PAGEOFF
    mov	x19, x8
    b	LBB2_103
LBB2_96:                                ; %bb.local.i91
    cbz	x2, LBB2_99
; %bb.97:
Lloh76:
    adrp	x9, _sparc_local@PAGE
Lloh77:
    add	x9, x9, _sparc_local@PAGEOFF
LBB2_98:                                ; %sparc_register.exit99
    lsl	x8, x8, #3
    adds	x19, x9, x8
    b.ne	LBB2_102
LBB2_99:
    mov	x0, #0                          ; =0x0
LBB2_100:                               ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB2_101:
Lloh78:
    adrp	x19, _sparc_g1@PAGE
Lloh79:
    add	x19, x19, _sparc_g1@PAGEOFF
LBB2_102:
Lloh80:
    adrp	x8, _sparc_zero@PAGE
Lloh81:
    add	x8, x8, _sparc_zero@PAGEOFF
LBB2_103:                               ; %next.224
    dup.2d	v0, x19
Lloh82:
    adrp	x9, lCPI2_0@PAGE
Lloh83:
    ldr	q1, [x9, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh84:
    adrp	x9, lCPI2_1@PAGE
Lloh85:
    ldr	q2, [x9, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh86:
    adrp	x9, lCPI2_2@PAGE
Lloh87:
    ldr	q3, [x9, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh88:
    adrp	x9, lCPI2_3@PAGE
Lloh89:
    ldr	q4, [x9, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x3, #16]
    mov	w0, #1                          ; =0x1
    mov	w9, #24                         ; =0x18
    mov	x19, x8
LBB2_104:                               ; %common.ret.sink.split
    dup.2d	v0, x19
Lloh90:
    adrp	x8, lCPI2_0@PAGE
Lloh91:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh92:
    adrp	x8, lCPI2_1@PAGE
Lloh93:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh94:
    adrp	x8, lCPI2_2@PAGE
Lloh95:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh96:
    adrp	x8, lCPI2_3@PAGE
Lloh97:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x3, x9]
    b	LBB2_100
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpLdr	Lloh88, Lloh89
    .loh AdrpAdrp	Lloh86, Lloh88
    .loh AdrpLdr	Lloh86, Lloh87
    .loh AdrpAdrp	Lloh84, Lloh86
    .loh AdrpLdr	Lloh84, Lloh85
    .loh AdrpAdrp	Lloh82, Lloh84
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpLdr	Lloh96, Lloh97
    .loh AdrpAdrp	Lloh94, Lloh96
    .loh AdrpLdr	Lloh94, Lloh95
    .loh AdrpAdrp	Lloh92, Lloh94
    .loh AdrpLdr	Lloh92, Lloh93
    .loh AdrpAdrp	Lloh90, Lloh92
    .loh AdrpLdr	Lloh90, Lloh91
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sparc_memory
lCPI3_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI3_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI3_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI3_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_memory
    .p2align	2
_sparc_memory:                          ; @sparc_memory
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	x8, x3, #9
    cmn	x8, #3
    b.hs	LBB3_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB3_2:                                 ; %next.246
    sub	sp, sp, #176
    stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
    stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 176
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    .cfi_offset w25, -72
    .cfi_offset w26, -80
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    mov	x21, x4
    mov	x22, x3
    mov	x23, x2
    mov	x19, x1
    str	x0, [sp, #48]                   ; 8-byte Spill
    ldr	x24, [x2]
Lloh98:
    adrp	x1, _sparc_memory_ops@PAGE
Lloh99:
    add	x1, x1, _sparc_memory_ops@PAGEOFF
    mov	x0, x24
    mov	w2, #7                          ; =0x7
    bl	_asmx_x86_find
    str	x21, [sp, #32]                  ; 8-byte Spill
    cbz	x0, LBB3_7
; %bb.3:                                ; %next.291
    ldrb	w21, [x0, #5]
    ldrb	w28, [x0, #6]
    cmp	x28, #2
    cset	w26, lo
    lsl	x25, x22, #3
    sub	x20, x25, #8
    cmp	w28, #2
    mov	w8, #8                          ; =0x8
    csel	x8, x20, x8, lo
    ldr	x27, [x8, x23]
    ldrb	w8, [x27]
    cmp	w8, #37
    b.ne	LBB3_6
; %bb.4:                                ; %next.7.i
    ldrb	w8, [x27, #3]
    cbnz	w8, LBB3_6
; %bb.5:                                ; %next.15.i
    ldrb	w9, [x27, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.ls	LBB3_23
LBB3_6:                                 ; %bb.single_operand
Lloh100:
    adrp	x8, _sparc_st@PAGE
Lloh101:
    add	x8, x8, _sparc_st@PAGEOFF
Lloh102:
    adrp	x9, _sparc_ld@PAGE
Lloh103:
    add	x9, x9, _sparc_ld@PAGEOFF
    cmp	w28, #2
    csel	x1, x9, x8, lo
    mov	x0, x24
    bl	_asmx_streq
    cbnz	x0, LBB3_12
    b	LBB3_51
LBB3_7:                                 ; %bb.double_memory
Lloh104:
    adrp	x1, _sparc_ldd@PAGE
Lloh105:
    add	x1, x1, _sparc_ldd@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cmp	x0, #0
    cset	w26, ne
    cbz	x0, LBB3_9
; %bb.8:
    mov	x28, #0                         ; =0x0
    b	LBB3_11
LBB3_9:                                 ; %next.269
    mov	x20, x0
Lloh106:
    adrp	x1, _sparc_std@PAGE
Lloh107:
    add	x1, x1, _sparc_std@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB3_51
; %bb.10:
    mov	w28, #2                         ; =0x2
    mov	x0, x20
LBB3_11:                                ; %bb.direction.thread
    lsl	x25, x22, #3
    sub	x20, x25, #8
    mov	w8, #8                          ; =0x8
    cmp	x0, #0
    csel	x8, x20, x8, ne
    ldr	x27, [x8, x23]
    mov	w21, #64                        ; =0x40
LBB3_12:                                ; %bb.float_operand
    mov	x0, x27
    mov	x27, x21
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_sparc_fp_register
    cmn	x0, #1
    b.eq	LBB3_50
; %bb.13:                               ; %next.333
    mov	x24, x0
Lloh108:
    adrp	x21, _sparc_float_memory_value@PAGE
Lloh109:
    add	x21, x21, _sparc_float_memory_value@PAGEOFF
    tbz	w26, #0, LBB3_15
; %bb.14:
    mov	w26, #1                         ; =0x1
    ldr	x0, [sp, #48]                   ; 8-byte Reload
    b	LBB3_16
LBB3_15:                                ; %next.336
    ldr	x0, [sp, #48]                   ; 8-byte Reload
    mov	x1, x19
    mov	x2, x24
    mov	x3, x27
    mov	x4, x21
    bl	_asmx_sparc_float_read
    mov	w26, #0                         ; =0x0
LBB3_16:                                ; %bb.operands
    sub	x9, x25, #24
    sub	x8, x25, #16
    cmp	w26, #0
    mov	w10, #16                        ; =0x10
    csel	x10, x8, x10, ne
    mov	w8, #24                         ; =0x18
    mov	w11, #8                         ; =0x8
    csel	x8, x11, x8, ne
    csel	x9, x9, x20, ne
    ldr	x10, [x10, x23]
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	LBB3_50
; %bb.17:                               ; %next.369
    ldr	x10, [x8, x23]
    ldrb	w10, [x10]
    cmp	w10, #91
    b.ne	LBB3_50
; %bb.18:                               ; %next.378
    ldr	x9, [x9, x23]
    ldrb	w9, [x9]
    cmp	w9, #93
    b.ne	LBB3_50
; %bb.19:                               ; %next.387
    mov	x20, x0
    add	x8, x23, x8
    sub	x1, x22, #5
    add	x0, x8, #8
    ldr	x2, [sp, #32]                   ; 8-byte Reload
    mov	x3, x19
    bl	_sparc_memory_address
    cbz	x0, LBB3_51
; %bb.20:                               ; %next.405
    tbz	w28, #1, LBB3_38
; %bb.21:                               ; %next.405
    cmp	x27, #8
    mov	x8, x20
    b.eq	LBB3_39
; %bb.22:                               ; %next.414
    mov	x20, x0
    mov	x0, x8
    mov	x1, x19
    mov	x2, x21
    mov	x3, x27
    bl	_asmx_native_byte_swap
    mov	x8, x0
    mov	x0, x20
Lloh110:
    adrp	x21, _sparc_endian_value@PAGE
Lloh111:
    add	x21, x21, _sparc_endian_value@PAGEOFF
    b	LBB3_39
LBB3_23:                                ; %next.21.i
    ldrb	w10, [x27, #1]
    cmp	w10, #107
    b.gt	LBB3_28
; %bb.24:                               ; %next.21.i
    cmp	w10, #103
    b.eq	LBB3_32
; %bb.25:                               ; %next.21.i
    cmp	w10, #105
    ldr	x10, [sp, #32]                  ; 8-byte Reload
    ccmp	x10, #0, #4, eq
    b.eq	LBB3_6
; %bb.26:                               ; %bb.incoming.i
    cmp	w9, #53
    b.hi	LBB3_6
; %bb.27:
Lloh112:
    adrp	x9, _sparc_out@PAGE
Lloh113:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB3_37
LBB3_28:                                ; %next.21.i
    cmp	w10, #108
    b.eq	LBB3_35
; %bb.29:                               ; %next.21.i
    cmp	w10, #111
    b.ne	LBB3_6
; %bb.30:                               ; %bb.outgoing.i
    cmp	w9, #53
    b.hi	LBB3_6
; %bb.31:                               ; %next.50.i
Lloh114:
    adrp	x9, _sparc_window_out@PAGE
Lloh115:
    add	x9, x9, _sparc_window_out@PAGEOFF
Lloh116:
    adrp	x10, _sparc_out@PAGE
Lloh117:
    add	x10, x10, _sparc_out@PAGEOFF
    ldr	x11, [sp, #32]                  ; 8-byte Reload
    cmp	x11, #0
    csel	x9, x10, x9, eq
    b	LBB3_37
LBB3_32:                                ; %bb.global.i
    cmp	x8, #1
    b.eq	LBB3_47
; %bb.33:                               ; %bb.global.i
    cbnz	x8, LBB3_6
; %bb.34:                               ; %bb.zero.i
Lloh118:
    adrp	x8, _sparc_zero@PAGE
Lloh119:
    add	x8, x8, _sparc_zero@PAGEOFF
    b	LBB3_48
LBB3_35:                                ; %bb.local.i
    ldr	x9, [sp, #32]                   ; 8-byte Reload
    cbz	x9, LBB3_6
; %bb.36:
Lloh120:
    adrp	x9, _sparc_local@PAGE
Lloh121:
    add	x9, x9, _sparc_local@PAGEOFF
LBB3_37:                                ; %sparc_register.exit
    lsl	x8, x8, #3
    adds	x8, x9, x8
    b.ne	LBB3_48
    b	LBB3_6
LBB3_38:
    mov	x8, x20
LBB3_39:                                ; %bb.emit
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w27
    dup.2d	v1, x21
Lloh122:
    adrp	x9, lCPI3_0@PAGE
Lloh123:
    ldr	q2, [x9, lCPI3_0@PAGEOFF]
    str	q2, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v2, v1, v2
Lloh124:
    adrp	x9, lCPI3_2@PAGE
Lloh125:
    ldr	q3, [x9, lCPI3_2@PAGEOFF]
    str	q3, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v3, v1, v3
Lloh126:
    adrp	x9, lCPI3_3@PAGE
Lloh127:
    ldr	q4, [x9, lCPI3_3@PAGEOFF]
    str	q4, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v4, v1, v4
    uzp1.4s	v3, v4, v3
Lloh128:
    adrp	x9, lCPI3_1@PAGE
Lloh129:
    ldr	q4, [x9, lCPI3_1@PAGEOFF]
    str	q4, [sp]                        ; 16-byte Spill
    ushl.2d	v1, v1, v4
    uzp1.4s	v1, v1, v2
    uzp1.8h	v1, v1, v3
    xtn.8b	v8, v1
Lloh130:
    adrp	x9, _sparc_access_store@PAGE
Lloh131:
    add	x9, x9, _sparc_access_store@PAGEOFF
    stp	d0, d8, [x19]
Lloh132:
    adrp	x10, _sparc_access_load@PAGE
Lloh133:
    add	x10, x10, _sparc_access_load@PAGEOFF
    cmp	w26, #0
Lloh134:
    adrp	x11, _sparc_access_store_immediate@PAGE
Lloh135:
    add	x11, x11, _sparc_access_store_immediate@PAGEOFF
    csel	x9, x10, x9, ne
Lloh136:
    adrp	x10, _sparc_access_load_immediate@PAGE
Lloh137:
    add	x10, x10, _sparc_access_load_immediate@PAGEOFF
    csel	x10, x10, x11, ne
    cmp	x0, #2
    csel	x1, x10, x9, eq
    mov	x0, x8
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbz	w26, LBB3_55
; %bb.40:                               ; %next.454
    cmp	x27, #8
    b.eq	LBB3_42
; %bb.41:                               ; %next.457
Lloh138:
    adrp	x2, _sparc_memory_value@PAGE
Lloh139:
    add	x2, x2, _sparc_memory_value@PAGEOFF
    mov	x1, x19
    mov	x3, x27
    bl	_asmx_native_byte_swap
Lloh140:
    adrp	x4, _sparc_endian_value@PAGE
Lloh141:
    add	x4, x4, _sparc_endian_value@PAGEOFF
    b	LBB3_43
LBB3_42:
Lloh142:
    adrp	x4, _sparc_memory_value@PAGE
Lloh143:
    add	x4, x4, _sparc_memory_value@PAGEOFF
LBB3_43:                                ; %bb.extend
    cmn	x24, #1
    b.eq	LBB3_45
; %bb.44:                               ; %bb.result_float
    mov	x1, x19
    mov	x2, x24
    mov	x3, x27
    bl	_asmx_sparc_float_write
    b	LBB3_55
LBB3_45:                                ; %next.471
    cbz	x28, LBB3_53
; %bb.46:                               ; %next.476
    mov	w8, #64                         ; =0x40
    sub	x8, x8, x27
    dup.2d	v0, x8
    ldp	q3, q1, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ldp	q2, q4, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
Lloh144:
    adrp	x1, _sparc_memory_extend@PAGE
Lloh145:
    add	x1, x1, _sparc_memory_extend@PAGEOFF
    b	LBB3_54
LBB3_47:
Lloh146:
    adrp	x8, _sparc_g1@PAGE
Lloh147:
    add	x8, x8, _sparc_g1@PAGEOFF
LBB3_48:                                ; %next.298
    mov	x24, #-1                        ; =0xffffffffffffffff
    cmp	w28, #1
    ldr	x0, [sp, #48]                   ; 8-byte Reload
    mov	x27, x21
    b.hi	LBB3_52
; %bb.49:                               ; %next.298
    mov	x21, x8
    ldrb	w8, [x8]
    cmp	w8, #48
    b.ne	LBB3_16
LBB3_50:
    mov	x0, #0                          ; =0x0
LBB3_51:
    ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
    add	sp, sp, #176
    ret
LBB3_52:
    mov	x21, x8
    b	LBB3_16
LBB3_53:
Lloh148:
    adrp	x1, _sparc_memory_move@PAGE
Lloh149:
    add	x1, x1, _sparc_memory_move@PAGEOFF
LBB3_54:                                ; %bb.result
    str	d8, [x19]
    mov	x2, x19
    mov	x3, x4
    bl	_asmx_render
LBB3_55:
    mov	w0, #1                          ; =0x1
    b	LBB3_51
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh136, Lloh137
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdrp	Lloh128, Lloh130
    .loh AdrpLdr	Lloh128, Lloh129
    .loh AdrpAdrp	Lloh126, Lloh128
    .loh AdrpLdr	Lloh126, Lloh127
    .loh AdrpAdrp	Lloh124, Lloh126
    .loh AdrpLdr	Lloh124, Lloh125
    .loh AdrpAdrp	Lloh122, Lloh124
    .loh AdrpLdr	Lloh122, Lloh123
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh148, Lloh149
    .cfi_endproc
                                        ; -- End function
    .globl	_sparc_direct_call              ; -- Begin function sparc_direct_call
    .p2align	2
_sparc_direct_call:                     ; @sparc_direct_call
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x5, #0
    ccmp	x3, #2, #0, ne
    b.eq	LBB4_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB4_2:                                 ; %next.520
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 96
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    .cfi_offset w25, -72
    .cfi_offset w26, -80
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    mov	x22, x6
    mov	x19, x1
    mov	x24, x0
    ldr	x21, [x2, #8]
    mov	x0, x21
    mov	x1, x4
    bl	_asmx_get_native_call_signature
    cbz	x0, LBB4_19
; %bb.3:                                ; %next.529
    mov	x20, x0
    ldr	x8, [x0, #8]
    cmp	x8, #2
    b.ls	LBB4_5
; %bb.4:
    mov	x0, #0                          ; =0x0
    b	LBB4_19
LBB4_5:                                 ; %next.535
    mov	x0, x20
    mov	w1, #16                         ; =0x10
    bl	_asmx_native_word_contract
    cbz	x0, LBB4_19
; %bb.6:                                ; %next.541
    ldr	x25, [x20, #16]
    ldr	x27, [x20]
    and	x26, x25, #0xfffffffffffffffe
    cmp	x25, #0
    ccmp	x27, #0, #4, ne
    b.ne	LBB4_20
; %bb.7:
    mov	x0, x22
LBB4_8:                                 ; %bb.call_format
Lloh150:
    adrp	x8, _sparc_call_value@PAGE
Lloh151:
    add	x8, x8, _sparc_call_value@PAGEOFF
Lloh152:
    adrp	x9, _sparc_call_float@PAGE
Lloh153:
    add	x9, x9, _sparc_call_float@PAGEOFF
    cmp	x26, #4
    csel	x8, x9, x8, eq
Lloh154:
    adrp	x9, _sparc_call_void@PAGE
Lloh155:
    add	x9, x9, _sparc_call_void@PAGEOFF
    cmp	x25, #6
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, x21
    bl	_asmx_render
    cbz	x27, LBB4_14
; %bb.9:                                ; %next.605.lr.ph
    mov	x21, #0                         ; =0x0
    add	x22, x20, #24
Lloh156:
    adrp	x23, _sparc_window_out@PAGE
Lloh157:
    add	x23, x23, _sparc_window_out@PAGEOFF
Lloh158:
    adrp	x20, _sparc_call_argument@PAGE
Lloh159:
    add	x20, x20, _sparc_call_argument@PAGEOFF
    b	LBB4_11
LBB4_10:                                ; %bb.render_parameter
                                        ;   in Loop: Header=BB4_11 Depth=1
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    add	x21, x21, #1
    add	x23, x23, #8
    cmp	x27, x21
    b.eq	LBB4_14
LBB4_11:                                ; %next.605
                                        ; =>This Inner Loop Header: Depth=1
    mov	x3, x23
    cbz	x25, LBB4_10
; %bb.12:                               ; %next.607
                                        ;   in Loop: Header=BB4_11 Depth=1
    ldrb	w8, [x22, x21]
    mov	x3, x23
    cmp	w8, #4
    b.lo	LBB4_10
; %bb.13:                               ; %bb.float_parameter
                                        ;   in Loop: Header=BB4_11 Depth=1
    mov	x28, x0
    mov	x0, x21
    bl	_asmx_sparc_fp_call_name
    mov	x3, x0
    mov	x0, x28
    b	LBB4_10
LBB4_14:                                ; %bb.clobbers
    sub	x8, x25, #7
    cmn	x8, #3
    b.lo	LBB4_16
; %bb.15:                               ; %next.641
Lloh160:
    adrp	x1, _sparc_call_void_clobber@PAGE
Lloh161:
    add	x1, x1, _sparc_call_void_clobber@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB4_16:                                ; %bb.finish
Lloh162:
    adrp	x1, _sparc_call_clobbers@PAGE
Lloh163:
    add	x1, x1, _sparc_call_clobbers@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x1, x19
    bl	_asmx_sparc_float_clobbers
    cmp	x26, #4
    b.ne	LBB4_18
; %bb.17:                               ; %next.666
    mov	w8, #64                         ; =0x40
    mov	w9, #32                         ; =0x20
    cmp	x25, #4
    csel	x3, x9, x8, eq
Lloh164:
    adrp	x4, _sparc_call_result@PAGE
Lloh165:
    add	x4, x4, _sparc_call_result@PAGEOFF
    mov	x1, x19
    mov	x2, #0                          ; =0x0
    bl	_asmx_sparc_float_write
LBB4_18:                                ; %bb.saved
    strb	wzr, [x24]
    mov	w0, #6                          ; =0x6
LBB4_19:
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB4_20:                                ; %next.559.lr.ph
    mov	x23, #0                         ; =0x0
    add	x28, x20, #24
    mov	x0, x22
    b	LBB4_22
LBB4_21:                                ; %bb.next_prepared
                                        ;   in Loop: Header=BB4_22 Depth=1
    add	x23, x23, #1
    cmp	x27, x23
    b.eq	LBB4_8
LBB4_22:                                ; %next.559
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w3, [x28, x23]
    cmp	x3, #4
    b.lo	LBB4_21
; %bb.23:                               ; %next.568
                                        ;   in Loop: Header=BB4_22 Depth=1
    mov	x1, x19
    mov	x2, x23
    bl	_asmx_sparc_fp_call_argument
    b	LBB4_21
    .loh AdrpAdd	Lloh154, Lloh155
    .loh AdrpAdd	Lloh152, Lloh153
    .loh AdrpAdd	Lloh150, Lloh151
    .loh AdrpAdd	Lloh158, Lloh159
    .loh AdrpAdd	Lloh156, Lloh157
    .loh AdrpAdd	Lloh160, Lloh161
    .loh AdrpAdd	Lloh162, Lloh163
    .loh AdrpAdd	Lloh164, Lloh165
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_sparc_metadata            ; -- Begin function asmx_sparc_metadata
    .p2align	2
_asmx_sparc_metadata:                   ; @asmx_sparc_metadata
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
Lloh166:
    adrp	x1, _sparc_register_directive@PAGE
Lloh167:
    add	x1, x1, _sparc_register_directive@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB5_2
; %bb.1:                                ; %bb.known
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB5_2:                                 ; %next.694
Lloh168:
    adrp	x1, _sparc_window_directive@PAGE
Lloh169:
    add	x1, x1, _sparc_window_directive@PAGEOFF
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_streq
    .loh AdrpAdd	Lloh166, Lloh167
    .loh AdrpAdd	Lloh168, Lloh169
    .cfi_endproc
                                        ; -- End function
    .globl	_sparc_stack_register           ; -- Begin function sparc_stack_register
    .p2align	2
_sparc_stack_register:                  ; @sparc_stack_register
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
Lloh170:
    adrp	x1, _sparc_sp@PAGE
Lloh171:
    add	x1, x1, _sparc_sp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB6_2
; %bb.1:                                ; %bb.known
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB6_2:                                 ; %next.711
Lloh172:
    adrp	x1, _sparc_o6@PAGE
Lloh173:
    add	x1, x1, _sparc_o6@PAGEOFF
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_streq
    .loh AdrpAdd	Lloh170, Lloh171
    .loh AdrpAdd	Lloh172, Lloh173
    .cfi_endproc
                                        ; -- End function
    .globl	_sparc_save_window              ; -- Begin function sparc_save_window
    .p2align	2
_sparc_save_window:                     ; @sparc_save_window
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x4, #6
    cset	w8, ne
    orr	x8, x5, x8
    cbz	x8, LBB7_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB7_2:                                 ; %next.732
    stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    mov	x20, x2
    mov	x19, x1
    mov	x22, x0
    mov	x23, x3
    ldr	x21, [x2, #8]
Lloh174:
    adrp	x1, _sparc_sp@PAGE
Lloh175:
    add	x1, x1, _sparc_sp@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbnz	x0, LBB7_4
; %bb.3:                                ; %sparc_stack_register.exit
Lloh176:
    adrp	x1, _sparc_o6@PAGE
Lloh177:
    add	x1, x1, _sparc_o6@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB7_10
LBB7_4:                                 ; %next.739
    ldr	x21, [x20, #40]
Lloh178:
    adrp	x1, _sparc_sp@PAGE
Lloh179:
    add	x1, x1, _sparc_sp@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbnz	x0, LBB7_6
; %bb.5:                                ; %sparc_stack_register.exit25
Lloh180:
    adrp	x1, _sparc_o6@PAGE
Lloh181:
    add	x1, x1, _sparc_o6@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB7_10
LBB7_6:                                 ; %next.746
    ldr	x0, [x20, #24]
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB7_10
; %bb.7:                                ; %next.755
    ldr	x8, [x19]
    and	x9, x8, #0xf
    add	x8, x8, #175
    cmn	x8, #3921
    cset	w8, lo
    orr	x8, x9, x8
    cbz	x8, LBB7_9
; %bb.8:
    mov	x0, #0                          ; =0x0
    b	LBB7_10
LBB7_9:                                 ; %next.771
    mov	w0, #1                          ; =0x1
    str	x0, [x23, #160]
    strb	wzr, [x22]
LBB7_10:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh174, Lloh175
    .loh AdrpAdd	Lloh176, Lloh177
    .loh AdrpAdd	Lloh178, Lloh179
    .loh AdrpAdd	Lloh180, Lloh181
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_sparc_restore
lCPI8_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI8_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI8_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI8_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_sparc_restore
    .p2align	2
_asmx_sparc_restore:                    ; @asmx_sparc_restore
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    mov	x19, x4
    mov	x23, x3
    mov	x22, x2
    mov	x20, x1
    mov	x21, x0
    ldr	x0, [x2]
Lloh182:
    adrp	x1, _sparc_restore@PAGE
Lloh183:
    add	x1, x1, _sparc_restore@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB8_37
; %bb.1:                                ; %next.792
    strb	wzr, [x21]
    cmp	x23, #1
    b.eq	LBB8_4
; %bb.2:                                ; %next.792
    cmp	x23, #6
    b.ne	LBB8_36
; %bb.3:                                ; %next.802
    ldr	x23, [x22, #40]
Lloh184:
    adrp	x1, _sparc_g0_name@PAGE
Lloh185:
    add	x1, x1, _sparc_g0_name@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB8_5
LBB8_4:                                 ; %bb.restored
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #160]
    mov	w0, #1                          ; =0x1
    b	LBB8_37
LBB8_5:                                 ; %next.812
Lloh186:
    adrp	x1, _sparc_o0@PAGE
Lloh187:
    add	x1, x1, _sparc_o0@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB8_37
; %bb.6:                                ; %next.820
    ldr	x23, [x22, #8]
    ldrb	w8, [x23]
    cmp	w8, #37
    b.ne	LBB8_14
; %bb.7:                                ; %next.7.i.i
    ldrb	w8, [x23, #3]
    cbnz	w8, LBB8_36
; %bb.8:                                ; %next.15.i.i
    ldrb	w9, [x23, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	LBB8_36
; %bb.9:                                ; %next.21.i.i
    mov	x0, #0                          ; =0x0
    ldrb	w10, [x23, #1]
    cmp	w10, #107
    b.gt	LBB8_27
; %bb.10:                               ; %next.21.i.i
    cmp	w10, #103
    b.eq	LBB8_31
; %bb.11:                               ; %next.21.i.i
    cmp	w10, #105
    b.ne	LBB8_37
; %bb.12:                               ; %bb.incoming.i.i
    cmp	w9, #53
    b.hi	LBB8_36
; %bb.13:
Lloh188:
    adrp	x9, _sparc_out@PAGE
Lloh189:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB8_35
LBB8_14:                                ; %next.71.i
    mov	x0, x23
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB8_37
; %bb.15:                               ; %sparc_operand.exit
    cbz	x23, LBB8_36
LBB8_16:                                ; %next.830
    ldr	x22, [x22, #24]
    ldrb	w8, [x22]
    cmp	w8, #37
    b.ne	LBB8_24
; %bb.17:                               ; %next.7.i.i34
    ldrb	w8, [x22, #3]
    cbnz	w8, LBB8_36
; %bb.18:                               ; %next.15.i.i43
    ldrb	w9, [x22, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	LBB8_36
; %bb.19:                               ; %next.21.i.i50
    mov	x0, #0                          ; =0x0
    ldrb	w10, [x22, #1]
    cmp	w10, #107
    b.gt	LBB8_38
; %bb.20:                               ; %next.21.i.i50
    cmp	w10, #103
    b.eq	LBB8_43
; %bb.21:                               ; %next.21.i.i50
    cmp	w10, #105
    b.ne	LBB8_37
; %bb.22:                               ; %bb.incoming.i.i59
    cmp	w9, #53
    b.hi	LBB8_36
; %bb.23:
Lloh190:
    adrp	x9, _sparc_out@PAGE
Lloh191:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB8_47
LBB8_24:                                ; %next.71.i29
    mov	x0, x22
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB8_37
; %bb.25:                               ; %sparc_operand.exit63
    cbz	x22, LBB8_36
LBB8_26:                                ; %next.840
    dup.2d	v0, x23
Lloh192:
    adrp	x8, lCPI8_0@PAGE
Lloh193:
    ldr	q1, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh194:
    adrp	x8, lCPI8_1@PAGE
Lloh195:
    ldr	q3, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh196:
    adrp	x8, lCPI8_2@PAGE
Lloh197:
    ldr	q5, [x8, lCPI8_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh198:
    adrp	x8, lCPI8_3@PAGE
Lloh199:
    ldr	q7, [x8, lCPI8_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x22
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #16]
Lloh200:
    adrp	x1, _sparc_restore_add@PAGE
Lloh201:
    add	x1, x1, _sparc_restore_add@PAGEOFF
    mov	x0, x21
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    b	LBB8_4
LBB8_27:                                ; %next.21.i.i
    cmp	w10, #108
    b.eq	LBB8_34
; %bb.28:                               ; %next.21.i.i
    cmp	w10, #111
    b.ne	LBB8_37
; %bb.29:                               ; %bb.outgoing.i.i
    cmp	w9, #53
    b.hi	LBB8_36
; %bb.30:
Lloh202:
    adrp	x9, _sparc_window_out@PAGE
Lloh203:
    add	x9, x9, _sparc_window_out@PAGEOFF
    b	LBB8_35
LBB8_31:                                ; %bb.global.i.i
    cmp	x8, #1
    b.eq	LBB8_42
; %bb.32:                               ; %bb.global.i.i
    cbnz	x8, LBB8_36
; %bb.33:                               ; %bb.zero.i.i
Lloh204:
    adrp	x23, _sparc_zero@PAGE
Lloh205:
    add	x23, x23, _sparc_zero@PAGEOFF
    b	LBB8_16
LBB8_34:
Lloh206:
    adrp	x9, _sparc_local@PAGE
Lloh207:
    add	x9, x9, _sparc_local@PAGEOFF
LBB8_35:                                ; %bb.selected.i.i
    lsl	x8, x8, #3
    add	x23, x9, x8
    cbnz	x23, LBB8_16
LBB8_36:
    mov	x0, #0                          ; =0x0
LBB8_37:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB8_38:                                ; %next.21.i.i50
    cmp	w10, #108
    b.eq	LBB8_46
; %bb.39:                               ; %next.21.i.i50
    cmp	w10, #111
    b.ne	LBB8_37
; %bb.40:                               ; %bb.outgoing.i.i52
    cmp	w9, #53
    b.hi	LBB8_36
; %bb.41:
Lloh208:
    adrp	x9, _sparc_window_out@PAGE
Lloh209:
    add	x9, x9, _sparc_window_out@PAGEOFF
    b	LBB8_47
LBB8_42:
Lloh210:
    adrp	x23, _sparc_g1@PAGE
Lloh211:
    add	x23, x23, _sparc_g1@PAGEOFF
    b	LBB8_16
LBB8_43:                                ; %bb.global.i.i61
    cmp	x8, #1
    b.eq	LBB8_48
; %bb.44:                               ; %bb.global.i.i61
    cbnz	x8, LBB8_36
; %bb.45:                               ; %bb.zero.i.i62
Lloh212:
    adrp	x22, _sparc_zero@PAGE
Lloh213:
    add	x22, x22, _sparc_zero@PAGEOFF
    b	LBB8_26
LBB8_46:
Lloh214:
    adrp	x9, _sparc_local@PAGE
Lloh215:
    add	x9, x9, _sparc_local@PAGEOFF
LBB8_47:                                ; %bb.selected.i.i55
    lsl	x8, x8, #3
    add	x22, x9, x8
    cbnz	x22, LBB8_26
    b	LBB8_36
LBB8_48:
Lloh216:
    adrp	x22, _sparc_g1@PAGE
Lloh217:
    add	x22, x22, _sparc_g1@PAGEOFF
    b	LBB8_26
    .loh AdrpAdd	Lloh182, Lloh183
    .loh AdrpAdd	Lloh184, Lloh185
    .loh AdrpAdd	Lloh186, Lloh187
    .loh AdrpAdd	Lloh188, Lloh189
    .loh AdrpAdd	Lloh190, Lloh191
    .loh AdrpAdd	Lloh200, Lloh201
    .loh AdrpLdr	Lloh198, Lloh199
    .loh AdrpAdrp	Lloh196, Lloh198
    .loh AdrpLdr	Lloh196, Lloh197
    .loh AdrpAdrp	Lloh194, Lloh196
    .loh AdrpLdr	Lloh194, Lloh195
    .loh AdrpAdrp	Lloh192, Lloh194
    .loh AdrpLdr	Lloh192, Lloh193
    .loh AdrpAdd	Lloh202, Lloh203
    .loh AdrpAdd	Lloh204, Lloh205
    .loh AdrpAdd	Lloh206, Lloh207
    .loh AdrpAdd	Lloh208, Lloh209
    .loh AdrpAdd	Lloh210, Lloh211
    .loh AdrpAdd	Lloh212, Lloh213
    .loh AdrpAdd	Lloh214, Lloh215
    .loh AdrpAdd	Lloh216, Lloh217
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sparc_branch_operands
lCPI9_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI9_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI9_2:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI9_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_branch_operands
    .p2align	2
_sparc_branch_operands:                 ; @sparc_branch_operands
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 96
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    .cfi_offset w25, -72
    .cfi_offset w26, -80
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    mov	x19, x6
    mov	x24, x5
    mov	x25, x4
    mov	x23, x3
    mov	x22, x2
    mov	x20, x1
    mov	x21, x0
    ldr	x26, [x2]
    subs	x27, x3, #2
    b.ne	LBB9_5
; %bb.1:                                ; %bb.jump
Lloh218:
    adrp	x1, _sparc_ba@PAGE
Lloh219:
    add	x1, x1, _sparc_ba@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbnz	x0, LBB9_3
; %bb.2:                                ; %next.1036
Lloh220:
    adrp	x1, _sparc_b@PAGE
Lloh221:
    add	x1, x1, _sparc_b@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_5
LBB9_3:                                 ; %bb.jump_target
    ldr	x0, [x22, #8]
    strb	wzr, [x21]
Lloh222:
    adrp	x21, _sparc_jump@PAGE
Lloh223:
    add	x21, x21, _sparc_jump@PAGEOFF
    bl	_asmx_native_label
    cbz	x0, LBB9_33
LBB9_4:                                 ; %next.1054
    mov	x3, x0
    mov	x0, x19
    mov	x1, x21
    mov	x2, x20
    bl	_asmx_render
    mov	w8, #5                          ; =0x5
    b	LBB9_34
LBB9_5:                                 ; %bb.conditional
Lloh224:
    adrp	x1, _sparc_branches@PAGE
Lloh225:
    add	x1, x1, _sparc_branches@PAGEOFF
    mov	x0, x26
    mov	w2, #17                         ; =0x11
    bl	_asmx_x86_find
    cbz	x0, LBB9_33
; %bb.6:                                ; %next.881
    ldrb	w26, [x0, #16]
    cmp	x23, #4
    b.lo	LBB9_11
; %bb.7:                                ; %next.893
    ldr	x8, [x22, #8]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB9_11
; %bb.8:                                ; %next.901
    mov	x28, x0
    ldr	x23, [x22, #16]!
Lloh226:
    adrp	x1, _sparc_taken@PAGE
Lloh227:
    add	x1, x1, _sparc_taken@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB9_10
; %bb.9:                                ; %next.911
Lloh228:
    adrp	x1, _sparc_not_taken@PAGE
Lloh229:
    add	x1, x1, _sparc_not_taken@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB9_33
LBB9_10:                                ; %bb.skip_hint
    mov	x23, x27
    mov	x0, x28
LBB9_11:                                ; %bb.compare_register
    tbnz	w26, #1, LBB9_16
; %bb.12:                               ; %bb.compare_flags
    ldrb	w8, [x25, #40]
    cbz	w8, LBB9_33
; %bb.13:                               ; %next.943
    cmp	x23, #2
    b.ne	LBB9_26
LBB9_14:                                ; %bb.narrow_compare
    mov	x24, x0
Lloh230:
    adrp	x8, _sparc_narrow_signed@PAGE
Lloh231:
    add	x8, x8, _sparc_narrow_signed@PAGEOFF
Lloh232:
    adrp	x9, _sparc_narrow_unsigned@PAGE
Lloh233:
    add	x9, x9, _sparc_narrow_unsigned@PAGEOFF
    tst	x26, #0x1
    csel	x1, x9, x8, eq
Lloh234:
    adrp	x8, _sparc_cmp_left@PAGE
Lloh235:
    add	x8, x8, _sparc_cmp_left@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
Lloh236:
    adrp	x8, lCPI9_0@PAGE
Lloh237:
    ldr	q2, [x8, lCPI9_0@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh238:
    adrp	x8, lCPI9_1@PAGE
Lloh239:
    ldr	q4, [x8, lCPI9_1@PAGEOFF]
    ushl.2d	v0, v0, v4
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v3, v3
    mov.s	w9, v3[1]
    mov.b	v3[1], w9
    mov.b	v3[2], v0[0]
    mov.b	v3[3], w8
    zip1.2s	v0, v1, v3
Lloh240:
    adrp	x8, _sparc_cmp_right@PAGE
Lloh241:
    add	x8, x8, _sparc_cmp_right@PAGEOFF
    dup.2d	v1, x8
    fmov	d3, x8
    ushl.2d	v2, v1, v2
    ushl.2d	v1, v1, v4
    xtn.2s	v1, v1
    mov.s	w8, v1[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v1[0]
    mov.b	v2[3], w8
    zip1.2s	v1, v3, v2
    stp	d0, d1, [x20, #16]
    mov	x0, x21
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x21, x0
    cmp	x23, #2
    b.ne	LBB9_29
; %bb.15:                               ; %bb.default_target
    add	x10, x22, #8
Lloh242:
    adrp	x9, _sparc_narrow_left@PAGE
Lloh243:
    add	x9, x9, _sparc_narrow_left@PAGEOFF
Lloh244:
    adrp	x8, _sparc_narrow_right@PAGE
Lloh245:
    add	x8, x8, _sparc_narrow_right@PAGEOFF
    mov	x0, x24
    b	LBB9_32
LBB9_16:                                ; %next.925
    cmp	x23, #4
    b.ne	LBB9_33
; %bb.17:                               ; %next.929
    ldr	x11, [x22, #8]
    ldrb	w8, [x11]
    cmp	w8, #37
    b.ne	LBB9_33
; %bb.18:                               ; %next.7.i
    ldrb	w8, [x11, #3]
    cbnz	w8, LBB9_33
; %bb.19:                               ; %next.15.i
    ldrb	w10, [x11, #2]
    sub	x9, x10, #48
    cmp	x9, #7
    b.hi	LBB9_33
; %bb.20:                               ; %next.21.i
    mov	x8, #0                          ; =0x0
    ldrb	w11, [x11, #1]
    cmp	w11, #107
    b.gt	LBB9_36
; %bb.21:                               ; %next.21.i
    cmp	w11, #103
    b.eq	LBB9_40
; %bb.22:                               ; %next.21.i
    cmp	w11, #105
    b.ne	LBB9_34
; %bb.23:                               ; %bb.incoming.i
    mov	x8, #0                          ; =0x0
    cbz	x24, LBB9_34
; %bb.24:                               ; %bb.incoming.i
    cmp	w10, #53
    b.hi	LBB9_34
; %bb.25:
Lloh246:
    adrp	x8, _sparc_out@PAGE
Lloh247:
    add	x8, x8, _sparc_out@PAGEOFF
    b	LBB9_45
LBB9_26:                                ; %next.949
    cmp	x23, #4
    b.ne	LBB9_33
; %bb.27:                               ; %next.953
    mov	x25, x0
    ldr	x24, [x22, #8]
Lloh248:
    adrp	x1, _sparc_xcc@PAGE
Lloh249:
    add	x1, x1, _sparc_xcc@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB9_35
; %bb.28:
Lloh250:
    adrp	x9, _sparc_cmp_left@PAGE
Lloh251:
    add	x9, x9, _sparc_cmp_left@PAGEOFF
Lloh252:
    adrp	x8, _sparc_cmp_right@PAGE
Lloh253:
    add	x8, x8, _sparc_cmp_right@PAGEOFF
    mov	x0, x25
    b	LBB9_30
LBB9_29:
Lloh254:
    adrp	x9, _sparc_narrow_left@PAGE
Lloh255:
    add	x9, x9, _sparc_narrow_left@PAGEOFF
Lloh256:
    adrp	x8, _sparc_narrow_right@PAGE
Lloh257:
    add	x8, x8, _sparc_narrow_right@PAGEOFF
    mov	x0, x24
LBB9_30:                                ; %bb.explicit_target
    ldr	x10, [x22, #16]
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	LBB9_33
; %bb.31:                               ; %next.1003
    add	x10, x22, #24
LBB9_32:                                ; %bb.condition
    ldr	x22, [x10]
    add	x10, x0, #8
    dup.2d	v0, x10
Lloh258:
    adrp	x11, lCPI9_2@PAGE
Lloh259:
    ldr	q1, [x11, lCPI9_2@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh260:
    adrp	x11, lCPI9_0@PAGE
Lloh261:
    ldr	q3, [x11, lCPI9_0@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh262:
    adrp	x11, lCPI9_1@PAGE
Lloh263:
    ldr	q5, [x11, lCPI9_1@PAGEOFF]
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v4, v0
    lsr	w11, w10, #8
    fmov	s4, w10
    mov.s	v4[1], w11
    xtn2.4s	v4, v2
    uzp1.8h	v0, v4, v0
    xtn.8b	v0, v0
    str	d0, [x20]
    dup.2d	v0, x9
    ushl.2d	v2, v0, v1
Lloh264:
    adrp	x9, lCPI9_3@PAGE
Lloh265:
    ldr	q4, [x9, lCPI9_3@PAGEOFF]
    ushl.2d	v6, v0, v4
    ushl.2d	v7, v0, v5
    ushl.2d	v0, v0, v3
    uzp1.4s	v0, v0, v7
    uzp1.4s	v2, v6, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x8
    ushl.2d	v1, v2, v1
    ushl.2d	v4, v2, v4
    ushl.2d	v5, v2, v5
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v5
    uzp1.4s	v1, v4, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #16]
Lloh266:
    adrp	x1, _sparc_branch_condition@PAGE
Lloh267:
    add	x1, x1, _sparc_branch_condition@PAGEOFF
    mov	x0, x21
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x22
Lloh268:
    adrp	x21, _sparc_branch@PAGE
Lloh269:
    add	x21, x21, _sparc_branch@PAGEOFF
    bl	_asmx_native_label
    cbnz	x0, LBB9_4
LBB9_33:
    mov	x8, #0                          ; =0x0
LBB9_34:                                ; %common.ret
    mov	x0, x8
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB9_35:                                ; %next.963
Lloh270:
    adrp	x1, _sparc_icc@PAGE
Lloh271:
    add	x1, x1, _sparc_icc@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    mov	x8, x0
    mov	x0, x25
    cbnz	x8, LBB9_14
    b	LBB9_34
LBB9_36:                                ; %next.21.i
    cmp	w11, #108
    b.eq	LBB9_43
; %bb.37:                               ; %next.21.i
    cmp	w11, #111
    b.ne	LBB9_34
; %bb.38:                               ; %bb.outgoing.i
    cmp	w10, #53
    b.hi	LBB9_33
; %bb.39:                               ; %next.50.i
Lloh272:
    adrp	x8, _sparc_window_out@PAGE
Lloh273:
    add	x8, x8, _sparc_window_out@PAGEOFF
Lloh274:
    adrp	x10, _sparc_out@PAGE
Lloh275:
    add	x10, x10, _sparc_out@PAGEOFF
    cmp	x24, #0
    csel	x8, x10, x8, eq
    b	LBB9_45
LBB9_40:                                ; %bb.global.i
    cmp	x9, #1
    b.eq	LBB9_46
; %bb.41:                               ; %bb.global.i
    cbnz	x9, LBB9_33
; %bb.42:                               ; %bb.zero.i
Lloh276:
    adrp	x8, _sparc_zero@PAGE
Lloh277:
    add	x8, x8, _sparc_zero@PAGEOFF
    mov	x9, x8
    b	LBB9_30
LBB9_43:                                ; %bb.local.i
    cbz	x24, LBB9_33
; %bb.44:
Lloh278:
    adrp	x8, _sparc_local@PAGE
Lloh279:
    add	x8, x8, _sparc_local@PAGEOFF
LBB9_45:                                ; %sparc_register.exit
    lsl	x9, x9, #3
    adds	x9, x8, x9
    b.ne	LBB9_47
    b	LBB9_33
LBB9_46:
Lloh280:
    adrp	x9, _sparc_g1@PAGE
Lloh281:
    add	x9, x9, _sparc_g1@PAGEOFF
LBB9_47:
Lloh282:
    adrp	x8, _sparc_zero@PAGE
Lloh283:
    add	x8, x8, _sparc_zero@PAGEOFF
    b	LBB9_30
    .loh AdrpAdd	Lloh218, Lloh219
    .loh AdrpAdd	Lloh220, Lloh221
    .loh AdrpAdd	Lloh222, Lloh223
    .loh AdrpAdd	Lloh224, Lloh225
    .loh AdrpAdd	Lloh226, Lloh227
    .loh AdrpAdd	Lloh228, Lloh229
    .loh AdrpAdd	Lloh240, Lloh241
    .loh AdrpLdr	Lloh238, Lloh239
    .loh AdrpAdrp	Lloh236, Lloh238
    .loh AdrpLdr	Lloh236, Lloh237
    .loh AdrpAdd	Lloh234, Lloh235
    .loh AdrpAdd	Lloh232, Lloh233
    .loh AdrpAdd	Lloh230, Lloh231
    .loh AdrpAdd	Lloh244, Lloh245
    .loh AdrpAdd	Lloh242, Lloh243
    .loh AdrpAdd	Lloh246, Lloh247
    .loh AdrpAdd	Lloh248, Lloh249
    .loh AdrpAdd	Lloh252, Lloh253
    .loh AdrpAdd	Lloh250, Lloh251
    .loh AdrpAdd	Lloh256, Lloh257
    .loh AdrpAdd	Lloh254, Lloh255
    .loh AdrpAdd	Lloh268, Lloh269
    .loh AdrpAdd	Lloh266, Lloh267
    .loh AdrpLdr	Lloh264, Lloh265
    .loh AdrpLdr	Lloh262, Lloh263
    .loh AdrpAdrp	Lloh260, Lloh262
    .loh AdrpLdr	Lloh260, Lloh261
    .loh AdrpAdrp	Lloh258, Lloh260
    .loh AdrpLdr	Lloh258, Lloh259
    .loh AdrpAdd	Lloh270, Lloh271
    .loh AdrpAdd	Lloh274, Lloh275
    .loh AdrpAdd	Lloh272, Lloh273
    .loh AdrpAdd	Lloh276, Lloh277
    .loh AdrpAdd	Lloh278, Lloh279
    .loh AdrpAdd	Lloh280, Lloh281
    .loh AdrpAdd	Lloh282, Lloh283
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_sparc
lCPI10_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI10_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI10_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI10_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_sparc
    .p2align	2
_asmx_lower_sparc:                      ; @asmx_lower_sparc
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #112
    stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 112
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    .cfi_offset w25, -72
    .cfi_offset w26, -80
    mov	x22, x4
    mov	x24, x3
    mov	x23, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x25, [x2]
    ldr	x21, [x4, #160]
    cbz	x5, LBB10_4
LBB10_1:                                ; %bb.ordinary
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    bl	_asmx_lower_sparc_float
    cbnz	x0, LBB10_71
; %bb.2:                                ; %next.1197
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x21
    bl	_sparc_memory
    cbz	x0, LBB10_10
LBB10_3:
    mov	w0, #1                          ; =0x1
    b	LBB10_71
LBB10_4:                                ; %next.1078
    mov	x26, x6
Lloh284:
    adrp	x1, _sparc_save@PAGE
Lloh285:
    add	x1, x1, _sparc_save@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_6
; %bb.5:                                ; %bb.save
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x22
    mov	x4, x24
    mov	x5, x21
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    add	sp, sp, #112
    b	_sparc_save_window
LBB10_6:                                ; %next.1086
    cmp	x24, #1
    b.ne	LBB10_18
; %bb.7:                                ; %next.1090
Lloh286:
    adrp	x1, _sparc_retl@PAGE
Lloh287:
    add	x1, x1, _sparc_retl@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_29
; %bb.8:                                ; %bb.leaf_return
    cbnz	x21, LBB10_70
; %bb.9:
    mov	w0, #3                          ; =0x3
    b	LBB10_71
LBB10_10:                               ; %next.1210
    cmp	x24, #6
    b.hi	LBB10_70
; %bb.11:                               ; %next.1210
    mov	w8, #84                         ; =0x54
    lsr	x8, x8, x24
    tbz	w8, #0, LBB10_70
; %bb.12:                               ; %next.1224
    cmp	x24, #4
    b.ne	LBB10_20
; %bb.13:                               ; %next.1226
Lloh288:
    adrp	x1, _sparc_cmp@PAGE
Lloh289:
    add	x1, x1, _sparc_cmp@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_20
; %bb.14:                               ; %bb.capture_compare
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB10_70
; %bb.15:                               ; %next.1448
    ldr	x0, [x23, #8]
    mov	x1, x21
    mov	x2, x19
    bl	_sparc_operand
    cbz	x0, LBB10_70
; %bb.16:                               ; %next.1459
    mov	x24, x0
    ldr	x0, [x23, #24]
    mov	x1, x21
    mov	x2, x19
    bl	_sparc_operand
    cbz	x0, LBB10_70
; %bb.17:                               ; %next.1470
    dup.2d	v0, x24
Lloh290:
    adrp	x8, lCPI10_0@PAGE
Lloh291:
    ldr	q1, [x8, lCPI10_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh292:
    adrp	x8, lCPI10_1@PAGE
Lloh293:
    ldr	q3, [x8, lCPI10_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh294:
    adrp	x8, lCPI10_2@PAGE
Lloh295:
    ldr	q5, [x8, lCPI10_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh296:
    adrp	x8, lCPI10_3@PAGE
Lloh297:
    ldr	q7, [x8, lCPI10_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x0
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #16]
Lloh298:
    adrp	x1, _sparc_cmp_capture@PAGE
Lloh299:
    add	x1, x1, _sparc_cmp_capture@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    strb	w0, [x22, #40]
    b	LBB10_71
LBB10_18:                               ; %bb.branch
Lloh300:
    adrp	x1, _sparc_call@PAGE
Lloh301:
    add	x1, x1, _sparc_call@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_32
; %bb.19:                               ; %bb.direct_call
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x22
    mov	x5, x21
    mov	x6, x26
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    add	sp, sp, #112
    b	_sparc_direct_call
LBB10_20:                               ; %bb.result_operand
    add	x8, x23, x24, lsl #3
    ldur	x10, [x8, #-8]
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	LBB10_70
; %bb.21:                               ; %next.7.i
    ldrb	w8, [x10, #3]
    cbnz	w8, LBB10_70
; %bb.22:                               ; %next.15.i
    ldrb	w9, [x10, #2]
    sub	x8, x9, #48
    cmp	x8, #7
    b.hi	LBB10_70
; %bb.23:                               ; %next.21.i
    ldrb	w10, [x10, #1]
    cmp	w10, #107
    b.gt	LBB10_35
; %bb.24:                               ; %next.21.i
    cmp	w10, #103
    b.eq	LBB10_39
; %bb.25:                               ; %next.21.i
    cmp	w10, #105
    b.ne	LBB10_70
; %bb.26:                               ; %bb.incoming.i
    cbz	x21, LBB10_70
; %bb.27:                               ; %bb.incoming.i
    cmp	w9, #53
    b.hi	LBB10_70
; %bb.28:
Lloh302:
    adrp	x9, _sparc_out@PAGE
Lloh303:
    add	x9, x9, _sparc_out@PAGEOFF
    b	LBB10_44
LBB10_29:                               ; %next.1098
Lloh304:
    adrp	x1, _sparc_ret@PAGE
Lloh305:
    add	x1, x1, _sparc_ret@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_70
; %bb.30:                               ; %next.1098
    cbz	x21, LBB10_70
; %bb.31:
    mov	w0, #4                          ; =0x4
    b	LBB10_71
LBB10_32:                               ; %next.1135
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x26
    bl	_asmx_sparc_float_branch
    cbnz	x0, LBB10_71
; %bb.33:                               ; %next.1148
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x24
    mov	x4, x22
    mov	x5, x21
    mov	x6, x26
    bl	_sparc_branch_operands
    cbnz	x0, LBB10_71
; %bb.34:                               ; %next.1165
    ldr	x25, [x23]
    b	LBB10_1
LBB10_35:                               ; %next.21.i
    cmp	w10, #108
    b.eq	LBB10_42
; %bb.36:                               ; %next.21.i
    cmp	w10, #111
    b.ne	LBB10_70
; %bb.37:                               ; %bb.outgoing.i
    cmp	w9, #53
    b.hi	LBB10_70
; %bb.38:                               ; %next.50.i
Lloh306:
    adrp	x9, _sparc_window_out@PAGE
Lloh307:
    add	x9, x9, _sparc_window_out@PAGEOFF
Lloh308:
    adrp	x10, _sparc_out@PAGE
Lloh309:
    add	x10, x10, _sparc_out@PAGEOFF
    cmp	x21, #0
    csel	x9, x10, x9, eq
    b	LBB10_44
LBB10_39:                               ; %bb.global.i
    cmp	x8, #1
    b.eq	LBB10_45
; %bb.40:                               ; %bb.global.i
    cbnz	x8, LBB10_70
; %bb.41:                               ; %bb.zero.i
Lloh310:
    adrp	x22, _sparc_zero@PAGE
Lloh311:
    add	x22, x22, _sparc_zero@PAGEOFF
    b	LBB10_46
LBB10_42:                               ; %bb.local.i
    cbz	x21, LBB10_70
; %bb.43:
Lloh312:
    adrp	x9, _sparc_local@PAGE
Lloh313:
    add	x9, x9, _sparc_local@PAGEOFF
LBB10_44:                               ; %sparc_register.exit
    lsl	x8, x8, #3
    adds	x22, x9, x8
    b.ne	LBB10_46
    b	LBB10_70
LBB10_45:
Lloh314:
    adrp	x22, _sparc_g1@PAGE
Lloh315:
    add	x22, x22, _sparc_g1@PAGEOFF
LBB10_46:                               ; %next.1248
    ldrb	w26, [x22]
    cmp	x24, #2
    b.ne	LBB10_51
; %bb.47:                               ; %bb.clear
Lloh316:
    adrp	x1, _sparc_clr@PAGE
Lloh317:
    add	x1, x1, _sparc_clr@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_70
; %bb.48:
Lloh318:
    adrp	x0, _sparc_zero@PAGE
Lloh319:
    add	x0, x0, _sparc_zero@PAGEOFF
LBB10_49:                               ; %bb.move
    cmp	w26, #48
    b.ne	LBB10_57
LBB10_50:                               ; %bb.skip
    strb	wzr, [x20]
    mov	w0, #1                          ; =0x1
    b	LBB10_71
LBB10_51:                               ; %next.1254
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB10_70
; %bb.52:                               ; %next.1262
    cmp	x24, #4
    b.ne	LBB10_60
; %bb.53:                               ; %bb.two_operands
Lloh320:
    adrp	x1, _sparc_sethi@PAGE
Lloh321:
    add	x1, x1, _sparc_sethi@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_68
; %bb.54:                               ; %bb.sethi
    ldr	x0, [x23, #8]
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB10_70
; %bb.55:                               ; %next.1415
    cmp	w26, #48
    b.eq	LBB10_50
; %bb.56:                               ; %next.1417
    ldr	x8, [x19]
    lsl	w9, w8, #2
    lsr	x10, x8, #6
    movi.2d	v0, #0000000000000000
    mov.b	v0[1], w9
    lsr	x8, x8, #14
    mov.b	v0[2], w10
    mov.b	v0[3], w8
    str	d0, [x19]
Lloh322:
    adrp	x1, _sparc_high_value@PAGE
Lloh323:
    add	x1, x1, _sparc_high_value@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, x22
    b	LBB10_59
LBB10_57:                               ; %next.1390
    add	x9, x19, #8
    mov	w8, #16                         ; =0x10
    mov	x10, x22
    mov	x22, x0
Lloh324:
    adrp	x1, _sparc_unary@PAGE
Lloh325:
    add	x1, x1, _sparc_unary@PAGEOFF
LBB10_58:                               ; %bb.emit
    dup.2d	v0, x10
Lloh326:
    adrp	x10, lCPI10_0@PAGE
Lloh327:
    ldr	q1, [x10, lCPI10_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh328:
    adrp	x10, lCPI10_1@PAGE
Lloh329:
    ldr	q3, [x10, lCPI10_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh330:
    adrp	x10, lCPI10_2@PAGE
Lloh331:
    ldr	q5, [x10, lCPI10_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh332:
    adrp	x10, lCPI10_3@PAGE
Lloh333:
    ldr	q7, [x10, lCPI10_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x9]
    dup.2d	v0, x22
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, x8]
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
LBB10_59:                               ; %common.ret
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB10_71
LBB10_60:                               ; %next.1264
Lloh334:
    adrp	x1, _sparc_operations@PAGE
Lloh335:
    add	x1, x1, _sparc_operations@PAGEOFF
    mov	x0, x25
    mov	w2, #17                         ; =0x11
    bl	_asmx_x86_find
    cbz	x0, LBB10_70
; %bb.61:                               ; %next.1273
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB10_70
; %bb.62:                               ; %next.1281
    mov	x24, x0
    ldr	x0, [x23, #8]
    mov	x1, x21
    mov	x2, x19
    bl	_sparc_operand
    cbz	x0, LBB10_70
; %bb.63:                               ; %next.1292
    mov	x25, x0
    ldr	x0, [x23, #24]
    mov	x1, x21
    mov	x2, x19
    bl	_sparc_operand
    cbz	x0, LBB10_70
; %bb.64:                               ; %next.1303
    dup.2d	v0, x25
Lloh336:
    adrp	x8, lCPI10_0@PAGE
Lloh337:
    ldr	q1, [x8, lCPI10_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh338:
    adrp	x8, lCPI10_1@PAGE
Lloh339:
    ldr	q3, [x8, lCPI10_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh340:
    adrp	x8, lCPI10_2@PAGE
Lloh341:
    ldr	q6, [x8, lCPI10_2@PAGEOFF]
    ushl.2d	v5, v0, v6
Lloh342:
    adrp	x8, lCPI10_3@PAGE
Lloh343:
    ldr	q7, [x8, lCPI10_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v5
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    dup.2d	v2, x0
    xtn.8b	v0, v0
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    stp	q7, q6, [sp]                    ; 32-byte Folded Spill
    ushl.2d	v4, v2, v6
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #16]
    ldrb	w8, [x24, #16]
    cbz	w8, LBB10_73
; %bb.65:                               ; %next.1303
    cmp	w8, #2
    b.ne	LBB10_72
; %bb.66:                               ; %bb.divide
Lloh344:
    adrp	x1, _sparc_div_guard@PAGE
Lloh345:
    add	x1, x1, _sparc_div_guard@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w26, #48
    b.eq	LBB10_3
; %bb.67:
    mov	x20, x0
    b	LBB10_74
LBB10_68:                               ; %next.1369
Lloh346:
    adrp	x1, _sparc_mov@PAGE
Lloh347:
    add	x1, x1, _sparc_mov@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB10_70
; %bb.69:                               ; %next.1377
    ldr	x0, [x23, #8]
    mov	x1, x21
    mov	x2, x19
    bl	_sparc_operand
    cbnz	x0, LBB10_49
LBB10_70:                               ; %bb.invalid
    mov	x0, #0                          ; =0x0
LBB10_71:                               ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB10_72:                               ; %next.1317
Lloh348:
    adrp	x1, _sparc_negate_rhs@PAGE
Lloh349:
    add	x1, x1, _sparc_negate_rhs@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x20, x0
Lloh350:
    adrp	x8, _sparc_inverted@PAGE
Lloh351:
    add	x8, x8, _sparc_inverted@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
    ldp	q2, q3, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v2, v0, v2
    ushl.2d	v0, v0, v3
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    str	d0, [x19, #24]
LBB10_73:                               ; %bb.binary
    cmp	w26, #48
    b.eq	LBB10_50
LBB10_74:                               ; %next.1343
    add	x10, x24, #8
    mov	w8, #8                          ; =0x8
    mov	x9, x19
Lloh352:
    adrp	x1, _sparc_binary@PAGE
Lloh353:
    add	x1, x1, _sparc_binary@PAGEOFF
    b	LBB10_58
    .loh AdrpAdd	Lloh284, Lloh285
    .loh AdrpAdd	Lloh286, Lloh287
    .loh AdrpAdd	Lloh288, Lloh289
    .loh AdrpAdd	Lloh298, Lloh299
    .loh AdrpLdr	Lloh296, Lloh297
    .loh AdrpAdrp	Lloh294, Lloh296
    .loh AdrpLdr	Lloh294, Lloh295
    .loh AdrpAdrp	Lloh292, Lloh294
    .loh AdrpLdr	Lloh292, Lloh293
    .loh AdrpAdrp	Lloh290, Lloh292
    .loh AdrpLdr	Lloh290, Lloh291
    .loh AdrpAdd	Lloh300, Lloh301
    .loh AdrpAdd	Lloh302, Lloh303
    .loh AdrpAdd	Lloh304, Lloh305
    .loh AdrpAdd	Lloh308, Lloh309
    .loh AdrpAdd	Lloh306, Lloh307
    .loh AdrpAdd	Lloh310, Lloh311
    .loh AdrpAdd	Lloh312, Lloh313
    .loh AdrpAdd	Lloh314, Lloh315
    .loh AdrpAdd	Lloh316, Lloh317
    .loh AdrpAdd	Lloh318, Lloh319
    .loh AdrpAdd	Lloh320, Lloh321
    .loh AdrpAdd	Lloh322, Lloh323
    .loh AdrpAdd	Lloh324, Lloh325
    .loh AdrpLdr	Lloh332, Lloh333
    .loh AdrpAdrp	Lloh330, Lloh332
    .loh AdrpLdr	Lloh330, Lloh331
    .loh AdrpAdrp	Lloh328, Lloh330
    .loh AdrpLdr	Lloh328, Lloh329
    .loh AdrpAdrp	Lloh326, Lloh328
    .loh AdrpLdr	Lloh326, Lloh327
    .loh AdrpAdd	Lloh334, Lloh335
    .loh AdrpLdr	Lloh342, Lloh343
    .loh AdrpAdrp	Lloh340, Lloh342
    .loh AdrpLdr	Lloh340, Lloh341
    .loh AdrpAdrp	Lloh338, Lloh340
    .loh AdrpLdr	Lloh338, Lloh339
    .loh AdrpAdrp	Lloh336, Lloh338
    .loh AdrpLdr	Lloh336, Lloh337
    .loh AdrpAdd	Lloh344, Lloh345
    .loh AdrpAdd	Lloh346, Lloh347
    .loh AdrpAdd	Lloh350, Lloh351
    .loh AdrpAdd	Lloh348, Lloh349
    .loh AdrpAdd	Lloh352, Lloh353
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_sparc_operations               ; @sparc_operations
_sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"

    .globl	_sparc_out                      ; @sparc_out
_sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"

    .globl	_sparc_window_out               ; @sparc_window_out
_sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"

    .globl	_sparc_local                    ; @sparc_local
_sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"

    .globl	_sparc_g1                       ; @sparc_g1
_sparc_g1:
    .asciz	"g1"

    .globl	_sparc_zero                     ; @sparc_zero
_sparc_zero:
    .asciz	"0"

    .globl	_sparc_sp                       ; @sparc_sp
_sparc_sp:
    .asciz	"%sp"

    .globl	_sparc_o6                       ; @sparc_o6
_sparc_o6:
    .asciz	"%o6"

    .globl	_sparc_o0                       ; @sparc_o0
_sparc_o0:
    .asciz	"%o0"

    .globl	_sparc_g0_name                  ; @sparc_g0_name
_sparc_g0_name:
    .asciz	"%g0"

    .globl	_sparc_save                     ; @sparc_save
_sparc_save:
    .asciz	"save"

    .globl	_sparc_restore                  ; @sparc_restore
_sparc_restore:
    .asciz	"restore"

    .globl	_sparc_retl                     ; @sparc_retl
_sparc_retl:
    .asciz	"retl"

    .globl	_sparc_ret                      ; @sparc_ret
_sparc_ret:
    .asciz	"ret"

    .globl	_sparc_mov                      ; @sparc_mov
_sparc_mov:
    .asciz	"mov"

    .globl	_sparc_clr                      ; @sparc_clr
_sparc_clr:
    .asciz	"clr"

    .globl	_sparc_sethi                    ; @sparc_sethi
_sparc_sethi:
    .asciz	"sethi"

    .globl	_sparc_register_directive       ; @sparc_register_directive
_sparc_register_directive:
    .asciz	".register"

    .globl	_sparc_window_directive         ; @sparc_window_directive
_sparc_window_directive:
    .asciz	".cfi_window_save"

    .globl	_sparc_binary                   ; @sparc_binary
_sparc_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_sparc_unary                    ; @sparc_unary
_sparc_unary:
    .asciz	"    mov #b, #c\n"

    .globl	_sparc_high_value               ; @sparc_high_value
_sparc_high_value:
    .asciz	"    mov #s, #0\n"

    .globl	_sparc_negate_rhs               ; @sparc_negate_rhs
_sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"

    .globl	_sparc_inverted                 ; @sparc_inverted
_sparc_inverted:
    .asciz	"__asmx_sparc_not"

    .globl	_sparc_div_guard                ; @sparc_div_guard
_sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"

    .globl	_sparc_restore_add              ; @sparc_restore_add
_sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"

    .globl	_sparc_cmp                      ; @sparc_cmp
_sparc_cmp:
    .asciz	"cmp"

    .globl	_sparc_icc                      ; @sparc_icc
_sparc_icc:
    .asciz	"%icc"

    .globl	_sparc_xcc                      ; @sparc_xcc
_sparc_xcc:
    .asciz	"%xcc"

    .globl	_sparc_ba                       ; @sparc_ba
_sparc_ba:
    .asciz	"ba"

    .globl	_sparc_b                        ; @sparc_b
_sparc_b:
    .asciz	"b"

    .globl	_sparc_taken                    ; @sparc_taken
_sparc_taken:
    .asciz	"pt"

    .globl	_sparc_not_taken                ; @sparc_not_taken
_sparc_not_taken:
    .asciz	"pn"

    .globl	_sparc_cmp_left                 ; @sparc_cmp_left
_sparc_cmp_left:
    .asciz	"__asmx_sparc_left"

    .globl	_sparc_cmp_right                ; @sparc_cmp_right
_sparc_cmp_right:
    .asciz	"__asmx_sparc_right"

    .globl	_sparc_cmp_capture              ; @sparc_cmp_capture
_sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"

    .globl	_sparc_narrow_signed            ; @sparc_narrow_signed
_sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"

    .globl	_sparc_narrow_unsigned          ; @sparc_narrow_unsigned
_sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"

    .globl	_sparc_narrow_left              ; @sparc_narrow_left
_sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"

    .globl	_sparc_narrow_right             ; @sparc_narrow_right
_sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"

    .globl	_sparc_branch_condition         ; @sparc_branch_condition
_sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"

    .globl	_sparc_branch                   ; @sparc_branch
_sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"

    .globl	_sparc_jump                     ; @sparc_jump
_sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	_sparc_branches                 ; @sparc_branches
_sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"

    .globl	_sparc_memory_ops               ; @sparc_memory_ops
_sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"

    .globl	_sparc_access_load              ; @sparc_access_load
_sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"

    .globl	_sparc_access_store             ; @sparc_access_store
_sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"

    .globl	_sparc_access_load_immediate    ; @sparc_access_load_immediate
_sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"

    .globl	_sparc_access_store_immediate   ; @sparc_access_store_immediate
_sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"

    .globl	_sparc_memory_value             ; @sparc_memory_value
_sparc_memory_value:
    .asciz	"__asmx_sparc_memory"

    .globl	_sparc_endian_value             ; @sparc_endian_value
_sparc_endian_value:
    .asciz	"__asmx_endian_value"

    .globl	_sparc_memory_extend            ; @sparc_memory_extend
_sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"

    .globl	_sparc_memory_move              ; @sparc_memory_move
_sparc_memory_move:
    .asciz	"    mov #a, #s\n"

    .globl	_sparc_float_memory_value       ; @sparc_float_memory_value
_sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"

    .globl	_sparc_ld                       ; @sparc_ld
_sparc_ld:
    .asciz	"ld"

    .globl	_sparc_ldd                      ; @sparc_ldd
_sparc_ldd:
    .asciz	"ldd"

    .globl	_sparc_st                       ; @sparc_st
_sparc_st:
    .asciz	"st"

    .globl	_sparc_std                      ; @sparc_std
_sparc_std:
    .asciz	"std"

    .globl	_sparc_call                     ; @sparc_call
_sparc_call:
    .asciz	"call"

    .globl	_sparc_call_value               ; @sparc_call_value
_sparc_call_value:
    .asciz	"    call out0, #s"

    .globl	_sparc_call_void                ; @sparc_call_void
_sparc_call_void:
    .asciz	"    call_void #s"

    .globl	_sparc_call_float               ; @sparc_call_float
_sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"

    .globl	_sparc_call_result              ; @sparc_call_result
_sparc_call_result:
    .asciz	"__asmx_sparc_call_value"

    .globl	_sparc_call_argument            ; @sparc_call_argument
_sparc_call_argument:
    .asciz	", #s"

    .globl	_sparc_call_void_clobber        ; @sparc_call_void_clobber
_sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"

    .globl	_sparc_call_clobbers            ; @sparc_call_clobbers
_sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"

.subsections_via_symbols
