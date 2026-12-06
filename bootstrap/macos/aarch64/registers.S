    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function compiler_register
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
    .globl	_compiler_register
    .p2align	2
_compiler_register:                     ; @compiler_register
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
    mov	x19, x2
    mov	x20, x1
    mov	x22, x0
    bl	_asmx_is_identifier
    cbz	x0, LBB0_7
; %bb.1:                                ; %next.7
    add	x1, x20, #24
    mov	x0, x22
    bl	_asmx_symbols_find
    cbz	x0, LBB0_3
; %bb.2:                                ; %bb.found
    ldr	x0, [x0]
    b	LBB0_8
LBB0_3:                                 ; %next.16
    mov	x0, x22
    bl	_strlen
    mov	x23, x0
    add	x0, x0, #9
    bl	_malloc
    cbz	x0, LBB0_7
; %bb.4:                                ; %next.28
    mov	x21, x0
    add	x24, x0, #8
    add	x0, x0, #8
    add	x2, x23, #1
    mov	x1, x22
    bl	_memcpy
    add	x0, x21, #8
    add	x1, x20, #24
    bl	_asmx_symbols_insert
    cbz	x0, LBB0_6
; %bb.5:                                ; %next.44
    ldr	x8, [x20, #48]
    dup.2d	v0, x8
Lloh0:
    adrp	x9, lCPI0_0@PAGE
Lloh1:
    ldr	q1, [x9, lCPI0_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh2:
    adrp	x9, lCPI0_1@PAGE
Lloh3:
    ldr	q3, [x9, lCPI0_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh4:
    adrp	x9, lCPI0_2@PAGE
Lloh5:
    ldr	q5, [x9, lCPI0_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh6:
    adrp	x9, lCPI0_3@PAGE
Lloh7:
    ldr	q7, [x9, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x21]
    add	x8, x8, #1
    dup.2d	v0, x8
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #48]
Lloh8:
    adrp	x1, _new_register_ir@PAGE
Lloh9:
    add	x1, x1, _new_register_ir@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x24
    bl	_asmx_render
    ldr	x1, [x20]
    mov	x0, x19
    bl	_fputs
    mov	x8, x0
    mov	x0, x24
    cmn	w8, #1
    b.ne	LBB0_8
    b	LBB0_7
LBB0_6:                                 ; %bb.free_key
    mov	x0, x21
    bl	_free
LBB0_7:                                 ; %bb.invalid
    mov	x0, #0                          ; =0x0
LBB0_8:                                 ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_write_register            ; -- Begin function asmx_write_register
    .p2align	2
_asmx_write_register:                   ; @asmx_write_register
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
    bl	_compiler_register
    cbz	x0, LBB1_2
; %bb.1:                                ; %next.98
    mov	x20, x0
    add	x1, x19, #32
    bl	_asmx_symbols_find
    cbz	x0, LBB1_3
LBB1_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB1_3:                                 ; %next.107
    add	x1, x19, #32
    mov	x0, x20
    bl	_asmx_symbols_insert
    cbz	x0, LBB1_2
; %bb.4:                                ; %next.114
    add	x1, x19, #40
    mov	x0, x20
    bl	_asmx_symbols_remove
    ldur	x0, [x20, #-8]
    add	x2, x19, #48
    mov	x1, #0                          ; =0x0
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_host_graph_effect
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_kill_register             ; -- Begin function asmx_kill_register
    .p2align	2
_asmx_kill_register:                    ; @asmx_kill_register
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
    bl	_compiler_register
    cbz	x0, LBB2_3
; %bb.1:                                ; %next.149
    mov	x20, x0
    add	x1, x19, #32
    bl	_asmx_symbols_remove
    add	x1, x19, #40
    mov	x0, x20
    bl	_asmx_symbols_insert
    cbz	x0, LBB2_3
; %bb.2:                                ; %next.164
    ldur	x0, [x20, #-8]
    add	x2, x19, #48
    mov	w1, #1                          ; =0x1
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_host_graph_effect
LBB2_3:                                 ; %common.ret
    mov	x0, #0                          ; =0x0
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_read_operand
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
    .globl	_asmx_read_operand
    .p2align	2
_asmx_read_operand:                     ; @asmx_read_operand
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
    mov	x21, x3
    mov	x22, x2
    mov	x19, x1
    mov	x23, x0
    add	x20, x3, #2, lsl #12            ; =8192
    add	x1, x3, #2, lsl #12             ; =8192
    bl	_asmx_literal
    cbz	x0, LBB3_2
; %bb.1:                                ; %bb.literal_value
    ldr	x1, [x20]
    mov	x0, x19
    bl	_asmx_append_integer
    mov	x8, x0
    mov	w0, #0                          ; =0x0
    strb	wzr, [x8]
    b	LBB3_10
LBB3_2:                                 ; %next.192
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    bl	_compiler_register
    cbz	x0, LBB3_9
; %bb.3:                                ; %next.201
    mov	x24, x0
    add	x1, x22, #32
    mov	x0, x23
    bl	_asmx_symbols_find
    adrp	x28, lCPI3_0@PAGE
    adrp	x27, lCPI3_1@PAGE
    adrp	x26, lCPI3_2@PAGE
    adrp	x25, lCPI3_3@PAGE
    cbnz	x0, LBB3_7
; %bb.4:                                ; %next.210
    add	x1, x22, #40
    mov	x0, x23
    bl	_asmx_symbols_find
    cbz	x0, LBB3_6
; %bb.5:                                ; %next.219
    ldr	x8, [x22, #80]
    dup.2d	v0, x24
    ldr	q1, [x28, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
    ldr	q2, [x27, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
    ldr	q3, [x26, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
    ldr	q4, [x25, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, #48]
    b	LBB3_7
LBB3_6:                                 ; %bb.require_register
    ldur	x0, [x24, #-8]
    add	x2, x22, #48
    mov	x1, x24
    bl	_asmx_host_graph_read
    cbz	x0, LBB3_9
LBB3_7:                                 ; %bb.emit_read
    ldr	x8, [x22, #16]
    add	x9, x8, #1
    dup.2d	v0, x9
    ldr	q1, [x28, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
    ldr	q3, [x27, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
    ldr	q5, [x26, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v0, v5
    ldr	q7, [x25, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x22, #16]
    dup.2d	v0, x8
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #8192]
Lloh10:
    adrp	x1, _read_register_ir@PAGE
Lloh11:
    add	x1, x1, _read_register_ir@PAGEOFF
    add	x2, x21, #2, lsl #12            ; =8192
    mov	x0, x21
    mov	x3, x23
    bl	_asmx_render
    ldr	x1, [x22, #8]
    mov	x0, x21
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB3_9
; %bb.8:                                ; %next.270
Lloh12:
    adrp	x1, _temporary_ir@PAGE
Lloh13:
    add	x1, x1, _temporary_ir@PAGEOFF
    mov	x0, x19
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w0, #0                          ; =0x0
    b	LBB3_10
LBB3_9:
    mov	w0, #1                          ; =0x1
LBB3_10:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_clear_defined             ; -- Begin function asmx_clear_defined
    .p2align	2
_asmx_clear_defined:                    ; @asmx_clear_defined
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
    add	x0, x0, #32
    mov	x1, #-1                         ; =0xffffffffffffffff
    bl	_asmx_symbols_discard
    add	x0, x19, #40
    mov	x1, #-1                         ; =0xffffffffffffffff
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_symbols_discard
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_new_register_ir                ; @new_register_ir
_new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"

    .globl	_read_register_ir               ; @read_register_ir
_read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"

    .globl	_temporary_ir                   ; @temporary_ir
_temporary_ir:
    .asciz	"%t.#0"

.subsections_via_symbols
