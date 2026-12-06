    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_rv_address_delimiter           ; -- Begin function rv_address_delimiter
    .p2align	2
_rv_address_delimiter:                  ; @rv_address_delimiter
; %bb.0:                                ; %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w8, [x8]
    cmp	x2, x8
    cset	w0, eq
    ret
                                        ; -- End function
    .globl	_asmx_address_register          ; -- Begin function asmx_address_register
    .p2align	2
_asmx_address_register:                 ; @asmx_address_register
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
    mov	x20, x1
    add	x21, x0, #64
LBB1_1:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    mov	x19, x21
    ldr	x21, [x21]
    cbz	x21, LBB1_3
; %bb.2:                                ; %next.22
                                        ;   in Loop: Header=BB1_1 Depth=1
    ldr	x1, [x21, #8]
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB1_1
    b	LBB1_4
LBB1_3:
    mov	x19, #0                         ; =0x0
LBB1_4:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_rv_address_discard             ; -- Begin function rv_address_discard
    .p2align	2
_rv_address_discard:                    ; @rv_address_discard
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #16]
    ldr	x20, [x19, #24]
    bl	_free
    mov	x0, x20
    bl	_free
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_free
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_discard_address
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
    .globl	_asmx_discard_address
    .p2align	2
_asmx_discard_address:                  ; @asmx_discard_address
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    ldr	x19, [x0]
    ld1r.2d	{ v0 }, [x19]
Lloh0:
    adrp	x8, lCPI3_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh2:
    adrp	x8, lCPI3_1@PAGE
Lloh3:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh4:
    adrp	x8, lCPI3_2@PAGE
Lloh5:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh6:
    adrp	x8, lCPI3_3@PAGE
Lloh7:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x0]
    ldp	x0, x20, [x19, #16]
    bl	_free
    mov	x0, x20
    bl	_free
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_free
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_remember_address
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
    .globl	_asmx_remember_address
    .p2align	2
_asmx_remember_address:                 ; @asmx_remember_address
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
    mov	x20, x3
    mov	x22, x2
    mov	x21, x1
    mov	x19, x0
    add	x23, x0, #64
LBB4_1:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x23, [x23]
    cbz	x23, LBB4_4
; %bb.2:                                ; %next.22.i
                                        ;   in Loop: Header=BB4_1 Depth=1
    ldr	x1, [x23, #8]
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB4_1
LBB4_3:                                 ; %common.ret
    mov	x0, #0                          ; =0x0
    b	LBB4_7
LBB4_4:                                 ; %next.67
    mov	x0, x22
    bl	_strdup
    cbz	x0, LBB4_7
; %bb.5:                                ; %next.72
    mov	x22, x0
    mov	w0, #40                         ; =0x28
    bl	_malloc
    cbz	x0, LBB4_8
; %bb.6:                                ; %next.76
    add	x8, x19, #64
    ld1r.2d	{ v0 }, [x8]
Lloh8:
    adrp	x8, lCPI4_0@PAGE
Lloh9:
    ldr	q1, [x8, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh10:
    adrp	x8, lCPI4_1@PAGE
Lloh11:
    ldr	q3, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh12:
    adrp	x8, lCPI4_2@PAGE
Lloh13:
    ldr	q5, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh14:
    adrp	x8, lCPI4_3@PAGE
Lloh15:
    ldr	q7, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    add	x8, x19, #72
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x21
    ushl.2d	v4, v2, v1
    ushl.2d	v6, v2, v3
    ushl.2d	v16, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v16
    uzp1.4s	v4, v6, v4
    uzp1.8h	v2, v4, v2
    dup.2d	v4, x22
    xtn.8b	v2, v2
    ushl.2d	v6, v4, v1
    ushl.2d	v16, v4, v3
    ushl.2d	v17, v4, v5
    ushl.2d	v4, v4, v7
    uzp1.4s	v4, v4, v17
    uzp1.4s	v6, v16, v6
    uzp1.8h	v4, v6, v4
    xtn.8b	v4, v4
    ld1r.2d	{ v6 }, [x8]
    ushl.2d	v16, v6, v1
    ushl.2d	v17, v6, v3
    ushl.2d	v18, v6, v5
    ushl.2d	v6, v6, v7
    uzp1.4s	v6, v6, v18
    uzp1.4s	v16, v17, v16
    uzp1.8h	v6, v16, v6
    xtn.8b	v6, v6
    dup.2d	v16, x20
    ushl.2d	v17, v16, v5
    ushl.2d	v18, v16, v7
    uzp1.4s	v17, v18, v17
    ushl.2d	v18, v16, v1
    ushl.2d	v16, v16, v3
    uzp1.4s	v16, v16, v18
    uzp1.8h	v16, v16, v17
    xtn.8b	v16, v16
    stp	d0, d2, [x0]
    stp	d4, d6, [x0, #16]
    str	d16, [x0, #32]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    movi.2d	v1, #0000000000000000
    stp	d0, d1, [x19, #64]
    mov	w0, #1                          ; =0x1
LBB4_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB4_8:                                 ; %bb.release
    mov	x0, x22
    bl	_free
    b	LBB4_3
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_clear_addresses           ; -- Begin function asmx_clear_addresses
    .p2align	2
_asmx_clear_addresses:                  ; @asmx_clear_addresses
; %bb.0:                                ; %entry
    stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
    mov	x20, x0
    ldr	x0, [x0, #72]
    bl	_free
    ldr	x19, [x20, #64]
    movi.2d	v0, #0000000000000000
    str	q0, [x20, #64]
    cbz	x19, LBB5_2
LBB5_1:                                 ; %next.117
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x21, [x19]
    ldp	x0, x20, [x19, #16]
    bl	_free
    mov	x0, x20
    bl	_free
    mov	x0, x19
    bl	_free
    mov	x19, x21
    cbnz	x21, LBB5_1
LBB5_2:                                 ; %bb.done
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
                                        ; -- End function
    .globl	_rv_address_high                ; -- Begin function rv_address_high
    .p2align	2
_rv_address_high:                       ; @rv_address_high
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #7
    b.ne	LBB6_7
; %bb.1:                                ; %next.132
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
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB6_19
; %bb.2:                                ; %next.139
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB6_19
; %bb.3:                                ; %next.146
    ldr	x8, [x2, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB6_19
; %bb.4:                                ; %next.153
    mov	x21, x4
    mov	x20, x0
    mov	x19, x1
    mov	x24, x2
    ldr	x22, [x2, #24]
    cbz	x5, LBB6_8
; %bb.5:                                ; %bb.absolute_high
Lloh16:
    adrp	x1, _rv_address_hi@PAGE
Lloh17:
    add	x1, x1, _rv_address_hi@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB6_10
; %bb.6:
    mov	w22, #3                         ; =0x3
    b	LBB6_14
LBB6_7:
    mov	x0, #-1                         ; =0xffffffffffffffff
    ret
LBB6_8:                                 ; %next.157
Lloh18:
    adrp	x1, _rv_address_got_hi@PAGE
Lloh19:
    add	x1, x1, _rv_address_got_hi@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB6_12
; %bb.9:
    mov	w22, #1                         ; =0x1
    b	LBB6_14
LBB6_10:                                ; %next.181
Lloh20:
    adrp	x1, _rv_address_tprel_hi@PAGE
Lloh21:
    add	x1, x1, _rv_address_tprel_hi@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB6_19
; %bb.11:
    mov	w22, #5                         ; =0x5
    b	LBB6_14
LBB6_12:                                ; %next.165
Lloh22:
    adrp	x1, _rv_address_pcrel_hi@PAGE
Lloh23:
    add	x1, x1, _rv_address_pcrel_hi@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB6_19
; %bb.13:
    mov	w22, #2                         ; =0x2
LBB6_14:                                ; %bb.operand
    ldr	x0, [x24, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB6_19
; %bb.15:                               ; %next.196
    mov	x23, x0
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB6_19
; %bb.16:                               ; %next.202
    ldr	x24, [x24, #40]
    mov	x0, x24
    bl	_asmx_is_data_name
    cbz	x0, LBB6_19
; %bb.17:                               ; %next.209
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x22
    bl	_asmx_remember_address
    cbz	x0, LBB6_19
; %bb.18:                               ; %next.220
Lloh24:
    adrp	x1, _rv_address_kill@PAGE
Lloh25:
    add	x1, x1, _rv_address_kill@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, x23
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB6_20
LBB6_19:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB6_20:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .cfi_endproc
                                        ; -- End function
    .globl	_rv_address_tls_add             ; -- Begin function rv_address_tls_add
    .p2align	2
_rv_address_tls_add:                    ; @rv_address_tls_add
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
    stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 80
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
    mov	x21, x3
    mov	x22, x2
    mov	x20, x1
    mov	x19, x0
    ldr	x0, [x2]
Lloh26:
    adrp	x1, _rv_address_add@PAGE
Lloh27:
    add	x1, x1, _rv_address_add@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB7_17
; %bb.1:                                ; %next.246
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB7_17
; %bb.2:                                ; %next.253
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB7_17
; %bb.3:                                ; %next.260
    ldr	x8, [x22, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB7_17
; %bb.4:                                ; %next.267
    ldr	x8, [x22, #64]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB7_17
; %bb.5:                                ; %next.274
    ldr	x8, [x22, #80]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB7_17
; %bb.6:                                ; %next.281
    ldr	x0, [x22, #56]
Lloh28:
    adrp	x1, _rv_address_tprel_add@PAGE
Lloh29:
    add	x1, x1, _rv_address_tprel_add@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB7_17
; %bb.7:                                ; %next.291
    ldr	x23, [x22, #40]
Lloh30:
    adrp	x1, _rv_address_tp@PAGE
Lloh31:
    add	x1, x1, _rv_address_tp@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB7_9
; %bb.8:                                ; %next.301
Lloh32:
    adrp	x1, _rv_address_x4@PAGE
Lloh33:
    add	x1, x1, _rv_address_x4@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB7_17
LBB7_9:                                 ; %bb.high_register
    ldr	x0, [x22, #24]
    bl	_asmx_rv_register
    cbz	x0, LBB7_17
; %bb.10:                               ; %next.316
    mov	x23, x0
    add	x25, x21, #64
    add	x26, x21, #64
LBB7_11:                                ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x24, x26
    ldr	x26, [x26]
    cbz	x26, LBB7_17
; %bb.12:                               ; %next.22.i
                                        ;   in Loop: Header=BB7_11 Depth=1
    ldr	x1, [x26, #8]
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB7_11
; %bb.13:                               ; %next.323
    ldr	x26, [x24]
    ldr	x8, [x26, #32]
    cmp	x8, #5
    b.ne	LBB7_17
; %bb.14:                               ; %next.331
    ldr	x24, [x26, #16]
    ldr	x0, [x22, #72]
    mov	x1, x24
    bl	_asmx_streq
    cbz	x0, LBB7_17
; %bb.15:                               ; %next.342
    ldr	x0, [x22, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB7_17
; %bb.16:                               ; %next.349
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	LBB7_19
LBB7_17:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB7_18:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB7_19:                                ; %next.355
    cmp	x0, x23
    b.ne	LBB7_21
; %bb.20:                               ; %bb.joined
    mov	w8, #6                          ; =0x6
    str	x8, [x26, #32]
    strb	wzr, [x19]
    mov	w0, #1                          ; =0x1
    b	LBB7_18
LBB7_21:                                ; %next.360
    mov	x1, x0
    mov	x0, x21
    mov	x21, x1
    mov	x2, x24
    mov	w3, #6                          ; =0x6
    bl	_asmx_remember_address
    cbz	x0, LBB7_17
LBB7_22:                                ; %bb.next.i94
                                        ; =>This Inner Loop Header: Depth=1
    mov	x22, x25
    ldr	x25, [x25]
    cbz	x25, LBB7_24
; %bb.23:                               ; %next.22.i99
                                        ;   in Loop: Header=BB7_22 Depth=1
    ldr	x1, [x25, #8]
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB7_22
    b	LBB7_25
LBB7_24:
    mov	x22, #0                         ; =0x0
LBB7_25:                                ; %asmx_address_register.exit106
    mov	x0, x22
    bl	_asmx_discard_address
Lloh34:
    adrp	x1, _rv_address_kill@PAGE
Lloh35:
    add	x1, x1, _rv_address_kill@PAGEOFF
    mov	x0, x19
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB7_18
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function rv_address_low
lCPI8_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI8_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI8_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI8_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_rv_address_low
    .p2align	2
_rv_address_low:                        ; @rv_address_low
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
    mov	x23, x4
    mov	x24, x3
    mov	x22, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x21, [x2]
Lloh36:
    adrp	x1, _rv_address_addi@PAGE
Lloh37:
    add	x1, x1, _rv_address_addi@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB8_22
; %bb.1:                                ; %bb.add_shape
    cmp	x24, #9
    b.ne	LBB8_29
; %bb.2:                                ; %next.464
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB8_29
; %bb.3:                                ; %next.471
    mov	x25, #0                         ; =0x0
    mov	w10, #0                         ; =0x0
    add	x8, x22, #24
    mov	w28, #40                        ; =0x28
    mov	x21, x0
LBB8_4:                                 ; %bb.apply
    mov	x26, x22
    ldr	x9, [x26, #16]!
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB8_29
; %bb.5:                                ; %next.480
    add	x27, x22, #8
    ldr	x9, [x27, x28]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	LBB8_29
; %bb.6:                                ; %next.490
    add	x9, x22, x28
    ldr	x9, [x9, #24]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	LBB8_29
; %bb.7:                                ; %next.500
    stp	x0, x10, [sp, #32]              ; 16-byte Folded Spill
    ldr	x0, [x8]
    bl	_asmx_rv_register
    cbz	x0, LBB8_29
; %bb.8:                                ; %next.505
    mov	x24, x0
    add	x23, x23, #64
    stp	x25, x23, [sp, #16]             ; 16-byte Folded Spill
LBB8_9:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x25, x23
    ldr	x23, [x23]
    cbz	x23, LBB8_29
; %bb.10:                               ; %next.22.i
                                        ;   in Loop: Header=BB8_9 Depth=1
    ldr	x1, [x23, #8]
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB8_9
; %bb.11:                               ; %next.512
    ldr	x8, [x25]
    ldr	x24, [x8, #32]
    cmp	x24, #1
    cset	w10, eq
    and	x9, x21, x10
    cmp	x24, #5
    ccmp	x9, #0, #0, ne
    b.ne	LBB8_29
; %bb.12:                               ; %next.540
    str	x10, [sp, #8]                   ; 8-byte Spill
    ldp	x23, x21, [x8, #16]
Lloh38:
    adrp	x8, _rv_address_pcrel_lo@PAGE
Lloh39:
    add	x8, x8, _rv_address_pcrel_lo@PAGEOFF
Lloh40:
    adrp	x9, _rv_address_lo@PAGE
Lloh41:
    add	x9, x9, _rv_address_lo@PAGEOFF
    cmp	x24, #3
    csel	x8, x9, x8, eq
Lloh42:
    adrp	x9, _rv_address_tprel_lo@PAGE
Lloh43:
    add	x9, x9, _rv_address_tprel_lo@PAGEOFF
    cmp	x24, #6
    csel	x1, x9, x8, eq
    ldr	x0, [x28, x22]
    bl	_asmx_streq
    cbz	x0, LBB8_29
; %bb.13:                               ; %next.563
    cmp	x24, #6
    ccmp	x24, #3, #4, ne
    ldr	x0, [x26, x28]
    csel	x1, x23, x21, eq
    bl	_asmx_streq
    cbz	x0, LBB8_29
; %bb.14:                               ; %next.582
    ldr	x0, [x27]
    bl	_asmx_rv_register
    cbz	x0, LBB8_29
; %bb.15:                               ; %next.589
    mov	x22, x0
    ldrb	w8, [x0]
    cmp	w8, #48
    cset	w8, ne
    ldr	x9, [sp, #40]                   ; 8-byte Reload
    orr	w8, w8, w9
    tbz	w8, #0, LBB8_29
; %bb.16:                               ; %bb.next.i145.preheader
    ldr	x26, [sp, #24]                  ; 8-byte Reload
LBB8_17:                                ; %bb.next.i145
                                        ; =>This Inner Loop Header: Depth=1
    mov	x21, x26
    ldr	x26, [x26]
    cbz	x26, LBB8_20
; %bb.18:                               ; %next.22.i150
                                        ;   in Loop: Header=BB8_17 Depth=1
    ldr	x1, [x26, #8]
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB8_17
; %bb.19:                               ; %asmx_address_register.exit157
    cmp	x21, x25
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    csinc	w8, w8, wzr, eq
    tbnz	w8, #0, LBB8_29
LBB8_20:                                ; %next.623
    dup.2d	v0, x22
Lloh44:
    adrp	x8, lCPI8_0@PAGE
Lloh45:
    ldr	q1, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh46:
    adrp	x8, lCPI8_1@PAGE
Lloh47:
    ldr	q2, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh48:
    adrp	x8, lCPI8_2@PAGE
Lloh49:
    ldr	q3, [x8, lCPI8_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh50:
    adrp	x8, lCPI8_3@PAGE
Lloh51:
    ldr	q4, [x8, lCPI8_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
    ldr	x8, [sp, #32]                   ; 8-byte Reload
    ldr	x9, [sp, #8]                    ; 8-byte Reload
    orr	x8, x8, x9
    cbz	x8, LBB8_31
; %bb.21:                               ; %bb.output_address
Lloh52:
    adrp	x8, _rv_address_value@PAGE
Lloh53:
    add	x8, x8, _rv_address_value@PAGEOFF
Lloh54:
    adrp	x9, _rv_address_tls_value@PAGE
Lloh55:
    add	x9, x9, _rv_address_tls_value@PAGEOFF
    cmp	x24, #6
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    mov	x3, x23
    b	LBB8_32
LBB8_22:                                ; %next.409
    cmp	x24, #10
    b.ne	LBB8_29
; %bb.23:                               ; %next.418.preheader
    mov	x25, x0
Lloh56:
    adrp	x24, _rv_address_access@PAGE
Lloh57:
    add	x24, x24, _rv_address_access@PAGEOFF
LBB8_24:                                ; %next.418
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB8_26
; %bb.25:                               ; %next.425
                                        ;   in Loop: Header=BB8_24 Depth=1
    ldrb	w8, [x24, #8]!
    cbnz	w8, LBB8_24
    b	LBB8_29
LBB8_26:                                ; %bb.load_shape
Lloh58:
    adrp	x8, _rv_address_store_widths@PAGE
Lloh59:
    add	x8, x8, _rv_address_store_widths@PAGEOFF
Lloh60:
    adrp	x10, _rv_address_widths@PAGE
Lloh61:
    add	x10, x10, _rv_address_widths@PAGEOFF
    ldrb	w9, [x24, #6]
    tst	x9, #0x8
    csel	x8, x10, x8, eq
    ldr	x10, [x22, #56]
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	LBB8_29
; %bb.27:                               ; %next.451
    ldr	x10, [x22, #72]
    ldrb	w10, [x10]
    cmp	w10, #41
    b.ne	LBB8_29
; %bb.28:                               ; %next.458
    mov	x0, x25
    ubfiz	x10, x9, #2, #3
    add	x25, x8, x10
    add	x8, x22, #64
    cmp	w9, #0
    cset	w21, ne
    ubfx	x10, x9, #3, #1
    mov	w28, #24                        ; =0x18
    b	LBB8_4
LBB8_29:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB8_30:                                ; %common.ret
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
LBB8_31:                                ; %next.631
Lloh62:
    adrp	x8, _rv_address_memory@PAGE
Lloh63:
    add	x8, x8, _rv_address_memory@PAGEOFF
Lloh64:
    adrp	x9, _rv_address_tls_memory@PAGE
Lloh65:
    add	x9, x9, _rv_address_tls_memory@PAGEOFF
    cmp	x24, #6
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    mov	x3, x23
    bl	_asmx_render
Lloh66:
    adrp	x8, _rv_address_read@PAGE
Lloh67:
    add	x8, x8, _rv_address_read@PAGEOFF
Lloh68:
    adrp	x9, _rv_address_write@PAGE
Lloh69:
    add	x9, x9, _rv_address_write@PAGEOFF
    ldr	x10, [sp, #40]                  ; 8-byte Reload
    cmp	w10, #0
    csel	x1, x9, x8, ne
    mov	x2, x19
    ldr	x3, [sp, #16]                   ; 8-byte Reload
LBB8_32:                                ; %bb.release
    bl	_asmx_render
    mov	x0, x25
    bl	_asmx_discard_address
    mov	w0, #1                          ; =0x1
    b	LBB8_30
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdrp	Lloh44, Lloh46
    .loh AdrpLdr	Lloh44, Lloh45
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh62, Lloh63
    .cfi_endproc
                                        ; -- End function
    .globl	_rv_address_safe_alu            ; -- Begin function rv_address_safe_alu
    .p2align	2
_rv_address_safe_alu:                   ; @rv_address_safe_alu
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #4
    b.hs	LBB9_2
; %bb.1:
    mov	x0, #-1                         ; =0xffffffffffffffff
    ret
LBB9_2:                                 ; %next.687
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
    mov	x22, x2
    ldr	x20, [x0]
Lloh70:
    adrp	x21, _rv_address_safe@PAGE
Lloh71:
    add	x21, x21, _rv_address_safe@PAGEOFF
LBB9_3:                                 ; %next.694
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB9_5
; %bb.4:                                ; %bb.next
                                        ;   in Loop: Header=BB9_3 Depth=1
    ldrb	w8, [x21, #8]!
    cbnz	w8, LBB9_3
    b	LBB9_9
LBB9_5:                                 ; %bb.destination
    ldr	x0, [x19, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB9_9
; %bb.6:                                ; %next.710
    mov	x19, x0
    add	x20, x22, #64
LBB9_7:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x20, [x20]
    cbz	x20, LBB9_11
; %bb.8:                                ; %next.22.i
                                        ;   in Loop: Header=BB9_7 Depth=1
    ldr	x1, [x20, #8]
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB9_7
LBB9_9:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB9_10:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB9_11:
    mov	x0, #0                          ; =0x0
    b	LBB9_10
    .loh AdrpAdd	Lloh70, Lloh71
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_rv_address
lCPI10_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI10_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI10_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI10_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_rv_address
    .p2align	2
_asmx_lower_rv_address:                 ; @asmx_lower_rv_address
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
    mov	x19, x4
    mov	x23, x3
    mov	x20, x2
    mov	x22, x1
    mov	x21, x0
    ldr	x0, [x2]
    ldr	x8, [x4, #72]
    cbz	x8, LBB10_4
; %bb.1:                                ; %bb.relative_high
Lloh72:
    adrp	x1, _rv_address_auipc@PAGE
Lloh73:
    add	x1, x1, _rv_address_auipc@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB10_18
; %bb.2:                                ; %next.769
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x23
    mov	x4, x19
    mov	x5, #0                          ; =0x0
LBB10_3:                                ; %next.769
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_rv_address_high
LBB10_4:                                ; %next.730
    cmp	x23, #7
    b.eq	LBB10_10
; %bb.5:                                ; %next.730
    cmp	x23, #2
    b.ne	LBB10_12
; %bb.6:                                ; %next.734
Lloh74:
    adrp	x1, _rv_address_anchor@PAGE
Lloh75:
    add	x1, x1, _rv_address_anchor@PAGEOFF
    mov	x24, x0
    mov	w2, #10                         ; =0xa
    bl	_strncmp
    cbnz	w0, LBB10_12
; %bb.7:                                ; %next.743
    ldr	x8, [x20, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB10_12
; %bb.8:                                ; %next.750
    mov	x0, x24
    bl	_strdup
    cbz	x0, LBB10_18
; %bb.9:                                ; %next.755
    dup.2d	v0, x0
Lloh76:
    adrp	x8, lCPI10_0@PAGE
Lloh77:
    ldr	q1, [x8, lCPI10_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh78:
    adrp	x8, lCPI10_1@PAGE
Lloh79:
    ldr	q2, [x8, lCPI10_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh80:
    adrp	x8, lCPI10_2@PAGE
Lloh81:
    ldr	q3, [x8, lCPI10_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh82:
    adrp	x8, lCPI10_3@PAGE
Lloh83:
    ldr	q4, [x8, lCPI10_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #72]
    strb	wzr, [x21]
    mov	w0, #1                          ; =0x1
    b	LBB10_27
LBB10_10:                               ; %next.787
Lloh84:
    adrp	x1, _rv_address_lui@PAGE
Lloh85:
    add	x1, x1, _rv_address_lui@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB10_12
; %bb.11:                               ; %next.795
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	w3, #7                          ; =0x7
    mov	x4, x19
    mov	w5, #1                          ; =0x1
    b	LBB10_3
LBB10_12:                               ; %bb.maybe_low
    mov	x24, x19
    ldr	x8, [x24, #64]!
    cbz	x8, LBB10_26
; %bb.13:                               ; %next.813
    cmp	x23, #11
    b.ne	LBB10_15
; %bb.14:                               ; %bb.join_tls
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x19
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_rv_address_tls_add
LBB10_15:                               ; %next.817
    sub	x8, x23, #9
    cmp	x8, #2
    b.hs	LBB10_17
; %bb.16:                               ; %bb.apply_low
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x23
    mov	x4, x19
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_rv_address_low
LBB10_17:                               ; %next.826
    cmp	x23, #4
    b.hs	LBB10_19
LBB10_18:
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB10_27
LBB10_19:                               ; %next.687.i
    ldr	x19, [x20]
Lloh86:
    adrp	x21, _rv_address_safe@PAGE
Lloh87:
    add	x21, x21, _rv_address_safe@PAGEOFF
LBB10_20:                               ; %next.694.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB10_22
; %bb.21:                               ; %bb.next.i
                                        ;   in Loop: Header=BB10_20 Depth=1
    ldrb	w8, [x21, #8]!
    mov	x0, #-1                         ; =0xffffffffffffffff
    cbnz	w8, LBB10_20
    b	LBB10_27
LBB10_22:                               ; %bb.destination.i
    ldr	x0, [x20, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB10_18
; %bb.23:                               ; %bb.next.i.i.preheader
    mov	x19, x0
LBB10_24:                               ; %bb.next.i.i
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x24, [x24]
    cbz	x24, LBB10_26
; %bb.25:                               ; %next.22.i.i
                                        ;   in Loop: Header=BB10_24 Depth=1
    ldr	x1, [x24, #8]
    mov	x0, x19
    bl	_asmx_streq
    mov	x8, x0
    mov	x0, #-1                         ; =0xffffffffffffffff
    cbz	x8, LBB10_24
    b	LBB10_27
LBB10_26:
    mov	x0, #0                          ; =0x0
LBB10_27:                               ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpAdrp	Lloh80, Lloh82
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdrp	Lloh78, Lloh80
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdrp	Lloh76, Lloh78
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh86, Lloh87
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_rv_address_anchor              ; @rv_address_anchor
_rv_address_anchor:
    .asciz	".Lpcrel_hi"

    .globl	_rv_address_auipc               ; @rv_address_auipc
_rv_address_auipc:
    .asciz	"auipc"

    .globl	_rv_address_lui                 ; @rv_address_lui
_rv_address_lui:
    .asciz	"lui"

    .globl	_rv_address_add                 ; @rv_address_add
_rv_address_add:
    .asciz	"add"

    .globl	_rv_address_addi                ; @rv_address_addi
_rv_address_addi:
    .asciz	"addi"

    .globl	_rv_address_got_hi              ; @rv_address_got_hi
_rv_address_got_hi:
    .asciz	"%got_pcrel_hi"

    .globl	_rv_address_pcrel_hi            ; @rv_address_pcrel_hi
_rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"

    .globl	_rv_address_pcrel_lo            ; @rv_address_pcrel_lo
_rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"

    .globl	_rv_address_hi                  ; @rv_address_hi
_rv_address_hi:
    .asciz	"%hi"

    .globl	_rv_address_lo                  ; @rv_address_lo
_rv_address_lo:
    .asciz	"%lo"

    .globl	_rv_address_tprel_hi            ; @rv_address_tprel_hi
_rv_address_tprel_hi:
    .asciz	"%tprel_hi"

    .globl	_rv_address_tprel_add           ; @rv_address_tprel_add
_rv_address_tprel_add:
    .asciz	"%tprel_add"

    .globl	_rv_address_tprel_lo            ; @rv_address_tprel_lo
_rv_address_tprel_lo:
    .asciz	"%tprel_lo"

    .globl	_rv_address_tp                  ; @rv_address_tp
_rv_address_tp:
    .asciz	"tp"

    .globl	_rv_address_x4                  ; @rv_address_x4
_rv_address_x4:
    .asciz	"x4"

    .globl	_rv_address_access              ; @rv_address_access
_rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"

    .globl	_rv_address_safe                ; @rv_address_safe
_rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"

    .globl	_rv_address_widths              ; @rv_address_widths
_rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"

    .globl	_rv_address_store_widths        ; @rv_address_store_widths
_rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"

    .globl	_rv_address_value               ; @rv_address_value
_rv_address_value:
    .asciz	"    addr #b, #s\n"

    .globl	_rv_address_memory              ; @rv_address_memory
_rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"

    .globl	_rv_address_tls_value           ; @rv_address_tls_value
_rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	_rv_address_tls_memory          ; @rv_address_tls_memory
_rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"

    .globl	_rv_address_read                ; @rv_address_read
_rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"

    .globl	_rv_address_write               ; @rv_address_write
_rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"

    .globl	_rv_address_kill                ; @rv_address_kill
_rv_address_kill:
    .asciz	"    .asmx_kill #s\n"

.subsections_via_symbols
