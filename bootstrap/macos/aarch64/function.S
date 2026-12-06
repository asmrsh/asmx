    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_function_write                 ; -- Begin function function_write
    .p2align	2
_function_write:                        ; @function_write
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
    .p2align	4, 0x0                          ; -- Begin function asmx_begin_function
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
lCPI1_4:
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
    .globl	_asmx_begin_function
    .p2align	2
_asmx_begin_function:                   ; @asmx_begin_function
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #288
    stp	x28, x27, [sp, #192]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #208]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #224]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #240]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #256]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #272]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 288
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
    mov	x27, x7
    stp	x1, x6, [sp, #72]               ; 16-byte Folded Spill
    mov	x23, x5
    mov	x21, x4
    mov	x22, x3
    mov	x19, x2
    mov	x25, x0
    ldp	x24, x28, [x0]
    ldr	x20, [x0, #16]
    mov	w26, #1                         ; =0x1
    add	x3, x2, #104
    add	x4, x2, #120
    mov	x0, x20
    mov	x1, x24
    mov	w2, #1                          ; =0x1
    bl	_asmx_reference_function
    cbz	w0, LBB1_36
; %bb.1:                                ; %next.40
    stp	x27, x25, [sp, #16]             ; 16-byte Folded Spill
    str	x19, [sp, #32]                  ; 8-byte Spill
    ldr	x26, [x19]
    ldrb	w19, [x22]
    ldrb	w27, [x22, #3]
    str	x21, [sp, #96]                  ; 8-byte Spill
    cbz	x21, LBB1_3
; %bb.2:                                ; %next.48
    mov	x0, x21
    bl	_asmx_target_class
    mov	w8, w0
    str	x8, [sp, #88]                   ; 8-byte Spill
    b	LBB1_4
LBB1_3:
    str	xzr, [sp, #88]                  ; 8-byte Spill
LBB1_4:                                 ; %bb.output
    mov	w8, #8224                       ; =0x2020
    cmp	x28, #12
    ccmp	w27, #0, #4, hi
    cset	w9, ne
    str	x9, [sp, #176]                  ; 8-byte Spill
    b.eq	LBB1_6
; %bb.5:
Lloh0:
    adrp	x0, _function_void@PAGE
Lloh1:
    add	x0, x0, _function_void@PAGEOFF
Lloh2:
    adrp	x8, _function_empty@PAGE
Lloh3:
    add	x8, x8, _function_empty@PAGEOFF
    b	LBB1_7
LBB1_6:                                 ; %next.66
    add	x4, x23, x8
    mov	x0, x28
    mov	x1, x19
    ldp	x2, x3, [sp, #88]               ; 16-byte Folded Reload
    mov	w21, #8224                      ; =0x2020
    bl	_asmx_llvm_contract
    ldr	x8, [x23, x21]
LBB1_7:                                 ; %bb.function_header_text
Lloh4:
    adrp	x9, _function_declare@PAGE
Lloh5:
    add	x9, x9, _function_declare@PAGEOFF
Lloh6:
    adrp	x10, _function_define@PAGE
Lloh7:
    add	x10, x10, _function_define@PAGEOFF
    ldr	x11, [sp, #72]                  ; 8-byte Reload
    cmp	x11, #0
    csel	x9, x10, x9, eq
    dup.2d	v0, x9
Lloh8:
    adrp	x9, lCPI1_0@PAGE
Lloh9:
    ldr	q4, [x9, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh10:
    adrp	x9, lCPI1_1@PAGE
Lloh11:
    ldr	q5, [x9, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh12:
    adrp	x9, lCPI1_2@PAGE
Lloh13:
    ldr	q6, [x9, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh14:
    adrp	x9, lCPI1_3@PAGE
Lloh15:
    ldr	q7, [x9, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x23, #8200]
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x23, #8208]
    dup.2d	v0, x0
    stp	q5, q4, [sp, #144]              ; 32-byte Folded Spill
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    stp	q7, q6, [sp, #112]              ; 32-byte Folded Spill
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x23, #8216]
Lloh16:
    adrp	x1, _function_header@PAGE
Lloh17:
    add	x1, x1, _function_header@PAGEOFF
    add	x2, x23, #2, lsl #12            ; =8192
    mov	x0, x23
    mov	x3, x20
    bl	_asmx_render
    ldr	x8, [sp, #176]                  ; 8-byte Reload
    cbz	x8, LBB1_9
; %bb.8:                                ; %next.108
    mov	x20, x0
    mov	x0, x28
    bl	_asmx_llvm_type
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w27
    str	d0, [x23, #8192]
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #112]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x23, #8200]
Lloh18:
    adrp	x1, _function_wide_result@PAGE
Lloh19:
    add	x1, x1, _function_wide_result@PAGEOFF
    add	x2, x23, #2, lsl #12            ; =8192
    mov	x0, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB1_9:                                 ; %bb.finish_header
    mov	x0, x23
    mov	x1, x26
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB1_35
; %bb.10:                               ; %next.133
    str	x22, [sp, #104]                 ; 8-byte Spill
    strb	wzr, [x22, #2]
    cbz	x24, LBB1_24
; %bb.11:                               ; %next.142.lr.ph
    mov	x28, #0                         ; =0x0
    movi.2d	v0, #0000000000000000
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    add	x22, x8, #24
    mov.b	v0[0], w27
    str	q0, [sp, #48]                   ; 16-byte Spill
    mov	w8, #8232                       ; =0x2028
    add	x8, x23, x8
    str	x8, [sp, #40]                   ; 8-byte Spill
    b	LBB1_15
LBB1_12:                                ; %bb.direct
                                        ;   in Loop: Header=BB1_15 Depth=1
    add	x4, x23, x8
    mov	x0, x25
    mov	x1, x19
    ldp	x2, x3, [sp, #88]               ; 16-byte Folded Reload
    bl	_asmx_llvm_contract
    dup.2d	v0, x0
    ldp	q5, q4, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #112]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x23, #8200]
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    ld1r.2d	{ v0 }, [x8]
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x23, #8208]
Lloh20:
    adrp	x1, _function_parameter@PAGE
Lloh21:
    add	x1, x1, _function_parameter@PAGEOFF
LBB1_13:                                ; %bb.parameter_text
                                        ;   in Loop: Header=BB1_15 Depth=1
    add	x2, x23, #2, lsl #12            ; =8192
    mov	x0, x21
    mov	x3, x20
    bl	_asmx_render
    mov	x0, x23
    mov	x1, x26
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB1_35
LBB1_14:                                ; %bb.advance
                                        ;   in Loop: Header=BB1_15 Depth=1
    add	x28, x28, #1
    add	x22, x22, #16
    cmp	x24, x28
    b.eq	LBB1_24
LBB1_15:                                ; %next.142
                                        ; =>This Inner Loop Header: Depth=1
    ldp	x20, x25, [x22]
    cmp	w19, #3
    b.ne	LBB1_19
; %bb.16:                               ; %next.155
                                        ;   in Loop: Header=BB1_15 Depth=1
    cmp	x25, #6
    b.ls	LBB1_18
; %bb.17:                               ; %bb.n64_parameter
                                        ;   in Loop: Header=BB1_15 Depth=1
    mov	x0, x26
    mov	x1, x20
    mov	x2, x28
    ldr	x3, [sp, #104]                  ; 8-byte Reload
    ldr	x4, [sp, #80]                   ; 8-byte Reload
    bl	_asmx_n64_parameter
    cbz	w0, LBB1_14
    b	LBB1_35
LBB1_18:                                ; %next.159
                                        ;   in Loop: Header=BB1_15 Depth=1
    ldr	x9, [sp, #104]                  ; 8-byte Reload
    ldrb	w8, [x9, #2]
    add	w8, w8, #1
    strb	w8, [x9, #2]
LBB1_19:                                ; %bb.ordinary
                                        ;   in Loop: Header=BB1_15 Depth=1
    ldr	x8, [sp, #176]                  ; 8-byte Reload
    orr	x8, x28, x8
    cbz	x8, LBB1_21
; %bb.20:                               ; %next.172
                                        ;   in Loop: Header=BB1_15 Depth=1
    add	x2, x23, #2, lsl #12            ; =8192
    mov	x0, x23
Lloh22:
    adrp	x1, _function_comma@PAGE
Lloh23:
    add	x1, x1, _function_comma@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x21, x0
    b	LBB1_22
LBB1_21:                                ;   in Loop: Header=BB1_15 Depth=1
    mov	x21, x23
LBB1_22:                                ; %bb.parameter_type
                                        ;   in Loop: Header=BB1_15 Depth=1
    mov	w8, #8224                       ; =0x2020
    cmp	x25, #13
    ccmp	w27, #0, #4, hs
    b.eq	LBB1_12
; %bb.23:                               ; %next.187
                                        ;   in Loop: Header=BB1_15 Depth=1
    add	x8, x23, #2, lsl #12            ; =8192
    ldr	q0, [sp, #48]                   ; 16-byte Reload
    str	d0, [x8]
Lloh24:
    adrp	x1, _function_wide_parameter@PAGE
Lloh25:
    add	x1, x1, _function_wide_parameter@PAGEOFF
    b	LBB1_13
LBB1_24:                                ; %bb.finish_parameters
    ldr	x8, [sp, #72]                   ; 8-byte Reload
    cbz	x8, LBB1_26
; %bb.25:                               ; %bb.finish_declaration
Lloh26:
    adrp	x0, _function_declaration_end@PAGE
Lloh27:
    add	x0, x0, _function_declaration_end@PAGEOFF
    mov	x1, x26
    bl	_fputs
    cmn	w0, #1
    cset	w26, eq
    b	LBB1_36
LBB1_26:                                ; %next.244
    bl	_tmpfile
    cbz	x0, LBB1_35
; %bb.27:                               ; %next.247
    mov	x19, x0
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #112]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    ldr	x20, [sp, #32]                  ; 8-byte Reload
    str	d0, [x20, #8]
    add	x0, x20, #48
    bl	_asmx_host_graph_block
    cbz	x0, LBB1_35
; %bb.28:                               ; %next.257
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #112]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    stp	d0, d0, [x20, #72]
Lloh28:
    adrp	x0, _function_entry@PAGE
Lloh29:
    add	x0, x0, _function_entry@PAGEOFF
    mov	x1, x26
    bl	_fputs
    cmn	w0, #1
    cset	w26, eq
    cmp	x24, #0
    csinc	w8, w26, wzr, ne
    tbnz	w8, #0, LBB1_36
; %bb.29:                               ; %next.276.lr.ph
    mov	w22, #8240                      ; =0x2030
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    add	x25, x8, #24
Lloh30:
    adrp	x20, _function_argument@PAGE
Lloh31:
    add	x20, x20, _function_argument@PAGEOFF
Lloh32:
    adrp	x8, lCPI1_4@PAGE
Lloh33:
    ldr	q0, [x8, lCPI1_4@PAGEOFF]
    str	q0, [sp, #176]                  ; 16-byte Spill
    b	LBB1_32
LBB1_30:                                ; %bb.save_vector
                                        ;   in Loop: Header=BB1_32 Depth=1
    ldr	x8, [sp, #16]                   ; 8-byte Reload
    str	x8, [sp]
    mov	w26, #1                         ; =0x1
    add	x2, x23, x22
    mov	x0, x21
    mov	x1, x27
    mov	x3, x28
    mov	w4, #1                          ; =0x1
    ldr	x6, [sp, #104]                  ; 8-byte Reload
    ldr	x7, [sp, #80]                   ; 8-byte Reload
    bl	_asmx_receive_vector
    cbnz	w0, LBB1_36
LBB1_31:                                ; %bb.advance_save
                                        ;   in Loop: Header=BB1_32 Depth=1
    mov	w26, #0                         ; =0x0
    add	x25, x25, #16
    subs	x24, x24, #1
    b.eq	LBB1_36
LBB1_32:                                ; %next.276
                                        ; =>This Inner Loop Header: Depth=1
    ldp	x27, x21, [x25]
    add	x0, x23, x22
    add	x2, x23, #2, lsl #12            ; =8192
    mov	x1, x20
    mov	x3, x27
    bl	_asmx_render
    ldr	x5, [sp, #32]                   ; 8-byte Reload
    ldr	x28, [x5, #16]
    add	x8, x28, #1
    dup.2d	v0, x8
    ldp	q5, q1, [sp, #112]              ; 32-byte Folded Reload
    ushl.2d	v4, v0, v1
    ushl.2d	v3, v0, v5
    ldp	q5, q6, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v2, v0, v6
    ushl.2d	v1, v0, v5
    ldr	q0, [sp, #176]                  ; 16-byte Reload
    tbl.16b	v0, { v1, v2, v3, v4 }, v0
    str	d0, [x5, #16]
    cmp	x21, #6
    b.hi	LBB1_30
; %bb.33:                               ; %next.308
                                        ;   in Loop: Header=BB1_32 Depth=1
    mov	x0, x27
    mov	x1, x5
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_write_register
    cbz	x0, LBB1_35
; %bb.34:                               ; %next.317
                                        ;   in Loop: Header=BB1_32 Depth=1
    add	x1, x23, #2, lsl #12            ; =8192
    add	x3, x23, x22
    mov	x0, x23
    mov	x2, x21
    mov	x4, x28
    mov	x5, #0                          ; =0x0
    bl	_asmx_render_cast
    add	x2, x23, #2, lsl #12            ; =8192
Lloh34:
    adrp	x1, _function_argument_store@PAGE
Lloh35:
    add	x1, x1, _function_argument_store@PAGEOFF
    mov	x3, x27
    bl	_asmx_render
    mov	x0, x23
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    b.ne	LBB1_31
LBB1_35:
    mov	w26, #1                         ; =0x1
LBB1_36:                                ; %common.ret
    mov	x0, x26
    ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #192]            ; 16-byte Folded Reload
    add	sp, sp, #288
    ret
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh34, Lloh35
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_vector_return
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
    .globl	_asmx_emit_vector_return
    .p2align	2
_asmx_emit_vector_return:               ; @asmx_emit_vector_return
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #144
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
    mov	x19, x5
    mov	x22, x4
    mov	x24, x3
    mov	x21, x2
    mov	x20, x1
    mov	x1, x0
    ldr	x23, [x2, #16]
    add	x8, x23, #1
    dup.2d	v0, x8
Lloh36:
    adrp	x8, lCPI2_0@PAGE
Lloh37:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    str	q1, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh38:
    adrp	x8, lCPI2_1@PAGE
Lloh39:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    str	q2, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh40:
    adrp	x8, lCPI2_2@PAGE
Lloh41:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    str	q3, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh42:
    adrp	x8, lCPI2_3@PAGE
Lloh43:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    str	q4, [sp]                        ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x2, #16]
    mov	x0, x20
    mov	x2, x23
    mov	x3, x21
    mov	x4, x24
    mov	x5, x6
    mov	x6, x7
    bl	_asmx_send_vector
    cbz	w0, LBB2_2
; %bb.1:
    mov	w0, #1                          ; =0x1
    b	LBB2_6
LBB2_2:                                 ; %next.410
    ldr	x21, [x21, #8]
    ldrb	w25, [x24]
    ldrb	w24, [x24, #3]
    cbz	x22, LBB2_4
; %bb.3:                                ; %next.418
    mov	x0, x22
    bl	_asmx_target_class
    mov	w2, w0
    b	LBB2_5
LBB2_4:
    mov	x2, #0                          ; =0x0
LBB2_5:                                 ; %bb.render
    mov	w8, #8224                       ; =0x2020
    add	x4, x19, x8
    mov	x0, x20
    mov	x1, x25
    mov	x3, x22
    bl	_asmx_llvm_contract
    dup.2d	v0, x23
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w24
    str	d0, [x19, #8208]
    cmp	w24, #0
    ccmp	x20, #12, #0, ne
Lloh44:
    adrp	x8, _function_vector_return@PAGE
Lloh45:
    add	x8, x8, _function_vector_return@PAGEOFF
Lloh46:
    adrp	x9, _function_vector_indirect@PAGE
Lloh47:
    add	x9, x9, _function_vector_indirect@PAGEOFF
    csel	x1, x9, x8, hi
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x21
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
LBB2_6:                                 ; %common.ret
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
    .loh AdrpLdr	Lloh42, Lloh43
    .loh AdrpAdrp	Lloh40, Lloh42
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_finish_function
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
    .globl	_asmx_finish_function
    .p2align	2
_asmx_finish_function:                  ; @asmx_finish_function
    .cfi_startproc
; %bb.0:                                ; %entry
    cbz	x1, LBB3_8
; %bb.1:                                ; %next.479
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
    ldr	x8, [x0, #96]
    cbnz	x8, LBB3_10
; %bb.2:                                ; %next.483
    mov	x19, x2
    mov	x21, x0
    add	x0, x0, #48
    bl	_asmx_host_graph_validate
    cmp	x0, #1
    b.ne	LBB3_9
; %bb.3:                                ; %next.492
    ldr	x20, [x21, #8]
Lloh48:
    adrp	x0, _function_end@PAGE
Lloh49:
    add	x0, x0, _function_end@PAGEOFF
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB3_10
; %bb.4:                                ; %next.502
    mov	x0, x20
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbnz	w0, LBB3_10
; %bb.5:                                ; %next.509
    ldr	x1, [x21]
    mov	x0, x20
    mov	x2, x19
    mov	w3, #8192                       ; =0x2000
    bl	_asmx_host_copy_stream
    cbnz	w0, LBB3_10
; %bb.6:                                ; %next.521
    mov	x0, x20
    bl	_fclose
    cbnz	w0, LBB3_10
; %bb.7:                                ; %next.526
    movi.2d	v0, #0000000000000000
    str	d0, [x21, #8]
    mov	x0, x21
    bl	_asmx_clear_defined
    add	x0, x21, #24
    mov	w1, #8                          ; =0x8
    bl	_asmx_symbols_discard
    add	x0, x21, #88
    mov	w1, #16                         ; =0x10
    bl	_asmx_symbols_discard
    add	x0, x21, #48
    bl	_asmx_host_graph_discard
    mov	w0, #0                          ; =0x0
    b	LBB3_11
LBB3_8:
    mov	w0, #1                          ; =0x1
    ret
LBB3_9:                                 ; %bb.graph_error
    dup.2d	v0, x0
Lloh50:
    adrp	x8, lCPI3_0@PAGE
Lloh51:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh52:
    adrp	x8, lCPI3_1@PAGE
Lloh53:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh54:
    adrp	x8, lCPI3_2@PAGE
Lloh55:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh56:
    adrp	x8, lCPI3_3@PAGE
Lloh57:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #128]
LBB3_10:
    mov	w0, #1                          ; =0x1
LBB3_11:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_function_define                ; @function_define
_function_define:
    .asciz	"define"

    .globl	_function_declare               ; @function_declare
_function_declare:
    .asciz	"declare"

    .globl	_function_void                  ; @function_void
_function_void:
    .asciz	"void"

    .globl	_function_empty                 ; @function_empty
_function_empty:
    .space	1

    .globl	_function_header                ; @function_header
_function_header:
    .asciz	"#b #c#d @#s("

    .globl	_function_parameter             ; @function_parameter
_function_parameter:
    .asciz	"#b#c %a.#s"

    .globl	_function_wide_parameter        ; @function_wide_parameter
_function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"

    .globl	_function_wide_result           ; @function_wide_result
_function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"

    .globl	_function_comma                 ; @function_comma
_function_comma:
    .asciz	", "

    .globl	_function_declaration_end       ; @function_declaration_end
_function_declaration_end:
    .asciz	")\n"

    .globl	_function_entry                 ; @function_entry
_function_entry:
    .asciz	") {\nentry:\n"

    .globl	_function_end                   ; @function_end
_function_end:
    .asciz	"}\n"

    .globl	_function_argument              ; @function_argument
_function_argument:
    .asciz	"%a.#s"

    .globl	_function_argument_store        ; @function_argument_store
_function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	_function_vector_return         ; @function_vector_return
_function_vector_return:
    .asciz	"  ret #b %out.#0\n"

    .globl	_function_vector_indirect       ; @function_vector_indirect
_function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"

.subsections_via_symbols
