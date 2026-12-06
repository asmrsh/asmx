    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_atomic_record                  ; -- Begin function atomic_record
    .p2align	2
_atomic_record:                         ; @atomic_record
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
    ldrb	w8, [x0]
    cbz	w8, LBB0_4
; %bb.1:                                ; %next.6.preheader
    mov	x20, x2
    mov	x21, x1
    mov	x19, x0
LBB0_2:                                 ; %next.6
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_5
; %bb.3:                                ; %next.13
                                        ;   in Loop: Header=BB0_2 Depth=1
    add	x19, x19, x21
    ldrb	w8, [x19]
    cbnz	w8, LBB0_2
LBB0_4:
    mov	x19, #0                         ; =0x0
LBB0_5:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_atomic_type                    ; -- Begin function atomic_type
    .p2align	2
_atomic_type:                           ; @atomic_type
; %bb.0:                                ; %entry
Lloh0:
    adrp	x8, _atomic_widths@PAGE
Lloh1:
    add	x8, x8, _atomic_widths@PAGEOFF
    add	x0, x8, x0, lsl #2
    ret
    .loh AdrpAdd	Lloh0, Lloh1
                                        ; -- End function
    .globl	_atomic_write                   ; -- Begin function atomic_write
    .p2align	2
_atomic_write:                          ; @atomic_write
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
    .globl	_asmx_emit_fence                ; -- Begin function asmx_emit_fence
    .p2align	2
_asmx_emit_fence:                       ; @asmx_emit_fence
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #2
    b.ne	LBB3_4
; %bb.1:                                ; %next.47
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
    mov	x22, x2
    ldr	x21, [x0, #8]
Lloh2:
    adrp	x20, _atomic_orders@PAGE
Lloh3:
    add	x20, x20, _atomic_orders@PAGEOFF
LBB3_2:                                 ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB3_5
; %bb.3:                                ; %next.13.i
                                        ;   in Loop: Header=BB3_2 Depth=1
    ldrb	w8, [x20, #21]!
    cbnz	w8, LBB3_2
    b	LBB3_8
LBB3_4:
    mov	w0, #1                          ; =0x1
    ret
LBB3_5:                                 ; %atomic_record.exit
    cbz	x20, LBB3_8
; %bb.6:                                ; %next.58
    ldrb	w8, [x20, #20]
    cbz	w8, LBB3_8
; %bb.7:                                ; %next.62
Lloh4:
    adrp	x1, _atomic_fence_ir@PAGE
Lloh5:
    add	x1, x1, _atomic_fence_ir@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x20
    bl	_asmx_render
    ldr	x1, [x22, #8]
    mov	x0, x19
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB3_9
LBB3_8:
    mov	w0, #1                          ; =0x1
LBB3_9:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_atomic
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
    .globl	_asmx_emit_atomic
    .p2align	2
_asmx_emit_atomic:                      ; @asmx_emit_atomic
    .cfi_startproc
; %bb.0:                                ; %entry
    orr	x8, x1, #0x2
    cmp	x8, #14
    b.ne	LBB4_7
; %bb.1:                                ; %next.103.preheader
    sub	sp, sp, #176
    stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 176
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
    add	x8, x0, #16
    mov	w9, #2                          ; =0x2
LBB4_2:                                 ; %next.103
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x10, [x8], #16
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	LBB4_10
; %bb.3:                                ; %bb.separators
                                        ;   in Loop: Header=BB4_2 Depth=1
    add	x9, x9, #2
    cmp	x9, x1
    b.lo	LBB4_2
; %bb.4:                                ; %bb.operation
    mov	x24, x1
    mov	x21, x4
    mov	x20, x2
    mov	x19, x3
    mov	x25, x0
    ldr	x22, [x0, #88]
Lloh6:
    adrp	x23, _atomic_actions@PAGE
Lloh7:
    add	x23, x23, _atomic_actions@PAGEOFF
LBB4_5:                                 ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB4_8
; %bb.6:                                ; %next.13.i
                                        ;   in Loop: Header=BB4_5 Depth=1
    ldrb	w8, [x23, #17]!
    cbnz	w8, LBB4_5
    b	LBB4_10
LBB4_7:
    mov	w0, #1                          ; =0x1
    ret
LBB4_8:                                 ; %atomic_record.exit
    cbz	x23, LBB4_10
; %bb.9:                                ; %next.127
    cmp	x24, #14
    cset	w8, eq
    ldrb	w26, [x23, #16]
    cmp	w26, #5
    cset	w9, eq
    eor	w8, w8, w9
    tbz	w8, #0, LBB4_12
LBB4_10:
    mov	w0, #1                          ; =0x1
LBB4_11:
    ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
    add	sp, sp, #176
    ret
LBB4_12:                                ; %next.138
    ldr	x24, [x25, #72]
Lloh8:
    adrp	x22, _atomic_orders@PAGE
Lloh9:
    add	x22, x22, _atomic_orders@PAGEOFF
LBB4_13:                                ; %next.6.i180
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x24
    bl	_asmx_streq
    cbnz	x0, LBB4_15
; %bb.14:                               ; %next.13.i185
                                        ;   in Loop: Header=BB4_13 Depth=1
    ldrb	w8, [x22, #21]!
    mov	w0, #1                          ; =0x1
    cbnz	w8, LBB4_13
    b	LBB4_11
LBB4_15:                                ; %atomic_record.exit190
    cbz	x22, LBB4_10
; %bb.16:                               ; %next.153
    cmp	w26, #7
    ldrb	w8, [x22, #20]
    and	w9, w8, #0xfe
    and	w8, w8, #0xfffffffd
    ccmp	w8, #1, #0, eq
    cset	w8, eq
    cmp	w9, #2
    ccmp	w26, #6, #0, eq
    mov	w0, #1                          ; =0x1
    b.eq	LBB4_11
; %bb.17:                               ; %next.153
    tbnz	w8, #0, LBB4_11
; %bb.18:                               ; %next.180
    add	x24, x19, #2, lsl #12           ; =8192
    ldr	x0, [x25, #56]
    add	x1, x19, #2, lsl #12            ; =8192
    bl	_asmx_literal
    cbz	x0, LBB4_10
; %bb.19:                               ; %next.191
    ldr	x24, [x24]
    sub	x8, x24, #1
    eor	x9, x24, x8
    cmp	x9, x8
    b.ls	LBB4_10
; %bb.20:                               ; %next.191.split
    rbit	x8, x24
    clz	x28, x8
    cmp	x28, #3
    b.hi	LBB4_10
; %bb.21:                               ; %bb.operands
    ldr	x0, [x25, #24]
    mov	x1, x19
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_10
; %bb.22:                               ; %next.215
    mov	x8, x19
    add	x9, x19, #32
    str	x9, [sp, #8]                    ; 8-byte Spill
    add	x27, x19, #64
    cmp	w26, #6
    b.ne	LBB4_27
LBB4_23:                                ; %bb.setup
    str	x27, [sp]                       ; 8-byte Spill
Lloh10:
    adrp	x9, _atomic_widths@PAGE
Lloh11:
    add	x9, x9, _atomic_widths@PAGEOFF
    add	x27, x9, x28, lsl #2
    mov	w9, #1                          ; =0x1
    lsl	x9, x9, x28
    ldr	x11, [x20, #16]
    add	x12, x11, #1
    dup.2d	v0, x12
    add	x12, x20, #160
    fmov	d1, x9
Lloh12:
    adrp	x9, lCPI4_0@PAGE
Lloh13:
    ldr	q5, [x9, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v5
    str	q5, [sp, #64]                   ; 16-byte Spill
Lloh14:
    adrp	x9, lCPI4_1@PAGE
Lloh15:
    ldr	q6, [x9, lCPI4_1@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh16:
    adrp	x9, lCPI4_2@PAGE
Lloh17:
    ldr	q7, [x9, lCPI4_2@PAGEOFF]
    ushl.2d	v4, v0, v7
Lloh18:
    adrp	x9, lCPI4_3@PAGE
Lloh19:
    ldr	q16, [x9, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v16
    uzp1.4s	v0, v0, v4
    uzp1.4s	v2, v3, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x20, #16]
    ld1r.2d	{ v0 }, [x12]
    orr.16b	v1, v0, v1
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v7
    ushl.2d	v4, v0, v16
    ushr.2d	v0, v0, #8
    mov.d	v1[1], v0[1]
    uzp1.4s	v0, v4, v3
    uzp1.4s	v1, v1, v2
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #160]
    dup.2d	v0, x11
    ushl.2d	v1, v0, v5
    ushl.2d	v2, v0, v6
    ushl.2d	v3, v0, v7
    ushl.2d	v0, v0, v16
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, #8192]
    dup.2d	v0, x8
    ushl.2d	v1, v0, v5
    ushl.2d	v2, v0, v6
    stp	q7, q6, [sp, #32]               ; 32-byte Folded Spill
    ushl.2d	v3, v0, v7
    str	q16, [sp, #16]                  ; 16-byte Spill
    ushl.2d	v0, v0, v16
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, #8200]
    subs	x9, x24, #1
    dup.2d	v0, x9
    ushl.2d	v1, v0, v5
    ushl.2d	v2, v0, v6
    ushl.2d	v3, v0, v7
    ushl.2d	v0, v0, v16
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, #8208]
Lloh20:
    adrp	x1, _atomic_address@PAGE
Lloh21:
    add	x1, x1, _atomic_address@PAGEOFF
    add	x0, x8, #128
    add	x2, x8, #2, lsl #12             ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    dup.2d	v0, x24
    ldp	q5, q4, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    dup.2d	v0, x27
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8208]
    cmp	x24, #1
    b.eq	LBB4_25
; %bb.24:                               ; %next.296
Lloh22:
    adrp	x1, _atomic_endian@PAGE
Lloh23:
    add	x1, x1, _atomic_endian@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB4_25:                                ; %bb.lower
    cmp	w26, #6
    b.ne	LBB4_30
; %bb.26:                               ; %bb.load_value
Lloh24:
    adrp	x1, _atomic_load@PAGE
Lloh25:
    add	x1, x1, _atomic_load@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x22
    b	LBB4_47
LBB4_27:                                ; %next.217
    ldr	x0, [x25, #40]
    add	x1, x8, #32
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_read_operand
    cbnz	w0, LBB4_10
; %bb.28:                               ; %next.230
    cmp	w26, #5
    mov	x8, x19
    b.ne	LBB4_23
; %bb.29:                               ; %next.232
    ldr	x0, [x25, #104]
    add	x1, x8, #64
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_read_operand
    mov	x8, x19
    cbnz	w0, LBB4_10
    b	LBB4_23
LBB4_30:                                ; %next.307
Lloh26:
    adrp	x8, _atomic_value_short@PAGE
Lloh27:
    add	x8, x8, _atomic_value_short@PAGEOFF
Lloh28:
    adrp	x9, _atomic_value_long@PAGE
Lloh29:
    add	x9, x9, _atomic_value_long@PAGEOFF
    cmp	x24, #8
    csel	x1, x9, x8, eq
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    dup.2d	v0, x8
    ldp	q2, q1, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w26, #5
    b.ne	LBB4_32
; %bb.31:                               ; %bb.compare_exchange
Lloh30:
    adrp	x8, _atomic_cmp_short@PAGE
Lloh31:
    add	x8, x8, _atomic_cmp_short@PAGEOFF
Lloh32:
    adrp	x9, _atomic_cmp_long@PAGE
Lloh33:
    add	x9, x9, _atomic_cmp_long@PAGEOFF
    cmp	x24, #8
    csel	x1, x9, x8, eq
    ldr	x8, [sp]                        ; 8-byte Reload
    dup.2d	v0, x8
    ldp	q2, q1, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh34:
    adrp	x8, _atomic_encode_expected@PAGE
Lloh35:
    add	x8, x8, _atomic_encode_expected@PAGEOFF
Lloh36:
    adrp	x9, _atomic_byte_expected@PAGE
Lloh37:
    add	x9, x9, _atomic_byte_expected@PAGEOFF
    cmp	x24, #1
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    b	LBB4_33
LBB4_32:                                ; %next.326
    cmp	w26, #7
    b.ne	LBB4_35
LBB4_33:                                ; %bb.encode
Lloh38:
    adrp	x1, _atomic_exchange@PAGE
Lloh39:
    add	x1, x1, _atomic_exchange@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh40:
    adrp	x8, _atomic_encode_update@PAGE
Lloh41:
    add	x8, x8, _atomic_encode_update@PAGEOFF
Lloh42:
    adrp	x9, _atomic_byte_update@PAGE
Lloh43:
    add	x9, x9, _atomic_byte_update@PAGEOFF
    cmp	x24, #1
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w26, #7
    b.ne	LBB4_45
; %bb.34:                               ; %bb.commit_store
Lloh44:
    adrp	x1, _atomic_store@PAGE
Lloh45:
    add	x1, x1, _atomic_store@PAGEOFF
    b	LBB4_50
LBB4_35:                                ; %next.328
Lloh46:
    adrp	x1, _atomic_start@PAGE
Lloh47:
    add	x1, x1, _atomic_start@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh48:
    adrp	x8, _atomic_decode@PAGE
Lloh49:
    add	x8, x8, _atomic_decode@PAGEOFF
Lloh50:
    adrp	x9, _atomic_byte_decode@PAGE
Lloh51:
    add	x9, x9, _atomic_byte_decode@PAGEOFF
    cmp	x24, #1
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x4, x0
    mov	w0, #1                          ; =0x1
    cmp	w26, #2
    b.gt	LBB4_39
; %bb.36:                               ; %next.328
    cmp	w26, #1
    b.eq	LBB4_42
; %bb.37:                               ; %next.328
    cmp	w26, #2
    b.ne	LBB4_11
; %bb.38:                               ; %bb.exchange
Lloh52:
    adrp	x1, _atomic_exchange@PAGE
Lloh53:
    add	x1, x1, _atomic_exchange@PAGEOFF
    b	LBB4_44
LBB4_39:                                ; %next.328
    cmp	w26, #3
    b.eq	LBB4_43
; %bb.40:                               ; %next.328
    cmp	w26, #4
    b.ne	LBB4_11
; %bb.41:                               ; %bb.minimum_maximum
Lloh54:
    adrp	x1, _atomic_minmax@PAGE
Lloh55:
    add	x1, x1, _atomic_minmax@PAGEOFF
    b	LBB4_44
LBB4_42:
Lloh56:
    adrp	x1, _atomic_update@PAGE
Lloh57:
    add	x1, x1, _atomic_update@PAGEOFF
    b	LBB4_44
LBB4_43:                                ; %bb.clear
Lloh58:
    adrp	x1, _atomic_clear@PAGE
Lloh59:
    add	x1, x1, _atomic_clear@PAGEOFF
LBB4_44:                                ; %bb.encode.thread
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x23, #8
    mov	x0, x4
    bl	_asmx_render
Lloh60:
    adrp	x8, _atomic_encode_update@PAGE
Lloh61:
    add	x8, x8, _atomic_encode_update@PAGEOFF
Lloh62:
    adrp	x9, _atomic_byte_update@PAGE
Lloh63:
    add	x9, x9, _atomic_byte_update@PAGEOFF
    cmp	x24, #1
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB4_45:                                ; %next.421
    dup.2d	v0, x22
    ldp	q2, q1, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh64:
    adrp	x9, _atomic_weak_exchange@PAGE
Lloh65:
    add	x9, x9, _atomic_weak_exchange@PAGEOFF
Lloh66:
    adrp	x10, _atomic_strong_exchange@PAGE
Lloh67:
    add	x10, x10, _atomic_strong_exchange@PAGEOFF
    cmp	w26, #5
    csel	x1, x10, x9, eq
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x22, #10
    bl	_asmx_render
    cmp	w26, #5
    b.ne	LBB4_51
; %bb.46:                               ; %bb.cas_read
Lloh68:
    adrp	x1, _atomic_cas_read@PAGE
Lloh69:
    add	x1, x1, _atomic_cas_read@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
LBB4_47:                                ; %bb.decode_read
    bl	_asmx_render
Lloh70:
    adrp	x8, _atomic_decode_read@PAGE
Lloh71:
    add	x8, x8, _atomic_decode_read@PAGEOFF
Lloh72:
    adrp	x9, _atomic_byte_read@PAGE
Lloh73:
    add	x9, x9, _atomic_byte_read@PAGEOFF
    cmp	x24, #1
    csel	x1, x9, x8, eq
LBB4_48:                                ; %bb.result
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x23, x0
    ldr	x22, [x25, #8]
    mov	x0, x22
    mov	x1, x20
    mov	x2, x21
    bl	_asmx_write_register
    cbz	x0, LBB4_10
; %bb.49:                               ; %next.494
Lloh74:
    adrp	x8, _atomic_result_short@PAGE
Lloh75:
    add	x8, x8, _atomic_result_short@PAGEOFF
Lloh76:
    adrp	x9, _atomic_result_long@PAGE
Lloh77:
    add	x9, x9, _atomic_result_long@PAGEOFF
    cmp	x24, #8
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x23
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh78:
    adrp	x1, _atomic_assign@PAGE
Lloh79:
    add	x1, x1, _atomic_assign@PAGEOFF
LBB4_50:                                ; %bb.write
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x22
    bl	_asmx_render
    ldr	x1, [x20, #8]
    add	x0, x19, #128
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB4_11
LBB4_51:                                ; %next.441
Lloh80:
    adrp	x1, _atomic_retry@PAGE
Lloh81:
    add	x1, x1, _atomic_retry@PAGEOFF
    b	LBB4_48
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh80, Lloh81
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_declare_atomics           ; -- Begin function asmx_declare_atomics
    .p2align	2
_asmx_declare_atomics:                  ; @asmx_declare_atomics
    .cfi_startproc
; %bb.0:                                ; %entry
    cbz	x1, LBB5_11
; %bb.1:                                ; %next.543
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
    mov	x19, x2
    mov	x21, x1
    mov	x20, x0
Lloh82:
    adrp	x0, _atomic_declarations@PAGE
Lloh83:
    add	x0, x0, _atomic_declarations@PAGEOFF
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_9
; %bb.2:                                ; %next.551
    tbz	w21, #1, LBB5_4
; %bb.3:                                ; %next.564
Lloh84:
    adrp	x1, _atomic_bswap_decl@PAGE
Lloh85:
    add	x1, x1, _atomic_bswap_decl@PAGEOFF
Lloh86:
    adrp	x3, _atomic_widths@PAGE+4
Lloh87:
    add	x3, x3, _atomic_widths@PAGEOFF+4
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_9
LBB5_4:                                 ; %bb.advance
    tbz	w21, #2, LBB5_6
; %bb.5:                                ; %next.564.1
Lloh88:
    adrp	x1, _atomic_bswap_decl@PAGE
Lloh89:
    add	x1, x1, _atomic_bswap_decl@PAGEOFF
Lloh90:
    adrp	x3, _atomic_widths@PAGE+8
Lloh91:
    add	x3, x3, _atomic_widths@PAGEOFF+8
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_9
LBB5_6:                                 ; %bb.advance.1
    tbz	w21, #3, LBB5_8
; %bb.7:                                ; %next.564.2
Lloh92:
    adrp	x1, _atomic_bswap_decl@PAGE
Lloh93:
    add	x1, x1, _atomic_bswap_decl@PAGEOFF
Lloh94:
    adrp	x3, _atomic_widths@PAGE+12
Lloh95:
    add	x3, x3, _atomic_widths@PAGEOFF+12
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_9
LBB5_8:                                 ; %bb.advance.2
    mov	w0, #0                          ; =0x0
    b	LBB5_10
LBB5_9:
    mov	w0, #1                          ; =0x1
LBB5_10:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB5_11:
    mov	w0, #0                          ; =0x0
    ret
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh92, Lloh93
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_atomic_orders                  ; @atomic_orders
_atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"

    .globl	_atomic_actions                 ; @atomic_actions
_atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"

    .globl	_atomic_widths                  ; @atomic_widths
_atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"

    .globl	_atomic_address                 ; @atomic_address
_atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"

    .globl	_atomic_endian                  ; @atomic_endian
_atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"

    .globl	_atomic_value_short             ; @atomic_value_short
_atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"

    .globl	_atomic_value_long              ; @atomic_value_long
_atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"

    .globl	_atomic_cmp_short               ; @atomic_cmp_short
_atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"

    .globl	_atomic_cmp_long                ; @atomic_cmp_long
_atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"

    .globl	_atomic_start                   ; @atomic_start
_atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"

    .globl	_atomic_decode                  ; @atomic_decode
_atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"

    .globl	_atomic_byte_decode             ; @atomic_byte_decode
_atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"

    .globl	_atomic_update                  ; @atomic_update
_atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"

    .globl	_atomic_exchange                ; @atomic_exchange
_atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"

    .globl	_atomic_clear                   ; @atomic_clear
_atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"

    .globl	_atomic_minmax                  ; @atomic_minmax
_atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"

    .globl	_atomic_encode_update           ; @atomic_encode_update
_atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"

    .globl	_atomic_byte_update             ; @atomic_byte_update
_atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"

    .globl	_atomic_encode_expected         ; @atomic_encode_expected
_atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"

    .globl	_atomic_byte_expected           ; @atomic_byte_expected
_atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"

    .globl	_atomic_weak_exchange           ; @atomic_weak_exchange
_atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	_atomic_strong_exchange         ; @atomic_strong_exchange
_atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	_atomic_retry                   ; @atomic_retry
_atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"

    .globl	_atomic_cas_read                ; @atomic_cas_read
_atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"

    .globl	_atomic_load                    ; @atomic_load
_atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	_atomic_store                   ; @atomic_store
_atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	_atomic_decode_read             ; @atomic_decode_read
_atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"

    .globl	_atomic_byte_read               ; @atomic_byte_read
_atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"

    .globl	_atomic_result_short            ; @atomic_result_short
_atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"

    .globl	_atomic_result_long             ; @atomic_result_long
_atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"

    .globl	_atomic_assign                  ; @atomic_assign
_atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"

    .globl	_atomic_fence_ir                ; @atomic_fence_ir
_atomic_fence_ir:
    .asciz	"  fence #s\n"

    .globl	_atomic_declarations            ; @atomic_declarations
_atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"

    .globl	_atomic_bswap_decl              ; @atomic_bswap_decl
_atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"

.subsections_via_symbols
