    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_rv32_pointer_mask         ; -- Begin function asmx_rv32_pointer_mask
    .p2align	2
_asmx_rv32_pointer_mask:                ; @asmx_rv32_pointer_mask
; %bb.0:                                ; %entry
    cbz	x0, LBB0_4
; %bb.1:                                ; %next.2
    ldr	x15, [x0]
    cbz	x15, LBB0_4
; %bb.2:                                ; %next.9.lr.ph
    and	x9, x15, #0x3
    cmp	x15, #4
    b.hs	LBB0_5
; %bb.3:
    mov	x8, #0                          ; =0x0
    mov	x10, #0                         ; =0x0
    mov	x11, #0                         ; =0x0
    b	LBB0_8
LBB0_4:
    mov	x8, #0                          ; =0x0
    mov	x0, x8
    ret
LBB0_5:                                 ; %next.9.lr.ph.new
    mov	x8, #0                          ; =0x0
    mov	x12, #0                         ; =0x0
    mov	x13, #0                         ; =0x0
    mov	x14, #0                         ; =0x0
    mov	x10, #0                         ; =0x0
    mov	x11, #0                         ; =0x0
    and	x15, x15, #0xfffffffffffffffc
    add	x16, x0, #27
LBB0_6:                                 ; %next.9
                                        ; =>This Inner Loop Header: Depth=1
    ldurb	w17, [x16, #-3]
    cmp	w17, #3
    cset	w1, eq
    lsl	x1, x1, x11
    orr	x14, x1, x14
    cmp	w17, #1
    cinc	x11, x11, eq
    add	x17, x11, #1
    ldurb	w1, [x16, #-2]
    cmp	w1, #3
    cset	w2, eq
    lsl	x17, x2, x17
    orr	x8, x17, x8
    cmp	w1, #1
    add	x17, x11, #2
    csinc	x11, x17, x11, eq
    add	x17, x11, #1
    ldurb	w1, [x16, #-1]
    cmp	w1, #3
    cset	w2, eq
    lsl	x17, x2, x17
    orr	x12, x17, x12
    cmp	w1, #1
    add	x17, x11, #2
    csinc	x11, x17, x11, eq
    add	x17, x11, #1
    ldrb	w1, [x16], #4
    cmp	w1, #3
    cset	w2, eq
    lsl	x17, x2, x17
    orr	x13, x17, x13
    cmp	w1, #1
    add	x17, x11, #2
    csinc	x11, x17, x11, eq
    add	x11, x11, #1
    add	x10, x10, #4
    cmp	x15, x10
    b.ne	LBB0_6
; %bb.7:                                ; %bb.done.loopexit.unr-lcssa
    orr	x8, x8, x14
    orr	x8, x12, x8
    orr	x8, x13, x8
    cbz	x9, LBB0_10
LBB0_8:                                 ; %next.9.epil.preheader
    add	x10, x10, x0
    add	x10, x10, #24
LBB0_9:                                 ; %next.9.epil
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w12, [x10], #1
    cmp	w12, #3
    cset	w13, eq
    lsl	x13, x13, x11
    orr	x8, x13, x8
    cmp	w12, #1
    cinc	x11, x11, eq
    add	x11, x11, #1
    subs	x9, x9, #1
    b.ne	LBB0_9
LBB0_10:                                ; %bb.done
    mov	x0, x8
    ret
                                        ; -- End function
    .globl	_rv32_typed_pointer             ; -- Begin function rv32_typed_pointer
    .p2align	2
_rv32_typed_pointer:                    ; @rv32_typed_pointer
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x1
    bl	_asmx_rv_register
    cbz	x0, LBB1_5
; %bb.1:                                ; %next.40
    ldr	h0, [x0]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #12664                      ; =0x3178
    cmp	x8, x9
    b.ne	LBB1_3
; %bb.2:                                ; %next.46
    ldrb	w8, [x0, #2]
    sub	x8, x8, #48
    cmp	x8, #8
    b.lo	LBB1_4
LBB1_3:
    mov	x0, #0                          ; =0x0
    b	LBB1_5
LBB1_4:                                 ; %next.54
    lsr	x8, x19, x8
    sbfx	x8, x8, #0, #1
    and	x0, x8, x0
LBB1_5:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_rv32_pointer_operation         ; -- Begin function rv32_pointer_operation
    .p2align	2
_rv32_pointer_operation:                ; @rv32_pointer_operation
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
    ldrb	w8, [x1]
    cbz	w8, LBB2_4
; %bb.1:                                ; %next.71.preheader
    mov	x20, x1
    mov	x21, x0
    mov	w19, #1                         ; =0x1
LBB2_2:                                 ; %next.71
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB2_5
; %bb.3:                                ; %next.78
                                        ;   in Loop: Header=BB2_2 Depth=1
    mov	x0, x20
    bl	_strlen
    add	x20, x20, x0
    ldrb	w8, [x20, #1]!
    cbnz	w8, LBB2_2
LBB2_4:
    mov	x19, #0                         ; =0x0
LBB2_5:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_rv32_pointer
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
    .globl	_asmx_lower_rv32_pointer
    .p2align	2
_asmx_lower_rv32_pointer:               ; @asmx_lower_rv32_pointer
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
    stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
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
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    cbz	x4, LBB3_17
; %bb.1:                                ; %next.96
    mov	x19, x5
    mov	x26, x4
    mov	x25, x3
    mov	x22, x2
    mov	x20, x1
    mov	x21, x0
    ldr	x23, [x2]
Lloh0:
    adrp	x1, _rv32_pointer_ret@PAGE
Lloh1:
    add	x1, x1, _rv32_pointer_ret@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    ldr	x8, [x19, #168]
    cbz	x0, LBB3_5
; %bb.2:                                ; %bb.returning
    cmp	x25, #1
    b.ne	LBB3_6
; %bb.3:                                ; %next.267
    cbz	x8, LBB3_16
LBB3_4:                                 ; %bb.finished
    mov	x24, #0                         ; =0x0
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #168]
    b	LBB3_18
LBB3_5:                                 ; %next.108
    cbz	x8, LBB3_7
LBB3_6:                                 ; %bb.invalid
    mov	x24, #-1                        ; =0xffffffffffffffff
    b	LBB3_18
LBB3_7:                                 ; %bb.next.preheader
    cmp	x25, #2
    b.lo	LBB3_17
; %bb.8:                                ; %next.115.preheader
    mov	x24, #0                         ; =0x0
    add	x27, x22, #8
    movi	d8, #0x0000000000ffff
    mov	w28, #1                         ; =0x1
    b	LBB3_10
LBB3_9:                                 ; %bb.advance
                                        ;   in Loop: Header=BB3_10 Depth=1
    add	x28, x28, #1
    add	x27, x27, #8
    cmp	x25, x28
    b.eq	LBB3_19
LBB3_10:                                ; %next.115
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x0, [x27]
    bl	_asmx_rv_register
    cbz	x0, LBB3_9
; %bb.11:                               ; %next.40.i
                                        ;   in Loop: Header=BB3_10 Depth=1
    ldr	h0, [x0]
    and.8b	v0, v0, v8
    fmov	x8, d0
    mov	w9, #12664                      ; =0x3178
    cmp	x8, x9
    b.ne	LBB3_9
; %bb.12:                               ; %next.46.i
                                        ;   in Loop: Header=BB3_10 Depth=1
    ldrb	w8, [x0, #2]
    sub	x8, x8, #48
    cmp	x8, #7
    b.hi	LBB3_9
; %bb.13:                               ; %next.54.i
                                        ;   in Loop: Header=BB3_10 Depth=1
    lsr	x8, x26, x8
    tbz	w8, #0, LBB3_9
; %bb.14:                               ; %next.127
                                        ;   in Loop: Header=BB3_10 Depth=1
    cmp	x28, #63
    b.hi	LBB3_6
; %bb.15:                               ; %next.131
                                        ;   in Loop: Header=BB3_10 Depth=1
    mov	w8, #1                          ; =0x1
    lsl	x8, x8, x28
    orr	x24, x8, x24
    b	LBB3_9
LBB3_16:                                ; %next.269
    ldr	x8, [x19, #152]
    cmp	x8, #6
    b.ne	LBB3_26
LBB3_17:
    mov	x24, #0                         ; =0x0
LBB3_18:                                ; %common.ret
    mov	x0, x24
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
    ret
LBB3_19:                                ; %bb.classify
    cmp	x24, #9
    b.le	LBB3_27
; %bb.20:                               ; %bb.classify
    cmp	x24, #10
    b.eq	LBB3_31
; %bb.21:                               ; %bb.classify
    cmp	x24, #34
    b.eq	LBB3_36
; %bb.22:                               ; %bb.classify
    cmp	x24, #32
    b.ne	LBB3_6
; %bb.23:                               ; %bb.memory
    cmp	x25, #7
    b.ne	LBB3_6
; %bb.24:                               ; %next.143
Lloh2:
    adrp	x1, _rv32_pointer_loads@PAGE
Lloh3:
    add	x1, x1, _rv32_pointer_loads@PAGEOFF
    mov	x0, x23
    bl	_rv32_pointer_operation
    cbnz	x0, LBB3_17
; %bb.25:                               ; %next.151
Lloh4:
    adrp	x1, _rv32_pointer_stores@PAGE
Lloh5:
    add	x1, x1, _rv32_pointer_stores@PAGEOFF
    mov	x0, x23
    bl	_rv32_pointer_operation
    cbnz	x0, LBB3_17
    b	LBB3_6
LBB3_26:                                ; %next.275
    cmp	x8, #1
    mov	w8, #3                          ; =0x3
    csinc	x8, x8, xzr, eq
    tst	x8, x26
    b.ne	LBB3_6
    b	LBB3_4
LBB3_27:                                ; %bb.classify
    cbz	x24, LBB3_18
; %bb.28:                               ; %bb.classify
    cmp	x24, #2
    b.ne	LBB3_6
; %bb.29:                               ; %bb.check_move
    cmp	x25, #4
    b.ne	LBB3_6
; %bb.30:                               ; %next.163
Lloh6:
    adrp	x1, _rv32_pointer_mov@PAGE
Lloh7:
    add	x1, x1, _rv32_pointer_mov@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB3_38
    b	LBB3_6
LBB3_31:                                ; %bb.advance_pointer
    cmp	x25, #6
    b.ne	LBB3_6
; %bb.32:                               ; %next.209
Lloh8:
    adrp	x1, _rv32_pointer_addi@PAGE
Lloh9:
    add	x1, x1, _rv32_pointer_addi@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB3_6
; %bb.33:                               ; %next.217
    ldr	x0, [x22, #8]
    bl	_asmx_rv_register
    mov	x19, x0
    ldr	x0, [x22, #24]
    bl	_asmx_rv_register
    cmp	x0, x19
    b.ne	LBB3_6
; %bb.34:                               ; %next.232
    ldr	x0, [x22, #40]
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB3_6
; %bb.35:                               ; %next.241
    ldr	x8, [x20]
    sbfx	x9, x8, #0, #12
    fmov	d0, x8
    mov.d	v0[1], x9
    dup.2d	v1, x9
Lloh10:
    adrp	x8, lCPI3_0@PAGE
Lloh11:
    ldr	q2, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v3, v1, v2
Lloh12:
    adrp	x8, lCPI3_1@PAGE
Lloh13:
    ldr	q4, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v0, v0, v4
Lloh14:
    adrp	x8, lCPI3_2@PAGE
Lloh15:
    ldr	q5, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v1, v5
Lloh16:
    adrp	x8, lCPI3_3@PAGE
Lloh17:
    ldr	q7, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v6
    uzp1.4s	v0, v0, v3
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    dup.2d	v1, x19
    ushl.2d	v2, v1, v2
    ushl.2d	v3, v1, v4
    ushl.2d	v4, v1, v5
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v3, v2
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x20]
Lloh18:
    adrp	x1, _rv32_pointer_add@PAGE
Lloh19:
    add	x1, x1, _rv32_pointer_add@PAGEOFF
    mov	x0, x21
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w24, #1                         ; =0x1
    b	LBB3_18
LBB3_36:                                ; %bb.check_load
    cmp	x25, #7
    b.ne	LBB3_6
; %bb.37:                               ; %next.175
Lloh20:
    adrp	x1, _rv32_pointer_loads@PAGE
Lloh21:
    add	x1, x1, _rv32_pointer_loads@PAGEOFF
    mov	x0, x23
    bl	_rv32_pointer_operation
    cbz	x0, LBB3_6
LBB3_38:                                ; %bb.finish_scalar
    ldr	x8, [x19, #152]
    cmp	x8, #2
    b.ne	LBB3_6
; %bb.39:                               ; %next.189
    ldr	x0, [x22, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB3_6
; %bb.40:                               ; %next.196
    ldr	s0, [x0]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    sub	x8, x8, #771, lsl #12           ; =3158016
    cmp	x8, #376
    b.ne	LBB3_6
; %bb.41:                               ; %next.202
    mov	x24, #0                         ; =0x0
    mov	w8, #1                          ; =0x1
    str	x8, [x19, #168]
    b	LBB3_18
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdd	Lloh20, Lloh21
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_rv32_pointer_addi              ; @rv32_pointer_addi
_rv32_pointer_addi:
    .asciz	"addi"

    .globl	_rv32_pointer_mov               ; @rv32_pointer_mov
_rv32_pointer_mov:
    .asciz	"mv"

    .globl	_rv32_pointer_ret               ; @rv32_pointer_ret
_rv32_pointer_ret:
    .asciz	"ret"

    .globl	_rv32_pointer_add               ; @rv32_pointer_add
_rv32_pointer_add:
    .asciz	"    add #b, #b, #0\n"

    .globl	_rv32_pointer_loads             ; @rv32_pointer_loads
_rv32_pointer_loads:
    .asciz	"lw\000lh\000lhu\000lb\000lbu\000"

    .globl	_rv32_pointer_stores            ; @rv32_pointer_stores
_rv32_pointer_stores:
    .asciz	"sw\000sh\000sb\000"

.subsections_via_symbols
