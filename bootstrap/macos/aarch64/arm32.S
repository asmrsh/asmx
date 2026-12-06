    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_arm32_register            ; -- Begin function asmx_arm32_register
    .p2align	2
_asmx_arm32_register:                   ; @asmx_arm32_register
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x20, x0
Lloh0:
    adrp	x19, _arm32_names@PAGE
Lloh1:
    add	x19, x19, _arm32_names@PAGEOFF
LBB0_1:                                 ; %next.5
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_4
; %bb.2:                                ; %next.12
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldrb	w8, [x19, #4]!
    cbnz	w8, LBB0_1
; %bb.3:                                ; %bb.alias
Lloh2:
    adrp	x0, _arm32_ip@PAGE
Lloh3:
    add	x0, x0, _arm32_ip@PAGEOFF
    mov	x1, x20
    bl	_asmx_streq
Lloh4:
    adrp	x8, _arm32_r12@PAGE
Lloh5:
    add	x8, x8, _arm32_r12@PAGEOFF
    cmp	x0, #0
    csel	x19, xzr, x8, eq
LBB0_4:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_arm32_operand             ; -- Begin function asmx_arm32_operand
    .p2align	2
_asmx_arm32_operand:                    ; @asmx_arm32_operand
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
    ldrb	w8, [x0]
    cmp	w8, #35
    b.ne	LBB1_2
; %bb.1:                                ; %bb.number
    add	x0, x19, #1
    bl	_asmx_literal
    cmp	x0, #0
    csinc	x20, xzr, x19, eq
    b	LBB1_6
LBB1_2:                                 ; %next.5.i.preheader
Lloh6:
    adrp	x20, _arm32_names@PAGE
Lloh7:
    add	x20, x20, _arm32_names@PAGEOFF
LBB1_3:                                 ; %next.5.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x19
    bl	_asmx_streq
    cbnz	x0, LBB1_6
; %bb.4:                                ; %next.12.i
                                        ;   in Loop: Header=BB1_3 Depth=1
    ldrb	w8, [x20, #4]!
    cbnz	w8, LBB1_3
; %bb.5:                                ; %bb.alias.i
Lloh8:
    adrp	x0, _arm32_ip@PAGE
Lloh9:
    add	x0, x0, _arm32_ip@PAGEOFF
    mov	x1, x19
    bl	_asmx_streq
Lloh10:
    adrp	x8, _arm32_r12@PAGE
Lloh11:
    add	x8, x8, _arm32_r12@PAGEOFF
    cmp	x0, #0
    csel	x20, xzr, x8, eq
LBB1_6:                                 ; %common.ret
    mov	x0, x20
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_arm32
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
    .globl	_asmx_lower_arm32
    .p2align	2
_asmx_lower_arm32:                      ; @asmx_lower_arm32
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
    mov	x22, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x1, [x2]
    cmp	x3, #2
    b.ne	LBB2_6
; %bb.1:                                ; %bb.return_instruction
Lloh12:
    adrp	x0, _arm32_bx@PAGE
Lloh13:
    add	x0, x0, _arm32_bx@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB2_33
; %bb.2:                                ; %next.168
    ldr	x21, [x22, #8]
Lloh14:
    adrp	x0, _arm32_lr@PAGE
Lloh15:
    add	x0, x0, _arm32_lr@PAGEOFF
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB2_4
; %bb.3:                                ; %next.178
Lloh16:
    adrp	x0, _arm32_r14@PAGE
Lloh17:
    add	x0, x0, _arm32_r14@PAGEOFF
    mov	x1, x21
    bl	_asmx_streq
    cbz	x0, LBB2_33
LBB2_4:
Lloh18:
    adrp	x1, _arm32_return@PAGE
Lloh19:
    add	x1, x1, _arm32_return@PAGEOFF
    mov	w21, #2                         ; =0x2
LBB2_5:                                 ; %common.ret.sink.split
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x21
    b	LBB2_33
LBB2_6:                                 ; %next.61
    orr	x8, x3, #0x2
    cmp	x8, #6
    b.ne	LBB2_32
; %bb.7:                                ; %next.70
    mov	x26, x3
Lloh20:
    adrp	x0, _arm32_codes@PAGE
Lloh21:
    add	x0, x0, _arm32_codes@PAGEOFF
    bl	_asmx_risc_table
    cbz	x0, LBB2_33
; %bb.8:                                ; %next.78
    add	x25, x0, #8
    ldrb	w27, [x0, #16]
    ldr	x23, [x22, #8]
Lloh22:
    adrp	x21, _arm32_names@PAGE
Lloh23:
    add	x21, x21, _arm32_names@PAGEOFF
LBB2_9:                                 ; %next.5.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x23
    bl	_asmx_streq
    cbnz	x0, LBB2_13
; %bb.10:                               ; %next.12.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldrb	w8, [x21, #4]!
    cbnz	w8, LBB2_9
; %bb.11:                               ; %bb.alias.i
Lloh24:
    adrp	x0, _arm32_ip@PAGE
Lloh25:
    add	x0, x0, _arm32_ip@PAGEOFF
    mov	x1, x23
    bl	_asmx_streq
    cbz	x0, LBB2_33
; %bb.12:
Lloh26:
    adrp	x21, _arm32_r12@PAGE
Lloh27:
    add	x21, x21, _arm32_r12@PAGEOFF
    b	LBB2_14
LBB2_13:                                ; %asmx_arm32_register.exit
    cbz	x21, LBB2_32
LBB2_14:                                ; %next.89
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_32
; %bb.15:                               ; %next.97
    ldr	x24, [x22, #24]
    ldrb	w8, [x24]
    cmp	w8, #35
    b.ne	LBB2_21
; %bb.16:                               ; %bb.number.i
    add	x23, x24, #1
    mov	x0, x23
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB2_33
LBB2_17:                                ; %asmx_arm32_operand.exit
    cbz	x23, LBB2_32
; %bb.18:                               ; %next.106
    cmp	w27, #109
    b.ne	LBB2_26
LBB2_19:                                ; %bb.one_operand
    cmp	x26, #4
    b.ne	LBB2_32
; %bb.20:
Lloh28:
    adrp	x1, _arm32_move@PAGE
Lloh29:
    add	x1, x1, _arm32_move@PAGEOFF
    b	LBB2_31
LBB2_21:                                ; %next.5.i.i.preheader
Lloh30:
    adrp	x23, _arm32_names@PAGE
Lloh31:
    add	x23, x23, _arm32_names@PAGEOFF
LBB2_22:                                ; %next.5.i.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	_asmx_streq
    cbnz	x0, LBB2_17
; %bb.23:                               ; %next.12.i.i
                                        ;   in Loop: Header=BB2_22 Depth=1
    ldrb	w8, [x23, #4]!
    cbnz	w8, LBB2_22
; %bb.24:                               ; %bb.alias.i.i
Lloh32:
    adrp	x0, _arm32_ip@PAGE
Lloh33:
    add	x0, x0, _arm32_ip@PAGEOFF
    mov	x1, x24
    bl	_asmx_streq
    cbz	x0, LBB2_33
; %bb.25:
Lloh34:
    adrp	x23, _arm32_r12@PAGE
Lloh35:
    add	x23, x23, _arm32_r12@PAGEOFF
    cmp	w27, #109
    b.eq	LBB2_19
LBB2_26:                                ; %next.110
    cmp	x26, #4
    b.ne	LBB2_28
; %bb.27:
    mov	x2, x21
    b	LBB2_30
LBB2_28:                                ; %next.114
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_32
; %bb.29:                               ; %next.122
    ldr	x0, [x22, #40]
    mov	x1, x19
    bl	_asmx_arm32_operand
    mov	x2, x23
    mov	x23, x0
    cbz	x0, LBB2_33
LBB2_30:                                ; %bb.two_operands
    dup.2d	v0, x23
Lloh36:
    adrp	x8, lCPI2_0@PAGE
Lloh37:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh38:
    adrp	x8, lCPI2_1@PAGE
Lloh39:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh40:
    adrp	x8, lCPI2_2@PAGE
Lloh41:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh42:
    adrp	x8, lCPI2_3@PAGE
Lloh43:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #24]
Lloh44:
    adrp	x1, _arm32_binary@PAGE
Lloh45:
    add	x1, x1, _arm32_binary@PAGEOFF
    mov	x23, x2
LBB2_31:                                ; %bb.render
    dup.2d	v0, x25
Lloh46:
    adrp	x8, lCPI2_0@PAGE
Lloh47:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh48:
    adrp	x8, lCPI2_1@PAGE
Lloh49:
    ldr	q3, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh50:
    adrp	x8, lCPI2_2@PAGE
Lloh51:
    ldr	q5, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh52:
    adrp	x8, lCPI2_3@PAGE
Lloh53:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x21
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19]
    dup.2d	v0, x23
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    mov	w21, #1                         ; =0x1
    b	LBB2_5
LBB2_32:
    mov	x0, #0                          ; =0x0
LBB2_33:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpLdr	Lloh42, Lloh43
    .loh AdrpAdrp	Lloh40, Lloh42
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_arm32_codes                    ; @arm32_codes
_arm32_codes:
    .asciz	"mov\000\000\000\000\000mov32\000\000\000m\000\000\000movs\000\000\000\000mov32\000\000\000m\000\000\000movw\000\000\000\000mov32\000\000\000m\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000adds\000\000\000\000add32\000\000\000b\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000subs\000\000\000\000sub32\000\000\000b\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000muls\000\000\000\000mul32\000\000\000b\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000ands\000\000\000\000and32\000\000\000b\000\000\000orr\000\000\000\000\000or32\000\000\000\000b\000\000\000orrs\000\000\000\000or32\000\000\000\000b\000\000\000eor\000\000\000\000\000xor32\000\000\000b\000\000\000eors\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_arm32_names                    ; @arm32_names
_arm32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r12\000\000\000\000"

    .globl	_arm32_ip                       ; @arm32_ip
_arm32_ip:
    .asciz	"ip"

    .globl	_arm32_r12                      ; @arm32_r12
_arm32_r12:
    .asciz	"r12"

    .globl	_arm32_bx                       ; @arm32_bx
_arm32_bx:
    .asciz	"bx"

    .globl	_arm32_lr                       ; @arm32_lr
_arm32_lr:
    .asciz	"lr"

    .globl	_arm32_r14                      ; @arm32_r14
_arm32_r14:
    .asciz	"r14"

    .globl	_arm32_return                   ; @arm32_return
_arm32_return:
    .asciz	"    ret r0\n"

    .globl	_arm32_move                     ; @arm32_move
_arm32_move:
    .asciz	"    #a #b, #c\n"

    .globl	_arm32_binary                   ; @arm32_binary
_arm32_binary:
    .asciz	"    #a #b, #c, #d\n"

.subsections_via_symbols
