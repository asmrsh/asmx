    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_native_label              ; -- Begin function asmx_native_label
    .p2align	2
_asmx_native_label:                     ; @asmx_native_label
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    ldrb	w8, [x0]
    cmp	w8, #46
    b.ne	LBB0_2
; %bb.1:                                ; %next.6
    add	x19, x0, #1
    mov	x0, x19
    bl	_asmx_is_identifier
    cbnz	x0, LBB0_3
LBB0_2:                                 ; %bb.invalid
    mov	x19, #0                         ; =0x0
LBB0_3:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_risc_table                ; -- Begin function asmx_risc_table
    .p2align	2
_asmx_risc_table:                       ; @asmx_risc_table
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    ldrb	w8, [x0]
    cbz	w8, LBB1_4
; %bb.1:                                ; %next.22.preheader
    mov	x20, x1
    mov	x19, x0
LBB1_2:                                 ; %next.22
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB1_5
; %bb.3:                                ; %next.29
                                        ;   in Loop: Header=BB1_2 Depth=1
    ldrb	w8, [x19, #20]!
    cbnz	w8, LBB1_2
LBB1_4:
    mov	x19, #0                         ; =0x0
LBB1_5:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_risc_flow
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
    .globl	_asmx_risc_flow
    .p2align	2
_asmx_risc_flow:                        ; @asmx_risc_flow
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
    stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 80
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
Lloh0:
    adrp	x8, _rv_flow@PAGE
Lloh1:
    add	x8, x8, _rv_flow@PAGEOFF
Lloh2:
    adrp	x9, _arm_flow@PAGE
Lloh3:
    add	x9, x9, _arm_flow@PAGEOFF
    cmp	x4, #2
    csel	x23, x9, x8, eq
    ldrb	w8, [x23]
    cbz	w8, LBB2_33
; %bb.1:                                ; %next.22.i.preheader
    mov	x22, x3
    mov	x21, x2
    mov	x25, x4
    mov	x20, x0
    mov	x19, x1
    ldr	x24, [x2]
LBB2_2:                                 ; %next.22.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	_asmx_streq
    cbnz	x0, LBB2_4
; %bb.3:                                ; %next.29.i
                                        ;   in Loop: Header=BB2_2 Depth=1
    ldrb	w8, [x23, #20]!
    cbnz	w8, LBB2_2
    b	LBB2_33
LBB2_4:                                 ; %asmx_risc_table.exit
    cbz	x23, LBB2_33
; %bb.5:                                ; %next.54
    add	x24, x23, #8
    ldrb	w8, [x23, #16]
    cmp	w8, #98
    b.eq	LBB2_17
; %bb.6:                                ; %next.54
    cmp	w8, #100
    b.ne	LBB2_23
; %bb.7:                                ; %bb.binary_branch
    cmp	x22, #6
    b.ne	LBB2_33
; %bb.8:                                ; %next.130
    ldr	x0, [x21, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB2_34
; %bb.9:                                ; %next.137
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_33
; %bb.10:                               ; %next.145
    mov	x22, x0
    ldr	x0, [x21, #24]
    bl	_asmx_rv_register
    cbz	x0, LBB2_34
; %bb.11:                               ; %next.152
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_33
; %bb.12:                               ; %next.160
    ldr	x8, [x21, #40]
    ldrb	w9, [x8]
    cmp	w9, #46
    b.ne	LBB2_33
; %bb.13:                               ; %next.6.i90
    mov	x23, x0
    adds	x21, x8, #1
    cset	w26, hs
    mov	x0, x21
    bl	_asmx_is_identifier
    mov	x8, x0
    mov	x0, #0                          ; =0x0
    tbnz	w26, #0, LBB2_34
; %bb.14:                               ; %next.6.i90
    cbz	x8, LBB2_34
; %bb.15:                               ; %next.167
    dup.2d	v0, x24
Lloh4:
    adrp	x8, lCPI2_0@PAGE
Lloh5:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh6:
    adrp	x8, lCPI2_1@PAGE
Lloh7:
    ldr	q3, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh8:
    adrp	x8, lCPI2_2@PAGE
Lloh9:
    ldr	q5, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh10:
    adrp	x8, lCPI2_3@PAGE
Lloh11:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    dup.2d	v2, x22
    xtn.8b	v0, v0
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    dup.2d	v4, x23
    stp	d0, d2, [x19]
    ushl.2d	v0, v4, v1
    ushl.2d	v2, v4, v3
    ushl.2d	v6, v4, v5
    ushl.2d	v4, v4, v7
    uzp1.4s	v4, v4, v6
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v4
    xtn.8b	v0, v0
    dup.2d	v2, x21
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #16]
Lloh12:
    adrp	x1, _flow_compare@PAGE
Lloh13:
    add	x1, x1, _flow_compare@PAGEOFF
    cmp	x25, #11
    b.ne	LBB2_22
; %bb.16:                               ; %next.184
    ldrb	w8, [x24]
Lloh14:
    adrp	x9, _flow_rv32_signed@PAGE
Lloh15:
    add	x9, x9, _flow_rv32_signed@PAGEOFF
    cmp	w8, #115
    csel	x1, x9, x1, eq
    b	LBB2_22
LBB2_17:                                ; %bb.simple_jump
    cmp	x22, #2
    b.ne	LBB2_33
; %bb.18:                               ; %next.195
    ldr	x8, [x21, #8]
    ldrb	w9, [x8]
    cmp	w9, #46
    b.ne	LBB2_33
; %bb.19:                               ; %next.6.i100
    adds	x21, x8, #1
    cset	w22, hs
    mov	x0, x21
    bl	_asmx_is_identifier
    mov	x8, x0
    mov	x0, #0                          ; =0x0
    tbnz	w22, #0, LBB2_34
; %bb.20:                               ; %next.6.i100
    cbz	x8, LBB2_34
; %bb.21:                               ; %next.202
    dup.2d	v0, x24
Lloh16:
    adrp	x8, lCPI2_0@PAGE
Lloh17:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh18:
    adrp	x8, lCPI2_1@PAGE
Lloh19:
    ldr	q3, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh20:
    adrp	x8, lCPI2_2@PAGE
Lloh21:
    ldr	q5, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh22:
    adrp	x8, lCPI2_3@PAGE
Lloh23:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x21
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19]
Lloh24:
    adrp	x1, _flow_jump@PAGE
Lloh25:
    add	x1, x1, _flow_jump@PAGEOFF
LBB2_22:                                ; %bb.render
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB2_34
LBB2_23:                                ; %next.66
    cmp	x22, #4
    b.ne	LBB2_33
; %bb.24:                               ; %next.70
    ldr	x0, [x21, #8]
    mov	x3, x25
    cmp	x25, #2
    b.ne	LBB2_26
; %bb.25:                               ; %next.74
    ldrb	w22, [x0]
    sub	w8, w22, #121
    cmn	w8, #2
    b.lo	LBB2_33
    b	LBB2_27
LBB2_26:
    mov	w22, #120                       ; =0x78
LBB2_27:                                ; %bb.single_register
    mov	x1, x22
    mov	x2, x19
    bl	_asmx_risc_operand
    cbz	x0, LBB2_34
; %bb.28:                               ; %next.96
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_33
; %bb.29:                               ; %next.104
    ldr	x8, [x21, #24]
    ldrb	w9, [x8]
    cmp	w9, #46
    b.ne	LBB2_33
; %bb.30:                               ; %next.6.i
    mov	x23, x0
    adds	x21, x8, #1
    cset	w25, hs
    mov	x0, x21
    bl	_asmx_is_identifier
    mov	x8, x0
    mov	x0, #0                          ; =0x0
    tbnz	w25, #0, LBB2_34
; %bb.31:                               ; %next.6.i
    cbz	x8, LBB2_34
; %bb.32:                               ; %next.111
    dup.2d	v0, x24
Lloh26:
    adrp	x8, lCPI2_0@PAGE
Lloh27:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh28:
    adrp	x8, lCPI2_1@PAGE
Lloh29:
    ldr	q3, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh30:
    adrp	x8, lCPI2_2@PAGE
Lloh31:
    ldr	q5, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh32:
    adrp	x8, lCPI2_3@PAGE
Lloh33:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x23
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19]
    dup.2d	v0, x21
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
Lloh34:
    adrp	x8, _flow_branch@PAGE
Lloh35:
    add	x8, x8, _flow_branch@PAGEOFF
Lloh36:
    adrp	x9, _flow_narrow_branch@PAGE
Lloh37:
    add	x9, x9, _flow_narrow_branch@PAGEOFF
    cmp	x22, #119
    csel	x1, x9, x8, eq
    b	LBB2_22
LBB2_33:
    mov	x0, #0                          ; =0x0
LBB2_34:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_risc_memory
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
    .globl	_asmx_risc_memory
    .p2align	2
_asmx_risc_memory:                      ; @asmx_risc_memory
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #6
    b.hs	LBB3_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB3_2:                                 ; %next.230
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
Lloh38:
    adrp	x8, _rv_mem@PAGE
Lloh39:
    add	x8, x8, _rv_mem@PAGEOFF
Lloh40:
    adrp	x9, _arm_mem@PAGE
Lloh41:
    add	x9, x9, _arm_mem@PAGEOFF
    cmp	x4, #2
    csel	x20, x9, x8, eq
    ldrb	w8, [x20]
    cbz	w8, LBB3_33
; %bb.3:                                ; %next.22.i.preheader
    mov	x27, x3
    mov	x26, x4
    mov	x24, x0
    mov	x19, x1
    mov	x25, x2
    ldr	x21, [x2]
LBB3_4:                                 ; %next.22.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB3_6
; %bb.5:                                ; %next.29.i
                                        ;   in Loop: Header=BB3_4 Depth=1
    ldrb	w8, [x20, #20]!
    cbnz	w8, LBB3_4
    b	LBB3_33
LBB3_6:                                 ; %asmx_risc_table.exit
    cbz	x20, LBB3_33
; %bb.7:                                ; %next.243
    mov	x10, x25
    ldr	x11, [x25, #16]
    ldrb	w11, [x11]
    cmp	w11, #44
    b.ne	LBB3_33
; %bb.8:                                ; %next.255
    add	x23, x20, #8
    ldrb	w22, [x20, #16]
    ldr	x0, [x10, #8]
    cmp	x26, #2
    b.ne	LBB3_19
; %bb.9:                                ; %next.259
    ldrb	w21, [x0]
    sub	w8, w21, #121
    cmn	w8, #2
    b.lo	LBB3_33
; %bb.10:                               ; %next.270
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB3_34
; %bb.11:                               ; %next.279
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB3_33
; %bb.12:                               ; %next.285
    ldr	x9, [x25, #24]
    ldrb	w9, [x9]
    cmp	w9, #91
    b.ne	LBB3_33
; %bb.13:                               ; %next.293
    mov	x26, x0
    ldr	x0, [x25, #32]
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB3_34
; %bb.14:                               ; %next.303
    cmp	x27, #6
    b.eq	LBB3_27
; %bb.15:                               ; %next.303
    cmp	x27, #8
    b.ne	LBB3_33
; %bb.16:                               ; %next.311
    mov	x8, x25
    ldr	x9, [x25, #40]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB3_33
; %bb.17:                               ; %next.319
    mov	x1, x19
    mov	x27, x0
    ldr	x8, [x8, #48]
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x20, x8, x9, ne
    mov	x0, x20
    bl	_asmx_literal
    cbz	x0, LBB3_34
; %bb.18:
    mov	w10, #56                        ; =0x38
    mov	x2, x19
    mov	x8, x24
    mov	x9, x26
    mov	x0, x27
    b	LBB3_28
LBB3_19:                                ; %bb.riscv
    cmp	x27, #7
    b.ne	LBB3_33
; %bb.20:                               ; %next.364
    bl	_asmx_rv_register
    cbz	x0, LBB3_34
; %bb.21:                               ; %next.369
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB3_33
; %bb.22:                               ; %next.375
    mov	x27, x0
    ldr	x20, [x25, #24]
    mov	x0, x20
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB3_34
; %bb.23:                               ; %next.384
    ldr	x9, [x25, #32]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	LBB3_33
; %bb.24:                               ; %next.392
    ldr	x0, [x25, #40]
    bl	_asmx_rv_register
    cbz	x0, LBB3_34
; %bb.25:                               ; %next.399
    ldr	x8, [x25, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB3_33
; %bb.26:                               ; %next.407
    cmp	x26, #11
    mov	w8, #116                        ; =0x74
    ccmp	w22, w8, #4, eq
    cset	w21, eq
    mov	x2, x19
    mov	x8, x24
    mov	x9, x27
    b	LBB3_30
LBB3_27:
Lloh42:
    adrp	x20, _memory_zero@PAGE
Lloh43:
    add	x20, x20, _memory_zero@PAGEOFF
    mov	w10, #40                        ; =0x28
    mov	x2, x19
    mov	x8, x24
    mov	x9, x26
LBB3_28:                                ; %bb.arm_end
    ldr	x10, [x25, x10]
    ldrb	w10, [x10]
    cmp	w10, #93
    b.ne	LBB3_33
; %bb.29:                               ; %next.346
Lloh44:
    adrp	x10, _memory_w_load@PAGE
Lloh45:
    add	x10, x10, _memory_w_load@PAGEOFF
Lloh46:
    adrp	x11, _memory_w_store@PAGE
Lloh47:
    add	x11, x11, _memory_w_store@PAGEOFF
    cmp	w22, #115
    cset	w12, ne
    cmp	w22, #117
    csinc	w12, w12, wzr, ne
    csel	x11, x11, x23, eq
    cmp	w22, #114
    csinc	w12, w12, wzr, ne
    csel	x10, x10, x11, eq
    cmp	w21, #119
    csinc	w21, w12, wzr, eq
    csel	x23, x23, x10, ne
LBB3_30:                                ; %bb.choose
    dup.2d	v0, x23
Lloh48:
    adrp	x10, lCPI3_0@PAGE
Lloh49:
    ldr	q1, [x10, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh50:
    adrp	x10, lCPI3_1@PAGE
Lloh51:
    ldr	q3, [x10, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh52:
    adrp	x10, lCPI3_2@PAGE
Lloh53:
    ldr	q5, [x10, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh54:
    adrp	x10, lCPI3_3@PAGE
Lloh55:
    ldr	q7, [x10, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x9
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x2]
    dup.2d	v0, x0
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    dup.2d	v2, x20
    xtn.8b	v0, v0
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x2, #16]
    and	w9, w22, #0xfe
Lloh56:
    adrp	x10, _memory_load@PAGE
Lloh57:
    add	x10, x10, _memory_load@PAGEOFF
Lloh58:
    adrp	x11, _memory_store@PAGE
Lloh59:
    add	x11, x11, _memory_store@PAGEOFF
    cmp	w9, #116
    csel	x1, x11, x10, eq
    mov	x0, x8
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    tbnz	w21, #0, LBB3_32
; %bb.31:                               ; %next.448
Lloh60:
    adrp	x1, _memory_w_sign@PAGE
Lloh61:
    add	x1, x1, _memory_w_sign@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_32:
    mov	w0, #1                          ; =0x1
    b	LBB3_34
LBB3_33:
    mov	x0, #0                          ; =0x0
LBB3_34:
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdd	Lloh60, Lloh61
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_risc_full           ; -- Begin function asmx_lower_risc_full
    .p2align	2
_asmx_lower_risc_full:                  ; @asmx_lower_risc_full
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
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
    mov	x23, x0
    bl	_asmx_lower_risc
    cbnz	x0, LBB4_3
; %bb.1:                                ; %next.477
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    bl	_asmx_risc_flow
    cbz	x0, LBB4_4
; %bb.2:
    mov	w0, #1                          ; =0x1
LBB4_3:                                 ; %bb.done
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB4_4:                                 ; %next.490
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_asmx_risc_memory
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_arm_flow                       ; @arm_flow
_arm_flow:
    .asciz	"b\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000cbz\000\000\000\000\000brz\000\000\000\000\000c\000\000\000cbnz\000\000\000\000br\000\000\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv_flow                        ; @rv_flow
_rv_flow:
    .asciz	"j\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000beqz\000\000\000\000brz\000\000\000\000\000c\000\000\000bnez\000\000\000\000br\000\000\000\000\000\000c\000\000\000beq\000\000\000\000\000eq\000\000\000\000\000\000d\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000d\000\000\000blt\000\000\000\000\000slt\000\000\000\000\000d\000\000\000bge\000\000\000\000\000sge\000\000\000\000\000d\000\000\000bltu\000\000\000\000ult\000\000\000\000\000d\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000d\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_arm_mem                        ; @arm_mem
_arm_mem:
    .asciz	"ldrb\000\000\000\000load8\000\000\000w\000\000\000ldrh\000\000\000\000load16\000\000w\000\000\000ldr\000\000\000\000\000load64\000\000r\000\000\000ldur\000\000\000\000load64\000\000r\000\000\000ldrsb\000\000\000load8s\000\000s\000\000\000ldrsh\000\000\000load16s\000s\000\000\000ldrsw\000\000\000load32s\000x\000\000\000strb\000\000\000\000store8\000\000t\000\000\000strh\000\000\000\000store16\000t\000\000\000str\000\000\000\000\000store64\000u\000\000\000stur\000\000\000\000store64\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv_mem                         ; @rv_mem
_rv_mem:
    .asciz	"lb\000\000\000\000\000\000load8s\000\000r\000\000\000lbu\000\000\000\000\000load8\000\000\000r\000\000\000lh\000\000\000\000\000\000load16s\000r\000\000\000lhu\000\000\000\000\000load16\000\000r\000\000\000lw\000\000\000\000\000\000load32s\000r\000\000\000lwu\000\000\000\000\000load32\000\000r\000\000\000ld\000\000\000\000\000\000load64\000\000r\000\000\000sb\000\000\000\000\000\000store8\000\000t\000\000\000sh\000\000\000\000\000\000store16\000t\000\000\000sw\000\000\000\000\000\000store32\000t\000\000\000sd\000\000\000\000\000\000store64\000t\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_flow_jump                      ; @flow_jump
_flow_jump:
    .asciz	"    #a asmx_bb_#b\n"

    .globl	_flow_branch                    ; @flow_branch
_flow_branch:
    .asciz	"    #a #b, asmx_bb_#c\n"

    .globl	_flow_narrow_branch             ; @flow_narrow_branch
_flow_narrow_branch:
    .asciz	"    mov32 _asmx_cond, #b\n    #a _asmx_cond, asmx_bb_#c\n"

    .globl	_flow_rv32_signed               ; @flow_rv32_signed
_flow_rv32_signed:
    .asciz	"    mov32s _asmx_signed_left, #b\n    mov32s _asmx_signed_right, #c\n    #a _asmx_cond, _asmx_signed_left, _asmx_signed_right\n    br _asmx_cond, asmx_bb_#d\n"

    .globl	_flow_compare                   ; @flow_compare
_flow_compare:
    .asciz	"    #a _asmx_cond, #b, #c\n    br _asmx_cond, asmx_bb_#d\n"

    .globl	_memory_load                    ; @memory_load
_memory_load:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_memory_store                   ; @memory_store
_memory_store:
    .asciz	"    #a #c, #d, #b\n"

    .globl	_memory_zero                    ; @memory_zero
_memory_zero:
    .asciz	"0"

    .globl	_memory_w_load                  ; @memory_w_load
_memory_w_load:
    .asciz	"load32"

    .globl	_memory_w_store                 ; @memory_w_store
_memory_w_store:
    .asciz	"store32"

    .globl	_memory_w_sign                  ; @memory_w_sign
_memory_w_sign:
    .asciz	"    mov32 #b, #b\n"

.subsections_via_symbols
