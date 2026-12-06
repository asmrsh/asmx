    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_i386_argument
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
    .globl	_asmx_i386_argument
    .p2align	2
_asmx_i386_argument:                    ; @asmx_i386_argument
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #7
    b.ne	LBB0_14
; %bb.1:                                ; %next.8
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
    mov	x22, x4
    mov	x21, x0
    mov	x19, x1
    ldr	x0, [x2]
Lloh0:
    adrp	x1, _i386_move_name@PAGE
Lloh1:
    add	x1, x1, _i386_move_name@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB0_16
; %bb.2:                                ; %next.18
    ldr	x0, [x20, #24]
Lloh2:
    adrp	x1, _i386_stack_name@PAGE
Lloh3:
    add	x1, x1, _i386_stack_name@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB0_16
; %bb.3:                                ; %next.28
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB0_15
; %bb.4:                                ; %next.36
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB0_15
; %bb.5:                                ; %next.44
    ldr	x8, [x20, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB0_15
; %bb.6:                                ; %next.52
    ldr	x0, [x20, #8]
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB0_16
; %bb.7:                                ; %next.61
    ldr	x8, [x19]
    tst	x8, #0x3
    b.ne	LBB0_15
; %bb.8:                                ; %next.67
    lsr	x8, x8, #2
    sub	x23, x8, #1
    cmp	x23, x22
    b.hs	LBB0_15
; %bb.9:                                ; %next.76
    ldr	x0, [x20, #48]
    mov	w1, #52                         ; =0x34
    bl	_asmx_x86_register
    cbz	x0, LBB0_16
; %bb.10:                               ; %next.84
    mov	x9, x0
    ldrb	w8, [x0, #2]
    cmp	w8, #120
    b.ne	LBB0_15
; %bb.11:                               ; %next.90
    mov	x0, #0                          ; =0x0
    ldrb	w8, [x9, #1]
    sub	w8, w8, #97
    cmp	w8, #3
    b.hi	LBB0_16
; %bb.12:                               ; %next.90
    cmp	w8, #1
    b.eq	LBB0_16
; %bb.13:                               ; %next.106
    dup.2d	v0, x9
Lloh4:
    adrp	x9, lCPI0_0@PAGE
Lloh5:
    ldr	q1, [x9, lCPI0_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh6:
    adrp	x9, lCPI0_1@PAGE
Lloh7:
    ldr	q3, [x9, lCPI0_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh8:
    adrp	x9, lCPI0_2@PAGE
Lloh9:
    ldr	q5, [x9, lCPI0_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh10:
    adrp	x9, lCPI0_3@PAGE
Lloh11:
    ldr	q7, [x9, lCPI0_3@PAGEOFF]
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
    stp	d0, d1, [x19]
Lloh12:
    adrp	x1, _i386_stack_load@PAGE
Lloh13:
    add	x1, x1, _i386_stack_load@PAGEOFF
    mov	x0, x21
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB0_16
LBB0_14:
    mov	x0, #0                          ; =0x0
    ret
LBB0_15:
    mov	x0, #0                          ; =0x0
LBB0_16:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_i386                ; -- Begin function asmx_lower_i386
    .p2align	2
_asmx_lower_i386:                       ; @asmx_lower_i386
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
    mov	x19, x5
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
    mov	x23, x0
    bl	_asmx_i386_argument
    cbz	x0, LBB1_3
; %bb.1:
    mov	w0, #1                          ; =0x1
LBB1_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB1_3:                                 ; %bb.check.preheader
    cmp	x20, #2
    b.lo	LBB1_11
; %bb.4:                                ; %next.147.preheader
    add	x27, x21, #8
    sub	x26, x20, #1
Lloh14:
    adrp	x24, _i386_eax@PAGE
Lloh15:
    add	x24, x24, _i386_eax@PAGEOFF
Lloh16:
    adrp	x25, _i386_ecx@PAGE
Lloh17:
    add	x25, x25, _i386_ecx@PAGEOFF
    b	LBB1_6
LBB1_5:                                 ; %bb.next
                                        ;   in Loop: Header=BB1_6 Depth=1
    add	x27, x27, #8
    subs	x26, x26, #1
    b.eq	LBB1_11
LBB1_6:                                 ; %next.147
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x28, [x27]
    ldrb	w8, [x28]
    cmp	w8, #37
    b.ne	LBB1_5
; %bb.7:                                ; %next.158
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	x0, x24
    mov	x1, x28
    bl	_asmx_streq
    cbnz	x0, LBB1_5
; %bb.8:                                ; %next.166
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	x0, x25
    mov	x1, x28
    bl	_asmx_streq
    cbnz	x0, LBB1_5
; %bb.9:                                ; %next.174
                                        ;   in Loop: Header=BB1_6 Depth=1
Lloh18:
    adrp	x0, _i386_edx@PAGE
Lloh19:
    add	x0, x0, _i386_edx@PAGEOFF
    mov	x1, x28
    bl	_asmx_streq
    cbnz	x0, LBB1_5
; %bb.10:                               ; %next.182
                                        ;   in Loop: Header=BB1_6 Depth=1
Lloh20:
    adrp	x0, _i386_cl@PAGE
Lloh21:
    add	x0, x0, _i386_cl@PAGEOFF
    mov	x1, x28
    bl	_asmx_streq
    cbnz	x0, LBB1_5
    b	LBB1_2
LBB1_11:                                ; %bb.lower
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    b	_asmx_lower_x86_full
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_i386_move_name                 ; @i386_move_name
_i386_move_name:
    .asciz	"movl"

    .globl	_i386_stack_name                ; @i386_stack_name
_i386_stack_name:
    .asciz	"%esp"

    .globl	_i386_stack_load                ; @i386_stack_load
_i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"

    .globl	_i386_eax                       ; @i386_eax
_i386_eax:
    .asciz	"%eax"

    .globl	_i386_ecx                       ; @i386_ecx
_i386_ecx:
    .asciz	"%ecx"

    .globl	_i386_edx                       ; @i386_edx
_i386_edx:
    .asciz	"%edx"

    .globl	_i386_cl                        ; @i386_cl
_i386_cl:
    .asciz	"%cl"

.subsections_via_symbols
