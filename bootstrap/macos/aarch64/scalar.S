    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function scalar_instruction
lCPI0_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI0_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI0_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI0_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_scalar_instruction
    .p2align	2
_scalar_instruction:                    ; @scalar_instruction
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
    mov	x19, x1
    mov	x21, x0
    mov	x25, #0                         ; =0x0
Lloh0:
    adrp	x20, _scalar_operations@PAGE
Lloh1:
    add	x20, x20, _scalar_operations@PAGEOFF
Lloh2:
    adrp	x22, _scalar_narrow@PAGE
Lloh3:
    add	x22, x22, _scalar_narrow@PAGEOFF
Lloh4:
    adrp	x23, _scalar_narrow_signed@PAGE
Lloh5:
    add	x23, x23, _scalar_narrow_signed@PAGEOFF
    b	LBB0_2
LBB0_1:                                 ; %bb.next
                                        ;   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x20, #8]!
    add	x25, x25, #1
    cbz	w8, LBB0_12
LBB0_2:                                 ; %next.6
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_8
; %bb.3:                                ; %next.13
                                        ;   in Loop: Header=BB0_2 Depth=1
    cmp	x25, #8
    b.hi	LBB0_1
; %bb.4:                                ; %next.17
                                        ;   in Loop: Header=BB0_2 Depth=1
    mov	x0, x20
    bl	_strlen
    mov	x24, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x24
    bl	_strncmp
    cbnz	w0, LBB0_1
; %bb.5:                                ; %next.29
                                        ;   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x24
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB0_20
; %bb.6:                                ; %next.40
                                        ;   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x24
    mov	x1, x23
    bl	_asmx_streq
    cbz	x0, LBB0_1
; %bb.7:                                ; %bb.narrow_signed
    cmp	x25, #5
    mov	w8, #768                        ; =0x300
    b	LBB0_9
LBB0_8:                                 ; %bb.plain
    cmp	x25, #5
    cset	w8, hi
    cmp	x25, #8
LBB0_9:                                 ; %bb.found
    cinc	x22, x8, hi
LBB0_10:                                ; %bb.found
    dup.2d	v0, x20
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
    ushl.2d	v6, v0, v5
Lloh12:
    adrp	x8, lCPI0_3@PAGE
Lloh13:
    ldr	q7, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    dup.2d	v0, x22
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
    mov	w0, #1                          ; =0x1
LBB0_11:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB0_12:                                ; %next.72.preheader
Lloh14:
    adrp	x20, _scalar_wide_arithmetic@PAGE
Lloh15:
    add	x20, x20, _scalar_wide_arithmetic@PAGEOFF
    mov	w22, #3                         ; =0x3
LBB0_13:                                ; %next.72
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_10
; %bb.14:                               ; %next.79
                                        ;   in Loop: Header=BB0_13 Depth=1
    ldrb	w8, [x20, #8]!
    add	x22, x22, #1
    cbnz	w8, LBB0_13
; %bb.15:                               ; %next.88.preheader
Lloh16:
    adrp	x20, _scalar_memory_operations@PAGE
Lloh17:
    add	x20, x20, _scalar_memory_operations@PAGEOFF
LBB0_16:                                ; %next.88
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_19
; %bb.17:                               ; %next.95
                                        ;   in Loop: Header=BB0_16 Depth=1
    ldrb	w8, [x20, #9]!
    cbnz	w8, LBB0_16
; %bb.18:
    mov	x0, #0                          ; =0x0
    b	LBB0_11
LBB0_19:                                ; %bb.memory_found
    ldrb	w22, [x20, #8]
    b	LBB0_10
LBB0_20:                                ; %bb.narrow_unsigned
    cmp	x25, #5
    mov	w8, #256                        ; =0x100
    b	LBB0_9
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .cfi_endproc
                                        ; -- End function
    .globl	_scalar_has_wide_words          ; -- Begin function scalar_has_wide_words
    .p2align	2
_scalar_has_wide_words:                 ; @scalar_has_wide_words
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    cbz	x0, LBB1_5
; %bb.1:                                ; %bb.next.preheader
    mov	x20, x0
Lloh18:
    adrp	x21, _scalar_wide_targets@PAGE
Lloh19:
    add	x21, x21, _scalar_wide_targets@PAGEOFF
    mov	w19, #1                         ; =0x1
    b	LBB1_3
LBB1_2:                                 ; %bb.advance
                                        ;   in Loop: Header=BB1_3 Depth=1
    add	x21, x21, x22
    ldrb	w8, [x21, #1]!
    cbz	w8, LBB1_5
LBB1_3:                                 ; %next.115
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	_strlen
    mov	x22, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x22
    bl	_strncmp
    cbnz	w0, LBB1_2
; %bb.4:                                ; %next.127
                                        ;   in Loop: Header=BB1_3 Depth=1
    ldrb	w8, [x20, x22]
    cmp	w8, #45
    b.ne	LBB1_2
    b	LBB1_6
LBB1_5:
    mov	x19, #0                         ; =0x0
LBB1_6:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh18, Lloh19
    .cfi_endproc
                                        ; -- End function
    .globl	_scalar_soft_divide             ; -- Begin function scalar_soft_divide
    .p2align	2
_scalar_soft_divide:                    ; @scalar_soft_divide
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x20, x2
    mov	x19, x1
Lloh20:
    adrp	x8, _ir_div_unsigned_inputs@PAGE
Lloh21:
    add	x8, x8, _ir_div_unsigned_inputs@PAGEOFF
Lloh22:
    adrp	x9, _ir_div_signed_inputs@PAGE
Lloh23:
    add	x9, x9, _ir_div_signed_inputs@PAGEOFF
    tst	x2, #0x1
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh24:
    adrp	x1, _ir_div_software@PAGE
Lloh25:
    add	x1, x1, _ir_div_software@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh26:
    adrp	x1, _ir_div_soft_magnitude@PAGE
Lloh27:
    add	x1, x1, _ir_div_soft_magnitude@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh28:
    adrp	x8, _ir_div_soft_quotient@PAGE
Lloh29:
    add	x8, x8, _ir_div_soft_quotient@PAGEOFF
Lloh30:
    adrp	x9, _ir_div_soft_remainder@PAGE
Lloh31:
    add	x9, x9, _ir_div_soft_remainder@PAGEOFF
    cmp	x20, #4
    csel	x1, x9, x8, hi
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    tbnz	w20, #0, LBB2_2
; %bb.1:                                ; %bb.apply_sign
Lloh32:
    adrp	x8, _ir_div_soft_quot_sign@PAGE
Lloh33:
    add	x8, x8, _ir_div_soft_quot_sign@PAGEOFF
Lloh34:
    adrp	x9, _ir_div_soft_rem_sign@PAGE
Lloh35:
    add	x9, x9, _ir_div_soft_rem_sign@PAGEOFF
    cmp	x20, #4
    csel	x1, x9, x8, hi
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh36:
    adrp	x1, _ir_div_soft_sign_result@PAGE
Lloh37:
    add	x1, x1, _ir_div_soft_sign_result@PAGEOFF
    b	LBB2_3
LBB2_2:                                 ; %next.196
Lloh38:
    adrp	x1, _ir_div_soft_result@PAGE
Lloh39:
    add	x1, x1, _ir_div_soft_result@PAGEOFF
LBB2_3:                                 ; %next.196
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh38, Lloh39
    .cfi_endproc
                                        ; -- End function
    .globl	_scalar_soft_mulhi              ; -- Begin function scalar_soft_mulhi
    .p2align	2
_scalar_soft_mulhi:                     ; @scalar_soft_mulhi
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x2
    mov	x20, x1
Lloh40:
    adrp	x1, _ir_mulhi_software@PAGE
Lloh41:
    add	x1, x1, _ir_mulhi_software@PAGEOFF
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh42:
    adrp	x8, _ir_mulhi_lsign@PAGE
Lloh43:
    add	x8, x8, _ir_mulhi_lsign@PAGEOFF
Lloh44:
    adrp	x9, _ir_mulhi_lzero@PAGE
Lloh45:
    add	x9, x9, _ir_mulhi_lzero@PAGEOFF
    cmp	x19, #7
    csel	x1, x9, x8, eq
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh46:
    adrp	x8, _ir_mulhi_rzero@PAGE
Lloh47:
    add	x8, x8, _ir_mulhi_rzero@PAGEOFF
Lloh48:
    adrp	x9, _ir_mulhi_rsign@PAGE
Lloh49:
    add	x9, x9, _ir_mulhi_rsign@PAGEOFF
    cmp	x19, #8
    csel	x1, x9, x8, eq
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh50:
    adrp	x1, _ir_mulhi_result@PAGE
Lloh51:
    add	x1, x1, _ir_mulhi_result@PAGEOFF
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_scalar
lCPI4_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI4_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI4_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI4_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_emit_scalar
    .p2align	2
_asmx_emit_scalar:                      ; @asmx_emit_scalar
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #4
    b.hs	LBB4_2
; %bb.1:
    mov	w0, #1                          ; =0x1
    ret
LBB4_2:                                 ; %next.297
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
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_41
; %bb.3:                                ; %next.305
    ldr	x19, [x2, #8]
    cmp	x1, #4
    b.eq	LBB4_22
; %bb.4:                                ; %next.305
    add	x27, x3, #32
    cmp	x1, #8
    b.eq	LBB4_13
; %bb.5:                                ; %next.305
    cmp	x1, #6
    b.ne	LBB4_41
; %bb.6:                                ; %bb.binary
    ldr	x8, [x0, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_41
; %bb.7:                                ; %next.323
    mov	x24, x5
    mov	x22, x2
    mov	x21, x4
    mov	x26, x0
    ldr	x0, [x0]
    mov	x20, x3
    add	x1, x3, #96
    bl	_scalar_instruction
    cbz	x0, LBB4_41
; %bb.8:                                ; %next.332
    mov	x1, x20
    ldp	x28, x23, [x20, #96]
    tst	x23, #0x40
    mov	w8, #8                          ; =0x8
    mov	w9, #24                         ; =0x18
    csel	x8, x9, x8, eq
    ldr	x0, [x8, x26]
    mov	x2, x22
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_41
; %bb.9:                                ; %next.354
    tst	x23, #0x40
    mov	w8, #24                         ; =0x18
    mov	w9, #40                         ; =0x28
    csel	x8, x9, x8, eq
    ldr	x0, [x8, x26]
    add	x1, x20, #32
    mov	x2, x22
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_41
; %bb.10:                               ; %next.368
    ldr	x25, [x22, #16]
    add	x9, x25, #1
    dup.2d	v0, x9
Lloh52:
    adrp	x9, lCPI4_0@PAGE
Lloh53:
    ldr	q1, [x9, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh54:
    adrp	x9, lCPI4_1@PAGE
Lloh55:
    ldr	q3, [x9, lCPI4_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh56:
    adrp	x9, lCPI4_2@PAGE
Lloh57:
    ldr	q5, [x9, lCPI4_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh58:
    adrp	x9, lCPI4_3@PAGE
Lloh59:
    ldr	q7, [x9, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x22, #16]
    dup.2d	v0, x25
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    mov	x8, x20
    dup.2d	v2, x20
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x20, #96]
    dup.2d	v0, x27
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x28
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #112]
    mov	w9, #80                         ; =0x50
    tst	x23, x9
    b.eq	LBB4_36
; %bb.11:                               ; %bb.address
Lloh60:
    adrp	x1, _ir_scalar_address@PAGE
Lloh61:
    add	x1, x1, _ir_scalar_address@PAGEOFF
    add	x0, x8, #128
    add	x2, x8, #96
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    tbnz	w23, #6, LBB4_40
; %bb.12:                               ; %next.602
    add	x1, x20, #96
    and	x2, x23, #0xf
    and	x3, x23, #0x20
    mov	x4, x25
    bl	_asmx_render_load
    b	LBB4_32
LBB4_13:                                ; %bb.selection
    mov	x22, x2
    mov	x21, x4
    mov	x20, x3
    mov	x26, x0
    ldr	x0, [x0]
Lloh62:
    adrp	x1, _scalar_select@PAGE
Lloh63:
    add	x1, x1, _scalar_select@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_41
; %bb.14:                               ; %next.756
    ldr	x9, [x26, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB4_41
; %bb.15:                               ; %next.764
    mov	x8, x26
    ldr	x9, [x26, #48]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB4_41
; %bb.16:                               ; %next.772
    mov	x2, x22
    ldr	x0, [x8, #24]
    mov	x1, x20
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_41
; %bb.17:                               ; %next.785
    ldr	x0, [x26, #40]
    add	x1, x20, #32
    mov	x2, x22
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_41
; %bb.18:                               ; %next.798
    add	x23, x20, #64
    ldr	x0, [x26, #56]
    add	x1, x20, #64
    mov	x2, x22
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_41
; %bb.19:                               ; %next.813
    ldr	x9, [x22, #16]
    add	x10, x9, #1
    dup.2d	v0, x10
Lloh64:
    adrp	x10, lCPI4_0@PAGE
Lloh65:
    ldr	q1, [x10, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh66:
    adrp	x10, lCPI4_1@PAGE
Lloh67:
    ldr	q3, [x10, lCPI4_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh68:
    adrp	x10, lCPI4_2@PAGE
Lloh69:
    ldr	q5, [x10, lCPI4_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh70:
    adrp	x10, lCPI4_3@PAGE
Lloh71:
    ldr	q7, [x10, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x22, #16]
    dup.2d	v0, x9
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x20
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x20, #96]
    dup.2d	v0, x27
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x23
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #112]
Lloh72:
    adrp	x1, _ir_scalar_select@PAGE
Lloh73:
    add	x1, x1, _ir_scalar_select@PAGEOFF
    add	x0, x20, #128
LBB4_20:                                ; %bb.assign
    add	x2, x20, #96
LBB4_21:                                ; %bb.assign
    mov	x3, #0                          ; =0x0
    b	LBB4_31
LBB4_22:                                ; %bb.move
    mov	x22, x2
    mov	x21, x4
    mov	x20, x3
    mov	x26, x0
    ldr	x24, [x0]
Lloh74:
    adrp	x1, _scalar_move@PAGE
Lloh75:
    add	x1, x1, _scalar_move@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB4_26
; %bb.23:                               ; %bb.direct_move
    ldr	x0, [x26, #24]
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_41
; %bb.24:                               ; %next.722
    ldr	x23, [x26, #8]
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    bl	_asmx_write_register
    cbz	x0, LBB4_41
; %bb.25:                               ; %next.733
    dup.2d	v0, x20
Lloh76:
    adrp	x9, lCPI4_0@PAGE
Lloh77:
    ldr	q1, [x9, lCPI4_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh78:
    adrp	x9, lCPI4_1@PAGE
Lloh79:
    ldr	q2, [x9, lCPI4_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh80:
    adrp	x9, lCPI4_2@PAGE
Lloh81:
    ldr	q3, [x9, lCPI4_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh82:
    adrp	x9, lCPI4_3@PAGE
Lloh83:
    ldr	q4, [x9, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #104]
Lloh84:
    adrp	x1, _ir_scalar_move@PAGE
Lloh85:
    add	x1, x1, _ir_scalar_move@PAGEOFF
    add	x0, x20, #128
    add	x2, x20, #96
    mov	x3, x23
    b	LBB4_34
LBB4_26:                                ; %next.651
Lloh86:
    adrp	x1, _scalar_move32@PAGE
Lloh87:
    add	x1, x1, _scalar_move32@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    mov	x23, x0
    cbnz	x0, LBB4_28
; %bb.27:                               ; %next.659
Lloh88:
    adrp	x1, _scalar_move32s@PAGE
Lloh89:
    add	x1, x1, _scalar_move32s@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB4_41
LBB4_28:                                ; %bb.narrow_move
    ldr	x0, [x26, #24]
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_41
; %bb.29:                               ; %next.680
    ldr	x9, [x22, #16]
    add	x10, x9, #1
    dup.2d	v0, x10
Lloh90:
    adrp	x10, lCPI4_0@PAGE
Lloh91:
    ldr	q1, [x10, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh92:
    adrp	x10, lCPI4_1@PAGE
Lloh93:
    ldr	q3, [x10, lCPI4_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh94:
    adrp	x10, lCPI4_2@PAGE
Lloh95:
    ldr	q5, [x10, lCPI4_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh96:
    adrp	x10, lCPI4_3@PAGE
Lloh97:
    ldr	q7, [x10, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x22, #16]
    dup.2d	v0, x9
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x20
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #96]
Lloh98:
    adrp	x9, _ir_zero_extend@PAGE
Lloh99:
    add	x9, x9, _ir_zero_extend@PAGEOFF
Lloh100:
    adrp	x10, _ir_sign_extend@PAGE
Lloh101:
    add	x10, x10, _ir_sign_extend@PAGEOFF
    cmp	x23, #0
    csel	x3, x10, x9, eq
Lloh102:
    adrp	x1, _ir_narrow_move@PAGE
Lloh103:
    add	x1, x1, _ir_narrow_move@PAGEOFF
    add	x0, x20, #128
LBB4_30:                                ; %bb.assign
    add	x2, x20, #96
LBB4_31:                                ; %bb.assign
    bl	_asmx_render
LBB4_32:                                ; %bb.assign
    mov	x23, x0
    ldr	x24, [x26, #8]
    mov	x0, x24
    mov	x1, x22
    mov	x2, x21
    bl	_asmx_write_register
    cbz	x0, LBB4_41
; %bb.33:                               ; %next.852
Lloh104:
    adrp	x1, _ir_scalar_assign@PAGE
Lloh105:
    add	x1, x1, _ir_scalar_assign@PAGEOFF
    add	x2, x20, #96
    mov	x0, x23
    mov	x3, x24
LBB4_34:                                ; %bb.write
    bl	_asmx_render
LBB4_35:                                ; %bb.write
    add	x0, x20, #128
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB4_42
LBB4_36:                                ; %next.391
    tbnz	w23, #8, LBB4_43
; %bb.37:                               ; %next.395
    cmp	x23, #6
    b.ls	LBB4_45
; %bb.38:                               ; %bb.mulhi
    mov	x0, x24
    bl	_scalar_has_wide_words
    cbz	x0, LBB4_51
; %bb.39:                               ; %next.505
Lloh106:
    adrp	x24, _ir_sign_extend@PAGE
Lloh107:
    add	x24, x24, _ir_sign_extend@PAGEOFF
Lloh108:
    adrp	x25, _ir_zero_extend@PAGE
Lloh109:
    add	x25, x25, _ir_zero_extend@PAGEOFF
    cmp	x23, #7
    csel	x3, x25, x24, eq
Lloh110:
    adrp	x1, _ir_mulhi_left@PAGE
Lloh111:
    add	x1, x1, _ir_mulhi_left@PAGEOFF
    add	x0, x20, #128
    add	x2, x20, #96
    bl	_asmx_render
    cmp	x23, #8
    csel	x3, x24, x25, eq
Lloh112:
    adrp	x1, _ir_mulhi_right@PAGE
Lloh113:
    add	x1, x1, _ir_mulhi_right@PAGEOFF
    b	LBB4_30
LBB4_40:                                ; %bb.write_memory
    mov	x24, x0
    ldr	x0, [x26, #40]
    add	x1, x20, #64
    mov	x2, x22
    mov	x3, x21
    bl	_asmx_read_operand
    cbz	w0, LBB4_44
LBB4_41:
    mov	w0, #1                          ; =0x1
LBB4_42:
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB4_43:                                ; %bb.narrow_alu
Lloh114:
    adrp	x1, _ir_narrow_inputs@PAGE
Lloh115:
    add	x1, x1, _ir_narrow_inputs@PAGEOFF
    add	x0, x8, #128
    add	x2, x8, #96
    mov	x24, x8
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh116:
    adrp	x8, _ir_narrow_shift@PAGE
Lloh117:
    add	x8, x8, _ir_narrow_shift@PAGEOFF
Lloh118:
    adrp	x9, _ir_narrow_plain@PAGE
Lloh119:
    add	x9, x9, _ir_narrow_plain@PAGEOFF
    tst	x23, #0x1
    csel	x1, x9, x8, eq
    add	x2, x24, #96
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh120:
    adrp	x8, _ir_sign_extend@PAGE
Lloh121:
    add	x8, x8, _ir_sign_extend@PAGEOFF
Lloh122:
    adrp	x9, _ir_zero_extend@PAGE
Lloh123:
    add	x9, x9, _ir_zero_extend@PAGEOFF
    tst	x23, #0x200
    csel	x3, x9, x8, eq
Lloh124:
    adrp	x1, _ir_narrow_extend@PAGE
Lloh125:
    add	x1, x1, _ir_narrow_extend@PAGEOFF
    add	x2, x24, #96
    b	LBB4_31
LBB4_44:                                ; %next.630
    add	x1, x20, #96
    and	x2, x23, #0xf
    add	x4, x20, #64
    mov	x0, x24
    mov	x3, x25
    bl	_asmx_render_store
    b	LBB4_35
LBB4_45:                                ; %next.399
    cmp	x23, #2
    b.ls	LBB4_48
; %bb.46:                               ; %bb.divide
Lloh126:
    adrp	x1, _ir_div_zero@PAGE
Lloh127:
    add	x1, x1, _ir_div_zero@PAGEOFF
    add	x0, x8, #128
    add	x2, x8, #96
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x25, x0
    mov	x0, x24
    bl	_scalar_has_wide_words
    cbz	x0, LBB4_52
; %bb.47:                               ; %next.429
Lloh128:
    adrp	x8, _ir_div_unsigned@PAGE
Lloh129:
    add	x8, x8, _ir_div_unsigned@PAGEOFF
Lloh130:
    adrp	x9, _ir_div_signed@PAGE
Lloh131:
    add	x9, x9, _ir_div_signed@PAGEOFF
    tst	x23, #0x1
    csel	x1, x9, x8, eq
    add	x2, x20, #96
    mov	x0, x25
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh132:
    adrp	x1, _ir_div_operation@PAGE
Lloh133:
    add	x1, x1, _ir_div_operation@PAGEOFF
    add	x2, x20, #96
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh134:
    adrp	x8, _ir_div_word@PAGE
Lloh135:
    add	x8, x8, _ir_div_word@PAGEOFF
Lloh136:
    adrp	x9, _ir_div_negate@PAGE
Lloh137:
    add	x9, x9, _ir_div_negate@PAGEOFF
    cmp	x23, #4
    csel	x8, x9, x8, eq
Lloh138:
    adrp	x9, _ir_div_remainder@PAGE
Lloh139:
    add	x9, x9, _ir_div_remainder@PAGEOFF
    csel	x1, x9, x8, hi
    b	LBB4_20
LBB4_48:                                ; %next.403
    cbz	x23, LBB4_53
; %bb.49:                               ; %next.403
    cmp	x23, #2
    b.ne	LBB4_54
; %bb.50:                               ; %bb.compare
Lloh140:
    adrp	x1, _ir_compare@PAGE
Lloh141:
    add	x1, x1, _ir_compare@PAGEOFF
    b	LBB4_55
LBB4_51:                                ; %bb.soft_mulhi
    add	x0, x20, #128
    add	x1, x20, #96
    mov	x2, x23
    bl	_scalar_soft_mulhi
    b	LBB4_32
LBB4_52:                                ; %bb.soft_divide
    add	x1, x20, #96
    mov	x0, x25
    mov	x2, x23
    bl	_scalar_soft_divide
Lloh142:
    adrp	x8, _ir_div_word@PAGE
Lloh143:
    add	x8, x8, _ir_div_word@PAGEOFF
Lloh144:
    adrp	x9, _ir_div_remainder@PAGE
Lloh145:
    add	x9, x9, _ir_div_remainder@PAGEOFF
    cmp	x23, #4
    csel	x1, x9, x8, hi
    b	LBB4_20
LBB4_53:
Lloh146:
    adrp	x1, _ir_scalar@PAGE
Lloh147:
    add	x1, x1, _ir_scalar@PAGEOFF
    b	LBB4_55
LBB4_54:                                ; %bb.shift
Lloh148:
    adrp	x1, _ir_shift@PAGE
Lloh149:
    add	x1, x1, _ir_shift@PAGEOFF
    mov	x8, x20
LBB4_55:                                ; %bb.render
    add	x0, x8, #128
    add	x2, x8, #96
    b	LBB4_21
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdrp	Lloh68, Lloh70
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdrp	Lloh66, Lloh68
    .loh AdrpLdr	Lloh66, Lloh67
    .loh AdrpAdrp	Lloh64, Lloh66
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpAdrp	Lloh80, Lloh82
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdrp	Lloh78, Lloh80
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdrp	Lloh76, Lloh78
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdrp	Lloh96, Lloh100
    .loh AdrpLdr	Lloh96, Lloh97
    .loh AdrpAdrp	Lloh94, Lloh96
    .loh AdrpLdr	Lloh94, Lloh95
    .loh AdrpAdrp	Lloh92, Lloh94
    .loh AdrpLdr	Lloh92, Lloh93
    .loh AdrpAdrp	Lloh90, Lloh92
    .loh AdrpLdr	Lloh90, Lloh91
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh136, Lloh137
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdd	Lloh128, Lloh129
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh148, Lloh149
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_address
lCPI5_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI5_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI5_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI5_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_emit_address
    .p2align	2
_asmx_emit_address:                     ; @asmx_emit_address
    .cfi_startproc
; %bb.0:                                ; %entry
    orr	x8, x1, #0x2
    cmp	x8, #6
    b.ne	LBB5_11
; %bb.1:                                ; %next.887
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
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_17
; %bb.2:                                ; %next.895
    mov	x20, x5
    mov	x19, x2
    mov	x25, x1
    mov	x21, x4
    mov	x24, x3
    mov	x23, x0
    ldr	x22, [x0, #24]
    add	x1, x2, #104
    mov	x0, x22
    bl	_asmx_symbols_find
    cbz	x0, LBB5_12
; %bb.3:                                ; %bb.known
    ldr	x8, [x0]
    ldur	s0, [x8, #-8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #-2                         ; =0xfffffffe
    cmp	x8, x9
    cset	w9, eq
    cmp	x20, x9
    b.ne	LBB5_17
; %bb.4:                                ; %next.932
    cmp	x25, #6
    b.ne	LBB5_14
; %bb.5:                                ; %next.934
    mov	w9, #-2                         ; =0xfffffffe
    cmp	x8, x9
    b.lo	LBB5_17
; %bb.6:                                ; %next.938
    mov	x1, x24
    mov	x8, x23
    ldr	x9, [x23, #32]
    ldrb	w25, [x9]
    cmp	w25, #45
    b.eq	LBB5_8
; %bb.7:                                ; %next.938
    cmp	w25, #43
    b.ne	LBB5_17
LBB5_8:                                 ; %next.951
    ldrb	w9, [x9, #1]
    cbnz	w9, LBB5_17
; %bb.9:                                ; %next.955
    ldr	x0, [x8, #40]
    bl	_asmx_literal
    cbz	x0, LBB5_17
; %bb.10:                               ; %next.964
    mov	x2, x24
    ldr	x8, [x24]
    cmp	w25, #45
    cneg	x8, x8, eq
    b	LBB5_15
LBB5_11:
    mov	w0, #1                          ; =0x1
    ret
LBB5_12:                                ; %next.906
    cmp	x20, #0
    ccmp	x25, #6, #4, eq
    b.eq	LBB5_17
; %bb.13:                               ; %next.910
    add	x1, x19, #112
    mov	x0, x22
    bl	_asmx_find_contract
    cbz	x0, LBB5_17
LBB5_14:
    mov	x8, #0                          ; =0x0
    mov	x2, x24
LBB5_15:                                ; %bb.emit
    ldr	x9, [x19, #16]
    add	x10, x9, #1
    dup.2d	v0, x10
Lloh150:
    adrp	x10, lCPI5_0@PAGE
Lloh151:
    ldr	q1, [x10, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh152:
    adrp	x10, lCPI5_1@PAGE
Lloh153:
    ldr	q3, [x10, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh154:
    adrp	x10, lCPI5_2@PAGE
Lloh155:
    ldr	q5, [x10, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh156:
    adrp	x10, lCPI5_3@PAGE
Lloh157:
    ldr	q7, [x10, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    dup.2d	v0, x9
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v4, v0
    dup.2d	v0, x8
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    stp	d4, d0, [x2, #96]!
Lloh158:
    adrp	x8, _ir_tls_address@PAGE
Lloh159:
    add	x8, x8, _ir_tls_address@PAGEOFF
Lloh160:
    adrp	x9, _ir_symbol_address@PAGE
Lloh161:
    add	x9, x9, _ir_symbol_address@PAGEOFF
    cmp	x20, #0
    csel	x1, x9, x8, eq
    add	x0, x2, #32
    mov	x24, x2
    mov	x3, x22
    bl	_asmx_render
    mov	x22, x0
    ldr	x20, [x23, #8]
    mov	x0, x20
    mov	x1, x19
    mov	x2, x21
    bl	_asmx_write_register
    cbz	x0, LBB5_17
; %bb.16:                               ; %next.1015
Lloh162:
    adrp	x1, _ir_scalar_assign@PAGE
Lloh163:
    add	x1, x1, _ir_scalar_assign@PAGEOFF
    mov	x0, x22
    mov	x2, x24
    mov	x3, x20
    bl	_asmx_render
    ldr	x1, [x19, #8]
    add	x0, x24, #32
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB5_18
LBB5_17:
    mov	w0, #1                          ; =0x1
LBB5_18:
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh160, Lloh161
    .loh AdrpAdd	Lloh158, Lloh159
    .loh AdrpLdr	Lloh156, Lloh157
    .loh AdrpAdrp	Lloh154, Lloh156
    .loh AdrpLdr	Lloh154, Lloh155
    .loh AdrpAdrp	Lloh152, Lloh154
    .loh AdrpLdr	Lloh152, Lloh153
    .loh AdrpAdrp	Lloh150, Lloh152
    .loh AdrpLdr	Lloh150, Lloh151
    .loh AdrpAdd	Lloh162, Lloh163
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_scalar_return
lCPI6_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI6_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI6_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI6_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_emit_scalar_return
    .p2align	2
_asmx_emit_scalar_return:               ; @asmx_emit_scalar_return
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
    ldr	x19, [x3, #8]
    cmp	x2, #6
    b.ne	LBB6_4
; %bb.1:                                ; %bb.void_value
    cmp	x1, #1
    b.ne	LBB6_6
; %bb.2:
Lloh164:
    adrp	x0, _ir_return_void@PAGE
Lloh165:
    add	x0, x0, _ir_return_void@PAGEOFF
LBB6_3:                                 ; %bb.write_return
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB6_7
LBB6_4:                                 ; %next.1049
    cmp	x1, #2
    b.ne	LBB6_6
; %bb.5:                                ; %next.1053
    mov	x20, x2
    ldr	x0, [x0, #8]
    mov	x22, x4
    mov	x1, x4
    mov	x21, x3
    mov	x2, x3
    mov	x3, x5
    bl	_asmx_read_operand
    cbz	w0, LBB6_8
LBB6_6:
    mov	w0, #1                          ; =0x1
LBB6_7:                                 ; %common.ret
                                        ; kill: def $w0 killed $w0 killed $x0
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB6_8:                                 ; %next.1066
    ldr	x4, [x21, #16]
    add	x8, x4, #1
    dup.2d	v0, x8
Lloh166:
    adrp	x8, lCPI6_0@PAGE
Lloh167:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh168:
    adrp	x8, lCPI6_1@PAGE
Lloh169:
    ldr	q2, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh170:
    adrp	x8, lCPI6_2@PAGE
Lloh171:
    ldr	q3, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh172:
    adrp	x8, lCPI6_3@PAGE
Lloh173:
    ldr	q4, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #16]
    mov	x3, x22
    add	x23, x22, #128
    add	x0, x22, #128
    add	x1, x22, #96
    mov	x2, x20
    mov	w5, #1                          ; =0x1
    bl	_asmx_render_cast
    cbz	x0, LBB6_6
; %bb.9:                                ; %next.1091
    mov	x21, x0
    mov	x0, x20
    bl	_asmx_llvm_type
    mov	x3, x0
Lloh174:
    adrp	x1, _ir_return_value@PAGE
Lloh175:
    add	x1, x1, _ir_return_value@PAGEOFF
    add	x2, x22, #96
    mov	x0, x21
    bl	_asmx_render
    mov	x0, x23
    b	LBB6_3
    .loh AdrpAdd	Lloh164, Lloh165
    .loh AdrpLdr	Lloh172, Lloh173
    .loh AdrpAdrp	Lloh170, Lloh172
    .loh AdrpLdr	Lloh170, Lloh171
    .loh AdrpAdrp	Lloh168, Lloh170
    .loh AdrpLdr	Lloh168, Lloh169
    .loh AdrpAdrp	Lloh166, Lloh168
    .loh AdrpLdr	Lloh166, Lloh167
    .loh AdrpAdd	Lloh174, Lloh175
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_scalar_operations              ; @scalar_operations
_scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"

    .globl	_scalar_memory_operations       ; @scalar_memory_operations
_scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"

    .globl	_scalar_narrow                  ; @scalar_narrow
_scalar_narrow:
    .asciz	"32"

    .globl	_scalar_narrow_signed           ; @scalar_narrow_signed
_scalar_narrow_signed:
    .asciz	"32s"

    .globl	_scalar_wide_arithmetic         ; @scalar_wide_arithmetic
_scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"

    .globl	_scalar_wide_targets            ; @scalar_wide_targets
_scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"

    .globl	_ir_zero_extend                 ; @ir_zero_extend
_ir_zero_extend:
    .asciz	"zext"

    .globl	_ir_sign_extend                 ; @ir_sign_extend
_ir_sign_extend:
    .asciz	"sext"

    .globl	_ir_scalar                      ; @ir_scalar
_ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"

    .globl	_ir_shift                       ; @ir_shift
_ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"

    .globl	_ir_compare                     ; @ir_compare
_ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"

    .globl	_ir_narrow_inputs               ; @ir_narrow_inputs
_ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"

    .globl	_ir_narrow_plain                ; @ir_narrow_plain
_ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"

    .globl	_ir_narrow_shift                ; @ir_narrow_shift
_ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"

    .globl	_ir_narrow_extend               ; @ir_narrow_extend
_ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"

    .globl	_ir_scalar_address              ; @ir_scalar_address
_ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"

    .globl	_ir_scalar_assign               ; @ir_scalar_assign
_ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	_ir_div_zero                    ; @ir_div_zero
_ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"

    .globl	_ir_div_signed                  ; @ir_div_signed
_ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"

    .globl	_ir_div_unsigned                ; @ir_div_unsigned
_ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"

    .globl	_ir_div_operation               ; @ir_div_operation
_ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"

    .globl	_ir_div_negate                  ; @ir_div_negate
_ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"

    .globl	_ir_div_word                    ; @ir_div_word
_ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"

    .globl	_ir_div_remainder               ; @ir_div_remainder
_ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"

    .globl	_ir_mulhi_left                  ; @ir_mulhi_left
_ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"

    .globl	_ir_mulhi_right                 ; @ir_mulhi_right
_ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"

    .globl	_ir_div_unsigned_inputs         ; @ir_div_unsigned_inputs
_ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"

    .globl	_ir_div_signed_inputs           ; @ir_div_signed_inputs
_ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"

    .globl	_ir_div_software                ; @ir_div_software
_ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"

    .globl	_ir_div_soft_quot_sign          ; @ir_div_soft_quot_sign
_ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"

    .globl	_ir_div_soft_rem_sign           ; @ir_div_soft_rem_sign
_ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"

    .globl	_ir_div_soft_quotient           ; @ir_div_soft_quotient
_ir_div_soft_quotient:
    .asciz	"%quot_out.#0"

    .globl	_ir_div_soft_remainder          ; @ir_div_soft_remainder
_ir_div_soft_remainder:
    .asciz	"%rem_out.#0"

    .globl	_ir_div_soft_sign_result        ; @ir_div_soft_sign_result
_ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"

    .globl	_ir_div_soft_result             ; @ir_div_soft_result
_ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"

    .globl	_ir_div_soft_magnitude          ; @ir_div_soft_magnitude
_ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "

    .globl	_ir_mulhi_software              ; @ir_mulhi_software
_ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"

    .globl	_ir_mulhi_lsign                 ; @ir_mulhi_lsign
_ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"

    .globl	_ir_mulhi_lzero                 ; @ir_mulhi_lzero
_ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"

    .globl	_ir_mulhi_rsign                 ; @ir_mulhi_rsign
_ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"

    .globl	_ir_mulhi_rzero                 ; @ir_mulhi_rzero
_ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"

    .globl	_ir_mulhi_result                ; @ir_mulhi_result
_ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"

    .globl	_scalar_move                    ; @scalar_move
_scalar_move:
    .asciz	"mov"

    .globl	_scalar_move32                  ; @scalar_move32
_scalar_move32:
    .asciz	"mov32"

    .globl	_scalar_move32s                 ; @scalar_move32s
_scalar_move32s:
    .asciz	"mov32s"

    .globl	_scalar_select                  ; @scalar_select
_scalar_select:
    .asciz	"select"

    .globl	_ir_scalar_move                 ; @ir_scalar_move
_ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"

    .globl	_ir_narrow_move                 ; @ir_narrow_move
_ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"

    .globl	_ir_scalar_select               ; @ir_scalar_select
_ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"

    .globl	_ir_symbol_address              ; @ir_symbol_address
_ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	_ir_tls_address                 ; @ir_tls_address
_ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	_ir_return_value                ; @ir_return_value
_ir_return_value:
    .asciz	"  ret #s %out.#0\n"

    .globl	_ir_return_void                 ; @ir_return_void
_ir_return_void:
    .asciz	"  ret void\n"

.subsections_via_symbols
