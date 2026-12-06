    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_emit_call_text                 ; -- Begin function emit_call_text
    .p2align	2
_emit_call_text:                        ; @emit_call_text
; %bb.0:                                ; %entry
    stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
    mov	x8, x0
    mov	x0, x1
    mov	x1, x8
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_call
lCPI1_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI1_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI1_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI1_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_emit_call
    .p2align	2
_asmx_emit_call:                        ; @asmx_emit_call
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #112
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
    mov	x19, x3
    mov	x20, x2
    cbz	x2, LBB1_9
; %bb.1:
    mov	w26, #2                         ; =0x2
    mov	w8, #8                          ; =0x8
LBB1_2:                                 ; %bb.signature
    subs	x25, x1, x26
    cset	w9, lo
    orr	w9, w1, w9
    tbnz	w9, #0, LBB1_12
; %bb.3:                                ; %next.42
    mov	x27, x7
    mov	x23, x4
    mov	x22, x5
    mov	x21, x6
    mov	x28, x0
    ldr	x24, [x8, x0]
    add	x1, x19, #112
    mov	x0, x24
    bl	_asmx_find_contract
    cbz	x0, LBB1_13
; %bb.4:                                ; %next.58
    ldr	x8, [x0]
    cmp	x8, #6
    cset	w8, eq
    cmp	x20, x8
    b.ne	LBB1_13
; %bb.5:                                ; %next.67
    ldr	x1, [x0, #8]
    cmp	x1, x25, lsr #1
    b.ne	LBB1_13
; %bb.6:                                ; %next.79
    mov	x25, x0
    add	x3, x19, #104
    add	x4, x19, #120
    mov	x0, x24
                                        ; kill: def $w1 killed $w1 killed $x1
    mov	w2, #0                          ; =0x0
    bl	_asmx_reference_function
    cbz	w0, LBB1_12
; %bb.7:                                ; %next.91
    ldr	x8, [sp, #112]
    add	x0, x28, x26, lsl #3
    cbz	x20, LBB1_15
; %bb.8:
    mov	x3, #0                          ; =0x0
    b	LBB1_16
LBB1_9:                                 ; %next.21
    cmp	x1, #4
    b.lo	LBB1_12
; %bb.10:                               ; %next.25
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB1_12
; %bb.11:
    mov	w26, #4                         ; =0x4
    mov	w8, #24                         ; =0x18
    b	LBB1_2
LBB1_12:
    mov	w0, #1                          ; =0x1
    b	LBB1_14
LBB1_13:                                ; %bb.invalid_signature
    dup.2d	v0, x24
Lloh0:
    adrp	x8, lCPI1_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh2:
    adrp	x8, lCPI1_1@PAGE
Lloh3:
    ldr	q2, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh4:
    adrp	x8, lCPI1_2@PAGE
Lloh5:
    ldr	q3, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh6:
    adrp	x8, lCPI1_3@PAGE
Lloh7:
    ldr	q4, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #128]
    mov	w0, #2                          ; =0x2
LBB1_14:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB1_15:                                ; %next.98
    ldr	x3, [x28, #8]
LBB1_16:                                ; %bb.emit
    stp	x27, x8, [sp]
    mov	x1, x25
    mov	x2, x24
    mov	x4, x19
    mov	x5, x23
    mov	x6, x22
    mov	x7, x21
    bl	_asmx_emit_bound_call
    b	LBB1_14
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_indirect_call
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
    .globl	_asmx_emit_indirect_call
    .p2align	2
_asmx_emit_indirect_call:               ; @asmx_emit_indirect_call
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #208
    stp	x28, x27, [sp, #112]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #128]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #144]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #160]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #176]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #192]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 208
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
    mov	w8, #4                          ; =0x4
    mov	w9, #6                          ; =0x6
    cmp	x2, #0
    csel	x8, x9, x8, eq
    subs	x28, x1, x8
    cset	w9, lo
    orr	w9, w1, w9
    tbnz	w9, #0, LBB2_10
; %bb.1:                                ; %next.148
    cbz	x2, LBB2_3
; %bb.2:
    mov	x19, #0                         ; =0x0
    b	LBB2_5
LBB2_3:                                 ; %next.150
    ldr	x9, [x0, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB2_10
; %bb.4:
    ldr	x19, [x0, #8]
LBB2_5:                                 ; %bb.fetch
    lsl	x25, x8, #3
    add	x9, x0, x25
    ldur	x8, [x9, #-16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_10
; %bb.6:                                ; %next.178
    ldur	x8, [x9, #-24]
    ldur	x21, [x9, #-8]
    add	x1, x3, #112
    str	x0, [sp, #104]                  ; 8-byte Spill
    mov	x0, x8
    mov	x23, x6
    mov	x20, x5
    mov	x24, x4
    mov	x26, x3
    mov	x27, x7
    mov	x22, x2
    bl	_asmx_find_contract
    cbz	x0, LBB2_10
; %bb.7:                                ; %next.192
    ldr	x10, [x0, #8]
    cmp	x10, x28, lsr #1
    b.ne	LBB2_10
; %bb.8:                                ; %next.204
    ldr	x10, [x0]
    cmp	x10, #6
    cset	w10, eq
    cmp	x22, x10
    b.ne	LBB2_10
; %bb.9:                                ; %next.213
    mov	x3, x27
    mov	x2, x26
    mov	w22, #8624                      ; =0x21b0
    add	x1, x20, x22
    mov	x28, x0
    mov	x0, x21
    bl	_asmx_read_operand
    cbz	w0, LBB2_12
LBB2_10:                                ; %common.ret
    mov	w0, #1                          ; =0x1
LBB2_11:                                ; %common.ret
    ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
    add	sp, sp, #208
    ret
LBB2_12:                                ; %next.226
    ldr	x21, [x26, #16]
    add	x10, x21, #1
    dup.2d	v0, x10
    mov	w11, #8576                      ; =0x2180
Lloh8:
    adrp	x10, lCPI2_0@PAGE
Lloh9:
    ldr	q1, [x10, lCPI2_0@PAGEOFF]
    str	q1, [sp, #80]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh10:
    adrp	x10, lCPI2_1@PAGE
Lloh11:
    ldr	q2, [x10, lCPI2_1@PAGEOFF]
    str	q2, [sp, #64]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh12:
    adrp	x10, lCPI2_2@PAGE
Lloh13:
    ldr	q3, [x10, lCPI2_2@PAGEOFF]
    str	q3, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh14:
    adrp	x10, lCPI2_3@PAGE
Lloh15:
    ldr	q4, [x10, lCPI2_3@PAGEOFF]
    str	q4, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x26, #16]
    add	x1, x20, x11
    add	x3, x20, x22
    mov	x0, x20
    mov	w2, #3                          ; =0x3
    mov	x4, x21
    mov	w5, #1                          ; =0x1
    bl	_asmx_render_cast
    ldr	x1, [x26, #8]
    mov	x0, x20
    bl	_fputs
    ldr	x22, [sp, #104]                 ; 8-byte Reload
    cmn	w0, #1
    b.eq	LBB2_10
; %bb.13:                               ; %next.255
    mov	x8, x20
    ldr	x9, [sp, #208]
    str	x9, [sp, #24]                   ; 8-byte Spill
    mov	w9, #8704                       ; =0x2200
    dup.2d	v0, x21
    ldp	q2, q1, [sp, #64]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #8576]
Lloh16:
    adrp	x1, _call_pointer@PAGE
Lloh17:
    add	x1, x1, _call_pointer@PAGEOFF
    mov	x20, x28
    add	x0, x8, x9
    mov	w28, #8704                      ; =0x2200
    mov	w9, #8576                       ; =0x2180
    add	x2, x8, x9
    mov	x21, x26
    mov	x3, #0                          ; =0x0
    mov	x26, x23
    mov	x23, x8
    bl	_asmx_render
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    stp	x27, x8, [sp]
    add	x0, x25, x22
    add	x2, x23, x28
    mov	x1, x20
    mov	x3, x19
    mov	x4, x21
    mov	x5, x24
    mov	x6, x23
    mov	x7, x26
    bl	_asmx_emit_bound_call
    b	LBB2_11
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdd	Lloh16, Lloh17
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_bound_call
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
    .globl	_asmx_emit_bound_call
    .p2align	2
_asmx_emit_bound_call:                  ; @asmx_emit_bound_call
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #336
    stp	d9, d8, [sp, #224]              ; 16-byte Folded Spill
    stp	x28, x27, [sp, #240]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #256]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #272]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #288]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #304]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #320]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 336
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
    mov	x19, x6
    mov	x26, x4
    mov	x27, x0
    ldp	x8, x0, [sp, #336]
    str	x8, [sp, #128]                  ; 8-byte Spill
    ldp	x8, x21, [x1]
    stp	x8, x1, [sp, #32]               ; 16-byte Folded Spill
    ldp	x9, x8, [x4]
    str	x8, [sp, #216]                  ; 8-byte Spill
    stp	x0, x9, [sp, #72]               ; 16-byte Folded Spill
    ldrb	w9, [x5]
    stp	x7, x9, [sp, #96]               ; 16-byte Folded Spill
    str	x5, [sp, #112]                  ; 8-byte Spill
    ldrb	w9, [x5, #3]
    str	w9, [sp, #140]                  ; 4-byte Spill
    ldrb	w9, [x2]
    str	x3, [sp, #8]                    ; 8-byte Spill
    str	x2, [sp, #24]                   ; 8-byte Spill
    str	w9, [sp, #20]                   ; 4-byte Spill
    cbz	x0, LBB3_2
; %bb.1:                                ; %next.328
    bl	_asmx_target_class
    mov	w8, w0
    str	x8, [sp, #64]                   ; 8-byte Spill
    b	LBB3_3
LBB3_2:
    str	xzr, [sp, #64]                  ; 8-byte Spill
LBB3_3:                                 ; %bb.workspace
    add	x28, x19, #2, lsl #12           ; =8192
    str	x26, [sp, #120]                 ; 8-byte Spill
    cbz	x21, LBB3_15
; %bb.4:                                ; %next.344.lr.ph
    movi.2d	v0, #0000000000000000
    ldr	w8, [sp, #140]                  ; 4-byte Reload
    mov.b	v0[0], w8
    str	q0, [sp, #48]                   ; 16-byte Spill
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    add	x20, x8, #16
Lloh18:
    adrp	x8, lCPI3_0@PAGE
Lloh19:
    ldr	q0, [x8, lCPI3_0@PAGEOFF]
    str	q0, [sp, #192]                  ; 16-byte Spill
Lloh20:
    adrp	x8, lCPI3_1@PAGE
Lloh21:
    ldr	q0, [x8, lCPI3_1@PAGEOFF]
    str	q0, [sp, #176]                  ; 16-byte Spill
Lloh22:
    adrp	x8, lCPI3_2@PAGE
Lloh23:
    ldr	q0, [x8, lCPI3_2@PAGEOFF]
    str	q0, [sp, #160]                  ; 16-byte Spill
Lloh24:
    adrp	x8, lCPI3_3@PAGE
Lloh25:
    ldr	q0, [x8, lCPI3_3@PAGEOFF]
    str	q0, [sp, #144]                  ; 16-byte Spill
    add	x25, x19, #2, lsl #12           ; =8192
    mov	x24, x21
    b	LBB3_6
LBB3_5:                                 ; %bb.advance
                                        ;   in Loop: Header=BB3_6 Depth=1
    add	x20, x20, #8
    add	x25, x25, #8
    add	x27, x27, #16
    subs	x24, x24, #1
    ldr	x26, [sp, #120]                 ; 8-byte Reload
    b.eq	LBB3_15
LBB3_6:                                 ; %next.344
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x8, [x27]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_42
; %bb.7:                                ; %next.357
                                        ;   in Loop: Header=BB3_6 Depth=1
    ldr	x8, [x27, #8]
    ldr	x23, [x20]
    cmp	x23, #6
    b.ls	LBB3_13
; %bb.8:                                ; %bb.vector_argument
                                        ;   in Loop: Header=BB3_6 Depth=1
    ldr	x2, [x26, #16]
    add	x9, x2, #1
    dup.2d	v0, x9
    ldp	q5, q4, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x26, #16]
    dup.2d	v0, x2
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    str	d8, [x25]
    mov	x0, x23
    mov	x1, x8
    mov	x3, x26
    ldr	x4, [sp, #112]                  ; 8-byte Reload
    ldr	x5, [sp, #96]                   ; 8-byte Reload
    ldr	x6, [sp, #128]                  ; 8-byte Reload
    bl	_asmx_send_vector
    cbnz	w0, LBB3_42
; %bb.9:                                ; %next.439
                                        ;   in Loop: Header=BB3_6 Depth=1
    cmp	x23, #13
    b.lo	LBB3_5
; %bb.10:                               ; %next.439
                                        ;   in Loop: Header=BB3_6 Depth=1
    ldr	w8, [sp, #140]                  ; 4-byte Reload
    cbz	w8, LBB3_5
; %bb.11:                               ; %next.445
                                        ;   in Loop: Header=BB3_6 Depth=1
    mov	x0, x23
    bl	_asmx_llvm_type
    str	d8, [x19, #8576]
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8584]
    ldr	q0, [sp, #48]                   ; 16-byte Reload
    str	d0, [x19, #8592]
    mov	w23, #8576                      ; =0x2180
    add	x2, x19, x23
    mov	x0, x19
Lloh26:
    adrp	x1, _call_alloc_argument@PAGE
Lloh27:
    add	x1, x1, _call_alloc_argument@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #80]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB3_42
; %bb.12:                               ; %next.473
                                        ;   in Loop: Header=BB3_6 Depth=1
    add	x2, x19, x23
    mov	x0, x19
Lloh28:
    adrp	x1, _call_store_argument@PAGE
Lloh29:
    add	x1, x1, _call_store_argument@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #216]                  ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.ne	LBB3_5
    b	LBB3_42
LBB3_13:                                ; %next.370
                                        ;   in Loop: Header=BB3_6 Depth=1
    mov	w22, #8624                      ; =0x21b0
    add	x1, x19, x22
    mov	x0, x8
    mov	x2, x26
    ldr	x3, [sp, #128]                  ; 8-byte Reload
    bl	_asmx_read_operand
    cbnz	w0, LBB3_42
; %bb.14:                               ; %next.381
                                        ;   in Loop: Header=BB3_6 Depth=1
    ldr	x4, [x26, #16]
    add	x8, x4, #1
    dup.2d	v0, x8
    ldp	q5, q4, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x26, #16]
    dup.2d	v0, x4
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x25]
    mov	w26, #1                         ; =0x1
    mov	w8, #8576                       ; =0x2180
    add	x1, x19, x8
    add	x3, x19, x22
    mov	x0, x19
    mov	x2, x23
    mov	w5, #1                          ; =0x1
    bl	_asmx_render_cast
    mov	x0, x19
    ldr	x1, [sp, #216]                  ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.ne	LBB3_5
    b	LBB3_43
LBB3_15:                                ; %bb.header
    ldr	x23, [sp, #32]                  ; 8-byte Reload
    cmp	x23, #12
    ldr	w8, [sp, #140]                  ; 4-byte Reload
    ccmp	w8, #0, #4, hi
    cset	w24, ne
    cmp	x23, #6
    b.ne	LBB3_17
; %bb.16:                               ; %bb.untyped_call
Lloh30:
    adrp	x8, _call_void@PAGE
Lloh31:
    add	x8, x8, _call_void@PAGEOFF
Lloh32:
    adrp	x9, _call_indirect_void@PAGE
Lloh33:
    add	x9, x9, _call_indirect_void@PAGEOFF
    ldr	w10, [sp, #20]                  ; 4-byte Reload
    cmp	w10, #37
    csel	x1, x9, x8, eq
    mov	w27, #8576                      ; =0x2180
    add	x2, x19, x27
    mov	x0, x19
    ldr	x3, [sp, #24]                   ; 8-byte Reload
    bl	_asmx_render
    mov	x22, #0                         ; =0x0
    b	LBB3_22
LBB3_17:                                ; %next.500
    ldr	x22, [x26, #16]
    add	x8, x22, #1
    dup.2d	v0, x8
Lloh34:
    adrp	x8, lCPI3_0@PAGE
Lloh35:
    ldr	q4, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh36:
    adrp	x8, lCPI3_1@PAGE
Lloh37:
    ldr	q5, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh38:
    adrp	x8, lCPI3_2@PAGE
Lloh39:
    ldr	q6, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh40:
    adrp	x8, lCPI3_3@PAGE
Lloh41:
    ldr	q7, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x26, #16]
    dup.2d	v0, x22
    stp	q5, q4, [sp, #176]              ; 32-byte Folded Spill
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    stp	q7, q6, [sp, #144]              ; 32-byte Folded Spill
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	w27, #8576                      ; =0x2180
    str	d0, [x19, x27]
    tbz	w24, #0, LBB3_20
; %bb.18:                               ; %bb.hidden_result
    mov	x0, x23
    bl	_asmx_llvm_type
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8584]
    movi.2d	v0, #0000000000000000
    ldr	w8, [sp, #140]                  ; 4-byte Reload
    mov.b	v0[0], w8
    str	d0, [x19, #8592]
Lloh42:
    adrp	x1, _call_alloc_result@PAGE
Lloh43:
    add	x1, x1, _call_alloc_result@PAGEOFF
    add	x2, x19, x27
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #80]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB3_42
; %bb.19:                               ; %next.588
Lloh44:
    adrp	x8, _call_void@PAGE
Lloh45:
    add	x8, x8, _call_void@PAGEOFF
Lloh46:
    adrp	x9, _call_indirect_void@PAGE
Lloh47:
    add	x9, x9, _call_indirect_void@PAGEOFF
    ldr	w10, [sp, #20]                  ; 4-byte Reload
    cmp	w10, #37
    csel	x1, x9, x8, eq
    add	x2, x19, x27
    mov	x0, x19
    ldr	x3, [sp, #24]                   ; 8-byte Reload
    bl	_asmx_render
Lloh48:
    adrp	x1, _call_hidden_result@PAGE
Lloh49:
    add	x1, x1, _call_hidden_result@PAGEOFF
    add	x2, x19, x27
    mov	x3, #0                          ; =0x0
    b	LBB3_21
LBB3_20:                                ; %next.512
    mov	w8, #8608                       ; =0x21a0
    add	x20, x19, x8
    mov	w8, #8608                       ; =0x21a0
    add	x4, x19, x8
    mov	x0, x23
    ldr	x1, [sp, #104]                  ; 8-byte Reload
    ldp	x2, x3, [sp, #64]               ; 16-byte Folded Reload
    bl	_asmx_llvm_contract
    ld1r.2d	{ v0 }, [x20]
    ldp	q5, q4, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8584]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8592]
Lloh50:
    adrp	x8, _call_result@PAGE
Lloh51:
    add	x8, x8, _call_result@PAGEOFF
Lloh52:
    adrp	x9, _call_indirect_result@PAGE
Lloh53:
    add	x9, x9, _call_indirect_result@PAGEOFF
    ldr	w10, [sp, #20]                  ; 4-byte Reload
    cmp	w10, #37
    csel	x1, x9, x8, eq
    add	x2, x19, x27
    mov	x0, x19
    ldr	x3, [sp, #24]                   ; 8-byte Reload
LBB3_21:                                ; %bb.parameters
    bl	_asmx_render
LBB3_22:                                ; %bb.parameters
    mov	x0, x19
    ldr	x1, [sp, #216]                  ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB3_42
; %bb.23:                               ; %next.604
    str	x22, [sp, #48]                  ; 8-byte Spill
    ldr	x8, [sp, #112]                  ; 8-byte Reload
    strb	wzr, [x8, #2]
    cbz	x21, LBB3_37
; %bb.24:                               ; %next.613.lr.ph
    mov	x26, #0                         ; =0x0
    movi.2d	v0, #0000000000000000
    ldr	w8, [sp, #140]                  ; 4-byte Reload
    mov.b	v0[0], w8
    str	q0, [sp, #80]                   ; 16-byte Spill
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    add	x20, x8, #16
Lloh54:
    adrp	x8, lCPI3_0@PAGE
Lloh55:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
Lloh56:
    adrp	x8, lCPI3_1@PAGE
Lloh57:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
Lloh58:
    adrp	x8, lCPI3_2@PAGE
Lloh59:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
Lloh60:
    adrp	x8, lCPI3_3@PAGE
Lloh61:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    mov	w8, #8616                       ; =0x21a8
    add	x25, x19, x8
    stp	q2, q1, [sp, #176]              ; 32-byte Folded Spill
    stp	q4, q3, [sp, #144]              ; 32-byte Folded Spill
    b	LBB3_28
LBB3_25:                                ; %bb.native_parameter
                                        ;   in Loop: Header=BB3_28 Depth=1
    mov	w8, #8608                       ; =0x21a0
    add	x4, x19, x8
    mov	x27, x0
    mov	x0, x23
    ldr	x1, [sp, #104]                  ; 8-byte Reload
    ldp	x2, x3, [sp, #64]               ; 16-byte Folded Reload
    bl	_asmx_llvm_contract
    mov	x8, x0
    mov	x0, x27
    mov	w27, #8576                      ; =0x2180
    dup.2d	v0, x8
    ldp	q6, q7, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v7
    ushl.2d	v2, v0, v6
    ldp	q4, q5, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8584]
    ld1r.2d	{ v0 }, [x25]
    ushl.2d	v1, v0, v7
    ushl.2d	v2, v0, v6
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8592]
Lloh62:
    adrp	x1, _call_scalar_operand@PAGE
Lloh63:
    add	x1, x1, _call_scalar_operand@PAGEOFF
LBB3_26:                                ; %bb.render_parameter
                                        ;   in Loop: Header=BB3_28 Depth=1
    add	x2, x19, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #216]                  ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB3_42
LBB3_27:                                ; %bb.next_parameter
                                        ;   in Loop: Header=BB3_28 Depth=1
    add	x26, x26, #1
    add	x20, x20, #8
    add	x28, x28, #8
    cmp	x21, x26
    ldp	q2, q1, [sp, #176]              ; 32-byte Folded Reload
    ldp	q4, q3, [sp, #144]              ; 32-byte Folded Reload
    b.eq	LBB3_37
LBB3_28:                                ; %next.613
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x27, [x28]
    ldr	x23, [x20]
    ldr	x8, [sp, #104]                  ; 8-byte Reload
    cmp	w8, #3
    b.ne	LBB3_32
; %bb.29:                               ; %next.625
                                        ;   in Loop: Header=BB3_28 Depth=1
    cmp	x23, #6
    b.ls	LBB3_31
; %bb.30:                               ; %bb.n64_parameter
                                        ;   in Loop: Header=BB3_28 Depth=1
    ldr	x0, [sp, #216]                  ; 8-byte Reload
    mov	x1, x27
    mov	x2, x26
    ldr	x3, [sp, #112]                  ; 8-byte Reload
    ldr	x4, [sp, #96]                   ; 8-byte Reload
    bl	_asmx_n64_argument
    mov	w27, #8576                      ; =0x2180
    cbz	w0, LBB3_27
    b	LBB3_42
LBB3_31:                                ; %next.629
                                        ;   in Loop: Header=BB3_28 Depth=1
    ldr	x9, [sp, #112]                  ; 8-byte Reload
    ldrb	w8, [x9, #2]
    add	w8, w8, #1
    strb	w8, [x9, #2]
LBB3_32:                                ; %bb.ordinary
                                        ;   in Loop: Header=BB3_28 Depth=1
    orr	x8, x26, x24
    cbz	x8, LBB3_34
; %bb.33:                               ; %next.642
                                        ;   in Loop: Header=BB3_28 Depth=1
    mov	w22, #8576                      ; =0x2180
    add	x2, x19, x22
    mov	x0, x19
Lloh64:
    adrp	x1, _call_comma@PAGE
Lloh65:
    add	x1, x1, _call_comma@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldp	q4, q3, [sp, #144]              ; 32-byte Folded Reload
    ldp	q2, q1, [sp, #176]              ; 32-byte Folded Reload
    b	LBB3_35
LBB3_34:                                ;   in Loop: Header=BB3_28 Depth=1
    mov	x0, x19
    mov	w22, #8576                      ; =0x2180
LBB3_35:                                ; %bb.parameter_type
                                        ;   in Loop: Header=BB3_28 Depth=1
    dup.2d	v0, x27
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, x22]
    cmp	x23, #13
    ldr	w8, [sp, #140]                  ; 4-byte Reload
    ccmp	w8, #0, #4, hs
    mov	w27, #8576                      ; =0x2180
    b.eq	LBB3_25
; %bb.36:                               ; %next.660
                                        ;   in Loop: Header=BB3_28 Depth=1
    ldr	q0, [sp, #80]                   ; 16-byte Reload
    str	d0, [x19, #8584]
Lloh66:
    adrp	x1, _call_wide_operand@PAGE
Lloh67:
    add	x1, x1, _call_wide_operand@PAGEOFF
    b	LBB3_26
LBB3_37:                                ; %bb.close
Lloh68:
    adrp	x0, _call_close@PAGE
Lloh69:
    add	x0, x0, _call_close@PAGEOFF
    ldr	x1, [sp, #216]                  ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    cset	w26, eq
    ldr	x20, [sp, #32]                  ; 8-byte Reload
    cmp	x20, #6
    csinc	w8, w26, wzr, ne
    tbnz	w8, #0, LBB3_43
; %bb.38:                               ; %next.724
    ldr	x22, [sp, #48]                  ; 8-byte Reload
    dup.2d	v0, x22
Lloh70:
    adrp	x8, lCPI3_0@PAGE
Lloh71:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh72:
    adrp	x8, lCPI3_1@PAGE
Lloh73:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh74:
    adrp	x8, lCPI3_2@PAGE
Lloh75:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh76:
    adrp	x8, lCPI3_3@PAGE
Lloh77:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, x27]
Lloh78:
    adrp	x1, _call_temporary@PAGE
Lloh79:
    add	x1, x1, _call_temporary@PAGEOFF
    mov	w21, #8624                      ; =0x21b0
    add	x0, x19, x21
    add	x2, x19, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	x20, #6
    b.ls	LBB3_40
; %bb.39:                               ; %bb.receive_vector
    ldp	x5, x8, [sp, #120]              ; 16-byte Folded Reload
    str	x8, [sp, #336]
    add	x2, x19, x21
    mov	x0, x20
    ldr	x1, [sp, #8]                    ; 8-byte Reload
    mov	x3, x22
    mov	x4, #0                          ; =0x0
    ldr	x6, [sp, #112]                  ; 8-byte Reload
    ldr	x7, [sp, #96]                   ; 8-byte Reload
    ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #224]              ; 16-byte Folded Reload
    add	sp, sp, #336
    b	_asmx_receive_vector
LBB3_40:                                ; %next.740
    add	x1, x19, x27
    add	x3, x19, x21
    mov	x0, x19
    mov	x2, x20
    mov	x4, x22
    mov	x5, #0                          ; =0x0
    bl	_asmx_render_cast
    mov	x23, x0
    ldr	x20, [sp, #8]                   ; 8-byte Reload
    mov	x0, x20
    ldp	x1, x2, [sp, #120]              ; 16-byte Folded Reload
    bl	_asmx_write_register
    cbz	x0, LBB3_42
; %bb.41:                               ; %next.761
Lloh80:
    adrp	x1, _call_assign_result@PAGE
Lloh81:
    add	x1, x1, _call_assign_result@PAGEOFF
    add	x2, x19, x27
    mov	x0, x23
    mov	x3, x20
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #216]                  ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    cset	w26, eq
    b	LBB3_43
LBB3_42:
    mov	w26, #1                         ; =0x1
LBB3_43:                                ; %common.ret
    mov	x0, x26
    ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #224]              ; 16-byte Folded Reload
    add	sp, sp, #336
    ret
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdrp	Lloh74, Lloh76
    .loh AdrpLdr	Lloh74, Lloh75
    .loh AdrpAdrp	Lloh72, Lloh74
    .loh AdrpLdr	Lloh72, Lloh73
    .loh AdrpAdrp	Lloh70, Lloh72
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdd	Lloh80, Lloh81
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_call_result                    ; @call_result
_call_result:
    .asciz	"  %call.#0 = call #b#c @#s("

    .globl	_call_void                      ; @call_void
_call_void:
    .asciz	"  call void @#s("

    .globl	_call_indirect_result           ; @call_indirect_result
_call_indirect_result:
    .asciz	"  %call.#0 = call #b#c #s("

    .globl	_call_indirect_void             ; @call_indirect_void
_call_indirect_void:
    .asciz	"  call void #s("

    .globl	_call_pointer                   ; @call_pointer
_call_pointer:
    .asciz	"%out.#0"

    .globl	_call_temporary                 ; @call_temporary
_call_temporary:
    .asciz	"%call.#0"

    .globl	_call_scalar_operand            ; @call_scalar_operand
_call_scalar_operand:
    .asciz	"#b#c %out.#0"

    .globl	_call_wide_operand              ; @call_wide_operand
_call_wide_operand:
    .asciz	"ptr align #1 %widearg.#0"

    .globl	_call_alloc_argument            ; @call_alloc_argument
_call_alloc_argument:
    .asciz	"  %widearg.#0 = alloca #b, align #2\n"

    .globl	_call_alloc_result              ; @call_alloc_result
_call_alloc_result:
    .asciz	"  %call.#0 = alloca #b, align #2\n"

    .globl	_call_store_argument            ; @call_store_argument
_call_store_argument:
    .asciz	"  store #b %out.#0, ptr %widearg.#0, align #2\n"

    .globl	_call_hidden_result             ; @call_hidden_result
_call_hidden_result:
    .asciz	"ptr sret(#b) align #2 %call.#0"

    .globl	_call_assign_result             ; @call_assign_result
_call_assign_result:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	_call_comma                     ; @call_comma
_call_comma:
    .asciz	", "

    .globl	_call_close                     ; @call_close
_call_close:
    .asciz	")\n"

.subsections_via_symbols
