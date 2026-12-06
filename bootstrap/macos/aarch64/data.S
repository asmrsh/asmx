    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_data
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
    .globl	_asmx_emit_data
    .p2align	2
_asmx_emit_data:                        ; @asmx_emit_data
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x4, #4
    b.hs	LBB0_2
; %bb.1:
    mov	w0, #1                          ; =0x1
    ret
LBB0_2:                                 ; %next.9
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
    ldr	x8, [x3, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB0_10
; %bb.3:                                ; %next.17
    mov	x22, x5
    mov	x21, x4
    add	x25, x5, #5, lsl #12            ; =20480
    ldr	x8, [x3, #24]
    cbz	x2, LBB0_7
; %bb.4:                                ; %bb.zero_count
    cmp	x21, #4
    b.ne	LBB0_10
; %bb.5:                                ; %next.95
    mov	x24, x3
    mov	x23, x1
    stp	x2, x0, [sp]                    ; 16-byte Folded Spill
    add	x1, x22, #5, lsl #12            ; =20480
    mov	x0, x8
    bl	_asmx_literal
    cbz	x0, LBB0_10
; %bb.6:                                ; %next.102
    ldr	x21, [x25]
    tbz	x21, #63, LBB0_19
    b	LBB0_10
LBB0_7:                                 ; %next.23
    ldrb	w9, [x8]
    cmp	w9, #34
    b.ne	LBB0_12
; %bb.8:                                ; %bb.string_value
    cmp	x21, #4
    b.ne	LBB0_10
; %bb.9:                                ; %next.82
    mov	x24, x3
    mov	x23, x1
    stp	x2, x0, [sp]                    ; 16-byte Folded Spill
    mov	x0, x8
    mov	x1, x22
    bl	_asmx_decode_string
    mov	x21, x0
    cmn	x0, #1
    b.ne	LBB0_19
LBB0_10:
    mov	w0, #1                          ; =0x1
LBB0_11:
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB0_12:                                ; %bb.byte_value.preheader
    mov	x23, x1
    stp	x2, x0, [sp]                    ; 16-byte Folded Spill
    mov	x24, x3
    add	x26, x3, #24
    mov	w8, #4                          ; =0x4
    sub	x28, x8, x21
    mov	x27, #-1                        ; =0xffffffffffffffff
    mov	w20, #5                         ; =0x5
    mov	x19, x22
LBB0_13:                                ; %bb.byte_value
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x0, [x26]
    add	x1, x22, #5, lsl #12            ; =20480
    bl	_asmx_literal
    cbz	x0, LBB0_10
; %bb.14:                               ; %next.41
                                        ;   in Loop: Header=BB0_13 Depth=1
    ldr	x8, [x25]
    cmp	x8, #255
    b.hi	LBB0_10
; %bb.15:                               ; %next.47
                                        ;   in Loop: Header=BB0_13 Depth=1
    strb	w8, [x19], #1
    add	x8, x28, x20
    cmp	x8, #5
    b.eq	LBB0_18
; %bb.16:                               ; %next.60
                                        ;   in Loop: Header=BB0_13 Depth=1
    mov	w0, #1                          ; =0x1
    cmp	x20, x21
    b.hs	LBB0_11
; %bb.17:                               ; %next.60
                                        ;   in Loop: Header=BB0_13 Depth=1
    ldr	x8, [x26, #8]
    add	x26, x26, #16
    ldrb	w8, [x8]
    add	x20, x20, #2
    sub	x27, x27, #1
    cmp	w8, #44
    b.eq	LBB0_13
    b	LBB0_11
LBB0_18:                                ; %bb.header.loopexit
    neg	x21, x27
LBB0_19:                                ; %bb.header
    add	x8, x24, #8
    dup.2d	v0, x21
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
    ld1r.2d	{ v2 }, [x8]
    str	d0, [x22, #20480]
    ushl.2d	v0, v2, v1
    ushl.2d	v4, v2, v3
    ushl.2d	v6, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v6
    uzp1.4s	v0, v4, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    str	d0, [x22, #20488]
    dup.2d	v0, x23
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22, #20496]
Lloh8:
    adrp	x1, _data_ir_header@PAGE
Lloh9:
    add	x1, x1, _data_ir_header@PAGEOFF
    add	x0, x22, #1, lsl #12            ; =4096
    add	x2, x22, #5, lsl #12            ; =20480
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh10:
    adrp	x1, _data_ir_zero@PAGE
Lloh11:
    add	x1, x1, _data_ir_zero@PAGEOFF
    ldr	x8, [sp]                        ; 8-byte Reload
    cbnz	x8, LBB0_23
; %bb.20:                               ; %bb.header
    cbz	x21, LBB0_23
; %bb.21:                               ; %next.134
Lloh12:
    adrp	x1, _data_ir_open@PAGE
Lloh13:
    add	x1, x1, _data_ir_open@PAGEOFF
    add	x2, x22, #5, lsl #12            ; =20480
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh14:
    adrp	x8, _data_ir_hex@PAGE
Lloh15:
    add	x8, x8, _data_ir_hex@PAGEOFF
    mov	w9, #92                         ; =0x5c
    mov	x10, x22
Lloh16:
    adrp	x1, _data_ir_close@PAGE
Lloh17:
    add	x1, x1, _data_ir_close@PAGEOFF
LBB0_22:                                ; %bb.hex_byte
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    lsr	x12, x11, #4
    and	x11, x11, #0xf
    ldrb	w12, [x12, x8]
    ldrb	w11, [x11, x8]
    strb	w9, [x0]
    strb	w12, [x0, #1]
    strb	w11, [x0, #2]
    add	x0, x0, #3
    subs	x21, x21, #1
    b.ne	LBB0_22
LBB0_23:                                ; %bb.finish
    add	x2, x22, #5, lsl #12            ; =20480
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x0, x22, #1, lsl #12            ; =4096
    ldr	x1, [sp, #8]                    ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB0_11
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh12, Lloh13
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_data_ir_header                 ; @data_ir_header
_data_ir_header:
    .asciz	"@#b = #c [#0 x i8] "

    .globl	_data_ir_zero                   ; @data_ir_zero
_data_ir_zero:
    .asciz	"zeroinitializer, align 1\n"

    .globl	_data_ir_open                   ; @data_ir_open
_data_ir_open:
    .asciz	"c\""

    .globl	_data_ir_close                  ; @data_ir_close
_data_ir_close:
    .asciz	"\", align 1\n"

    .globl	_data_ir_hex                    ; @data_ir_hex
_data_ir_hex:
    .ascii	"0123456789ABCDEF"

.subsections_via_symbols
