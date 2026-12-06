    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_elf_word                  ; -- Begin function asmx_elf_word
    .p2align	2
_asmx_elf_word:                         ; @asmx_elf_word
; %bb.0:                                ; %entry
    add	x10, x1, x0
    sub	x8, x2, #1
    cmp	x3, #0
    csel	x11, x8, xzr, eq
    ldrb	w0, [x10, x11]
    cmp	x2, #2
    b.lo	LBB0_3
; %bb.1:                                ; %next.27.preheader
    cmp	x3, #0
    mov	x9, #-1                         ; =0xffffffffffffffff
    cneg	x9, x9, ne
    add	x11, x11, x9
    add	x10, x11, x10
LBB0_2:                                 ; %next.27
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10]
    orr	x0, x11, x0, lsl #8
    add	x10, x10, x9
    subs	x8, x8, #1
    b.ne	LBB0_2
LBB0_3:                                 ; %bb.result
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_elf_header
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
    .globl	_asmx_elf_header
    .p2align	2
_asmx_elf_header:                       ; @asmx_elf_header
; %bb.0:                                ; %entry
    cmp	x1, #52
    b.lo	LBB1_16
; %bb.1:                                ; %next.42
    ldr	s0, [x0]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #17791                      ; =0x457f
    movk	w9, #17996, lsl #16
    cmp	x8, x9
    b.ne	LBB1_16
; %bb.2:                                ; %next.48
    ldrb	w8, [x0, #5]
    sub	w9, w8, #3
    and	w9, w9, #0xff
    cmp	w9, #254
    b.lo	LBB1_16
; %bb.3:                                ; %next.58
    ldrb	w9, [x0, #6]
    cmp	w9, #1
    b.ne	LBB1_16
; %bb.4:                                ; %next.66
    cmp	w8, #2
    cset	w13, ne
    cinc	x9, x0, ne
    ldrb	w10, [x9, #16]!
    mov	x11, #-1                        ; =0xffffffffffffffff
    cneg	x12, x11, eq
    ldrb	w9, [x9, x12]
    orr	x9, x9, x10, lsl #8
    cmp	x9, #1
    b.ne	LBB1_16
; %bb.5:                                ; %next.77
    ldrb	w11, [x0, #4]
    add	x10, x0, x13
    ldrb	w9, [x10, #18]!
    ldrb	w10, [x10, x12]
    cmp	w11, #2
    b.eq	LBB1_9
; %bb.6:                                ; %next.77
    cmp	w11, #1
    b.ne	LBB1_16
; %bb.7:                                ; %next.92
    add	x14, x0, x13
    ldrb	w15, [x14, #46]!
    ldrb	w14, [x14, x12]
    orr	x14, x14, x15, lsl #8
    cmp	x14, #40
    b.ne	LBB1_16
; %bb.8:                                ; %next.117
    cmp	w8, #2
    mov	w14, #3                         ; =0x3
    csel	x14, x14, xzr, ne
    add	x14, x0, x14
    ldrb	w15, [x14, #32]!
    add	x16, x14, x12
    add	x17, x16, x12
    ldrb	w16, [x16]
    lsl	x16, x16, #8
    orr	x15, x16, x15, lsl #16
    ldrb	w16, [x17]
    ldrb	w17, [x17, x12]
    orr	x15, x15, x16
    orr	x17, x17, x15, lsl #8
    add	x4, x14, #4
    mov	w14, #40                        ; =0x28
    mov	w15, #50                        ; =0x32
    mov	w3, #48                         ; =0x30
    b	LBB1_12
LBB1_9:                                 ; %bb.elf64
    cmp	x1, #64
    b.lo	LBB1_16
; %bb.10:                               ; %next.135
    add	x14, x0, x13
    ldrb	w15, [x14, #58]!
    ldrb	w14, [x14, x12]
    orr	x14, x14, x15, lsl #8
    cmp	x14, #64
    b.ne	LBB1_16
; %bb.11:                               ; %next.160
    cmp	w8, #2
    mov	w14, #7                         ; =0x7
    csel	x14, x14, xzr, ne
    add	x14, x0, x14
    ldrb	w15, [x14, #40]!
    add	x14, x14, x12
    add	x16, x14, x12
    ldrb	w14, [x14]
    lsl	w14, w14, #8
    orr	w14, w14, w15, lsl #16
    ldrb	w15, [x16]
    orr	w14, w14, w15
    lsl	x14, x14, #16
    add	x15, x16, x12
    add	x16, x15, x12
    ldrb	w15, [x15]
    orr	x14, x14, x15, lsl #8
    ldrb	w15, [x16]
    orr	x14, x14, x15
    add	x15, x16, x12
    add	x16, x15, x12
    ldrb	w15, [x15]
    lsl	x15, x15, #8
    orr	x14, x15, x14, lsl #16
    ldrb	w15, [x16]
    orr	x14, x14, x15
    ldrb	w15, [x16, x12]
    orr	x17, x15, x14, lsl #8
    mov	w14, #3                         ; =0x3
    csel	x14, x14, xzr, ne
    add	x14, x0, x14
    add	x4, x14, #48
    mov	w14, #64                        ; =0x40
    mov	w15, #62                        ; =0x3e
    mov	w3, #60                         ; =0x3c
LBB1_12:                                ; %bb.validate
    mov	x5, #0                          ; =0x0
    add	x15, x0, x15
    add	x16, x15, x13
    ldrb	w15, [x16]
    ldrb	w16, [x16, x12]
    orr	x6, x16, x15, lsl #8
    cbz	x6, LBB1_19
; %bb.13:                               ; %bb.validate
    add	x0, x0, x3
    add	x0, x0, x13
    ldrb	w13, [x0]
    ldrb	w3, [x0, x12]
    orr	x7, x3, x13, lsl #8
    cmp	x6, x7
    b.hs	LBB1_19
; %bb.14:                               ; %bb.validate
    subs	x1, x1, x17
    mov	x0, x5
    b.lo	LBB1_17
; %bb.15:                               ; %next.186
    umull	x0, w14, w7
    cmp	x0, x1
    b.ls	LBB1_18
LBB1_16:
    mov	x0, #0                          ; =0x0
LBB1_17:                                ; %common.ret
    ret
LBB1_18:                                ; %next.197
    ldrb	w1, [x4]
    add	x0, x4, x12
    add	x4, x0, x12
    ldrb	w5, [x0]
    ldrb	w6, [x4]
    ldrb	w12, [x4, x12]
    movi.2d	v0, #0000000000000000
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], w11
    movi.2d	v2, #0000000000000000
    mov.b	v2[0], w8
    stp	d1, d2, [x2]
    mov	w0, #1                          ; =0x1
    str	x0, [x2, #16]
    dup.2d	v1, x17
Lloh0:
    adrp	x8, lCPI1_0@PAGE
Lloh1:
    ldr	q2, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v2, v1, v2
Lloh2:
    adrp	x8, lCPI1_1@PAGE
Lloh3:
    ldr	q3, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v3, v1, v3
Lloh4:
    adrp	x8, lCPI1_2@PAGE
Lloh5:
    ldr	q4, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v4, v1, v4
Lloh6:
    adrp	x8, lCPI1_3@PAGE
Lloh7:
    ldr	q5, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v1, v1, v5
    movi.2d	v5, #0000000000000000
    mov.b	v5[0], w10
    mov.b	v5[1], w9
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v3, v2
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    stp	d5, d1, [x2, #24]
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], w12
    mov.b	v1[1], w6
    mov.b	v1[2], w5
    mov.b	v1[3], w1
    movi.2d	v2, #0000000000000000
    mov.b	v2[0], w14
    stp	d1, d2, [x2, #40]
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], w3
    mov.b	v1[1], w13
    mov.b	v0[0], w16
    mov.b	v0[1], w15
    stp	d1, d0, [x2, #56]
    ret
LBB1_19:
    mov	x0, x5
    ret
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_elf_section
lCPI2_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI2_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_elf_section
    .p2align	2
_asmx_elf_section:                      ; @asmx_elf_section
; %bb.0:                                ; %entry
    sub	sp, sp, #160
    stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
    ldr	x8, [x2, #56]
    cmp	x3, x8
    b.hs	LBB2_17
; %bb.1:                                ; %next.238
    str	x1, [sp]                        ; 8-byte Spill
    ldr	x8, [x2, #48]
    ldr	x13, [x2, #32]
    mul	x12, x8, x3
    add	x8, x0, x13
    add	x16, x12, x8
    ldp	x11, x8, [x2]
    mov	w9, #4                          ; =0x4
    mov	w10, #8                         ; =0x8
    str	x11, [sp, #48]                  ; 8-byte Spill
    cmp	x11, #2
    csel	x15, x10, x9, eq
    sub	x9, x15, #1
    mov	w10, #3                         ; =0x3
    cmp	x8, #2
    csel	x8, xzr, x10, eq
    mov	w10, #1                         ; =0x1
    cneg	x11, x10, ne
    add	x5, x8, x16
    add	x8, x5, x11
    ldrb	w10, [x5]
    str	w10, [sp, #12]                  ; 4-byte Spill
    ldrb	w1, [x8]
    add	x8, x8, x11
    ldrb	w6, [x8]
    ldrb	w19, [x8, x11]
    str	x5, [sp, #24]                   ; 8-byte Spill
    ldrb	w8, [x5, #4]!
    str	x8, [sp, #40]                   ; 8-byte Spill
    add	x8, x5, x11
    add	x10, x8, x11
    ldrb	w8, [x8]
    str	x8, [sp, #32]                   ; 8-byte Spill
    ldrb	w3, [x10]
    ldrb	w8, [x10, x11]
    str	x8, [sp, #56]                   ; 8-byte Spill
    csel	x17, xzr, x9, eq
    add	x8, x16, x17
    ldrb	w8, [x8, #8]
    add	x10, x11, x13
    add	x10, x10, x0
    add	x10, x17, x10
    add	x10, x10, x12
    add	x14, x10, #8
    sub	x2, x15, #1
LBB2_2:                                 ; %next.27.i96
                                        ; =>This Inner Loop Header: Depth=1
    mov	x27, x8
    ldrb	w30, [x14]
    mov	x8, x30
    bfi	x8, x27, #8, #56
    add	x14, x14, x11
    subs	x2, x2, #1
    b.ne	LBB2_2
; %bb.3:                                ; %asmx_elf_word.exit108
    lsl	x7, x27, #8
    add	x8, x15, #8
    add	x10, x8, x16
    ldrb	w14, [x10, x17]
    add	x10, x17, x15
    add	x10, x10, x11
    add	x10, x10, x13
    add	x10, x10, x0
    add	x10, x10, x12
    add	x2, x10, #8
    sub	x20, x15, #1
LBB2_4:                                 ; %next.27.i118
                                        ; =>This Inner Loop Header: Depth=1
    mov	x25, x14
    ldrb	w26, [x2]
    mov	x14, x26
    bfi	x14, x25, #8, #56
    add	x2, x2, x11
    subs	x20, x20, #1
    b.ne	LBB2_4
; %bb.5:                                ; %asmx_elf_word.exit130
    lsl	x2, x25, #8
    add	x14, x8, x15
    add	x8, x14, x16
    ldrb	w8, [x8, x17]
    add	x10, x17, x11
    add	x10, x10, x13
    add	x10, x10, x0
    add	x10, x10, x12
    add	x10, x10, x15, lsl #1
    add	x20, x10, #8
    sub	x21, x15, #1
LBB2_6:                                 ; %next.27.i140
                                        ; =>This Inner Loop Header: Depth=1
    mov	x22, x8
    ldrb	w24, [x20]
    mov	x8, x24
    bfi	x8, x22, #8, #56
    add	x20, x20, x11
    subs	x21, x21, #1
    b.ne	LBB2_6
; %bb.7:                                ; %asmx_elf_word.exit152
    lsl	x28, x22, #8
    add	x20, x15, x16
    add	x10, x15, x16
    str	x10, [sp, #16]                  ; 8-byte Spill
    add	x10, x20, x14
    ldrb	w14, [x10, x17]
    add	x10, x17, x11
    add	x10, x10, x13
    add	x10, x10, x0
    add	x10, x10, x12
    add	x20, x15, x15, lsl #1
    add	x10, x10, x20
    add	x20, x10, #8
    sub	x10, x15, #1
LBB2_8:                                 ; %next.27.i162
                                        ; =>This Inner Loop Header: Depth=1
    mov	x21, x14
    ldrb	w23, [x20]
    mov	x14, x23
    bfi	x14, x21, #8, #56
    add	x20, x20, x11
    subs	x10, x10, #1
    b.ne	LBB2_8
; %bb.9:                                ; %asmx_elf_word.exit174
    movi.2d	v3, #0000000000000000
    mov.b	v3[0], w19
    mov.b	v3[1], w6
    mov.b	v3[2], w1
    movi.2d	v4, #0000000000000000
    ldr	w10, [sp, #12]                  ; 4-byte Reload
    mov.b	v3[3], w10
    ldr	x10, [sp, #56]                  ; 8-byte Reload
    mov.b	v4[0], w10
    mov.b	v4[1], w3
Lloh8:
    adrp	x10, lCPI2_0@PAGE
Lloh9:
    ldr	q0, [x10, lCPI2_0@PAGEOFF]
Lloh10:
    adrp	x10, lCPI2_1@PAGE
Lloh11:
    ldr	q1, [x10, lCPI2_1@PAGEOFF]
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    mov.b	v4[2], w20
    mov.b	v4[3], w19
    fmov	s2, w30
    lsr	x10, x7, #16
    dup.2d	v5, x7
    lsr	x1, x7, #24
    ushl.2d	v6, v5, v0
    ushl.2d	v5, v5, v1
    xtn.2s	v5, v5
    mov.b	v2[1], w27
    mov.s	w6, v5[1]
    xtn.2s	v6, v6
    mov.b	v2[2], w10
    mov.s	w7, v6[1]
    mov.b	v2[3], w1
    lsl	x10, x21, #8
    mov.b	v2[4], v6[0]
    mov.b	v2[5], w7
    stp	d3, d4, [x4]
    mov.b	v2[6], v5[0]
    mov.b	v2[7], w6
    lsr	x1, x2, #16
    dup.2d	v3, x2
    lsr	x2, x2, #24
    ushl.2d	v4, v3, v0
    ushl.2d	v3, v3, v1
    xtn.2s	v3, v3
    fmov	s5, w26
    mov.s	w6, v3[1]
    xtn.2s	v4, v4
    mov.b	v5[1], w25
    mov.s	w7, v4[1]
    mov.b	v5[2], w1
    mov.b	v5[3], w2
    mov.b	v5[4], v4[0]
    mov.b	v5[5], w7
    mov.b	v5[6], v3[0]
    mov.b	v5[7], w6
    stp	d2, d5, [x4, #16]
    lsr	x2, x28, #16
    lsr	x6, x28, #24
    dup.2d	v2, x28
    ushl.2d	v3, v2, v0
    ushl.2d	v2, v2, v1
    xtn.2s	v4, v2
    mov.s	w1, v4[1]
    fmov	s2, w24
    xtn.2s	v3, v3
    mov.b	v2[1], w22
    mov.s	w7, v3[1]
    mov.b	v2[2], w2
    mov.b	v2[3], w6
    mov.b	v2[4], v3[0]
    mov.b	v2[5], w7
    mov.b	v2[6], v4[0]
    lsr	x2, x10, #16
    lsr	x6, x10, #24
    dup.2d	v3, x10
    ushl.2d	v4, v3, v0
    ushl.2d	v3, v3, v1
    xtn.2s	v3, v3
    mov.s	w7, v3[1]
    xtn.2s	v4, v4
    mov.s	w10, v4[1]
    fmov	s5, w23
    mov.b	v5[1], w21
    mov.b	v5[2], w2
    mov.b	v5[3], w6
    mov.b	v5[4], v4[0]
    mov.b	v5[5], w10
    mov.b	v5[6], v3[0]
    lsl	x10, x3, #8
    orr	x10, x10, x19, lsl #24
    orr	x10, x10, x20, lsl #16
    mov	w2, #24                         ; =0x18
    mov	w6, #40                         ; =0x28
    ldr	x19, [sp, #48]                  ; 8-byte Reload
    cmp	x19, #2
    csel	x24, x6, x2, eq
    mov.b	v2[7], w1
    mov.b	v5[7], w7
    stp	d2, d5, [x4, #32]
    ldr	x1, [sp, #24]                   ; 8-byte Reload
    add	x1, x1, x24
    add	x2, x1, x11
    ldrb	w6, [x1]
    ldrb	w7, [x2]
    add	x1, x2, x11
    ldrb	w21, [x1]
    ldrb	w22, [x1, x11]
    add	x1, x5, x24
    add	x3, x1, x11
    ldrb	w1, [x1]
    ldrb	w2, [x3]
    add	x3, x3, x11
    ldrb	w19, [x3, x11]
    ldrb	w5, [x3]
    add	x25, x24, #8
    add	x16, x25, x16
    ldrb	w23, [x16, x17]
    add	x16, x17, x24
    add	x16, x16, x11
    add	x16, x16, x13
    add	x16, x16, x0
    add	x16, x16, x12
    add	x20, x16, #8
    sub	x26, x15, #1
LBB2_10:                                ; %next.27.i226
                                        ; =>This Inner Loop Header: Depth=1
    mov	x16, x23
    ldrb	w3, [x20]
    mov	x23, x3
    bfi	x23, x16, #8, #56
    add	x20, x20, x11
    subs	x26, x26, #1
    b.ne	LBB2_10
; %bb.11:                               ; %asmx_elf_word.exit238
    lsl	x23, x16, #8
    ldr	x20, [sp, #16]                  ; 8-byte Reload
    add	x20, x20, x25
    ldrb	w20, [x20, x17]
    add	x17, x17, x24
    add	x15, x17, x15
    add	x15, x15, x11
    add	x13, x15, x13
    add	x13, x13, x0
    add	x12, x13, x12
    add	x15, x12, #8
LBB2_12:                                ; %next.27.i248
                                        ; =>This Inner Loop Header: Depth=1
    mov	x12, x20
    ldrb	w13, [x15]
    mov	x20, x13
    bfi	x20, x12, #8, #56
    add	x15, x15, x11
    subs	x9, x9, #1
    b.ne	LBB2_12
; %bb.13:                               ; %asmx_elf_word.exit260
    lsl	x11, x12, #8
    movi.2d	v2, #0000000000000000
    movi.2d	v3, #0000000000000000
    mov.b	v3[0], w22
    mov.b	v3[1], w21
    mov.b	v3[2], w7
    mov.b	v3[3], w6
    mov.b	v2[0], w19
    mov.b	v2[1], w5
    mov.b	v2[2], w2
    ldr	x9, [sp, #56]                   ; 8-byte Reload
    orr	x9, x10, x9
    mov.b	v2[3], w1
    stp	d3, d2, [x4, #48]
    lsr	x10, x23, #16
    lsr	x15, x23, #24
    dup.2d	v2, x23
    ushl.2d	v3, v2, v0
    ushl.2d	v2, v2, v1
    xtn.2s	v4, v2
    mov.s	w17, v4[1]
    xtn.2s	v3, v3
    mov.s	w0, v3[1]
    fmov	s2, w3
    mov.b	v2[1], w16
    mov.b	v2[2], w10
    mov.b	v2[3], w15
    mov.b	v2[4], v3[0]
    mov.b	v2[5], w0
    mov.b	v2[6], v4[0]
    mov.b	v2[7], w17
    lsr	x10, x11, #16
    lsr	x15, x11, #24
    dup.2d	v3, x11
    ushl.2d	v1, v3, v1
    xtn.2s	v1, v1
    mov.s	w11, v1[1]
    ushl.2d	v0, v3, v0
    xtn.2s	v0, v0
    mov.s	w16, v0[1]
    fmov	s3, w13
    mov.b	v3[1], w12
    mov.b	v3[2], w10
    mov.b	v3[3], w15
    mov.b	v3[4], v0[0]
    mov.b	v3[5], w16
    mov.b	v3[6], v1[0]
    mov.b	v3[7], w11
    stp	d2, d3, [x4, #64]
    cmp	x9, #8
    b.eq	LBB2_16
; %bb.14:                               ; %next.393
    ldr	x9, [sp]                        ; 8-byte Reload
    subs	x8, x9, x8
    b.lo	LBB2_17
; %bb.15:                               ; %next.393
    cmp	x14, x8
    b.hi	LBB2_17
LBB2_16:
    mov	w0, #1                          ; =0x1
    b	LBB2_18
LBB2_17:                                ; %bb.invalid
    mov	x0, #0                          ; =0x0
LBB2_18:                                ; %common.ret
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
                                        ; -- End function
    .globl	_asmx_elf_string                ; -- Begin function asmx_elf_string
    .p2align	2
_asmx_elf_string:                       ; @asmx_elf_string
; %bb.0:                                ; %entry
    subs	x8, x1, x2
    b.ls	LBB3_4
; %bb.1:                                ; %next.417.preheader
    add	x9, x2, x0
LBB3_2:                                 ; %next.417
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w10, [x9], #1
    cbz	w10, LBB3_5
; %bb.3:                                ; %bb.scan
                                        ;   in Loop: Header=BB3_2 Depth=1
    subs	x8, x8, #1
    b.ne	LBB3_2
LBB3_4:
    mov	x0, #0                          ; =0x0
    ret
LBB3_5:                                 ; %bb.valid
    add	x0, x2, x0
    ret
                                        ; -- End function
    .globl	_asmx_validate_native_elf       ; -- Begin function asmx_validate_native_elf
    .p2align	2
_asmx_validate_native_elf:              ; @asmx_validate_native_elf
; %bb.0:                                ; %entry
    stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
    sub	x24, x2, #1
    cmp	x24, #15
    b.hi	LBB4_9
; %bb.1:                                ; %next.441
    mov	x20, x3
    mov	x23, x2
    mov	x19, x4
    mov	x22, x0
    mov	x21, x1
    mov	x2, x3
    bl	_asmx_elf_header
    cbz	x0, LBB4_10
; %bb.2:                                ; %next.450
Lloh12:
    adrp	x8, _native_elf_machine@PAGE
Lloh13:
    add	x8, x8, _native_elf_machine@PAGEOFF
    ldr	h0, [x8, x24, lsl #1]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    ldr	x9, [x20, #24]
    cmp	x9, x8
    b.ne	LBB4_9
; %bb.3:                                ; %next.463
    lsl	x8, x24, #2
Lloh14:
    adrp	x9, _native_elf_layout@PAGE
Lloh15:
    add	x9, x9, _native_elf_layout@PAGEOFF
    ldrb	w10, [x8, x9]
    ldr	x11, [x20]
    cmp	x11, x10
    b.ne	LBB4_9
; %bb.4:                                ; %next.478
    add	x8, x9, x8
    ldrb	w9, [x8, #1]
    ldr	x10, [x20, #8]
    cmp	x10, x9
    b.ne	LBB4_9
; %bb.5:                                ; %next.487
    ldrb	w9, [x8, #2]
    ldrb	w10, [x8, #3]
    ldr	x8, [x20, #40]
    and	x9, x8, x9
    cmp	x9, x10
    b.ne	LBB4_9
; %bb.6:                                ; %next.501
    and	x9, x23, #0x1e
    and	x8, x8, #0xf000
    cmp	x8, #1, lsl #12                 ; =4096
    ccmp	x9, #14, #0, ne
    b.eq	LBB4_9
; %bb.7:                                ; %bb.section_names
    ldr	x3, [x20, #64]
    mov	x0, x22
    mov	x1, x21
    mov	x2, x20
    mov	x4, x19
    bl	_asmx_elf_section
    cbz	x0, LBB4_10
; %bb.8:                                ; %next.530
    ldr	x8, [x19, #8]
    cmp	x8, #3
    cset	w0, eq
    b	LBB4_10
LBB4_9:
    mov	x0, #0                          ; =0x0
LBB4_10:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_native_elf_machine             ; @native_elf_machine
_native_elf_machine:
    .asciz	">\000\267\000\363\000(\000(\000\025\000\025\000\026\000\002\001\003\000\363\000\b\000\b\000\b\000\b\000+"

    .globl	_native_elf_layout              ; @native_elf_layout
_native_elf_layout:
    .asciz	"\002\001\000\000\002\001\000\000\002\001\000\000\001\001\000\000\001\001\000\000\002\001\003\002\002\002\003\002\002\002\000\000\002\001\007\003\001\001\000\000\001\001\016\004\002\002\000\000\002\001\000\000\001\002\000\000\001\001\000\000\002\002\000"

.subsections_via_symbols
