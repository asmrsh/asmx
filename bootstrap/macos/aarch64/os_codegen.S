    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_choose_os_pack            ; -- Begin function asmx_choose_os_pack
    .p2align	2
_asmx_choose_os_pack:                   ; @asmx_choose_os_pack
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
    mov	x20, x3
    mov	x19, x2
    mov	x21, x1
    mov	x22, x0
    mov	x0, x1
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    bl	_asmx_elf_word
    cbz	x0, LBB0_4
LBB0_1:                                 ; %next.12
                                        ; =>This Inner Loop Header: Depth=1
    add	x1, x0, x19
    mov	x0, x22
    bl	_asmx_streq
    cbnz	x0, LBB0_3
; %bb.2:                                ; %next.22
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x21, x21, #8
    mov	x0, x21
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x20
    bl	_asmx_elf_word
    cbnz	x0, LBB0_1
    b	LBB0_4
LBB0_3:                                 ; %bb.found
    mov	x0, x21
    mov	w1, #4                          ; =0x4
    mov	w2, #4                          ; =0x4
    mov	x3, x20
    bl	_asmx_elf_word
    add	x0, x0, x19
LBB0_4:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_codegen_os_literal             ; -- Begin function codegen_os_literal
    .p2align	2
_codegen_os_literal:                    ; @codegen_os_literal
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
    mov	x19, x0
    add	x8, x1, x1, lsl #3
    lsl	x20, x8, #2
Lloh0:
    adrp	x21, _os_codegen_literals@PAGE
Lloh1:
    add	x21, x21, _os_codegen_literals@PAGEOFF
    add	x22, x21, x20
    sub	x1, x22, #36
    bl	_asmx_streq
    cbz	x0, LBB1_2
; %bb.1:
    mov	x8, #0                          ; =0x0
    b	LBB1_6
LBB1_2:                                 ; %next.54
    sub	x1, x22, #24
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB1_4
; %bb.3:
    mov	w8, #2                          ; =0x2
    b	LBB1_6
LBB1_4:                                 ; %next.54.1
    add	x8, x21, x20
    sub	x1, x8, #12
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB1_7
; %bb.5:
    mov	w8, #4                          ; =0x4
LBB1_6:                                 ; %bb.found
Lloh2:
    adrp	x9, _os_codegen_digits@PAGE
Lloh3:
    add	x9, x9, _os_codegen_digits@PAGEOFF
    add	x0, x8, x9
LBB1_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_os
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
    .globl	_asmx_emit_os
    .p2align	2
_asmx_emit_os:                          ; @asmx_emit_os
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
    stp	x5, x7, [sp, #88]               ; 16-byte Folded Spill
    stp	x6, x3, [sp, #64]               ; 16-byte Folded Spill
    str	x4, [sp, #80]                   ; 8-byte Spill
    str	x2, [sp, #104]                  ; 8-byte Spill
    mov	x28, x1
    mov	x26, x0
    ldr	x22, [sp, #208]
    ldrb	w24, [x22, #40]
    ldr	x27, [x22, #24]
    ldr	x20, [x0]
    mov	x0, x27
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x24
    bl	_asmx_elf_word
    cbz	x0, LBB2_8
; %bb.1:                                ; %next.97.preheader
    mov	x25, #0                         ; =0x0
    ldr	x19, [sp, #216]
    mov	x23, #-16                       ; =0xfffffffffffffff0
    mov	x21, x27
LBB2_2:                                 ; %next.97
                                        ; =>This Inner Loop Header: Depth=1
    add	x1, x0, x27
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB2_4
; %bb.3:                                ; %next.107
                                        ;   in Loop: Header=BB2_2 Depth=1
    add	x21, x21, #16
    mov	x0, x21
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x24
    bl	_asmx_elf_word
    add	x23, x23, #1
    add	x25, x25, #12
    cbnz	x0, LBB2_2
    b	LBB2_8
LBB2_4:                                 ; %bb.found
    str	x19, [sp, #48]                  ; 8-byte Spill
    mov	x19, x28
    mov	x0, x21
    mov	w1, #4                          ; =0x4
    mov	w2, #4                          ; =0x4
    mov	x3, x24
    bl	_asmx_elf_word
    add	x27, x0, x27
    ldr	x28, [sp, #104]                 ; 8-byte Reload
    add	x1, x28, #112
    mov	x0, x27
    bl	_asmx_find_contract
    cbnz	x0, LBB2_6
; %bb.5:                                ; %next.130
    add	x1, x28, #104
    mov	x0, x27
    bl	_asmx_symbols_find
    cbz	x0, LBB2_10
LBB2_6:
Lloh4:
    adrp	x8, _os_codegen_conflict@PAGE
Lloh5:
    add	x8, x8, _os_codegen_conflict@PAGEOFF
LBB2_7:                                 ; %bb.diagnostic
    dup.2d	v0, x8
Lloh6:
    adrp	x8, lCPI2_0@PAGE
Lloh7:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh8:
    adrp	x8, lCPI2_1@PAGE
Lloh9:
    ldr	q3, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh10:
    adrp	x8, lCPI2_2@PAGE
Lloh11:
    ldr	q5, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh12:
    adrp	x8, lCPI2_3@PAGE
Lloh13:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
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
    stp	d0, d2, [x22, #112]
    dup.2d	v2, x27
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    str	d1, [x22, #104]
LBB2_8:                                 ; %bb.invalid
    mov	w0, #1                          ; =0x1
LBB2_9:                                 ; %common.ret
    ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
    add	sp, sp, #208
    ret
LBB2_10:                                ; %next.139
    add	x10, x23, #16
    ldr	x8, [sp, #96]                   ; 8-byte Reload
    mov	x28, x19
    cbz	x8, LBB2_14
; %bb.11:                               ; %next.139
    ldr	x8, [sp, #48]                   ; 8-byte Reload
    cbnz	x8, LBB2_14
; %bb.12:                               ; %next.143
    ldr	x0, [x22, #8]
    cbz	x0, LBB2_25
; %bb.13:                               ; %next.147
    mov	x1, x25
    mov	w2, #4                          ; =0x4
    mov	x3, x24
    bl	_asmx_elf_word
    add	x10, x23, #16
    cbz	x0, LBB2_26
LBB2_14:                                ; %bb.contract
    ldr	x8, [x22]
    mov	w9, #1                          ; =0x1
    lsl	x10, x9, x10
    orr	x8, x8, x10
    dup.2d	v0, x8
Lloh14:
    adrp	x10, lCPI2_0@PAGE
Lloh15:
    ldr	q5, [x10, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v5
Lloh16:
    adrp	x10, lCPI2_3@PAGE
Lloh17:
    ldr	q4, [x10, lCPI2_3@PAGEOFF]
    ushl.2d	v2, v0, v4
Lloh18:
    adrp	x10, lCPI2_2@PAGE
Lloh19:
    ldr	q3, [x10, lCPI2_2@PAGEOFF]
    ushl.2d	v0, v0, v3
    uzp1.4s	v0, v2, v0
    lsr	w10, w8, #8
    fmov	s2, w8
    mov.s	v2[1], w10
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x22]
    ldrb	w10, [x21, #11]
    ldrb	w8, [x21, #8]
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w10
    movi.2d	v1, #0000000000000000
    mov	x1, x22
    mov.b	v1[0], w8
    stp	d0, d1, [x1, #48]!
    stp	x9, x9, [x1, #16]
    stp	x9, x9, [x1, #32]
    cmp	w10, #6
    b.ne	LBB2_19
; %bb.15:                               ; %bb.exit_call
    cmp	x28, #2
    b.ne	LBB2_8
; %bb.16:                               ; %bb.emit.thread
Lloh20:
    adrp	x8, _os_codegen_comma@PAGE
Lloh21:
    add	x8, x8, _os_codegen_comma@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
    ushl.2d	v2, v0, v4
    ushl.2d	v0, v0, v3
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.b	v2[3], w8
    zip1.2s	v1, v1, v2
    str	d1, [x22, #96]!
    add	x8, x26, #8
    ld1r.2d	{ v1 }, [x8]
    ushl.2d	v0, v1, v5
Lloh22:
    adrp	x8, lCPI2_1@PAGE
Lloh23:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v1, v2
    ushl.2d	v3, v1, v3
    ushl.2d	v1, v1, v4
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x22, #8]
    ldp	x9, x4, [sp, #96]               ; 16-byte Folded Reload
    ldp	x8, x5, [sp, #64]               ; 16-byte Folded Reload
    stp	x8, x9, [sp]
    mov	x0, x22
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    ldp	x6, x7, [sp, #80]               ; 16-byte Folded Reload
    bl	_asmx_emit_bound_call
    cbnz	w0, LBB2_8
; %bb.17:                               ; %next.297
    ldr	x8, [sp, #104]                  ; 8-byte Reload
    ldr	x1, [x8, #8]
Lloh24:
    adrp	x0, _os_codegen_unreachable@PAGE
Lloh25:
    add	x0, x0, _os_codegen_unreachable@PAGEOFF
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB2_8
; %bb.18:
    mov	w0, #2                          ; =0x2
    b	LBB2_9
LBB2_19:                                ; %next.214
    fmov	s0, w8
    umov.b	w8, v0[0]
    lsl	x8, x8, #1
    add	x8, x8, #2
    cmp	x28, x8
    b.ne	LBB2_8
; %bb.20:                               ; %next.223
    ldr	x3, [x26, #8]
    ldrb	w8, [x21, #9]
    cbz	x8, LBB2_24
; %bb.21:                               ; %next.231
    ldrb	w9, [x21, #10]
    lsl	x19, x9, #4
    add	x20, x26, #24
    ldr	x0, [x20, x19]
    ldrb	w9, [x0]
    cmp	w9, #64
    b.ne	LBB2_24
; %bb.22:                               ; %next.246
    mov	x21, x3
    mov	x22, x1
    mov	x1, x8
    stp	q3, q4, [sp, #32]               ; 32-byte Folded Spill
    str	q5, [sp, #16]                   ; 16-byte Spill
    bl	_codegen_os_literal
    ldp	q1, q3, [sp, #16]               ; 32-byte Folded Reload
    ldr	q4, [sp, #48]                   ; 16-byte Reload
    cbz	x0, LBB2_8
; %bb.23:                               ; %next.253
    mov	x1, x22
    dup.2d	v0, x0
    ushl.2d	v1, v0, v1
Lloh26:
    adrp	x8, lCPI2_1@PAGE
Lloh27:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, x20]
    mov	x3, x21
LBB2_24:                                ; %bb.emit
    ldp	x9, x4, [sp, #96]               ; 16-byte Folded Reload
    ldp	x8, x5, [sp, #64]               ; 16-byte Folded Reload
    stp	x8, x9, [sp]
    add	x0, x26, #16
    mov	x2, x27
    ldp	x6, x7, [sp, #80]               ; 16-byte Folded Reload
    bl	_asmx_emit_bound_call
    cbnz	w0, LBB2_8
    b	LBB2_9
LBB2_25:
Lloh28:
    adrp	x8, _os_codegen_missing@PAGE
Lloh29:
    add	x8, x8, _os_codegen_missing@PAGEOFF
    ldr	x27, [sp, #96]                  ; 8-byte Reload
    b	LBB2_7
LBB2_26:                                ; %next.159
    mov	w8, #67100672                   ; =0x3ffe000
    lsr	x8, x8, x10
    tbz	w8, #0, LBB2_29
; %bb.27:                               ; %next.165
    cmn	x23, #3
    b.lo	LBB2_14
; %bb.28:                               ; %next.171
Lloh30:
    adrp	x1, _os_codegen_wasm@PAGE
Lloh31:
    add	x1, x1, _os_codegen_wasm@PAGEOFF
    ldr	x0, [sp, #96]                   ; 8-byte Reload
    mov	w2, #4                          ; =0x4
    mov	x19, x10
    bl	_strncmp
    mov	x10, x19
    cbnz	w0, LBB2_14
LBB2_29:
Lloh32:
    adrp	x8, _os_codegen_unavailable@PAGE
Lloh33:
    add	x8, x8, _os_codegen_unavailable@PAGEOFF
    ldr	x27, [sp, #96]                  ; 8-byte Reload
    b	LBB2_7
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function emit_os_declaration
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
    .globl	_emit_os_declaration
    .p2align	2
_emit_os_declaration:                   ; @emit_os_declaration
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
    mov	x20, x4
    mov	x19, x3
    mov	x22, x2
    mov	x21, x1
    mov	x23, x0
    mov	x0, x1
    bl	_asmx_llvm_type
    dup.2d	v0, x0
Lloh34:
    adrp	x8, lCPI3_0@PAGE
Lloh35:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh36:
    adrp	x8, lCPI3_1@PAGE
Lloh37:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh38:
    adrp	x8, lCPI3_2@PAGE
Lloh39:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh40:
    adrp	x8, lCPI3_3@PAGE
Lloh41:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #8200]
Lloh42:
    adrp	x1, _os_codegen_declare@PAGE
Lloh43:
    add	x1, x1, _os_codegen_declare@PAGEOFF
    add	x2, x20, #2, lsl #12            ; =8192
    mov	x0, x20
    mov	x3, x23
    bl	_asmx_render
    cbz	x22, LBB3_4
; %bb.1:                                ; %bb.parameter_type.peel
Lloh44:
    adrp	x1, _os_codegen_i64@PAGE
Lloh45:
    add	x1, x1, _os_codegen_i64@PAGEOFF
    add	x2, x20, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    subs	x24, x22, #1
    b.eq	LBB3_4
; %bb.2:                                ; %bb.parameter_type.preheader
Lloh46:
    adrp	x22, _os_codegen_separator@PAGE
Lloh47:
    add	x22, x22, _os_codegen_separator@PAGEOFF
Lloh48:
    adrp	x23, _os_codegen_i64@PAGE
Lloh49:
    add	x23, x23, _os_codegen_i64@PAGEOFF
LBB3_3:                                 ; %bb.parameter_type
                                        ; =>This Inner Loop Header: Depth=1
    add	x2, x20, #2, lsl #12            ; =8192
    mov	x1, x22
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x2, x20, #2, lsl #12            ; =8192
    mov	x1, x23
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    subs	x24, x24, #1
    b.ne	LBB3_3
LBB3_4:                                 ; %bb.close
Lloh50:
    adrp	x8, _os_codegen_close@PAGE
Lloh51:
    add	x8, x8, _os_codegen_close@PAGEOFF
Lloh52:
    adrp	x9, _os_codegen_exit@PAGE
Lloh53:
    add	x9, x9, _os_codegen_exit@PAGEOFF
    cmp	x21, #6
    csel	x1, x9, x8, eq
    add	x2, x20, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x20
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_declare_os
lCPI4_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI4_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI4_2:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI4_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_declare_os
    .p2align	2
_asmx_declare_os:                       ; @asmx_declare_os
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #144
    stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 144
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
    ldr	x20, [x1]
    cbz	x20, LBB4_18
; %bb.1:                                ; %next.422.lr.ph
    mov	x27, x2
    mov	x19, x1
    mov	x23, #0                         ; =0x0
    ldr	x28, [x1, #8]
    ldp	x24, x21, [x1, #24]
    ldrb	w22, [x1, #40]
    stp	x24, x0, [sp, #32]              ; 16-byte Folded Spill
    ldr	x25, [x0]
    stp	x28, x2, [sp, #8]               ; 16-byte Folded Spill
    b	LBB4_4
LBB4_2:                                 ; %bb.declaration
                                        ;   in Loop: Header=BB4_4 Depth=1
    mov	x0, x24
    mov	w1, #4                          ; =0x4
    mov	w2, #4                          ; =0x4
    mov	x3, x22
    bl	_asmx_elf_word
    ldrb	w2, [x24, #8]
    ldrb	w1, [x24, #11]
    ldr	x8, [sp, #32]                   ; 8-byte Reload
    add	x0, x0, x8
    mov	x3, x25
    mov	x4, x27
    bl	_emit_os_declaration
    cbnz	w0, LBB4_20
LBB4_3:                                 ; %bb.advance
                                        ;   in Loop: Header=BB4_4 Depth=1
    add	x24, x24, #16
    add	x23, x23, #1
    lsr	x20, x20, #1
    cbz	x20, LBB4_18
LBB4_4:                                 ; %next.422
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB4_10 Depth 2
    tbz	w20, #0, LBB4_3
; %bb.5:                                ; %next.426
                                        ;   in Loop: Header=BB4_4 Depth=1
    cbz	x28, LBB4_2
; %bb.6:                                ; %next.428
                                        ;   in Loop: Header=BB4_4 Depth=1
    mov	w8, #12                         ; =0xc
    madd	x26, x23, x8, x28
    mov	x0, x26
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x22
    bl	_asmx_elf_word
    cbz	x0, LBB4_2
; %bb.7:                                ; %next.442
                                        ;   in Loop: Header=BB4_4 Depth=1
    str	x0, [sp, #24]                   ; 8-byte Spill
    mov	x0, x26
    mov	w1, #8                          ; =0x8
    mov	w2, #4                          ; =0x4
    mov	x3, x22
    bl	_asmx_elf_word
    cbz	x0, LBB4_15
; %bb.8:                                ; %next.451
                                        ;   in Loop: Header=BB4_4 Depth=1
    add	x27, x0, x21
    b	LBB4_10
LBB4_9:                                 ; %bb.next_dependency
                                        ;   in Loop: Header=BB4_10 Depth=2
    add	x27, x27, #8
LBB4_10:                                ; %next.451
                                        ;   Parent Loop BB4_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x27
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x22
    bl	_asmx_elf_word
    cbz	x0, LBB4_15
; %bb.11:                               ; %next.463
                                        ;   in Loop: Header=BB4_10 Depth=2
    add	x28, x0, x21
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    add	x1, x8, #104
    mov	x0, x28
    bl	_asmx_symbols_find
    cbnz	x0, LBB4_19
; %bb.12:                               ; %next.473
                                        ;   in Loop: Header=BB4_10 Depth=2
    add	x1, x19, #16
    mov	x0, x28
    bl	_asmx_symbols_find
    cbnz	x0, LBB4_9
; %bb.13:                               ; %next.480
                                        ;   in Loop: Header=BB4_10 Depth=2
    add	x1, x19, #16
    mov	x0, x28
    bl	_asmx_symbols_insert
    cbz	x0, LBB4_20
; %bb.14:                               ; %next.487
                                        ;   in Loop: Header=BB4_10 Depth=2
    mov	x0, x27
    mov	w1, #4                          ; =0x4
    mov	w2, #4                          ; =0x4
    mov	x3, x22
    bl	_asmx_elf_word
    add	x0, x0, x21
    mov	x1, x25
    bl	_fputs
    cmn	w0, #1
    b.ne	LBB4_9
    b	LBB4_20
LBB4_15:                                ; %bb.globals
                                        ;   in Loop: Header=BB4_4 Depth=1
    mov	x0, x26
    mov	w1, #4                          ; =0x4
    mov	w2, #4                          ; =0x4
    mov	x3, x22
    bl	_asmx_elf_word
    cbz	x0, LBB4_17
; %bb.16:                               ; %next.517
                                        ;   in Loop: Header=BB4_4 Depth=1
    add	x0, x0, x21
    mov	x1, x25
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB4_20
LBB4_17:                                ; %bb.definition
                                        ;   in Loop: Header=BB4_4 Depth=1
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    add	x0, x8, x21
    mov	x1, x25
    bl	_fputs
    cmn	w0, #1
    ldp	x28, x27, [sp, #8]              ; 16-byte Folded Reload
    b.ne	LBB4_3
    b	LBB4_20
LBB4_18:
    mov	w0, #0                          ; =0x0
    b	LBB4_21
LBB4_19:                                ; %bb.diagnostic
Lloh54:
    adrp	x8, _os_codegen_import_conflict@PAGE
Lloh55:
    add	x8, x8, _os_codegen_import_conflict@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
Lloh56:
    adrp	x8, lCPI4_0@PAGE
Lloh57:
    ldr	q2, [x8, lCPI4_0@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh58:
    adrp	x8, lCPI4_1@PAGE
Lloh59:
    ldr	q4, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v0, v0, v4
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v3, v3
    mov.s	w9, v3[1]
    mov.b	v3[1], w9
    mov.b	v3[2], v0[0]
    mov.b	v3[3], w8
    zip1.2s	v0, v1, v3
    dup.2d	v1, x28
Lloh60:
    adrp	x8, lCPI4_2@PAGE
Lloh61:
    ldr	q3, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v3, v1, v3
Lloh62:
    adrp	x8, lCPI4_3@PAGE
Lloh63:
    ldr	q5, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v5, v1, v5
    ushl.2d	v4, v1, v4
    ushl.2d	v1, v1, v2
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v5, v3
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    stp	d1, d0, [x19, #104]
LBB4_20:
    mov	w0, #1                          ; =0x1
LBB4_21:                                ; %common.ret
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdrp	Lloh60, Lloh62
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_os_codegen_literals            ; @os_codegen_literals
_os_codegen_literals:
    .asciz	"@stdin\000\000\000\000\000\000@stdout\000\000\000\000\000@stderr\000\000\000\000\000@read\000\000\000\000\000\000\000@truncate\000\000\000@append\000\000\000\000\000@start\000\000\000\000\000\000@current\000\000\000\000@end\000\000\000\000\000\000\000"

    .globl	_os_codegen_digits              ; @os_codegen_digits
_os_codegen_digits:
    .asciz	"0\0001\0002"

    .globl	_os_codegen_comma               ; @os_codegen_comma
_os_codegen_comma:
    .asciz	","

    .globl	_os_codegen_separator           ; @os_codegen_separator
_os_codegen_separator:
    .asciz	", "

    .globl	_os_codegen_wasm                ; @os_codegen_wasm
_os_codegen_wasm:
    .asciz	"wasm"

    .globl	_os_codegen_unreachable         ; @os_codegen_unreachable
_os_codegen_unreachable:
    .asciz	"  unreachable\n"

    .globl	_os_codegen_declare             ; @os_codegen_declare
_os_codegen_declare:
    .asciz	"declare #b @#s("

    .globl	_os_codegen_i64                 ; @os_codegen_i64
_os_codegen_i64:
    .asciz	"i64"

    .globl	_os_codegen_close               ; @os_codegen_close
_os_codegen_close:
    .asciz	")\n"

    .globl	_os_codegen_exit                ; @os_codegen_exit
_os_codegen_exit:
    .asciz	") noreturn\n"

    .globl	_os_codegen_missing             ; @os_codegen_missing
_os_codegen_missing:
    .asciz	"asmx: no OS backend for target #s\n"

    .globl	_os_codegen_unavailable         ; @os_codegen_unavailable
_os_codegen_unavailable:
    .asciz	"asmx: #b is unavailable on #s\n"

    .globl	_os_codegen_conflict            ; @os_codegen_conflict
_os_codegen_conflict:
    .asciz	"asmx: #s conflicts with the portable OS ABI\n"

    .globl	_os_codegen_import_conflict     ; @os_codegen_import_conflict
_os_codegen_import_conflict:
    .asciz	"asmx: #s conflicts with an OS API\n"

.subsections_via_symbols
