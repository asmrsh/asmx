    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_trap_if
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
    .globl	_asmx_emit_trap_if
    .p2align	2
_asmx_emit_trap_if:                     ; @asmx_emit_trap_if
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #2
    b.ne	LBB0_3
; %bb.1:                                ; %next.8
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
    mov	x19, x3
    mov	x20, x2
    mov	w8, #8224                       ; =0x2020
    add	x21, x3, x8
    ldr	x0, [x0, #8]
    mov	x1, x21
    mov	x3, x4
    bl	_asmx_read_operand
    cbz	w0, LBB0_4
; %bb.2:
    mov	w0, #1                          ; =0x1
    b	LBB0_5
LBB0_3:
    mov	w0, #1                          ; =0x1
    ret
LBB0_4:                                 ; %next.25
    ldr	x8, [x20, #16]
    add	x9, x8, #1
    dup.2d	v0, x9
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
    str	d0, [x20, #16]
    mov	w9, #1                          ; =0x1
    str	x9, [x20, #168]
    dup.2d	v0, x8
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
    dup.2d	v0, x21
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
Lloh8:
    adrp	x1, _ir_trap_branch@PAGE
Lloh9:
    add	x1, x1, _ir_trap_branch@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldr	x1, [x20, #8]
    mov	x0, x19
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
LBB0_5:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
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
    .globl	_control_target                 ; -- Begin function control_target
    .p2align	2
_control_target:                        ; @control_target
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
    add	x2, x1, #88
    add	x3, x1, #96
    add	x4, x1, #48
    mov	w1, #0                          ; =0x0
    bl	_asmx_reference_label
    cbz	x0, LBB1_2
; %bb.1:                                ; %next.81
    add	x2, x19, #48
    mov	w1, #16                         ; =0x10
    bl	_asmx_host_graph_item
LBB1_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_control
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
    .globl	_asmx_emit_control
    .p2align	2
_asmx_emit_control:                     ; @asmx_emit_control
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
    mov	x22, x5
    mov	x27, x4
    mov	x19, x3
    mov	x21, x2
    mov	x24, x1
    mov	x23, x0
    ldr	x25, [x0]
    ldr	x20, [x2, #8]
    add	x28, x3, #2, lsl #12            ; =8192
    cmp	x1, #2
    b.ne	LBB2_8
; %bb.1:                                ; %next.110
    ldr	x8, [x23, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB2_9
; %bb.2:                                ; %bb.label
    add	x2, x21, #88
    add	x3, x21, #96
    add	x4, x21, #48
    mov	x0, x25
    mov	w1, #1                          ; =0x1
    bl	_asmx_reference_label
    cbz	x0, LBB2_30
; %bb.3:                                ; %next.166
    mov	x8, x0
    ldrb	w9, [x22]
    mov	x0, x19
    cbnz	w9, LBB2_6
; %bb.4:                                ; %next.171
    add	x2, x21, #48
    mov	x23, x8
    mov	x0, x8
    mov	w1, #16                         ; =0x10
    bl	_asmx_host_graph_item
    cbz	x0, LBB2_30
; %bb.5:                                ; %next.179
Lloh10:
    adrp	x1, _ir_jump@PAGE
Lloh11:
    add	x1, x1, _ir_jump@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x25
    bl	_asmx_render
    mov	x8, x23
LBB2_6:                                 ; %bb.bind_label
    dup.2d	v0, x8
Lloh12:
    adrp	x8, lCPI2_0@PAGE
Lloh13:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh14:
    adrp	x8, lCPI2_1@PAGE
Lloh15:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh16:
    adrp	x8, lCPI2_2@PAGE
Lloh17:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh18:
    adrp	x8, lCPI2_3@PAGE
Lloh19:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #80]
Lloh20:
    adrp	x1, _ir_label@PAGE
Lloh21:
    add	x1, x1, _ir_label@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x25
    bl	_asmx_render
    strb	wzr, [x22]
LBB2_7:                                 ; %bb.write
    mov	x0, x21
    bl	_asmx_clear_defined
    b	LBB2_13
LBB2_8:                                 ; %bb.classify.thread
Lloh22:
    adrp	x1, _control_jump@PAGE
Lloh23:
    add	x1, x1, _control_jump@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbnz	x0, LBB2_30
    b	LBB2_14
LBB2_9:                                 ; %bb.classify
Lloh24:
    adrp	x1, _control_jump@PAGE
Lloh25:
    add	x1, x1, _control_jump@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB2_14
; %bb.10:                               ; %next.210
    ldr	x23, [x23, #8]
    add	x2, x21, #88
    add	x3, x21, #96
    add	x4, x21, #48
    mov	x0, x23
    mov	w1, #0                          ; =0x0
    bl	_asmx_reference_label
    cbz	x0, LBB2_30
; %bb.11:                               ; %control_target.exit
    add	x2, x21, #48
    mov	w1, #16                         ; =0x10
    bl	_asmx_host_graph_item
    mov	x8, x0
    mov	w0, #1                          ; =0x1
    cbz	x8, LBB2_31
; %bb.12:                               ; %next.219
Lloh26:
    adrp	x1, _ir_jump@PAGE
Lloh27:
    add	x1, x1, _ir_jump@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	w21, #1                         ; =0x1
    mov	x0, x19
    mov	x3, x23
    bl	_asmx_render
    strb	w21, [x22]
LBB2_13:                                ; %bb.write
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB2_31
LBB2_14:                                ; %next.126
    mov	w8, #8224                       ; =0x2020
    add	x26, x19, x8
Lloh28:
    adrp	x1, _control_branch@PAGE
Lloh29:
    add	x1, x1, _control_branch@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbnz	x0, LBB2_16
; %bb.15:                               ; %next.134
Lloh30:
    adrp	x1, _control_branch_zero@PAGE
Lloh31:
    add	x1, x1, _control_branch_zero@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB2_24
LBB2_16:                                ; %bb.branch
    cmp	x24, #4
    b.ne	LBB2_30
; %bb.17:                               ; %next.235
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_30
; %bb.18:                               ; %next.243
    ldr	x22, [x23, #24]
    add	x2, x21, #88
    add	x3, x21, #96
    add	x4, x21, #48
    mov	x0, x22
    mov	w1, #0                          ; =0x0
    bl	_asmx_reference_label
    cbz	x0, LBB2_30
; %bb.19:                               ; %control_target.exit172
    add	x2, x21, #48
    mov	w1, #16                         ; =0x10
    bl	_asmx_host_graph_item
    cbz	x0, LBB2_30
; %bb.20:                               ; %next.252
    ldr	x0, [x23, #8]
    mov	x1, x26
    mov	x2, x21
    mov	x3, x27
    bl	_asmx_read_operand
    cbnz	w0, LBB2_30
; %bb.21:                               ; %next.265
    ldr	x23, [x21, #16]
    add	x8, x23, #1
    dup.2d	v0, x8
Lloh32:
    adrp	x8, lCPI2_0@PAGE
Lloh33:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    str	q1, [sp, #96]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh34:
    adrp	x8, lCPI2_1@PAGE
Lloh35:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    str	q2, [sp, #80]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh36:
    adrp	x8, lCPI2_2@PAGE
Lloh37:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    str	q3, [sp, #64]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh38:
    adrp	x8, lCPI2_3@PAGE
Lloh39:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    str	q4, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #16]
Lloh40:
    adrp	x1, _control_branch_zero@PAGE
Lloh41:
    add	x1, x1, _control_branch_zero@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    dup.2d	v0, x23
    ldp	q5, q4, [sp, #80]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
Lloh42:
    adrp	x8, _ir_branch_zero@PAGE
Lloh43:
    add	x8, x8, _ir_branch_zero@PAGEOFF
Lloh44:
    adrp	x9, _ir_branch_nonzero@PAGE
Lloh45:
    add	x9, x9, _ir_branch_nonzero@PAGEOFF
    str	d0, [x19, #8192]
    cmp	x0, #0
    csel	x8, x9, x8, eq
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    dup.2d	v0, x26
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8208]
    dup.2d	v0, x22
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh46:
    adrp	x1, _ir_branch@PAGE
Lloh47:
    add	x1, x1, _ir_branch@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x0, x21, #48
    bl	_asmx_host_graph_block
    cbz	x0, LBB2_30
; %bb.22:                               ; %next.310
    mov	x22, x0
    add	x2, x21, #48
    mov	w1, #16                         ; =0x10
    bl	_asmx_host_graph_item
    cbz	x0, LBB2_30
; %bb.23:                               ; %next.318
    dup.2d	v0, x22
    ldp	q2, q1, [sp, #80]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #80]
    b	LBB2_7
LBB2_24:                                ; %next.142
Lloh48:
    adrp	x1, _control_switch@PAGE
Lloh49:
    add	x1, x1, _control_switch@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    mov	x8, x0
    mov	w0, #1                          ; =0x1
    tst	x24, #0x3
    b.ne	LBB2_31
; %bb.25:                               ; %next.142
    cmp	x24, #4
    b.lo	LBB2_31
; %bb.26:                               ; %next.142
    cbz	x8, LBB2_31
; %bb.27:                               ; %next.331
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_31
; %bb.28:                               ; %next.339
    ldr	x25, [x23, #24]
    mov	x0, x25
    mov	x1, x21
    bl	_control_target
    cbz	x0, LBB2_30
; %bb.29:                               ; %next.348
    ldr	x0, [x23, #8]
    mov	x1, x26
    mov	x2, x21
    mov	x3, x27
    bl	_asmx_read_operand
    cbz	w0, LBB2_32
LBB2_30:
    mov	w0, #1                          ; =0x1
LBB2_31:                                ; %common.ret
    ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
    add	sp, sp, #208
    ret
LBB2_32:                                ; %next.361
    dup.2d	v0, x26
Lloh50:
    adrp	x8, lCPI2_0@PAGE
Lloh51:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    str	q1, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh52:
    adrp	x8, lCPI2_1@PAGE
Lloh53:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    str	q2, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh54:
    adrp	x8, lCPI2_2@PAGE
Lloh55:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    str	q3, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh56:
    adrp	x8, lCPI2_3@PAGE
Lloh57:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    str	q4, [sp]                        ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
Lloh58:
    adrp	x1, _ir_switch_header@PAGE
Lloh59:
    add	x1, x1, _ir_switch_header@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x25
    bl	_asmx_render
    cmp	x24, #5
    b.lo	LBB2_43
; %bb.33:                               ; %next.381.lr.ph
    mov	x27, #0                         ; =0x0
    mov	w8, #8256                       ; =0x2040
    add	x25, x19, x8
    mov	w9, #4                          ; =0x4
    b	LBB2_35
LBB2_34:                                ; %bb.new_case
                                        ;   in Loop: Header=BB2_35 Depth=1
    dup.2d	v0, x8
    ldp	q2, q1, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x28]
    add	x2, x19, #2, lsl #12            ; =8192
Lloh60:
    adrp	x1, _ir_switch_case@PAGE
Lloh61:
    add	x1, x1, _ir_switch_case@PAGEOFF
    ldr	x3, [sp, #64]                   ; 8-byte Reload
    bl	_asmx_render
    add	x27, x27, #8
    ldr	x9, [sp, #80]                   ; 8-byte Reload
    add	x9, x9, #4
    cmp	x9, x24
    b.hs	LBB2_43
LBB2_35:                                ; %next.381
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_41 Depth 2
    add	x10, x23, x9, lsl #3
    ldr	x8, [x10]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_30
; %bb.36:                               ; %next.394
                                        ;   in Loop: Header=BB2_35 Depth=1
    str	x9, [sp, #80]                   ; 8-byte Spill
    str	x0, [sp, #96]                   ; 8-byte Spill
    ldr	x8, [x10, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_30
; %bb.37:                               ; %next.402
                                        ;   in Loop: Header=BB2_35 Depth=1
    mov	x26, x10
    ldr	x0, [x10, #24]
    str	x0, [sp, #64]                   ; 8-byte Spill
    mov	x1, x21
    bl	_control_target
    cbz	x0, LBB2_30
; %bb.38:                               ; %next.411
                                        ;   in Loop: Header=BB2_35 Depth=1
    ldr	x0, [x26, #8]
    add	x1, x27, x25
    bl	_asmx_literal
    cbz	x0, LBB2_30
; %bb.39:                               ; %next.423
                                        ;   in Loop: Header=BB2_35 Depth=1
    ldr	x8, [x27, x25]
    ldr	x0, [sp, #96]                   ; 8-byte Reload
    cbz	x27, LBB2_34
; %bb.40:                               ; %next.430.preheader
                                        ;   in Loop: Header=BB2_35 Depth=1
    mov	x9, #0                          ; =0x0
LBB2_41:                                ; %next.430
                                        ;   Parent Loop BB2_35 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x10, [x25, x9]
    cmp	x10, x8
    b.eq	LBB2_30
; %bb.42:                               ; %bb.duplicate
                                        ;   in Loop: Header=BB2_41 Depth=2
    add	x9, x9, #8
    cmp	x9, x27
    b.lo	LBB2_41
    b	LBB2_34
LBB2_43:                                ; %bb.close_switch
Lloh62:
    adrp	x1, _ir_switch_end@PAGE
Lloh63:
    add	x1, x1, _ir_switch_end@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w8, #1                          ; =0x1
    strb	w8, [x22]
    b	LBB2_13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_control_jump                   ; @control_jump
_control_jump:
    .asciz	"jmp"

    .globl	_control_branch                 ; @control_branch
_control_branch:
    .asciz	"br"

    .globl	_control_branch_zero            ; @control_branch_zero
_control_branch_zero:
    .asciz	"brz"

    .globl	_control_switch                 ; @control_switch
_control_switch:
    .asciz	"switch"

    .globl	_ir_jump                        ; @ir_jump
_ir_jump:
    .asciz	"  br label %bb.#s\n"

    .globl	_ir_label                       ; @ir_label
_ir_label:
    .asciz	"bb.#s:\n"

    .globl	_ir_branch                      ; @ir_branch
_ir_branch:
    .asciz	"  %cond.#0 = icmp #b i64 #c, 0\n  br i1 %cond.#0, label %bb.#d, label %next.#0\nnext.#0:\n"

    .globl	_ir_branch_zero                 ; @ir_branch_zero
_ir_branch_zero:
    .asciz	"eq"

    .globl	_ir_branch_nonzero              ; @ir_branch_nonzero
_ir_branch_nonzero:
    .asciz	"ne"

    .globl	_ir_switch_header               ; @ir_switch_header
_ir_switch_header:
    .asciz	"  switch i64 #b, label %bb.#s [\n"

    .globl	_ir_switch_case                 ; @ir_switch_case
_ir_switch_case:
    .asciz	"    i64 #0, label %bb.#s\n"

    .globl	_ir_switch_end                  ; @ir_switch_end
_ir_switch_end:
    .asciz	"  ]\n"

    .globl	_ir_trap_branch                 ; @ir_trap_branch
_ir_trap_branch:
    .asciz	"  %trap_cond.#0 = icmp ne i64 #b, 0\n  br i1 %trap_cond.#0, label %trap.#0, label %trap_next.#0\ntrap.#0:\n  call void @llvm.trap()\n  unreachable\ntrap_next.#0:\n"

.subsections_via_symbols
