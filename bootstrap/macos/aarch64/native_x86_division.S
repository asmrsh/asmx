    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_division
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
    .globl	_asmx_lower_x86_division
    .p2align	2
_asmx_lower_x86_division:               ; @asmx_lower_x86_division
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
    mov	x19, x1
    mov	x21, x0
    ldr	x0, [x2]
    subs	x23, x3, #1
    b.ne	LBB0_6
; %bb.1:                                ; %bb.extend
Lloh0:
    adrp	x1, _x86_division_extend@PAGE
Lloh1:
    add	x1, x1, _x86_division_extend@PAGEOFF
    mov	w2, #9                          ; =0x9
    bl	_asmx_x86_find
    cbz	x0, LBB0_22
; %bb.2:                                ; %next.164
    ldrb	w8, [x0, #8]
    cbz	w8, LBB0_20
; %bb.3:                                ; %next.164
    cmp	w8, #2
    b.eq	LBB0_19
; %bb.4:                                ; %next.164
    cmp	w8, #1
    b.ne	LBB0_23
; %bb.5:                                ; %bb.extend_wide
Lloh2:
    adrp	x1, _x86_division_sign_wide@PAGE
Lloh3:
    add	x1, x1, _x86_division_sign_wide@PAGEOFF
    b	LBB0_21
LBB0_6:                                 ; %next.10
    mov	x20, x4
    mov	x24, x3
    mov	x22, x2
Lloh4:
    adrp	x1, _x86_division_ops@PAGE
Lloh5:
    add	x1, x1, _x86_division_ops@PAGEOFF
    mov	w2, #9                          ; =0x9
    bl	_asmx_x86_find
    cbz	x0, LBB0_22
; %bb.7:                                ; %next.19
    ldrb	w25, [x0, #8]
    cmp	x24, #2
    b.ne	LBB0_10
; %bb.8:                                ; %next.29
    ldur	x0, [x22, #8]
    tst	x25, #0x2
    mov	w8, #56                         ; =0x38
    mov	w9, #52                         ; =0x34
    csel	x1, x9, x8, eq
    bl	_asmx_x86_register
    cbz	x0, LBB0_22
; %bb.9:                                ; %next.40
    mov	x3, x0
Lloh6:
    adrp	x1, _x86_division_operand@PAGE
Lloh7:
    add	x1, x1, _x86_division_operand@PAGEOFF
    mov	x0, x21
    b	LBB0_12
LBB0_10:                                ; %bb.memory
    add	x1, x22, #8
    mov	x0, x21
    mov	x2, x23
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB0_22
; %bb.11:                               ; %next.65
Lloh8:
    adrp	x8, _x86_division_width_wide@PAGE
Lloh9:
    add	x8, x8, _x86_division_width_wide@PAGEOFF
Lloh10:
    adrp	x9, _x86_division_width_word@PAGE
Lloh11:
    add	x9, x9, _x86_division_width_word@PAGEOFF
    tst	x25, #0x2
    csel	x3, x9, x8, eq
Lloh12:
    adrp	x1, _x86_division_memory@PAGE
Lloh13:
    add	x1, x1, _x86_division_memory@PAGEOFF
LBB0_12:                                ; %bb.divide
    mov	x2, x19
    bl	_asmx_render
    strb	wzr, [x20, #40]
    tbnz	w25, #1, LBB0_14
; %bb.13:                               ; %next.85
Lloh14:
    adrp	x1, _x86_division_word_input@PAGE
Lloh15:
    add	x1, x1, _x86_division_word_input@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh16:
    adrp	x8, _x86_division_word_signed@PAGE
Lloh17:
    add	x8, x8, _x86_division_word_signed@PAGEOFF
Lloh18:
    adrp	x9, _x86_division_word_unsigned@PAGE
Lloh19:
    add	x9, x9, _x86_division_word_unsigned@PAGEOFF
    tst	x25, #0x1
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x21, x0
Lloh20:
    adrp	x1, _x86_division_word_write@PAGE
Lloh21:
    add	x1, x1, _x86_division_word_write@PAGEOFF
    b	LBB0_21
LBB0_14:                                ; %bb.wide_input
Lloh22:
    adrp	x1, _x86_division_wide_input@PAGE
Lloh23:
    add	x1, x1, _x86_division_wide_input@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    tbz	w25, #0, LBB0_16
; %bb.15:                               ; %next.120
Lloh24:
    adrp	x1, _x86_division_wide_absolute@PAGE
Lloh25:
    add	x1, x1, _x86_division_wide_absolute@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB0_16:                                ; %bb.wide_loop
    add	x8, x20, #144
    ld1r.2d	{ v0 }, [x8]
Lloh26:
    adrp	x8, lCPI0_0@PAGE
Lloh27:
    ldr	q1, [x8, lCPI0_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh28:
    adrp	x8, lCPI0_1@PAGE
Lloh29:
    ldr	q2, [x8, lCPI0_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh30:
    adrp	x8, lCPI0_2@PAGE
Lloh31:
    ldr	q3, [x8, lCPI0_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh32:
    adrp	x8, lCPI0_3@PAGE
Lloh33:
    ldr	q4, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
Lloh34:
    adrp	x1, _x86_division_wide_loop@PAGE
Lloh35:
    add	x1, x1, _x86_division_wide_loop@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x21, x0
    tbz	w25, #0, LBB0_18
; %bb.17:                               ; %next.145
Lloh36:
    adrp	x1, _x86_division_wide_signed@PAGE
Lloh37:
    add	x1, x1, _x86_division_wide_signed@PAGEOFF
    mov	x0, x21
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x21, x0
LBB0_18:                                ; %bb.result
Lloh38:
    adrp	x1, _x86_division_wide_write@PAGE
Lloh39:
    add	x1, x1, _x86_division_wide_write@PAGEOFF
    b	LBB0_21
LBB0_19:                                ; %bb.extend_accumulator
Lloh40:
    adrp	x1, _x86_division_sign_accumulator@PAGE
Lloh41:
    add	x1, x1, _x86_division_sign_accumulator@PAGEOFF
    b	LBB0_21
LBB0_20:
Lloh42:
    adrp	x1, _x86_division_sign_word@PAGE
Lloh43:
    add	x1, x1, _x86_division_sign_word@PAGEOFF
LBB0_21:                                ; %bb.result
    mov	x0, x21
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
LBB0_22:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB0_23:
    mov	x0, #0                          ; =0x0
    b	LBB0_22
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_x86_division_ops               ; @x86_division_ops
_x86_division_ops:
    .asciz	"divl\000\000\000\000\000divq\000\000\000\000\002idivl\000\000\000\001idivq\000\000\000\003"

    .globl	_x86_division_extend            ; @x86_division_extend
_x86_division_extend:
    .asciz	"cltd\000\000\000\000\000cdq\000\000\000\000\000\000cqto\000\000\000\000\001cqo\000\000\000\000\000\001cltq\000\000\000\000\002cdqe\000\000\000\000\002"

    .globl	_x86_division_sign_word         ; @x86_division_sign_word
_x86_division_sign_word:
    .asciz	"    ashr32 rdx, rax, 31\n"

    .globl	_x86_division_sign_wide         ; @x86_division_sign_wide
_x86_division_sign_wide:
    .asciz	"    ashr rdx, rax, 63\n"

    .globl	_x86_division_sign_accumulator  ; @x86_division_sign_accumulator
_x86_division_sign_accumulator:
    .asciz	"    mov32s rax, rax\n"

    .globl	_x86_division_operand           ; @x86_division_operand
_x86_division_operand:
    .asciz	"    mov __asmx_div_d, #s\n"

    .globl	_x86_division_memory            ; @x86_division_memory
_x86_division_memory:
    .asciz	"    load#s __asmx_div_d, #c, #d\n"

    .globl	_x86_division_width_word        ; @x86_division_width_word
_x86_division_width_word:
    .asciz	"32"

    .globl	_x86_division_width_wide        ; @x86_division_width_wide
_x86_division_width_wide:
    .asciz	"64"

    .globl	_x86_division_word_input        ; @x86_division_word_input
_x86_division_word_input:
    .asciz	"    mov32 __asmx_div_lo, rax\n    shl __asmx_div_hi, rdx, 32\n    or __asmx_div_n, __asmx_div_hi, __asmx_div_lo\n"

    .globl	_x86_division_word_unsigned     ; @x86_division_word_unsigned
_x86_division_word_unsigned:
    .asciz	"    mov32 __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    udiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    ugt __asmx_div_error, __asmx_div_q, 0xffffffff\n    .asmx_trap_if __asmx_div_error\n    urem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	_x86_division_word_signed       ; @x86_division_word_signed
_x86_division_word_signed:
    .asciz	"    mov32s __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    sdiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    slt __asmx_div_below, __asmx_div_q, -2147483648\n    sgt __asmx_div_above, __asmx_div_q, 2147483647\n    or __asmx_div_error, __asmx_div_below, __asmx_div_above\n    .asmx_trap_if __asmx_div_error\n    srem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	_x86_division_word_write        ; @x86_division_word_write
_x86_division_word_write:
    .asciz	"    mov32 rax, __asmx_div_q\n    mov32 rdx, __asmx_div_r\n"

    .globl	_x86_division_wide_input        ; @x86_division_wide_input
_x86_division_wide_input:
    .asciz	"    mov __asmx_div_lo, rax\n    mov __asmx_div_r, rdx\n"

    .globl	_x86_division_wide_absolute     ; @x86_division_wide_absolute
_x86_division_wide_absolute:
    .asciz	"    slt __asmx_div_negative_n, __asmx_div_r, 0\n    slt __asmx_div_negative_d, __asmx_div_d, 0\n    xor __asmx_div_negative_q, __asmx_div_negative_n, __asmx_div_negative_d\n    sub __asmx_div_reversed_d, 0, __asmx_div_d\n    select __asmx_div_d, __asmx_div_negative_d, __asmx_div_reversed_d, __asmx_div_d\n    sub __asmx_div_reversed_lo, 0, __asmx_div_lo\n    xor __asmx_div_reversed_hi, __asmx_div_r, -1\n    eq __asmx_div_borrow, __asmx_div_lo, 0\n    add __asmx_div_reversed_hi, __asmx_div_reversed_hi, __asmx_div_borrow\n    select __asmx_div_lo, __asmx_div_negative_n, __asmx_div_reversed_lo, __asmx_div_lo\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_reversed_hi, __asmx_div_r\n"

    .globl	_x86_division_wide_loop         ; @x86_division_wide_loop
_x86_division_wide_loop:
    .asciz	"    uge __asmx_div_error, __asmx_div_r, __asmx_div_d\n    .asmx_trap_if __asmx_div_error\n    mov __asmx_div_q, 0\n    mov __asmx_div_i, 64\nasmx_div_loop_#0:\n    sub __asmx_div_i, __asmx_div_i, 1\n    lshr __asmx_div_bit, __asmx_div_lo, __asmx_div_i\n    and __asmx_div_bit, __asmx_div_bit, 1\n    lshr __asmx_div_top, __asmx_div_r, 63\n    shl __asmx_div_r, __asmx_div_r, 1\n    or __asmx_div_r, __asmx_div_r, __asmx_div_bit\n    uge __asmx_div_covered, __asmx_div_r, __asmx_div_d\n    or __asmx_div_take, __asmx_div_top, __asmx_div_covered\n    sub __asmx_div_candidate, __asmx_div_r, __asmx_div_d\n    select __asmx_div_r, __asmx_div_take, __asmx_div_candidate, __asmx_div_r\n    shl __asmx_div_q, __asmx_div_q, 1\n    or __asmx_div_q, __asmx_div_q, __asmx_div_take\n    br __asmx_div_i, asmx_div_loop_#0\n"

    .globl	_x86_division_wide_signed       ; @x86_division_wide_signed
_x86_division_wide_signed:
    .asciz	"    select __asmx_div_limit, __asmx_div_negative_q, 0x8000000000000000, 0x7fffffffffffffff\n    ugt __asmx_div_error, __asmx_div_q, __asmx_div_limit\n    .asmx_trap_if __asmx_div_error\n    sub __asmx_div_negative_result, 0, __asmx_div_q\n    select __asmx_div_q, __asmx_div_negative_q, __asmx_div_negative_result, __asmx_div_q\n    sub __asmx_div_negative_result, 0, __asmx_div_r\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_negative_result, __asmx_div_r\n"

    .globl	_x86_division_wide_write        ; @x86_division_wide_write
_x86_division_wide_write:
    .asciz	"    mov rax, __asmx_div_q\n    mov rdx, __asmx_div_r\n"

.subsections_via_symbols
