    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_streq                     ; -- Begin function asmx_streq
    .p2align	2
_asmx_streq:                            ; @asmx_streq
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    ldrb	w9, [x1]
    cmp	w8, w9
    b.ne	LBB0_4
; %bb.1:                                ; %next.10.preheader
    add	x9, x0, #1
    add	x10, x1, #1
    mov	w0, #1                          ; =0x1
LBB0_2:                                 ; %next.10
                                        ; =>This Inner Loop Header: Depth=1
    cbz	w8, LBB0_5
; %bb.3:                                ; %next.12
                                        ;   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x9], #1
    ldrb	w11, [x10], #1
    cmp	w8, w11
    b.eq	LBB0_2
LBB0_4:
    mov	x0, #0                          ; =0x0
LBB0_5:                                 ; %common.ret
    ret
                                        ; -- End function
    .globl	_asmx_x86_register              ; -- Begin function asmx_x86_register
    .p2align	2
_asmx_x86_register:                     ; @asmx_x86_register
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    cmp	w8, #37
    b.ne	LBB1_7
; %bb.1:                                ; %next.26
    mov	w8, #15                         ; =0xf
    mov	w9, #10                         ; =0xa
    cmp	x1, #50
    csel	x9, x9, x8, eq
    ldrb	w8, [x0, #1]
    mov	w10, #5                         ; =0x5
    cmp	x1, #52
    csel	x9, x10, x9, eq
    cmp	x1, #56
    csel	x9, xzr, x9, eq
    add	x10, x0, #2
Lloh0:
    adrp	x0, _x86_registers@PAGE
Lloh1:
    add	x0, x0, _x86_registers@PAGEOFF
    add	x11, x9, x0
    add	x11, x11, #1
    b	LBB1_3
LBB1_2:                                 ; %next.59
                                        ;   in Loop: Header=BB1_3 Depth=1
    ldrb	w12, [x0, #20]!
    add	x11, x11, #20
    cbz	w12, LBB1_7
LBB1_3:                                 ; %next.33
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_5 Depth 2
    ldrb	w12, [x0, x9]
    cmp	w8, w12
    b.ne	LBB1_2
; %bb.4:                                ; %next.10.i.preheader
                                        ;   in Loop: Header=BB1_3 Depth=1
    mov	x12, x11
    mov	x13, x10
    mov	x14, x8
LBB1_5:                                 ; %next.10.i
                                        ;   Parent Loop BB1_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    cbz	w14, LBB1_8
; %bb.6:                                ; %next.12.i
                                        ;   in Loop: Header=BB1_5 Depth=2
    ldrb	w14, [x13], #1
    ldrb	w15, [x12], #1
    cmp	w14, w15
    b.eq	LBB1_5
    b	LBB1_2
LBB1_7:
    mov	x0, #0                          ; =0x0
LBB1_8:                                 ; %common.ret
    ret
    .loh AdrpAdd	Lloh0, Lloh1
                                        ; -- End function
    .globl	_asmx_x86_preserved_index       ; -- Begin function asmx_x86_preserved_index
    .p2align	2
_asmx_x86_preserved_index:              ; @asmx_x86_preserved_index
; %bb.0:                                ; %entry
Lloh2:
    adrp	x8, _x86_registers@PAGE
Lloh3:
    add	x8, x8, _x86_registers@PAGEOFF
    sub	x8, x0, x8
    sub	x8, x8, #180
    mov	x9, #-3689348814741910324       ; =0xcccccccccccccccc
    movk	x9, #52429
    umulh	x9, x8, x9
    lsr	x9, x9, #4
    cmp	x8, #100
    csinv	x0, x9, xzr, ls
    ret
    .loh AdrpAdd	Lloh2, Lloh3
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86
lCPI3_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI3_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI3_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI3_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_x86
    .p2align	2
_asmx_lower_x86:                        ; @asmx_lower_x86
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
    ldr	x9, [x2]
    cmp	x3, #1
    b.eq	LBB3_9
; %bb.1:                                ; %entry
    cmp	x3, #4
    b.ne	LBB3_37
; %bb.2:                                ; %next.94
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_37
; %bb.3:                                ; %bb.opcode.preheader
    ldrb	w8, [x9], #1
Lloh4:
    adrp	x24, _x86_opcodes@PAGE
Lloh5:
    add	x24, x24, _x86_opcodes@PAGEOFF
    add	x10, x24, #1
    mov	w11, #109                       ; =0x6d
    mov	x21, x24
    b	LBB3_5
LBB3_4:                                 ; %next.114
                                        ;   in Loop: Header=BB3_5 Depth=1
    mov	x19, #0                         ; =0x0
    ldrb	w11, [x21, #20]!
    add	x10, x10, #20
    cbz	w11, LBB3_38
LBB3_5:                                 ; %next.107
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_7 Depth 2
    cmp	w8, w11
    b.ne	LBB3_4
; %bb.6:                                ; %next.10.i.preheader
                                        ;   in Loop: Header=BB3_5 Depth=1
    mov	x11, x10
    mov	x12, x9
    mov	x13, x8
LBB3_7:                                 ; %next.10.i
                                        ;   Parent Loop BB3_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    cbz	w13, LBB3_16
; %bb.8:                                ; %next.12.i
                                        ;   in Loop: Header=BB3_7 Depth=2
    ldrb	w13, [x12], #1
    ldrb	w14, [x11], #1
    cmp	w13, w14
    b.eq	LBB3_7
    b	LBB3_4
LBB3_9:                                 ; %bb.single_instruction
    ldrb	w8, [x9]
    cmp	w8, #114
    b.ne	LBB3_37
; %bb.10:                               ; %next.10.i73.preheader
    add	x10, x9, #1
    mov	w12, #114                       ; =0x72
Lloh6:
    adrp	x11, _x86_ret@PAGE+1
Lloh7:
    add	x11, x11, _x86_ret@PAGEOFF+1
    mov	w19, #2                         ; =0x2
Lloh8:
    adrp	x8, _return_text@PAGE
Lloh9:
    add	x8, x8, _return_text@PAGEOFF
LBB3_11:                                ; %next.10.i73
                                        ; =>This Inner Loop Header: Depth=1
    cbz	w12, LBB3_23
; %bb.12:                               ; %next.12.i78
                                        ;   in Loop: Header=BB3_11 Depth=1
    ldrb	w12, [x10], #1
    ldrb	w13, [x11], #1
    cmp	w12, w13
    b.eq	LBB3_11
; %bb.13:                               ; %next.10.i91.preheader
    add	x9, x9, #1
    mov	w11, #114                       ; =0x72
Lloh10:
    adrp	x10, _x86_retq@PAGE+1
Lloh11:
    add	x10, x10, _x86_retq@PAGEOFF+1
    mov	w19, #2                         ; =0x2
Lloh12:
    adrp	x8, _return_text@PAGE
Lloh13:
    add	x8, x8, _return_text@PAGEOFF
LBB3_14:                                ; %next.10.i91
                                        ; =>This Inner Loop Header: Depth=1
    cbz	w11, LBB3_23
; %bb.15:                               ; %next.12.i96
                                        ;   in Loop: Header=BB3_14 Depth=1
    ldrb	w11, [x9], #1
    ldrb	w12, [x10], #1
    cmp	w11, w12
    b.eq	LBB3_14
    b	LBB3_37
LBB3_16:                                ; %bb.operands
    ldr	x10, [x2, #24]
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	LBB3_37
; %bb.17:                               ; %next.26.i
    ldrb	w20, [x21, #16]
    ldrb	w22, [x21, #17]
    cmp	w20, #50
    mov	w8, #15                         ; =0xf
    mov	w9, #10                         ; =0xa
    csel	x9, x9, x8, eq
    ldrb	w8, [x10, #1]
    cmp	w20, #52
    mov	w11, #5                         ; =0x5
    csel	x9, x11, x9, eq
    cmp	w20, #56
    csel	x9, xzr, x9, eq
    add	x10, x10, #2
Lloh14:
    adrp	x23, _x86_registers@PAGE
Lloh15:
    add	x23, x23, _x86_registers@PAGEOFF
    add	x11, x9, x23
    add	x11, x11, #1
    b	LBB3_19
LBB3_18:                                ; %next.59.i
                                        ;   in Loop: Header=BB3_19 Depth=1
    mov	x19, #0                         ; =0x0
    ldrb	w12, [x23, #20]!
    add	x11, x11, #20
    cbz	w12, LBB3_38
LBB3_19:                                ; %next.33.i
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_21 Depth 2
    ldrb	w12, [x23, x9]
    cmp	w8, w12
    b.ne	LBB3_18
; %bb.20:                               ; %next.10.i.i.preheader
                                        ;   in Loop: Header=BB3_19 Depth=1
    mov	x12, x11
    mov	x13, x10
    mov	x14, x8
LBB3_21:                                ; %next.10.i.i
                                        ;   Parent Loop BB3_19 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    cbz	w14, LBB3_25
; %bb.22:                               ; %next.12.i.i
                                        ;   in Loop: Header=BB3_21 Depth=2
    ldrb	w14, [x13], #1
    ldrb	w15, [x12], #1
    cmp	w14, w15
    b.eq	LBB3_21
    b	LBB3_18
LBB3_23:
    mov	x2, x1
LBB3_24:                                ; %common.ret.sink.split
    mov	x1, x8
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    b	LBB3_38
LBB3_25:                                ; %asmx_x86_register.exit
    cbz	x23, LBB3_37
; %bb.26:                               ; %next.129
    ldr	x8, [x2, #8]
    ldrb	w9, [x8]
    mov	x25, x0
    cmp	w9, #36
    b.ne	LBB3_28
; %bb.27:                               ; %bb.immediate_source
    add	x20, x8, #1
    mov	x0, x20
    mov	x19, x1
    bl	_asmx_literal
    cbnz	x0, LBB3_36
    b	LBB3_37
LBB3_28:                                ; %next.137
    cmp	w22, #115
    b.ne	LBB3_34
; %bb.29:                               ; %bb.shift_source
    cmp	w9, #37
    b.ne	LBB3_37
; %bb.30:                               ; %next.171
    ldrb	w9, [x8, #1]
    cmp	w9, #99
    b.ne	LBB3_37
; %bb.31:                               ; %next.10.i55.preheader
    add	x8, x8, #2
    mov	w10, #99                        ; =0x63
Lloh16:
    adrp	x9, _x86_cl@PAGE+1
Lloh17:
    add	x9, x9, _x86_cl@PAGEOFF+1
Lloh18:
    adrp	x20, _x86_rcx@PAGE
Lloh19:
    add	x20, x20, _x86_rcx@PAGEOFF
LBB3_32:                                ; %next.10.i55
                                        ; =>This Inner Loop Header: Depth=1
    cbz	w10, LBB3_39
; %bb.33:                               ; %next.12.i60
                                        ;   in Loop: Header=BB3_32 Depth=1
    mov	x19, #0                         ; =0x0
    ldrb	w10, [x8], #1
    ldrb	w11, [x9], #1
    cmp	w10, w11
    b.eq	LBB3_32
    b	LBB3_38
LBB3_34:                                ; %next.141
    mov	x19, x1
    mov	x0, x8
    mov	x1, x20
    bl	_asmx_x86_register
    cbz	x0, LBB3_37
; %bb.35:                               ; %next.148
    add	x8, x24, #20
    cmp	w20, #52
    csel	x8, x8, x24, eq
Lloh20:
    adrp	x9, _x86_zero@PAGE
Lloh21:
    add	x9, x9, _x86_zero@PAGEOFF
    mov	w10, #109                       ; =0x6d
    cmp	x0, x23
    csel	x9, x9, x0, eq
    csel	w10, w10, w22, eq
    csel	x8, x8, x21, eq
    cmp	w22, #122
    csel	w22, w22, w10, ne
    csel	x20, x0, x9, ne
    csel	x21, x21, x8, ne
LBB3_36:                                ; %bb.render
    add	x8, x21, #8
    dup.2d	v0, x8
Lloh22:
    adrp	x9, lCPI3_0@PAGE
Lloh23:
    ldr	q1, [x9, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh24:
    adrp	x9, lCPI3_1@PAGE
Lloh25:
    ldr	q3, [x9, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh26:
    adrp	x9, lCPI3_2@PAGE
Lloh27:
    ldr	q5, [x9, lCPI3_2@PAGEOFF]
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v4, v0
    lsr	w9, w8, #8
    fmov	s4, w8
    mov.s	v4[1], w9
    xtn2.4s	v4, v2
    uzp1.8h	v0, v4, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    dup.2d	v0, x23
    ushl.2d	v2, v0, v1
Lloh28:
    adrp	x8, lCPI3_3@PAGE
Lloh29:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v6, v0, v4
    ushl.2d	v7, v0, v5
    ushl.2d	v0, v0, v3
    uzp1.4s	v0, v0, v7
    uzp1.4s	v2, v6, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x20
    str	d0, [x19, #8]
    ushl.2d	v0, v2, v1
    ushl.2d	v1, v2, v4
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v4
    uzp1.4s	v0, v1, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    mov	x2, x19
    str	d0, [x19, #16]
Lloh30:
    adrp	x8, _binary_text@PAGE
Lloh31:
    add	x8, x8, _binary_text@PAGEOFF
    and	w9, w22, #0xff
Lloh32:
    adrp	x10, _move_text@PAGE
Lloh33:
    add	x10, x10, _move_text@PAGEOFF
    cmp	w9, #109
    csel	x8, x10, x8, eq
    mov	w19, #1                         ; =0x1
    mov	x0, x25
    b	LBB3_24
LBB3_37:
    mov	x19, #0                         ; =0x0
LBB3_38:                                ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB3_39:
    mov	x19, x1
    mov	w22, #115                       ; =0x73
    b	LBB3_36
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_x86_registers                  ; @x86_registers
_x86_registers:
    .asciz	"rax\000\000eax\000\000ax\000\000\000al\000\000\000rcx\000\000ecx\000\000cx\000\000\000cl\000\000\000rdx\000\000edx\000\000dx\000\000\000dl\000\000\000rdi\000\000edi\000\000di\000\000\000dil\000\000rsi\000\000esi\000\000si\000\000\000sil\000\000r8\000\000\000r8d\000\000r8w\000\000r8b\000\000r9\000\000\000r9d\000\000r9w\000\000r9b\000\000r10\000\000r10d\000r10w\000r10b\000r11\000\000r11d\000r11w\000r11b\000rbx\000\000ebx\000\000bx\000\000\000bl\000\000\000rbp\000\000ebp\000\000bp\000\000\000bpl\000\000r12\000\000r12d\000r12w\000r12b\000r13\000\000r13d\000r13w\000r13b\000r14\000\000r14d\000r14w\000r14b\000r15\000\000r15d\000r15w\000r15b\000"

    .globl	_x86_opcodes                    ; @x86_opcodes
_x86_opcodes:
    .asciz	"movq\000\000\000\000mov\000\000\000\000\0008m\000\000movl\000\000\000\000mov32\000\000\0004m\000\000movabsq\000mov\000\000\000\000\0008m\000\000addq\000\000\000\000add\000\000\000\000\0008b\000\000addl\000\000\000\000add32\000\000\0004b\000\000subq\000\000\000\000sub\000\000\000\000\0008b\000\000subl\000\000\000\000sub32\000\000\0004b\000\000imulq\000\000\000mul\000\000\000\000\0008b\000\000imull\000\000\000mul32\000\000\0004b\000\000xorq\000\000\000\000xor\000\000\000\000\0008z\000\000xorl\000\000\000\000xor32\000\000\0004z\000\000andq\000\000\000\000and\000\000\000\000\0008b\000\000andl\000\000\000\000and32\000\000\0004b\000\000orq\000\000\000\000\000or\000\000\000\000\000\0008b\000\000orl\000\000\000\000\000or32\000\000\000\0004b\000\000salq\000\000\000\000shl\000\000\000\000\0008s\000\000sall\000\000\000\000shl32\000\000\0004s\000\000shlq\000\000\000\000shl\000\000\000\000\0008s\000\000shll\000\000\000\000shl32\000\000\0004s\000\000shrq\000\000\000\000lshr\000\000\000\0008s\000\000shrl\000\000\000\000lshr32\000\0004s\000\000sarq\000\000\000\000ashr\000\000\000\0008s\000\000sarl\000\000\000\000ashr32\000\0004s\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_cl                         ; @x86_cl
_x86_cl:
    .asciz	"cl"

    .globl	_x86_rcx                        ; @x86_rcx
_x86_rcx:
    .asciz	"rcx"

    .globl	_x86_zero                       ; @x86_zero
_x86_zero:
    .asciz	"0"

    .globl	_x86_ret                        ; @x86_ret
_x86_ret:
    .asciz	"ret"

    .globl	_x86_retq                       ; @x86_retq
_x86_retq:
    .asciz	"retq"

    .globl	_return_text                    ; @return_text
_return_text:
    .asciz	"    ret rax\n"

    .globl	_move_text                      ; @move_text
_move_text:
    .asciz	"    #a #b, #c\n"

    .globl	_binary_text                    ; @binary_text
_binary_text:
    .asciz	"    #a #b, #b, #c\n"

.subsections_via_symbols
