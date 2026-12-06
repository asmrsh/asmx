    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_compile_ir
lCPI0_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI0_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI0_2:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI0_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_compile_ir
    .p2align	2
_asmx_compile_ir:                       ; @asmx_compile_ir
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #304
    stp	d9, d8, [sp, #192]              ; 16-byte Folded Spill
    stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 304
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
    mov	x24, x4
    mov	x25, x3
    mov	x23, x2
    mov	x27, x0
    mov	x21, #0                         ; =0x0
    ldp	x20, x19, [x2]
    ldp	x9, x10, [x2, #16]
    ldp	x11, x8, [x2, #32]
    stp	xzr, x11, [sp, #120]            ; 16-byte Folded Spill
    stp	x9, x8, [sp, #176]              ; 16-byte Folded Spill
    ldp	x9, x11, [x2, #48]
    stp	x9, x10, [sp, #136]             ; 16-byte Folded Spill
    ldp	x9, x10, [x2, #64]
    ldr	x8, [x1, #8]
    str	x8, [sp, #152]                  ; 8-byte Spill
    ldrb	w8, [x1, #72]
    str	w8, [sp, #116]                  ; 4-byte Spill
    ldrb	w8, [x1, #74]
    stp	x8, x9, [sp, #88]               ; 16-byte Folded Spill
    mov	x9, x20
    ldr	x8, [x9], #32
    stp	x10, x9, [sp, #72]              ; 16-byte Folded Spill
    stp	x8, x11, [sp, #160]             ; 16-byte Folded Spill
Lloh0:
    adrp	x8, _compiler_move@PAGE
Lloh1:
    add	x8, x8, _compiler_move@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
Lloh2:
    adrp	x8, lCPI0_0@PAGE
Lloh3:
    ldr	q2, [x8, lCPI0_0@PAGEOFF]
    str	q2, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh4:
    adrp	x8, lCPI0_1@PAGE
Lloh5:
    ldr	q3, [x8, lCPI0_1@PAGEOFF]
    str	q3, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v0, v0, v3
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    mov.b	v2[1], w8
    mov.b	v2[2], v0[0]
    mov.s	w8, v0[1]
    mov.b	v2[3], w8
    zip1.2s	v8, v1, v2
Lloh6:
    adrp	x8, _compiler_late_declare@PAGE
Lloh7:
    add	x8, x8, _compiler_late_declare@PAGEOFF
    str	x8, [sp, #104]                  ; 8-byte Spill
LBB0_1:                                 ; %bb.next_line
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x27
    mov	x1, x19
    mov	x2, #0                          ; =0x0
    mov	x3, x25
    mov	x4, x24
    bl	_asmx_host_tokenize
    cmn	x0, #1
    b.eq	LBB0_74
; %bb.2:                                ; %bb.next_line
                                        ;   in Loop: Header=BB0_1 Depth=1
    cbz	x0, LBB0_64
; %bb.3:                                ; %next.56
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x22, [x19, #792]
    ldr	x28, [x19, #24]
    mov	x0, x28
    bl	_asmx_directive_kind
    mov	x26, x0
    cbz	x21, LBB0_10
; %bb.4:                                ; %next.65
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #1
    b.eq	LBB0_9
; %bb.5:                                ; %next.65
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #2
    b.eq	LBB0_72
; %bb.6:                                ; %bb.statement
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x22, #2
    b.ne	LBB0_23
; %bb.7:                                ; %next.158
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x8, [x19, #32]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB0_23
LBB0_8:                                 ; %bb.control
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    add	x5, x23, #80
    mov	x1, x22
    mov	x2, x20
    ldr	x3, [sp, #184]                  ; 8-byte Reload
    ldr	x4, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_control
    b	LBB0_63
LBB0_9:                                 ; %next.73
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldurb	w1, [x23, #80]
    mov	x0, x20
    ldr	x2, [sp, #128]                  ; 8-byte Reload
    bl	_asmx_finish_function
    cbnz	w0, LBB0_67
LBB0_10:                                ; %bb.read_directive
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x22, #4
    b.lo	LBB0_74
; %bb.11:                               ; %next.88
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	x28, #0                         ; =0x0
    cmp	x26, #2
    b.le	LBB0_16
; %bb.12:                               ; %next.88
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #3
    b.eq	LBB0_29
; %bb.13:                               ; %next.88
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #4
    b.eq	LBB0_27
; %bb.14:                               ; %next.88
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #5
    b.ne	LBB0_74
; %bb.15:                               ; %bb.reserve
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	w28, #1                         ; =0x1
    b	LBB0_28
LBB0_16:                                ; %next.88
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #1
    b.eq	LBB0_19
; %bb.17:                               ; %next.88
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #2
    b.ne	LBB0_74
; %bb.18:                               ; %bb.declaration
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	x26, #0                         ; =0x0
    mov	w28, #1                         ; =0x1
LBB0_19:                                ; %bb.function
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    mov	x1, x22
    ldr	x2, [sp, #176]                  ; 8-byte Reload
    bl	_asmx_signature
    cbz	x0, LBB0_74
; %bb.20:                               ; %next.98
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldp	x0, x5, [sp, #176]              ; 16-byte Folded Reload
    mov	x1, x28
    mov	x2, x20
    ldp	x3, x4, [sp, #144]              ; 16-byte Folded Reload
    ldr	x6, [sp, #136]                  ; 8-byte Reload
    ldr	x7, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_begin_function
    cbnz	w0, LBB0_74
; %bb.21:                               ; %next.117
                                        ;   in Loop: Header=BB0_1 Depth=1
    movi.2d	v0, #0000000000000000
    ldr	x8, [sp, #176]                  ; 8-byte Reload
    ldr	x8, [x8, #8]
    str	x8, [sp, #120]                  ; 8-byte Spill
LBB0_22:                                ; %bb.next_line.backedge.sink.split
                                        ;   in Loop: Header=BB0_1 Depth=1
    stur	b0, [x23, #80]
    mov	x21, x26
    b	LBB0_1
LBB0_23:                                ; %bb.dispatch
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldurb	w8, [x23, #80]
    cbnz	w8, LBB0_69
; %bb.24:                               ; %next.174
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	x0, x28
    bl	_asmx_statement_kind
    sub	x8, x0, #1
    cmp	x8, #13
    b.hi	LBB0_56
; %bb.25:                               ; %next.174
                                        ;   in Loop: Header=BB0_1 Depth=1
Lloh8:
    adrp	x11, LJTI0_0@PAGE
Lloh9:
    add	x11, x11, LJTI0_0@PAGEOFF
    adr	x9, LBB0_8
    ldrb	w10, [x11, x8]
    add	x9, x9, x10, lsl #2
    br	x9
LBB0_26:                                ; %bb.call
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x0, #5
    cset	w2, eq
    ldp	x4, x8, [sp, #144]              ; 16-byte Folded Reload
    str	x8, [sp]
    add	x0, x19, #24
    mov	x1, x22
    mov	x3, x20
    ldr	x5, [sp, #184]                  ; 8-byte Reload
    ldr	x6, [sp, #136]                  ; 8-byte Reload
    ldr	x7, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_call
    mov	w21, #1                         ; =0x1
    cbz	w0, LBB0_1
    b	LBB0_80
LBB0_27:                                ; %bb.data
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	x28, #0                         ; =0x0
LBB0_28:                                ; %bb.initializer
                                        ;   in Loop: Header=BB0_1 Depth=1
Lloh10:
    adrp	x26, _compiler_global@PAGE
Lloh11:
    add	x26, x26, _compiler_global@PAGEOFF
    b	LBB0_30
LBB0_29:                                ;   in Loop: Header=BB0_1 Depth=1
Lloh12:
    adrp	x26, _compiler_constant@PAGE
Lloh13:
    add	x26, x26, _compiler_constant@PAGEOFF
LBB0_30:                                ; %bb.initializer
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [x19, #32]
    add	x3, x20, #104
    add	x4, x20, #120
    mov	w1, #-1                         ; =0xffffffff
    mov	w2, #1                          ; =0x1
    bl	_asmx_reference_function
    cbz	w0, LBB0_74
; %bb.31:                               ; %next.139
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x3, x19, #24
    ldr	x0, [sp, #160]                  ; 8-byte Reload
    mov	x1, x26
    mov	x2, x28
    mov	x4, x22
    ldr	x5, [sp, #184]                  ; 8-byte Reload
    bl	_asmx_emit_data
    cbz	w0, LBB0_1
    b	LBB0_74
LBB0_32:                                ; %bb.address
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  ; 4-byte Reload
    cbnz	w8, LBB0_34
; %bb.33:                               ; %bb.address
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x0, #12
    b.eq	LBB0_74
LBB0_34:                                ; %next.381
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x0, #12
    cset	w5, eq
    add	x0, x19, #24
    mov	x1, x22
    mov	x2, x20
    ldr	x3, [sp, #184]                  ; 8-byte Reload
    ldr	x4, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_address
    b	LBB0_63
LBB0_35:                                ; %bb.indirect
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  ; 4-byte Reload
    cbz	w8, LBB0_74
; %bb.36:                               ; %next.349
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x0, #11
    cset	w2, eq
    ldp	x4, x8, [sp, #144]              ; 16-byte Folded Reload
    str	x8, [sp]
    add	x0, x19, #24
    mov	x1, x22
    mov	x3, x20
    ldr	x5, [sp, #184]                  ; 8-byte Reload
    ldr	x6, [sp, #136]                  ; 8-byte Reload
    ldr	x7, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_indirect_call
    b	LBB0_63
LBB0_37:                                ; %bb.fence
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  ; 4-byte Reload
    cbz	w8, LBB0_74
; %bb.38:                               ; %next.461
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    mov	x1, x22
    mov	x2, x20
    ldr	x3, [sp, #184]                  ; 8-byte Reload
    bl	_asmx_emit_fence
    b	LBB0_63
LBB0_39:                                ; %bb.trap_if
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  ; 4-byte Reload
    cbz	w8, LBB0_74
; %bb.40:                               ; %next.474
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    mov	x1, x22
    mov	x2, x20
    ldr	x3, [sp, #184]                  ; 8-byte Reload
    ldr	x4, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_trap_if
    b	LBB0_63
LBB0_41:                                ; %bb.os
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldp	x9, x8, [sp, #88]               ; 16-byte Folded Reload
    stp	x8, x9, [sp]
    add	x0, x19, #24
    mov	x1, x22
    mov	x2, x20
    ldp	x5, x3, [sp, #136]              ; 16-byte Folded Reload
    ldr	x4, [sp, #184]                  ; 8-byte Reload
    ldr	x6, [sp, #168]                  ; 8-byte Reload
    ldr	x7, [sp, #152]                  ; 8-byte Reload
    bl	_asmx_emit_os
    mov	w21, #1                         ; =0x1
    cbz	w0, LBB0_1
; %bb.42:                               ; %bb.os
                                        ;   in Loop: Header=BB0_1 Depth=1
    movi.8b	v0, #2
    mov	w26, #1                         ; =0x1
    cmp	w0, #2
    b.eq	LBB0_22
    b	LBB0_74
LBB0_43:                                ; %bb.kill
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  ; 4-byte Reload
    cbz	w8, LBB0_74
; %bb.44:                               ; %bb.kill
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x22, #2
    b.eq	LBB0_55
    b	LBB0_74
LBB0_45:                                ; %bb.return
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	w8, #1                          ; =0x1
    sturb	w8, [x23, #80]
    ldr	x2, [sp, #120]                  ; 8-byte Reload
    cmp	x2, #6
    b.ls	LBB0_62
; %bb.46:                               ; %bb.vector_return
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x22, #2
    b.ne	LBB0_74
; %bb.47:                               ; %next.255
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [x19, #32]
    ldr	x1, [sp, #120]                  ; 8-byte Reload
    mov	x2, x20
    ldp	x3, x4, [sp, #144]              ; 16-byte Folded Reload
    ldr	x5, [sp, #184]                  ; 8-byte Reload
    ldr	x6, [sp, #136]                  ; 8-byte Reload
    ldr	x7, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_vector_return
    b	LBB0_63
LBB0_48:                                ; %bb.atomic
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  ; 4-byte Reload
    cbz	w8, LBB0_74
; %bb.49:                               ; %next.446
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    mov	x1, x22
    mov	x2, x20
    ldr	x3, [sp, #184]                  ; 8-byte Reload
    ldr	x4, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_atomic
    b	LBB0_63
LBB0_50:                                ; %bb.stack_copy
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  ; 4-byte Reload
    cbz	w8, LBB0_74
; %bb.51:                               ; %bb.stack_copy
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x22, #4
    b.ne	LBB0_74
; %bb.52:                               ; %next.419
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x8, [x19, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB0_74
; %bb.53:                               ; %next.427
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [x19, #48]
    ldr	x1, [sp, #80]                   ; 8-byte Reload
    bl	_asmx_symbols_find
    cbz	x0, LBB0_55
; %bb.54:                               ; %next.440
                                        ;   in Loop: Header=BB0_1 Depth=1
    stur	d8, [x19, #24]
    b	LBB0_61
LBB0_55:                                ; %bb.kill_register
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [x19, #32]
    mov	x1, x20
    ldr	x2, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_kill_register
    mov	w21, #1                         ; =0x1
    cbnz	x0, LBB0_1
    b	LBB0_74
LBB0_56:                                ; %bb.scalar
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	x22, #4
    b.lo	LBB0_74
; %bb.57:                               ; %next.182
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldr	x8, [x19, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB0_74
; %bb.58:                               ; %next.190
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	x0, x28
    mov	w1, #46                         ; =0x2e
    bl	_strchr
    cbz	x0, LBB0_61
; %bb.59:                               ; %next.196
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    mov	x1, x22
    mov	x2, x20
    ldr	x3, [sp, #184]                  ; 8-byte Reload
    ldr	x4, [sp, #168]                  ; 8-byte Reload
    ldr	x5, [sp, #72]                   ; 8-byte Reload
    bl	_asmx_emit_float
    mov	w21, #1                         ; =0x1
    cbz	w0, LBB0_1
; %bb.60:                               ; %next.196
                                        ;   in Loop: Header=BB0_1 Depth=1
    cmp	w0, #2
    b.ne	LBB0_74
LBB0_61:                                ; %bb.integer
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    mov	x1, x22
    mov	x2, x20
    ldr	x3, [sp, #184]                  ; 8-byte Reload
    ldr	x4, [sp, #168]                  ; 8-byte Reload
    ldr	x5, [sp, #152]                  ; 8-byte Reload
    bl	_asmx_emit_scalar
    b	LBB0_63
LBB0_62:                                ; %next.236
                                        ;   in Loop: Header=BB0_1 Depth=1
    add	x0, x19, #24
    mov	x1, x22
    mov	x3, x20
    ldr	x4, [sp, #184]                  ; 8-byte Reload
    ldr	x5, [sp, #168]                  ; 8-byte Reload
    bl	_asmx_emit_scalar_return
LBB0_63:                                ; %next.461
                                        ;   in Loop: Header=BB0_1 Depth=1
    mov	w21, #1                         ; =0x1
    cbz	w0, LBB0_1
    b	LBB0_74
LBB0_64:                                ; %bb.eof
    cbz	x21, LBB0_74
; %bb.65:                               ; %next.489
    ldur	x8, [x20, #120]
    cbnz	x8, LBB0_74
; %bb.66:                               ; %next.493
    ldurb	w1, [x23, #80]
    mov	x0, x20
    ldr	x2, [sp, #128]                  ; 8-byte Reload
    bl	_asmx_finish_function
    cbz	w0, LBB0_75
LBB0_67:                                ; %bb.graph_error
    ldr	x8, [x20, #128]
    cbz	x8, LBB0_74
; %bb.68:
Lloh14:
    adrp	x9, _compiler_undefined@PAGE
Lloh15:
    add	x9, x9, _compiler_undefined@PAGEOFF
    b	LBB0_71
LBB0_69:                                ; %bb.dispatch
    cmp	w8, #2
    b.ne	LBB0_74
; %bb.70:
    mov	x8, #0                          ; =0x0
Lloh16:
    adrp	x9, _compiler_after_exit@PAGE
Lloh17:
    add	x9, x9, _compiler_after_exit@PAGEOFF
LBB0_71:                                ; %bb.diagnostic
    str	x9, [sp, #104]                  ; 8-byte Spill
    ldr	w9, [sp, #116]                  ; 4-byte Reload
    cbnz	w9, LBB0_74
    b	LBB0_73
LBB0_72:
    mov	x8, #0                          ; =0x0
    ldr	w9, [sp, #116]                  ; 4-byte Reload
    cbnz	w9, LBB0_74
LBB0_73:                                ; %next.561
    dup.2d	v0, x8
Lloh18:
    adrp	x8, lCPI0_2@PAGE
Lloh19:
    ldr	q1, [x8, lCPI0_2@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh20:
    adrp	x8, lCPI0_3@PAGE
Lloh21:
    ldr	q3, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v4, v0, v3
    ldp	q7, q6, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v5, v0, v7
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v0, v5
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    ldp	x8, x9, [sp, #96]               ; 16-byte Folded Reload
    dup.2d	v2, x9
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v7
    ushl.2d	v2, v2, v6
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x8, #104]
LBB0_74:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #192]              ; 16-byte Folded Reload
    add	sp, sp, #304
    ret
LBB0_75:                                ; %next.504
    ldr	x8, [sp, #72]                   ; 8-byte Reload
    ldr	x1, [x8]
    ldr	x0, [sp, #160]                  ; 8-byte Reload
    ldr	x2, [sp, #184]                  ; 8-byte Reload
    bl	_asmx_declare_float
    cbnz	w0, LBB0_74
; %bb.76:                               ; %next.515
    ldr	x1, [x20, #160]
    ldr	x0, [sp, #160]                  ; 8-byte Reload
    ldr	x2, [sp, #184]                  ; 8-byte Reload
    bl	_asmx_declare_atomics
    cbnz	w0, LBB0_74
; %bb.77:                               ; %next.526
    ldr	x8, [x20, #168]
    cbz	x8, LBB0_79
; %bb.78:                               ; %next.530
Lloh22:
    adrp	x0, _compiler_trap@PAGE
Lloh23:
    add	x0, x0, _compiler_trap@PAGEOFF
    ldr	x1, [sp, #160]                  ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB0_74
LBB0_79:                                ; %bb.declare_os
    mov	x0, x20
    ldr	x1, [sp, #96]                   ; 8-byte Reload
    ldr	x2, [sp, #184]                  ; 8-byte Reload
    ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #192]              ; 16-byte Folded Reload
    add	sp, sp, #304
    b	_asmx_declare_os
LBB0_80:                                ; %bb.call
    cmp	w0, #2
    b.ne	LBB0_74
; %bb.81:                               ; %bb.call_error
    ldr	x8, [x20, #128]
Lloh24:
    adrp	x9, _compiler_bad_call@PAGE
Lloh25:
    add	x9, x9, _compiler_bad_call@PAGEOFF
    b	LBB0_71
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .cfi_endproc
    .section	__TEXT,__const
LJTI0_0:
    .byte	(LBB0_45-LBB0_8)>>2
    .byte	(LBB0_8-LBB0_8)>>2
    .byte	(LBB0_41-LBB0_8)>>2
    .byte	(LBB0_26-LBB0_8)>>2
    .byte	(LBB0_26-LBB0_8)>>2
    .byte	(LBB0_32-LBB0_8)>>2
    .byte	(LBB0_43-LBB0_8)>>2
    .byte	(LBB0_48-LBB0_8)>>2
    .byte	(LBB0_37-LBB0_8)>>2
    .byte	(LBB0_35-LBB0_8)>>2
    .byte	(LBB0_35-LBB0_8)>>2
    .byte	(LBB0_32-LBB0_8)>>2
    .byte	(LBB0_39-LBB0_8)>>2
    .byte	(LBB0_50-LBB0_8)>>2
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_compile_source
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
    .globl	_asmx_compile_source
    .p2align	2
_asmx_compile_source:                   ; @asmx_compile_source
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #192
    stp	x28, x27, [sp, #96]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #112]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 192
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
    mov	x20, x4
    mov	x23, x3
    mov	x21, x2
    mov	x22, x1
    mov	x28, x0
    ldp	x24, x25, [x2]
    ldp	x9, x8, [x2, #16]
    str	x8, [sp]                        ; 8-byte Spill
    ldp	x27, x26, [x2, #40]
    ldr	x8, [x2, #88]
    stp	x9, x8, [sp, #16]               ; 16-byte Folded Spill
    dup.2d	v0, x1
Lloh26:
    adrp	x8, lCPI1_0@PAGE
Lloh27:
    ldr	q4, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh28:
    adrp	x8, lCPI1_1@PAGE
Lloh29:
    ldr	q5, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh30:
    adrp	x8, lCPI1_2@PAGE
Lloh31:
    ldr	q6, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh32:
    adrp	x8, lCPI1_3@PAGE
Lloh33:
    ldr	q7, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x3
    stp	q7, q6, [sp, #32]               ; 32-byte Folded Spill
    ushl.2d	v2, v1, v6
    ushl.2d	v3, v1, v7
    uzp1.4s	v2, v3, v2
    stp	q5, q4, [sp, #64]               ; 32-byte Folded Spill
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    uzp1.4s	v1, v1, v3
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x24, #136]
    bl	_tmpfile
    cbz	x0, LBB1_3
; %bb.1:                                ; %next.597
    str	x0, [sp, #8]                    ; 8-byte Spill
    dup.2d	v0, x0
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
    str	d0, [x24]
    ldrb	w8, [x22, #72]
    cbz	w8, LBB1_4
; %bb.2:                                ; %bb.lift
    mov	x0, x28
    mov	x1, x22
    mov	x2, x23
    mov	x3, x21
    mov	x4, x20
    mov	x5, x19
    bl	_asmx_lift_native
    b	LBB1_5
LBB1_3:                                 ; %bb.close_input
    mov	x0, x28
    b	LBB1_10
LBB1_4:                                 ; %next.604
    mov	x0, x28
    mov	x1, x25
    mov	x2, x26
    mov	x3, x27
    mov	x4, x20
    mov	x5, x19
    bl	_asmx_host_vector_source
LBB1_5:                                 ; %bb.prepared
    mov	x23, x0
    mov	x0, x28
    bl	_fclose
    cbz	x23, LBB1_11
; %bb.6:                                ; %next.635
    add	x3, x24, #112
    mov	x0, x23
    mov	x1, x25
    ldp	x2, x25, [sp, #16]              ; 16-byte Folded Reload
    mov	x4, x25
    mov	x5, x20
    mov	x6, x19
    bl	_asmx_collect_contracts
    cbnz	w0, LBB1_9
; %bb.7:                                ; %next.654
    mov	x0, x22
    mov	x1, x25
    ldr	x2, [sp]                        ; 8-byte Reload
    bl	_asmx_configure_vectors
    cbnz	w0, LBB1_9
; %bb.8:                                ; %next.663
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    bl	_asmx_compile_ir
    cbz	w0, LBB1_13
LBB1_9:                                 ; %next.688
    ldr	x0, [sp, #8]                    ; 8-byte Reload
    bl	_fclose
    movi.2d	v0, #0000000000000000
    str	d0, [x24]
    mov	x0, x23
LBB1_10:                                ; %common.ret
    bl	_fclose
    mov	x0, #0                          ; =0x0
    b	LBB1_12
LBB1_11:                                ; %bb.invalid.critedge
    ldr	x0, [sp, #8]                    ; 8-byte Reload
    bl	_fclose
    mov	x0, #0                          ; =0x0
    movi.2d	v0, #0000000000000000
    str	d0, [x24]
LBB1_12:                                ; %common.ret
    ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
    add	sp, sp, #192
    ret
LBB1_13:                                ; %next.676
    mov	x0, x23
    bl	_fclose
    ldr	x0, [sp, #8]                    ; 8-byte Reload
    b	LBB1_12
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_compiler_constant              ; @compiler_constant
_compiler_constant:
    .asciz	"constant"

    .globl	_compiler_global                ; @compiler_global
_compiler_global:
    .asciz	"global"

    .globl	_compiler_after_exit            ; @compiler_after_exit
_compiler_after_exit:
    .asciz	"asmx: instruction after os_exit\n"

    .globl	_compiler_late_declare          ; @compiler_late_declare
_compiler_late_declare:
    .asciz	"asmx: .extern must precede functions\n"

    .globl	_compiler_bad_call              ; @compiler_bad_call
_compiler_bad_call:
    .asciz	"asmx: invalid call to #s\n"

    .globl	_compiler_undefined             ; @compiler_undefined
_compiler_undefined:
    .asciz	"asmx: undefined register #s\n"

    .globl	_compiler_trap                  ; @compiler_trap
_compiler_trap:
    .asciz	"declare void @llvm.trap()\n"

    .globl	_compiler_move                  ; @compiler_move
_compiler_move:
    .asciz	"mov"

.subsections_via_symbols
