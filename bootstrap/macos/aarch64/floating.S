    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function floating_record
lCPI0_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI0_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI0_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI0_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_floating_record
    .p2align	2
_floating_record:                       ; @floating_record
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
    mov	x19, x1
    mov	x21, x0
    mov	x26, #0                         ; =0x0
Lloh0:
    adrp	x24, _floating_operations@PAGE
Lloh1:
    add	x24, x24, _floating_operations@PAGEOFF
Lloh2:
    adrp	x22, _floating_suffix32@PAGE
Lloh3:
    add	x22, x22, _floating_suffix32@PAGEOFF
    mov	w27, #4                         ; =0x4
Lloh4:
    adrp	x23, _floating_suffix64@PAGE
Lloh5:
    add	x23, x23, _floating_suffix64@PAGEOFF
    mov	x28, x24
    b	LBB0_2
LBB0_1:                                 ; %bb.advance
                                        ;   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x28, #6]!
    add	x26, x26, #1
    mov	x24, x28
    cbz	w8, LBB0_8
LBB0_2:                                 ; %next.6
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x24
    bl	_strlen
    mov	x25, x0
    add	x8, x28, x0
    add	x20, x8, #1
    mov	x0, x20
    bl	_strlen
    add	x28, x20, x0
    mov	x0, x21
    mov	x1, x24
    mov	x2, x25
    bl	_strncmp
    cbnz	w0, LBB0_1
; %bb.3:                                ; %next.31
                                        ;   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x25
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB0_6
; %bb.4:                                ; %next.42
                                        ;   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x25
    mov	x1, x23
    bl	_asmx_streq
    cbz	x0, LBB0_1
; %bb.5:
    mov	w27, #5                         ; =0x5
LBB0_6:                                 ; %bb.matched
    ldrb	w8, [x28, #5]
    cmp	x8, #0
    ccmp	x27, x8, #4, ne
    b.ne	LBB0_8
; %bb.7:                                ; %bb.write
    dup.2d	v0, x20
    add	x0, x28, #1
Lloh6:
    adrp	x8, lCPI0_0@PAGE
Lloh7:
    ldr	q1, [x8, lCPI0_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh8:
    adrp	x8, lCPI0_1@PAGE
Lloh9:
    ldr	q3, [x8, lCPI0_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh10:
    adrp	x8, lCPI0_2@PAGE
Lloh11:
    ldr	q5, [x8, lCPI0_2@PAGEOFF]
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v4, v0
    fmov	s4, w20
    lsr	w8, w20, #8
    mov.s	v4[1], w8
    xtn2.4s	v4, v2
    uzp1.8h	v0, v4, v0
    xtn.8b	v0, v0
    movi.2d	v2, #0000000000000000
    mov.b	v2[0], w27
    dup.2d	v4, x26
    stp	d0, d2, [x19]
    ushl.2d	v0, v4, v1
Lloh12:
    adrp	x8, lCPI0_3@PAGE
Lloh13:
    ldr	q1, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v1, v4, v1
    ushl.2d	v2, v4, v5
    ushl.2d	v3, v4, v3
    uzp1.4s	v2, v3, v2
    uzp1.4s	v0, v1, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    b	LBB0_9
LBB0_8:
    mov	x0, #0                          ; =0x0
LBB0_9:                                 ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .cfi_endproc
                                        ; -- End function
    .globl	_floating_type                  ; -- Begin function floating_type
    .p2align	2
_floating_type:                         ; @floating_type
; %bb.0:                                ; %entry
    cmp	x0, #0
    csel	x0, x1, x0, eq
    ret
                                        ; -- End function
    .globl	_floating_suffix                ; -- Begin function floating_suffix
    .p2align	2
_floating_suffix:                       ; @floating_suffix
; %bb.0:                                ; %entry
Lloh14:
    adrp	x8, _floating_ir64@PAGE
Lloh15:
    add	x8, x8, _floating_ir64@PAGEOFF
Lloh16:
    adrp	x9, _floating_ir32@PAGE
Lloh17:
    add	x9, x9, _floating_ir32@PAGEOFF
    cmp	x0, #4
    csel	x0, x9, x8, eq
    ret
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_float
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
lCPI3_4:
    .byte	0                               ; 0x0
    .byte	8                               ; 0x8
    .byte	16                              ; 0x10
    .byte	24                              ; 0x18
    .byte	32                              ; 0x20
    .byte	40                              ; 0x28
    .byte	48                              ; 0x30
    .byte	56                              ; 0x38
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_emit_float
    .p2align	2
_asmx_emit_float:                       ; @asmx_emit_float
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #272
    stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
    stp	x28, x27, [sp, #176]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #192]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #208]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #224]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #240]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #256]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 272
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
    mov	x25, x5
    mov	x21, x4
    mov	x20, x3
    mov	x19, x2
    mov	x22, x1
    mov	x23, x0
    ldr	x0, [x0]
    add	x1, x3, #64
    bl	_floating_record
    cbz	x0, LBB3_9
; %bb.1:                                ; %next.116
    ldrb	w24, [x0, #2]
    ubfiz	x8, x24, #1, #32
    add	x8, x8, #2
    cmp	x22, x8
    b.ne	LBB3_23
; %bb.2:                                ; %next.139
    add	x8, x20, #96
    stp	x25, x8, [sp, #24]              ; 16-byte Folded Spill
    mov	x22, x20
    ldr	x8, [x22, #80]!
    str	x8, [sp, #16]                   ; 8-byte Spill
    ldp	x8, x26, [x22, #-16]
    str	x8, [sp, #40]                   ; 8-byte Spill
    ldrb	w8, [x0, #3]
    str	w8, [sp, #60]                   ; 4-byte Spill
    ldrb	w8, [x0, #1]
    ldrb	w9, [x0]
    cmp	w9, #0
    csel	x25, x26, x9, eq
    cmp	w8, #0
    csel	x8, x26, x8, eq
    stp	x8, x23, [sp, #64]              ; 16-byte Folded Spill
    mov	x0, x25
    bl	_asmx_llvm_type
    str	x0, [sp, #48]                   ; 8-byte Spill
    add	x27, x20, #96
    str	x24, [sp, #80]                  ; 8-byte Spill
    cbz	w24, LBB3_7
; %bb.3:                                ; %next.158.preheader
    add	x23, x20, #32
    ldp	x8, x24, [sp, #72]              ; 16-byte Folded Reload
    add	x28, x8, #16
Lloh18:
    adrp	x8, lCPI3_0@PAGE
Lloh19:
    ldr	q0, [x8, lCPI3_0@PAGEOFF]
    str	q0, [sp, #144]                  ; 16-byte Spill
Lloh20:
    adrp	x8, lCPI3_1@PAGE
Lloh21:
    ldr	q0, [x8, lCPI3_1@PAGEOFF]
    str	q0, [sp, #128]                  ; 16-byte Spill
Lloh22:
    adrp	x8, lCPI3_2@PAGE
Lloh23:
    ldr	q0, [x8, lCPI3_2@PAGEOFF]
    str	q0, [sp, #112]                  ; 16-byte Spill
    add	x27, x20, #96
Lloh24:
    adrp	x8, lCPI3_3@PAGE
Lloh25:
    ldr	q0, [x8, lCPI3_3@PAGEOFF]
    str	q0, [sp, #96]                   ; 16-byte Spill
LBB3_4:                                 ; %next.158
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x8, [x28]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_23
; %bb.5:                                ; %next.171
                                        ;   in Loop: Header=BB3_4 Depth=1
    ldr	x0, [x28, #8]
    mov	x1, x20
    mov	x2, x19
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB3_23
; %bb.6:                                ; %next.184
                                        ;   in Loop: Header=BB3_4 Depth=1
    ldr	x4, [x19, #16]
    add	x8, x4, #1
    dup.2d	v0, x8
    ldp	q5, q4, [sp, #128]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    dup.2d	v0, x4
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x23], #8
    add	x1, x20, #64
    mov	x0, x27
    mov	x2, x25
    mov	x3, x20
    mov	w5, #1                          ; =0x1
    bl	_asmx_render_cast
    mov	x27, x0
    add	x28, x28, #16
    subs	x24, x24, #1
    b.ne	LBB3_4
LBB3_7:                                 ; %bb.instruction
    ldr	x25, [x19, #16]
    add	x8, x25, #1
    dup.2d	v0, x8
Lloh26:
    adrp	x8, lCPI3_0@PAGE
Lloh27:
    ldr	q4, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh28:
    adrp	x8, lCPI3_1@PAGE
Lloh29:
    ldr	q5, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh30:
    adrp	x8, lCPI3_2@PAGE
Lloh31:
    ldr	q6, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh32:
    adrp	x8, lCPI3_3@PAGE
Lloh33:
    ldr	q7, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    dup.2d	v0, x25
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    stur	d8, [x20, #64]
    ldr	w28, [sp, #60]                  ; 4-byte Reload
    cmp	w28, #2
    stp	q5, q4, [sp, #128]              ; 32-byte Folded Spill
    stp	q7, q6, [sp, #96]               ; 32-byte Folded Spill
    b.ne	LBB3_10
; %bb.8:                                ; %bb.call_intrinsic
    ldp	x8, x10, [sp, #16]              ; 16-byte Folded Reload
    add	w8, w26, w8, lsl #1
    add	w8, w8, #60
    mov	w9, #1                          ; =0x1
    lsl	x8, x9, x8
    ldr	x9, [x10]
    orr	x8, x9, x8
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v7
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v2, v0
    lsr	w9, w8, #8
    fmov	s2, w8
    mov.s	v2[1], w9
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x10]
    ldr	x24, [sp, #64]                  ; 8-byte Reload
    mov	x0, x24
    bl	_asmx_llvm_type
    ldp	q7, q6, [sp, #96]               ; 32-byte Folded Reload
    ldp	q5, q4, [sp, #128]              ; 32-byte Folded Reload
Lloh34:
    adrp	x8, _floating_ir64@PAGE
Lloh35:
    add	x8, x8, _floating_ir64@PAGEOFF
Lloh36:
    adrp	x9, _floating_ir32@PAGE
Lloh37:
    add	x9, x9, _floating_ir32@PAGEOFF
    dup.2d	v0, x0
    cmp	x26, #4
    csel	x8, x9, x8, eq
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    ldp	x9, x26, [sp, #40]              ; 16-byte Folded Reload
    dup.2d	v1, x9
    ushl.2d	v2, v1, v6
    ushl.2d	v3, v1, v7
    uzp1.4s	v2, v3, v2
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    uzp1.4s	v1, v1, v3
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #72]
    add	x22, x20, #88
Lloh38:
    adrp	x1, _floating_ir_call@PAGE
Lloh39:
    add	x1, x1, _floating_ir_call@PAGEOFF
    b	LBB3_11
LBB3_9:
    mov	w0, #2                          ; =0x2
    b	LBB3_24
LBB3_10:                                ; %next.225
    ldp	x8, x26, [sp, #40]              ; 16-byte Folded Reload
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #72]
Lloh40:
    adrp	x1, _floating_ir_plain@PAGE
Lloh41:
    add	x1, x1, _floating_ir_plain@PAGEOFF
    mov	x8, x26
    ldr	x24, [sp, #64]                  ; 8-byte Reload
LBB3_11:                                ; %bb.parameters
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22]
    add	x2, x20, #64
    mov	x0, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldr	x23, [sp, #80]                  ; 8-byte Reload
    cbz	w23, LBB3_15
; %bb.12:                               ; %bb.parameter_value.peel
    dup.2d	v0, x26
    ldp	q6, q7, [sp, #128]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v7
    ushl.2d	v2, v0, v6
    ldp	q4, q5, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
Lloh42:
    adrp	x8, _floating_ir_operand@PAGE
Lloh43:
    add	x8, x8, _floating_ir_operand@PAGEOFF
    xtn.8b	v9, v0
Lloh44:
    adrp	x9, _floating_ir_parameter@PAGE
Lloh45:
    add	x9, x9, _floating_ir_parameter@PAGEOFF
    cmp	w28, #2
    csel	x26, x9, x8, eq
    add	x8, x20, #32
    ld1r.2d	{ v0 }, [x8]
    ushl.2d	v1, v0, v7
    ushl.2d	v2, v0, v6
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    stp	d0, d9, [x20, #64]
    add	x2, x20, #64
    mov	x1, x26
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w23, #1
    b.eq	LBB3_15
; %bb.13:                               ; %bb.parameter_value.preheader
    add	x22, x20, #40
    sub	x23, x23, #1
Lloh46:
    adrp	x8, lCPI3_4@PAGE
Lloh47:
    ldr	q0, [x8, lCPI3_4@PAGEOFF]
    str	q0, [sp, #80]                   ; 16-byte Spill
Lloh48:
    adrp	x27, _floating_ir_comma@PAGE
Lloh49:
    add	x27, x27, _floating_ir_comma@PAGEOFF
LBB3_14:                                ; %bb.parameter_value
                                        ; =>This Inner Loop Header: Depth=1
    add	x2, x20, #64
    mov	x1, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ld1r.2d	{ v0 }, [x22], #8
    ldp	q5, q1, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v4, v0, v1
    ushl.2d	v3, v0, v5
    ldp	q5, q6, [sp, #128]              ; 32-byte Folded Reload
    ushl.2d	v2, v0, v6
    ushl.2d	v1, v0, v5
    ldr	q0, [sp, #80]                   ; 16-byte Reload
    tbl.16b	v0, { v1, v2, v3, v4 }, v0
    stp	d0, d9, [x20, #64]
    add	x2, x20, #64
    mov	x1, x26
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    subs	x23, x23, #1
    b.ne	LBB3_14
LBB3_15:                                ; %bb.close
    cmp	w28, #1
    b.ne	LBB3_17
; %bb.16:                               ; %next.334
    mov	x26, x0
    mov	x0, x24
    bl	_asmx_llvm_type
    mov	x3, x0
Lloh50:
    adrp	x1, _floating_ir_conversion@PAGE
Lloh51:
    add	x1, x1, _floating_ir_conversion@PAGEOFF
    add	x2, x20, #64
    mov	x0, x26
    b	LBB3_18
LBB3_17:                                ; %bb.complete
Lloh52:
    adrp	x8, _floating_ir_nl@PAGE
Lloh53:
    add	x8, x8, _floating_ir_nl@PAGEOFF
Lloh54:
    adrp	x9, _floating_ir_close@PAGE
Lloh55:
    add	x9, x9, _floating_ir_close@PAGEOFF
    cmp	w28, #2
    csel	x1, x9, x8, eq
    add	x2, x20, #64
    mov	x3, #0                          ; =0x0
LBB3_18:                                ; %bb.result_value
    bl	_asmx_render
    ldr	x22, [sp, #72]                  ; 8-byte Reload
    stur	d8, [x20, #64]
    cmp	x24, #7
    b.ne	LBB3_20
; %bb.19:                               ; %bb.comparison
Lloh56:
    adrp	x1, _floating_ir_boolean@PAGE
Lloh57:
    add	x1, x1, _floating_ir_boolean@PAGEOFF
    add	x2, x20, #64
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    b	LBB3_21
LBB3_20:                                ; %next.362
Lloh58:
    adrp	x1, _floating_ir_result@PAGE
Lloh59:
    add	x1, x1, _floating_ir_result@PAGEOFF
    add	x2, x20, #64
    mov	x26, x0
    mov	x0, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x1, x20, #64
    mov	x0, x26
    mov	x2, x24
    mov	x3, x20
    mov	x4, x25
    mov	x5, #0                          ; =0x0
    bl	_asmx_render_cast
LBB3_21:                                ; %bb.assign
    mov	x24, x0
    ldr	x23, [x22, #8]
    mov	x0, x23
    mov	x1, x19
    mov	x2, x21
    bl	_asmx_write_register
    cbz	x0, LBB3_23
; %bb.22:                               ; %next.403
Lloh60:
    adrp	x1, _floating_ir_store@PAGE
Lloh61:
    add	x1, x1, _floating_ir_store@PAGEOFF
    add	x2, x20, #64
    mov	x0, x24
    mov	x3, x23
    bl	_asmx_render
    ldr	x1, [x19, #8]
    ldr	x0, [sp, #32]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB3_24
LBB3_23:
    mov	w0, #1                          ; =0x1
LBB3_24:                                ; %common.ret
    ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
    add	sp, sp, #272
    ret
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh60, Lloh61
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_declare_float
lCPI4_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI4_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI4_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI4_3:
    .byte	0                               ; 0x0
    .byte	8                               ; 0x8
    .byte	16                              ; 0x10
    .byte	24                              ; 0x18
    .byte	32                              ; 0x20
    .byte	40                              ; 0x28
    .byte	48                              ; 0x30
    .byte	56                              ; 0x38
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
lCPI4_4:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_declare_float
    .p2align	2
_asmx_declare_float:                    ; @asmx_declare_float
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #240
    stp	x28, x27, [sp, #144]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #160]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #176]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #192]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #208]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #224]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 240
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
    mov	x19, x2
    str	x1, [sp, #136]                  ; 8-byte Spill
    str	x0, [sp, #56]                   ; 8-byte Spill
    mov	x20, #0                         ; =0x0
Lloh62:
    adrp	x22, _floating_operations@PAGE
Lloh63:
    add	x22, x22, _floating_operations@PAGEOFF
    mov	w23, #2                         ; =0x2
Lloh64:
    adrp	x8, lCPI4_0@PAGE
Lloh65:
    ldr	q4, [x8, lCPI4_0@PAGEOFF]
Lloh66:
    adrp	x8, lCPI4_1@PAGE
Lloh67:
    ldr	q5, [x8, lCPI4_1@PAGEOFF]
Lloh68:
    adrp	x8, lCPI4_2@PAGE
Lloh69:
    ldr	q6, [x8, lCPI4_2@PAGEOFF]
Lloh70:
    adrp	x8, lCPI4_3@PAGE
Lloh71:
    ldr	q0, [x8, lCPI4_3@PAGEOFF]
Lloh72:
    adrp	x8, lCPI4_4@PAGE
Lloh73:
    ldr	q1, [x8, lCPI4_4@PAGEOFF]
    str	q1, [sp, #32]                   ; 16-byte Spill
Lloh74:
    adrp	x25, _floating_ir_text@PAGE
Lloh75:
    add	x25, x25, _floating_ir_text@PAGEOFF
Lloh76:
    adrp	x26, _floating_ir_comma@PAGE
Lloh77:
    add	x26, x26, _floating_ir_comma@PAGEOFF
    stp	q5, q4, [sp, #96]               ; 32-byte Folded Spill
    str	q6, [sp, #80]                   ; 16-byte Spill
    str	q0, [sp]                        ; 16-byte Spill
    b	LBB4_2
LBB4_1:                                 ; %next.559
                                        ;   in Loop: Header=BB4_2 Depth=1
    ldrb	w8, [x22, #6]!
    ldr	x20, [sp, #24]                  ; 8-byte Reload
    add	x20, x20, #1
    add	w23, w23, #2
    cbz	w8, LBB4_12
LBB4_2:                                 ; %next.437
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB4_5 Depth 2
                                        ;       Child Loop BB4_9 Depth 3
    mov	x0, x22
    bl	_strlen
    add	x8, x22, x0
    str	x20, [sp, #24]                  ; 8-byte Spill
    lsl	x24, x20, #1
    add	x27, x8, #1
    mov	x0, x27
    bl	_strlen
    ldp	q6, q5, [sp, #80]               ; 32-byte Folded Reload
    ldr	q4, [sp, #112]                  ; 16-byte Reload
    add	x22, x27, x0
    lsr	x8, x27, #8
    dup.2d	v0, x27
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    mov.d	v0[1], x8
    ldr	q7, [sp]                        ; 16-byte Reload
    tbl.16b	v0, { v0, v1, v2, v3 }, v7
    str	q0, [sp, #64]                   ; 16-byte Spill
    mov	w20, #1                         ; =0x1
    mov	w8, #4                          ; =0x4
    b	LBB4_5
LBB4_3:                                 ; %bb.close
                                        ;   in Loop: Header=BB4_5 Depth=2
Lloh78:
    adrp	x1, _floating_ir_close@PAGE
Lloh79:
    add	x1, x1, _floating_ir_close@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x0, x19, #96
    ldr	x1, [sp, #56]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB4_10
LBB4_4:                                 ; %bb.next_precision
                                        ;   in Loop: Header=BB4_5 Depth=2
    mov	w20, #0                         ; =0x0
    add	x24, x24, #1
    mov	w8, #5                          ; =0x5
    cmp	w23, w24
    b.eq	LBB4_1
LBB4_5:                                 ; %bb.precision_entry
                                        ;   Parent Loop BB4_2 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB4_9 Depth 3
    ldr	x9, [sp, #136]                  ; 8-byte Reload
    lsr	x9, x9, x24
    tbz	w9, #0, LBB4_4
; %bb.6:                                ; %next.462
                                        ;   in Loop: Header=BB4_5 Depth=2
    ldrb	w9, [x22, #1]
    ldrb	w10, [x22, #2]
    ldrb	w21, [x22, #3]
    cmp	w9, #0
    csel	x0, x8, x9, eq
    cmp	w10, #0
    csel	x28, x8, x10, eq
    bl	_asmx_llvm_type
    mov	x27, x0
    mov	x0, x28
    bl	_asmx_llvm_type
    dup.2d	v0, x0
    ldp	q5, q7, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v7
    ldr	q4, [sp, #32]                   ; 16-byte Reload
    ushl.2d	v2, v0, v4
    ldr	q6, [sp, #80]                   ; 16-byte Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v1, v0
    ldr	q0, [sp, #64]                   ; 16-byte Reload
    stp	d1, d0, [x19, #8]
    tst	w20, #0x1
Lloh80:
    adrp	x8, _floating_ir64@PAGE
Lloh81:
    add	x8, x8, _floating_ir64@PAGEOFF
Lloh82:
    adrp	x9, _floating_ir32@PAGE
Lloh83:
    add	x9, x9, _floating_ir32@PAGEOFF
    csel	x8, x9, x8, ne
    dup.2d	v0, x8
    ushl.2d	v1, v0, v7
    ushl.2d	v2, v0, v4
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #24]
    add	x0, x19, #96
Lloh84:
    adrp	x1, _floating_ir_declaration@PAGE
Lloh85:
    add	x1, x1, _floating_ir_declaration@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbz	w21, LBB4_3
; %bb.7:                                ; %bb.parameter_type.peel
                                        ;   in Loop: Header=BB4_5 Depth=2
    mov	x1, x25
    mov	x2, x19
    mov	x3, x27
    bl	_asmx_render
    cmp	w21, #1
    b.eq	LBB4_3
; %bb.8:                                ; %bb.parameter_type.preheader
                                        ;   in Loop: Header=BB4_5 Depth=2
    sub	x20, x21, #1
LBB4_9:                                 ; %bb.parameter_type
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_5 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    mov	x1, x26
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x1, x25
    mov	x2, x19
    mov	x3, x27
    bl	_asmx_render
    subs	x20, x20, #1
    b.ne	LBB4_9
    b	LBB4_3
LBB4_10:
    mov	w0, #1                          ; =0x1
LBB4_11:                                ; %common.ret
    ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
    add	sp, sp, #240
    ret
LBB4_12:
    mov	w0, #0                          ; =0x0
    b	LBB4_11
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpLdr	Lloh72, Lloh73
    .loh AdrpAdrp	Lloh70, Lloh72
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdrp	Lloh68, Lloh70
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdrp	Lloh66, Lloh68
    .loh AdrpLdr	Lloh66, Lloh67
    .loh AdrpAdrp	Lloh64, Lloh66
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh80, Lloh81
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_floating_operations            ; @floating_operations
_floating_operations:
    .asciz	"fadd\000fadd\000\000\000\002\000\000fsub\000fsub\000\000\000\002\000\000fmul\000fmul\000\000\000\002\000\000fdiv\000fdiv\000\000\000\002\000\000fneg\000fneg\000\000\000\001\000\000fabs\000llvm.fabs.\000\000\000\001\002\000sqrt\000llvm.sqrt.\000\000\000\001\002\000fma\000llvm.fma.\000\000\000\003\002\000sitofp\000sitofp\000\001\000\001\001\000uitofp\000uitofp\000\001\000\001\001\000fptosi\000llvm.fptosi.sat.i64.\000\000\001\001\002\000fptoui\000llvm.fptoui.sat.i64.\000\000\001\001\002\000fcmpeq\000fcmp oeq\000\000\007\002\000\000fcmplt\000fcmp olt\000\000\007\002\000\000fcmple\000fcmp ole\000\000\007\002\000\000fpext\000fpext\000\004\005\001\001\005fptrunc\000fptrunc\000\005\004\001\001\004fcmpuno\000fcmp uno\000\000\007\002\000\000fptosi32\000llvm.fptosi.sat.i32.\000\000\002\001\002\000fptoui32\000llvm.fptoui.sat.i32.\000\000\002\001\002\000"

    .globl	_floating_suffix32              ; @floating_suffix32
_floating_suffix32:
    .asciz	".f32"

    .globl	_floating_suffix64              ; @floating_suffix64
_floating_suffix64:
    .asciz	".f64"

    .globl	_floating_ir32                  ; @floating_ir32
_floating_ir32:
    .asciz	"f32"

    .globl	_floating_ir64                  ; @floating_ir64
_floating_ir64:
    .asciz	"f64"

    .globl	_floating_ir_plain              ; @floating_ir_plain
_floating_ir_plain:
    .asciz	"  %fp.#0 = #b #c "

    .globl	_floating_ir_call               ; @floating_ir_call
_floating_ir_call:
    .asciz	"  %fp.#0 = call #b @#c#d("

    .globl	_floating_ir_declaration        ; @floating_ir_declaration
_floating_ir_declaration:
    .asciz	"declare #b @#c#d("

    .globl	_floating_ir_parameter          ; @floating_ir_parameter
_floating_ir_parameter:
    .asciz	"#b %out.#0"

    .globl	_floating_ir_operand            ; @floating_ir_operand
_floating_ir_operand:
    .asciz	"%out.#0"

    .globl	_floating_ir_text               ; @floating_ir_text
_floating_ir_text:
    .asciz	"#s"

    .globl	_floating_ir_nl                 ; @floating_ir_nl
_floating_ir_nl:
    .asciz	"\n"

    .globl	_floating_ir_close              ; @floating_ir_close
_floating_ir_close:
    .asciz	")\n"

    .globl	_floating_ir_comma              ; @floating_ir_comma
_floating_ir_comma:
    .asciz	", "

    .globl	_floating_ir_conversion         ; @floating_ir_conversion
_floating_ir_conversion:
    .asciz	" to #s\n"

    .globl	_floating_ir_result             ; @floating_ir_result
_floating_ir_result:
    .asciz	"%fp.#0"

    .globl	_floating_ir_boolean            ; @floating_ir_boolean
_floating_ir_boolean:
    .asciz	"  %r.#0 = zext i1 %fp.#0 to i64\n"

    .globl	_floating_ir_store              ; @floating_ir_store
_floating_ir_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

.subsections_via_symbols
