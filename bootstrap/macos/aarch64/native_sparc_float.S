    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_fp_name                  ; -- Begin function sparc_fp_name
    .p2align	2
_sparc_fp_name:                         ; @sparc_fp_name
; %bb.0:                                ; %entry
Lloh0:
    adrp	x8, _sparc_float_registers@PAGE
Lloh1:
    add	x8, x8, _sparc_float_registers@PAGEOFF
    add	x0, x8, x0, lsl #2
    ret
    .loh AdrpAdd	Lloh0, Lloh1
                                        ; -- End function
    .globl	_asmx_sparc_fp_argument         ; -- Begin function asmx_sparc_fp_argument
    .p2align	2
_asmx_sparc_fp_argument:                ; @asmx_sparc_fp_argument
; %bb.0:                                ; %entry
    mov	w8, #11                         ; =0xb
Lloh2:
    adrp	x9, _sparc_float_arguments@PAGE
Lloh3:
    add	x9, x9, _sparc_float_arguments@PAGEOFF
Lloh4:
    adrp	x10, _sparc_float_registers@PAGE
Lloh5:
    add	x10, x10, _sparc_float_registers@PAGEOFF
    madd	x8, x0, x8, x9
    add	x9, x10, x0, lsl #3
    add	x9, x9, #4
    cmp	x1, #4
    csel	x0, x9, x8, eq
    ret
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
                                        ; -- End function
    .globl	_asmx_sparc_fp_call_name        ; -- Begin function asmx_sparc_fp_call_name
    .p2align	2
_asmx_sparc_fp_call_name:               ; @asmx_sparc_fp_call_name
; %bb.0:                                ; %entry
    mov	w8, #12                         ; =0xc
Lloh6:
    adrp	x9, _sparc_float_call_arguments@PAGE
Lloh7:
    add	x9, x9, _sparc_float_call_arguments@PAGEOFF
    madd	x0, x0, x8, x9
    ret
    .loh AdrpAdd	Lloh6, Lloh7
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_sparc_fp_call_argument
lCPI3_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI3_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI3_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_sparc_fp_call_argument
    .p2align	2
_asmx_sparc_fp_call_argument:           ; @asmx_sparc_fp_call_argument
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x3
    mov	x9, x1
    mov	w10, #12                        ; =0xc
Lloh8:
    adrp	x11, _sparc_float_call_arguments@PAGE
Lloh9:
    add	x11, x11, _sparc_float_call_arguments@PAGEOFF
    madd	x3, x2, x10, x11
    cmp	x8, #4
    csel	x8, x8, xzr, eq
    orr	x8, x8, x2, lsl #3
Lloh10:
    adrp	x10, _sparc_float_registers@PAGE
Lloh11:
    add	x10, x10, _sparc_float_registers@PAGEOFF
    add	x8, x8, x10
    dup.2d	v0, x8
Lloh12:
    adrp	x10, lCPI3_0@PAGE
Lloh13:
    ldr	q1, [x10, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh14:
    adrp	x10, lCPI3_1@PAGE
Lloh15:
    ldr	q3, [x10, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh16:
    adrp	x10, lCPI3_2@PAGE
Lloh17:
    ldr	q5, [x10, lCPI3_2@PAGEOFF]
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v4, v0
    lsr	w10, w8, #8
    add	x11, x8, #4
    fmov	s4, w8
    mov.s	v4[1], w10
    xtn2.4s	v4, v2
    uzp1.8h	v0, v4, v0
    xtn.8b	v0, v0
    str	d0, [x1, #8]
    dup.2d	v0, x11
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v2, v0
    lsr	w8, w11, #8
    fmov	s2, w11
    mov.s	v2[1], w8
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
Lloh18:
    adrp	x8, _sparc_read_double@PAGE
Lloh19:
    add	x8, x8, _sparc_read_double@PAGEOFF
Lloh20:
    adrp	x10, _sparc_read_single@PAGE
Lloh21:
    add	x10, x10, _sparc_read_single@PAGEOFF
    str	d0, [x1, #16]
    csel	x1, x10, x8, eq
    mov	x2, x9
    b	_asmx_render
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_sparc_fp_register         ; -- Begin function asmx_sparc_fp_register
    .p2align	2
_asmx_sparc_fp_register:                ; @asmx_sparc_fp_register
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    ldr	h0, [x0], #2
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #26149                      ; =0x6625
    cmp	x8, x9
    b.ne	LBB4_5
; %bb.1:                                ; %next.78
    mov	x20, x2
    mov	x19, x1
    mov	x1, x2
    bl	_asmx_literal
    cbz	x0, LBB4_5
; %bb.2:                                ; %next.87
    ldr	x0, [x20]
    cmp	x19, #32
    b.ne	LBB4_4
; %bb.3:                                ; %bb.single
    cmp	x0, #32
    b.hs	LBB4_5
    b	LBB4_6
LBB4_4:                                 ; %next.93
    cmp	x0, #63
    and	x8, x0, #0x1
    csinc	x8, x8, xzr, ls
    cbz	x8, LBB4_6
LBB4_5:                                 ; %bb.invalid
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB4_6:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sparc_fp_pair
lCPI5_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI5_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI5_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_fp_pair
    .p2align	2
_sparc_fp_pair:                         ; @sparc_fp_pair
; %bb.0:                                ; %entry
Lloh22:
    adrp	x8, _sparc_float_registers@PAGE
Lloh23:
    add	x8, x8, _sparc_float_registers@PAGEOFF
    add	x8, x8, x1, lsl #2
    dup.2d	v0, x8
Lloh24:
    adrp	x9, lCPI5_0@PAGE
Lloh25:
    ldr	q1, [x9, lCPI5_0@PAGEOFF]
Lloh26:
    adrp	x9, lCPI5_1@PAGE
Lloh27:
    ldr	q2, [x9, lCPI5_1@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh28:
    adrp	x9, lCPI5_2@PAGE
Lloh29:
    ldr	q4, [x9, lCPI5_2@PAGEOFF]
    ushl.2d	v5, v0, v4
    uzp1.4s	v3, v3, v5
    lsr	w9, w8, #8
    add	x10, x8, #4
    fmov	s5, w8
    ushl.2d	v0, v0, v1
    mov.s	v5[1], w9
    xtn2.4s	v5, v0
    uzp1.8h	v0, v5, v3
    xtn.8b	v0, v0
    str	d0, [x0, #8]
    dup.2d	v0, x10
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v2, v0
    lsr	w8, w10, #8
    fmov	s2, w10
    mov.s	v2[1], w8
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x0, #16]
    ret
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdd	Lloh22, Lloh23
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_sparc_float_read
lCPI6_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI6_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI6_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_sparc_float_read
    .p2align	2
_asmx_sparc_float_read:                 ; @asmx_sparc_float_read
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x1
Lloh30:
    adrp	x9, lCPI6_0@PAGE
Lloh31:
    adrp	x10, _sparc_float_registers@PAGE
Lloh32:
    add	x10, x10, _sparc_float_registers@PAGEOFF
    add	x10, x10, x2, lsl #2
    dup.2d	v0, x10
Lloh33:
    ldr	q1, [x9, lCPI6_0@PAGEOFF]
Lloh34:
    adrp	x9, lCPI6_1@PAGE
Lloh35:
    ldr	q2, [x9, lCPI6_1@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh36:
    adrp	x9, lCPI6_2@PAGE
Lloh37:
    ldr	q4, [x9, lCPI6_2@PAGEOFF]
    ushl.2d	v5, v0, v4
    uzp1.4s	v3, v3, v5
    lsr	w9, w10, #8
    add	x11, x10, #4
    fmov	s5, w10
    ushl.2d	v0, v0, v1
    mov.s	v5[1], w9
    xtn2.4s	v5, v0
    uzp1.8h	v0, v5, v3
    xtn.8b	v0, v0
    str	d0, [x1, #8]
    dup.2d	v0, x11
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v2, v0
    lsr	w9, w11, #8
    fmov	s2, w11
    mov.s	v2[1], w9
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x1, #16]
Lloh38:
    adrp	x9, _sparc_read_double@PAGE
Lloh39:
    add	x9, x9, _sparc_read_double@PAGEOFF
Lloh40:
    adrp	x10, _sparc_read_single@PAGE
Lloh41:
    add	x10, x10, _sparc_read_single@PAGEOFF
    cmp	x3, #32
    csel	x1, x10, x9, eq
    mov	x2, x8
    mov	x3, x4
    b	_asmx_render
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdd	Lloh31, Lloh32
    .loh AdrpAdrp	Lloh30, Lloh34
    .loh AdrpLdr	Lloh30, Lloh33
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_sparc_float_write
lCPI7_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI7_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI7_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_sparc_float_write
    .p2align	2
_asmx_sparc_float_write:                ; @asmx_sparc_float_write
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x1
Lloh42:
    adrp	x9, lCPI7_0@PAGE
Lloh43:
    adrp	x10, _sparc_float_registers@PAGE
Lloh44:
    add	x10, x10, _sparc_float_registers@PAGEOFF
    add	x10, x10, x2, lsl #2
    dup.2d	v0, x10
Lloh45:
    ldr	q1, [x9, lCPI7_0@PAGEOFF]
Lloh46:
    adrp	x9, lCPI7_1@PAGE
Lloh47:
    ldr	q2, [x9, lCPI7_1@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh48:
    adrp	x9, lCPI7_2@PAGE
Lloh49:
    ldr	q4, [x9, lCPI7_2@PAGEOFF]
    ushl.2d	v5, v0, v4
    uzp1.4s	v3, v3, v5
    lsr	w9, w10, #8
    add	x11, x10, #4
    fmov	s5, w10
    ushl.2d	v0, v0, v1
    mov.s	v5[1], w9
    xtn2.4s	v5, v0
    uzp1.8h	v0, v5, v3
    xtn.8b	v0, v0
    str	d0, [x1, #8]
    dup.2d	v0, x11
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v2, v0
    lsr	w9, w11, #8
    fmov	s2, w11
    mov.s	v2[1], w9
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x1, #16]
Lloh50:
    adrp	x9, _sparc_write_double@PAGE
Lloh51:
    add	x9, x9, _sparc_write_double@PAGEOFF
Lloh52:
    adrp	x10, _sparc_write_single@PAGE
Lloh53:
    add	x10, x10, _sparc_write_single@PAGEOFF
    cmp	x3, #32
    csel	x1, x10, x9, eq
    mov	x2, x8
    mov	x3, x4
    b	_asmx_render
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdd	Lloh43, Lloh44
    .loh AdrpAdrp	Lloh42, Lloh46
    .loh AdrpLdr	Lloh42, Lloh45
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_sparc_float_return
lCPI8_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI8_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_sparc_float_return
    .p2align	2
_asmx_sparc_float_return:               ; @asmx_sparc_float_return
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
Lloh54:
    adrp	x8, _sparc_float_registers@PAGE
Lloh55:
    add	x8, x8, _sparc_float_registers@PAGEOFF
    add	x9, x8, #4
    dup.2d	v0, x8
    fmov	d1, x8
Lloh56:
    adrp	x8, lCPI8_0@PAGE
Lloh57:
    ldr	q2, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh58:
    adrp	x8, lCPI8_1@PAGE
Lloh59:
    ldr	q4, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v0, v0, v4
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v3, v3
    mov.s	w10, v3[1]
    mov.b	v3[1], w10
    mov.b	v3[2], v0[0]
    mov.b	v3[3], w8
    zip1.2s	v0, v1, v3
    dup.2d	v1, x9
    fmov	d3, x9
    ushl.2d	v2, v1, v2
    ushl.2d	v1, v1, v4
    xtn.2s	v1, v1
    mov.s	w8, v1[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v1[0]
    mov.b	v2[3], w8
    zip1.2s	v1, v3, v2
    stp	d0, d1, [x1, #8]
Lloh60:
    adrp	x8, _sparc_read_double@PAGE
Lloh61:
    add	x8, x8, _sparc_read_double@PAGEOFF
Lloh62:
    adrp	x9, _sparc_read_single@PAGE
Lloh63:
    add	x9, x9, _sparc_read_single@PAGEOFF
    cmp	x2, #4
    csel	x1, x9, x8, eq
Lloh64:
    adrp	x20, _sparc_fp_result@PAGE
Lloh65:
    add	x20, x20, _sparc_fp_result@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
Lloh66:
    adrp	x1, _sparc_fp_return@PAGE
Lloh67:
    add	x1, x1, _sparc_fp_return@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_sparc_float_clobbers      ; -- Begin function asmx_sparc_float_clobbers
    .p2align	2
_asmx_sparc_float_clobbers:             ; @asmx_sparc_float_clobbers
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
    mov	x19, x1
Lloh68:
    adrp	x20, _sparc_float_registers@PAGE
Lloh69:
    add	x20, x20, _sparc_float_registers@PAGEOFF
    mov	w22, #64                        ; =0x40
Lloh70:
    adrp	x21, _sparc_fp_kill@PAGE
Lloh71:
    add	x21, x21, _sparc_fp_kill@PAGEOFF
LBB9_1:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    mov	x1, x21
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
    add	x20, x20, #4
    subs	x22, x22, #1
    b.ne	LBB9_1
; %bb.2:                                ; %next.234
Lloh72:
    adrp	x1, _sparc_fcc_clobbers@PAGE
Lloh73:
    add	x1, x1, _sparc_fcc_clobbers@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh72, Lloh73
    .cfi_endproc
                                        ; -- End function
    .globl	_sparc_fcc                      ; -- Begin function sparc_fcc
    .p2align	2
_sparc_fcc:                             ; @sparc_fcc
; %bb.0:                                ; %entry
    ldr	s0, [x0]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #26149                      ; =0x6625
    movk	w9, #25443, lsl #16
    cmp	x8, x9
    b.ne	LBB10_2
; %bb.1:                                ; %next.252
    ldr	h0, [x0, #4]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    sub	x8, x8, #48
    cmp	x8, #4
    b.lo	LBB10_3
LBB10_2:
    mov	x0, #0                          ; =0x0
    ret
LBB10_3:                                ; %next.260
    add	x8, x8, x8, lsl #2
Lloh74:
    adrp	x9, _sparc_fcc_names@PAGE
Lloh75:
    add	x9, x9, _sparc_fcc_names@PAGEOFF
    add	x0, x8, x9
    ret
    .loh AdrpAdd	Lloh74, Lloh75
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sparc_fp_convert
lCPI11_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI11_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI11_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_fp_convert
    .p2align	2
_sparc_fp_convert:                      ; @sparc_fp_convert
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #4
    b.ne	LBB11_7
; %bb.1:                                ; %next.278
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
    mov	x20, x2
    mov	x24, x0
    mov	x19, x1
Lloh76:
    adrp	x1, _sparc_fp_conversions@PAGE
Lloh77:
    add	x1, x1, _sparc_fp_conversions@PAGEOFF
    mov	x25, x4
    mov	x0, x4
    mov	w2, #21                         ; =0x15
    bl	_asmx_x86_find
    cbz	x0, LBB11_14
; %bb.2:                                ; %next.287
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB11_13
; %bb.3:                                ; %next.301
    ldr	x8, [x20, #8]
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    cmp	x9, x10
    b.ne	LBB11_13
; %bb.4:                                ; %next.78.i
    ldrb	w27, [x0, #18]
    ldrb	w21, [x0, #19]
    mov	x26, x0
    ldrb	w22, [x0, #20]
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB11_14
; %bb.5:                                ; %next.87.i
    mov	x1, x19
    ldr	x28, [x19]
    cmp	w27, #32
    b.ne	LBB11_8
; %bb.6:                                ; %bb.single.i
    cmp	x28, #31
    b.ls	LBB11_9
    b	LBB11_13
LBB11_7:
    mov	x0, #0                          ; =0x0
    ret
LBB11_8:                                ; %next.93.i
    cmp	x28, #63
    and	w8, w28, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x28, #1
    csinc	w8, w8, wzr, ne
    tbnz	w8, #0, LBB11_13
LBB11_9:                                ; %next.314
    ldr	x8, [x20, #24]
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    cmp	x9, x10
    b.ne	LBB11_13
; %bb.10:                               ; %next.78.i43
    add	x0, x8, #2
    bl	_asmx_literal
    cbz	x0, LBB11_14
; %bb.11:                               ; %next.87.i47
    mov	x2, x19
    ldr	x23, [x19]
    cmp	w21, #32
    b.ne	LBB11_15
; %bb.12:                               ; %bb.single.i57
    cmp	x23, #31
    mov	x0, x24
    b.ls	LBB11_16
LBB11_13:
    mov	x0, #0                          ; =0x0
LBB11_14:
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
LBB11_15:                               ; %next.93.i51
    cmp	x23, #63
    and	w8, w23, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x23, #1
    csinc	w8, w8, wzr, ne
    mov	x0, x24
    tbnz	w8, #0, LBB11_13
LBB11_16:                               ; %next.327
Lloh78:
    adrp	x24, _sparc_float_registers@PAGE
Lloh79:
    add	x24, x24, _sparc_float_registers@PAGEOFF
    add	x8, x24, x28, lsl #2
    dup.2d	v0, x8
Lloh80:
    adrp	x9, lCPI11_0@PAGE
Lloh81:
    ldr	q4, [x9, lCPI11_0@PAGEOFF]
Lloh82:
    adrp	x9, lCPI11_1@PAGE
Lloh83:
    ldr	q5, [x9, lCPI11_1@PAGEOFF]
Lloh84:
    adrp	x9, lCPI11_2@PAGE
Lloh85:
    ldr	q6, [x9, lCPI11_2@PAGEOFF]
    lsr	w9, w8, #8
    add	x10, x8, #4
    fmov	s1, w8
    ushl.2d	v2, v0, v4
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v3, v0
    mov.s	v1[1], w9
    xtn2.4s	v1, v2
    uzp1.8h	v0, v1, v0
    dup.2d	v1, x10
    stp	q5, q4, [sp, #16]               ; 32-byte Folded Spill
    ushl.2d	v2, v1, v4
    ushl.2d	v3, v1, v5
    str	q6, [sp]                        ; 16-byte Spill
    ushl.2d	v1, v1, v6
    uzp1.4s	v1, v3, v1
    lsr	w8, w10, #8
    fmov	s3, w10
    mov.s	v3[1], w8
    xtn2.4s	v3, v2
    xtn.8b	v0, v0
    uzp1.8h	v1, v3, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x2, #8]
Lloh86:
    adrp	x8, _sparc_read_double@PAGE
Lloh87:
    add	x8, x8, _sparc_read_double@PAGEOFF
Lloh88:
    adrp	x9, _sparc_read_single@PAGE
Lloh89:
    add	x9, x9, _sparc_read_single@PAGEOFF
    cmp	w27, #32
    csel	x1, x9, x8, eq
Lloh90:
    adrp	x20, _sparc_fp_left@PAGE
Lloh91:
    add	x20, x20, _sparc_fp_left@PAGEOFF
    mov	x3, x20
    bl	_asmx_render
    ldr	h0, [x25]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #26982                      ; =0x6966
    cmp	x8, x9
    b.ne	LBB11_18
; %bb.17:                               ; %next.345
Lloh92:
    adrp	x1, _sparc_fp_signed_word@PAGE
Lloh93:
    add	x1, x1, _sparc_fp_signed_word@PAGEOFF
Lloh94:
    adrp	x3, _sparc_fp_left@PAGE
Lloh95:
    add	x3, x3, _sparc_fp_left@PAGEOFF
    mov	x2, x19
    bl	_asmx_render
LBB11_18:                               ; %bb.conversion
    add	x8, x26, #8
    dup.2d	v0, x8
    ldp	q3, q4, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v3
    uzp1.4s	v1, v1, v2
    lsr	w9, w8, #8
    fmov	s2, w8
    ldr	q5, [sp, #32]                   ; 16-byte Reload
    ushl.2d	v0, v0, v5
    mov.s	v2[1], w9
    xtn2.4s	v2, v0
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w22
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x19]
    dup.2d	v0, x20
    fmov	d1, x20
    ushl.2d	v2, v0, v4
    ushl.2d	v0, v0, v3
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    mov.b	v2[1], w8
    mov.b	v2[2], v0[0]
    mov.s	w8, v0[1]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    str	d0, [x19, #16]
Lloh96:
    adrp	x1, _sparc_fp_unary@PAGE
Lloh97:
    add	x1, x1, _sparc_fp_unary@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x8, x24, x23, lsl #2
    dup.2d	v0, x8
    ldp	q5, q4, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    uzp1.4s	v1, v1, v2
    lsr	w9, w8, #8
    add	x10, x8, #4
    fmov	s2, w8
    ldr	q3, [sp, #32]                   ; 16-byte Reload
    ushl.2d	v0, v0, v3
    mov.s	v2[1], w9
    xtn2.4s	v2, v0
    uzp1.8h	v0, v2, v1
    xtn.8b	v0, v0
    dup.2d	v1, x10
    ushl.2d	v2, v1, v3
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    lsr	w8, w10, #8
    fmov	s4, w10
    mov.s	v4[1], w8
    uzp1.4s	v1, v3, v1
    xtn2.4s	v4, v2
    uzp1.8h	v1, v4, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #8]
Lloh98:
    adrp	x8, _sparc_write_double@PAGE
Lloh99:
    add	x8, x8, _sparc_write_double@PAGEOFF
Lloh100:
    adrp	x9, _sparc_write_single@PAGE
Lloh101:
    add	x9, x9, _sparc_write_single@PAGEOFF
    cmp	w21, #32
    csel	x1, x9, x8, eq
Lloh102:
    adrp	x3, _sparc_fp_result@PAGE
Lloh103:
    add	x3, x3, _sparc_fp_result@PAGEOFF
    mov	x2, x19
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB11_14
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpLdr	Lloh84, Lloh85
    .loh AdrpAdrp	Lloh82, Lloh84
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpAdrp	Lloh80, Lloh82
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh96, Lloh97
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sparc_fp_compare
lCPI12_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI12_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI12_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sparc_fp_compare
    .p2align	2
_sparc_fp_compare:                      ; @sparc_fp_compare
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #128
    stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 128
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
    mov	x23, x3
    mov	x22, x2
    mov	x19, x1
    mov	x21, x0
Lloh104:
    adrp	x1, _sparc_fp_compares@PAGE
Lloh105:
    add	x1, x1, _sparc_fp_compares@PAGEOFF
    mov	x0, x4
    mov	w2, #9                          ; =0x9
    bl	_asmx_x86_find
    cbz	x0, LBB12_20
; %bb.1:                                ; %next.403
Lloh106:
    adrp	x20, _sparc_fcc_names@PAGE
Lloh107:
    add	x20, x20, _sparc_fcc_names@PAGEOFF
    cmp	x23, #4
    b.eq	LBB12_7
; %bb.2:                                ; %next.403
    cmp	x23, #6
    b.ne	LBB12_19
; %bb.3:                                ; %next.412
    ldr	x8, [x22, #8]
    ldr	s0, [x8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    movk	w10, #25443, lsl #16
    cmp	x9, x10
    b.ne	LBB12_19
; %bb.4:                                ; %next.252.i
    ldr	h0, [x8, #4]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    sub	x8, x8, #48
    cmp	x8, #3
    b.hi	LBB12_19
; %bb.5:                                ; %sparc_fcc.exit
    add	x8, x8, x8, lsl #2
    adds	x20, x8, x20
    b.eq	LBB12_19
; %bb.6:                                ; %next.419
    ldr	x8, [x22, #16]!
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB12_19
LBB12_7:                                ; %bb.operands
    ldr	x8, [x22, #8]
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    cmp	x9, x10
    b.ne	LBB12_19
; %bb.8:                                ; %next.78.i
    ldrb	w23, [x0, #8]
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB12_20
; %bb.9:                                ; %next.87.i
    ldr	x25, [x19]
    cbz	w23, LBB12_11
; %bb.10:                               ; %bb.single.i
    cmp	x25, #31
    b.ls	LBB12_12
    b	LBB12_19
LBB12_11:                               ; %next.93.i
    cmp	x25, #63
    and	w8, w25, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x25, #1
    csinc	w8, w8, wzr, ne
    tbnz	w8, #0, LBB12_19
LBB12_12:                               ; %next.446
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB12_19
; %bb.13:                               ; %next.454
    ldr	x8, [x22, #24]
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    cmp	x9, x10
    b.ne	LBB12_19
; %bb.14:                               ; %next.78.i49
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB12_20
; %bb.15:                               ; %next.87.i53
    ldr	x24, [x19]
    cbz	w23, LBB12_18
; %bb.16:                               ; %bb.single.i63
    cmp	x24, #32
    b.hs	LBB12_19
; %bb.17:
Lloh108:
    adrp	x22, _sparc_read_single@PAGE
Lloh109:
    add	x22, x22, _sparc_read_single@PAGEOFF
    mov	w23, #32                        ; =0x20
    b	LBB12_22
LBB12_18:                               ; %next.93.i57
    cmp	x24, #63
    and	w8, w24, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x24, #1
    csinc	w8, w8, wzr, ne
    tbz	w8, #0, LBB12_21
LBB12_19:
    mov	x0, #0                          ; =0x0
LBB12_20:                               ; %common.ret
    ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #128
    ret
LBB12_21:
Lloh110:
    adrp	x22, _sparc_read_double@PAGE
Lloh111:
    add	x22, x22, _sparc_read_double@PAGEOFF
    mov	w23, #64                        ; =0x40
LBB12_22:                               ; %next.467
    lsl	x8, x25, #2
Lloh112:
    adrp	x25, _sparc_float_registers@PAGE
Lloh113:
    add	x25, x25, _sparc_float_registers@PAGEOFF
    add	x9, x8, x25
    dup.2d	v0, x9
Lloh114:
    adrp	x10, lCPI12_0@PAGE
Lloh115:
    ldr	q4, [x10, lCPI12_0@PAGEOFF]
    ushl.2d	v1, v0, v4
    str	q4, [sp, #32]                   ; 16-byte Spill
Lloh116:
    adrp	x10, lCPI12_1@PAGE
Lloh117:
    ldr	q5, [x10, lCPI12_1@PAGEOFF]
    ushl.2d	v2, v0, v5
    str	q5, [sp, #16]                   ; 16-byte Spill
Lloh118:
    adrp	x10, lCPI12_2@PAGE
Lloh119:
    ldr	q6, [x10, lCPI12_2@PAGEOFF]
    ushl.2d	v0, v0, v6
    str	q6, [sp]                        ; 16-byte Spill
    uzp1.4s	v0, v2, v0
    lsr	w10, w9, #8
    fmov	s2, w9
    mov.s	v2[1], w10
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    add	x26, x25, #4
    add	x8, x8, x26
    dup.2d	v1, x8
    ushl.2d	v2, v1, v4
    ushl.2d	v3, v1, v5
    ushl.2d	v1, v1, v6
    uzp1.4s	v1, v3, v1
    lsr	w9, w8, #8
    fmov	s3, w8
    mov.s	v3[1], w9
    xtn2.4s	v3, v2
    xtn.8b	v0, v0
    uzp1.8h	v1, v3, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #8]
Lloh120:
    adrp	x3, _sparc_fp_left@PAGE
Lloh121:
    add	x3, x3, _sparc_fp_left@PAGEOFF
    mov	x0, x21
    mov	x1, x22
    mov	x2, x19
    bl	_asmx_render
    lsl	x8, x24, #2
    add	x9, x8, x25
    dup.2d	v0, x9
    ldp	q5, q4, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    uzp1.4s	v1, v1, v2
    lsr	w10, w9, #8
    fmov	s2, w9
    ldr	q3, [sp, #32]                   ; 16-byte Reload
    ushl.2d	v0, v0, v3
    mov.s	v2[1], w10
    xtn2.4s	v2, v0
    uzp1.8h	v0, v2, v1
    xtn.8b	v0, v0
    add	x8, x8, x26
    dup.2d	v1, x8
    ushl.2d	v2, v1, v3
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    lsr	w9, w8, #8
    fmov	s4, w8
    mov.s	v4[1], w9
    uzp1.4s	v1, v3, v1
    xtn2.4s	v4, v2
    uzp1.8h	v1, v4, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #8]
Lloh122:
    adrp	x3, _sparc_fp_right@PAGE
Lloh123:
    add	x3, x3, _sparc_fp_right@PAGEOFF
    mov	x1, x22
    mov	x2, x19
    bl	_asmx_render
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w23
    str	d0, [x19]
Lloh124:
    adrp	x1, _sparc_fp_predicates@PAGE
Lloh125:
    add	x1, x1, _sparc_fp_predicates@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB12_20
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpLdr	Lloh118, Lloh119
    .loh AdrpAdrp	Lloh116, Lloh118
    .loh AdrpLdr	Lloh116, Lloh117
    .loh AdrpAdrp	Lloh114, Lloh116
    .loh AdrpLdr	Lloh114, Lloh115
    .loh AdrpAdd	Lloh112, Lloh113
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_sparc_float_branch        ; -- Begin function asmx_sparc_float_branch
    .p2align	2
_asmx_sparc_float_branch:               ; @asmx_sparc_float_branch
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
    mov	x19, x4
    mov	x24, x3
    mov	x23, x2
    mov	x20, x1
    mov	x21, x0
    ldr	x0, [x2]
Lloh126:
    adrp	x1, _sparc_fp_branches@PAGE
Lloh127:
    add	x1, x1, _sparc_fp_branches@PAGEOFF
    mov	w2, #9                          ; =0x9
    bl	_asmx_x86_find
    cbz	x0, LBB13_14
; %bb.1:                                ; %next.522
    ldr	x8, [x23, #8]
Lloh128:
    adrp	x22, _sparc_fcc_names@PAGE
Lloh129:
    add	x22, x22, _sparc_fcc_names@PAGEOFF
    cmp	x24, #2
    b.eq	LBB13_15
; %bb.2:                                ; %next.522
    cmp	x24, #4
    b.eq	LBB13_8
; %bb.3:                                ; %next.522
    cmp	x24, #6
    b.ne	LBB13_13
; %bb.4:                                ; %next.526
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB13_13
; %bb.5:                                ; %next.534
    mov	x25, x0
    mov	x26, x23
    ldr	x24, [x26, #16]!
Lloh130:
    adrp	x1, _sparc_fp_taken@PAGE
Lloh131:
    add	x1, x1, _sparc_fp_taken@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbnz	x0, LBB13_7
; %bb.6:                                ; %next.544
Lloh132:
    adrp	x1, _sparc_fp_not_taken@PAGE
Lloh133:
    add	x1, x1, _sparc_fp_not_taken@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB13_14
LBB13_7:                                ; %bb.plain.thread
    ldr	x8, [x23, #24]
    mov	x23, x26
    mov	x0, x25
LBB13_8:                                ; %next.567
    ldr	s0, [x8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    movk	w10, #25443, lsl #16
    cmp	x9, x10
    b.ne	LBB13_13
; %bb.9:                                ; %next.252.i
    ldr	h0, [x8, #4]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    sub	x8, x8, #48
    cmp	x8, #3
    b.hi	LBB13_13
; %bb.10:                               ; %sparc_fcc.exit
    add	x8, x8, x8, lsl #2
    adds	x22, x8, x22
    b.eq	LBB13_13
; %bb.11:                               ; %next.572
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB13_13
; %bb.12:                               ; %next.580
    mov	x24, x0
    ldr	x8, [x23, #24]
    b	LBB13_16
LBB13_13:
    mov	x0, #0                          ; =0x0
LBB13_14:                               ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB13_15:
    mov	x24, x0
LBB13_16:                               ; %bb.condition
    mov	x0, x8
    bl	_asmx_native_label
    cbz	x0, LBB13_14
; %bb.17:                               ; %next.587
    ldrb	w8, [x24, #8]
    strb	wzr, [x21]
    strb	wzr, [x19]
    cbz	w8, LBB13_22
; %bb.18:                               ; %next.587
    mov	x23, x0
    cmp	w8, #15
    b.ne	LBB13_20
; %bb.19:
Lloh134:
    adrp	x1, _sparc_fp_jump@PAGE
Lloh135:
    add	x1, x1, _sparc_fp_jump@PAGEOFF
    b	LBB13_21
LBB13_20:                               ; %next.599
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w8
    str	d0, [x20]
Lloh136:
    adrp	x1, _sparc_fp_mask@PAGE
Lloh137:
    add	x1, x1, _sparc_fp_mask@PAGEOFF
    mov	x0, x21
    mov	x2, x20
    mov	x3, x22
    bl	_asmx_render
Lloh138:
    adrp	x1, _sparc_fp_branch@PAGE
Lloh139:
    add	x1, x1, _sparc_fp_branch@PAGEOFF
LBB13_21:                               ; %bb.transfer
    mov	x0, x19
    mov	x2, x20
    mov	x3, x23
    bl	_asmx_render
LBB13_22:                               ; %common.ret
    mov	w0, #5                          ; =0x5
    b	LBB13_14
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh128, Lloh129
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh136, Lloh137
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_sparc_float
lCPI14_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI14_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI14_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_sparc_float
    .p2align	2
_asmx_lower_sparc_float:                ; @asmx_lower_sparc_float
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #128
    stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 128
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
    mov	x23, x3
    mov	x21, x2
    mov	x19, x1
    mov	x22, x0
    ldr	x20, [x2]
Lloh140:
    adrp	x1, _sparc_float_operations@PAGE
Lloh141:
    add	x1, x1, _sparc_float_operations@PAGEOFF
    mov	x0, x20
    mov	w2, #17                         ; =0x11
    bl	_asmx_x86_find
    cbz	x0, LBB14_8
; %bb.1:                                ; %next.640
    ldrb	w24, [x0, #16]
    tst	w24, #0x1
    mov	w8, #64                         ; =0x40
    mov	w9, #32                         ; =0x20
    csel	x20, x9, x8, ne
    cmp	w24, #1
    mov	w8, #6                          ; =0x6
    mov	w9, #4                          ; =0x4
    csel	x8, x9, x8, hi
    cmp	x23, x8
    b.ne	LBB14_29
; %bb.2:                                ; %next.655
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB14_29
; %bb.3:                                ; %next.663
    ldr	x8, [x21, #8]
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    cmp	x9, x10
    b.ne	LBB14_29
; %bb.4:                                ; %next.78.i
    mov	x25, x0
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB14_30
; %bb.5:                                ; %next.87.i
    ldr	x8, [x19]
    tbz	w24, #0, LBB14_11
; %bb.6:                                ; %bb.single.i
    cmp	x8, #31
    b.hi	LBB14_29
; %bb.7:
Lloh142:
    adrp	x1, _sparc_read_single@PAGE
Lloh143:
    add	x1, x1, _sparc_read_single@PAGEOFF
    b	LBB14_13
LBB14_8:                                ; %bb.compare
    mov	x0, x22
    mov	x1, x19
    mov	x2, x21
    mov	x3, x23
    mov	x4, x20
    bl	_sparc_fp_compare
    cbz	x0, LBB14_10
LBB14_9:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB14_30
LBB14_10:                               ; %next.796
    mov	x0, x22
    mov	x1, x19
    mov	x2, x21
    mov	x3, x23
    mov	x4, x20
    ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #128
    b	_sparc_fp_convert
LBB14_11:                               ; %next.93.i
    cmp	x8, #63
    and	w9, w8, #0x1
    csinc	w9, w9, wzr, ls
    cmn	x8, #1
    csinc	w9, w9, wzr, ne
    tbnz	w9, #0, LBB14_29
; %bb.12:
Lloh144:
    adrp	x1, _sparc_read_double@PAGE
Lloh145:
    add	x1, x1, _sparc_read_double@PAGEOFF
LBB14_13:                               ; %next.676
Lloh146:
    adrp	x23, _sparc_float_registers@PAGE
Lloh147:
    add	x23, x23, _sparc_float_registers@PAGEOFF
    add	x8, x23, x8, lsl #2
    dup.2d	v0, x8
Lloh148:
    adrp	x9, lCPI14_0@PAGE
Lloh149:
    ldr	q4, [x9, lCPI14_0@PAGEOFF]
Lloh150:
    adrp	x9, lCPI14_1@PAGE
Lloh151:
    ldr	q5, [x9, lCPI14_1@PAGEOFF]
Lloh152:
    adrp	x9, lCPI14_2@PAGE
Lloh153:
    ldr	q6, [x9, lCPI14_2@PAGEOFF]
    lsr	w9, w8, #8
    add	x10, x8, #4
    fmov	s1, w8
    ushl.2d	v2, v0, v4
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v3, v0
    mov.s	v1[1], w9
    xtn2.4s	v1, v2
    uzp1.8h	v0, v1, v0
    dup.2d	v1, x10
    stp	q5, q4, [sp, #16]               ; 32-byte Folded Spill
    ushl.2d	v2, v1, v4
    ushl.2d	v3, v1, v5
    str	q6, [sp]                        ; 16-byte Spill
    ushl.2d	v1, v1, v6
    uzp1.4s	v1, v3, v1
    lsr	w8, w10, #8
    fmov	s3, w10
    mov.s	v3[1], w8
    xtn2.4s	v3, v2
    xtn.8b	v0, v0
    uzp1.8h	v1, v3, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #8]
Lloh154:
    adrp	x3, _sparc_fp_left@PAGE
Lloh155:
    add	x3, x3, _sparc_fp_left@PAGEOFF
    mov	x0, x22
    mov	x2, x19
    bl	_asmx_render
    ldr	x8, [x21, #24]
    cmp	w24, #1
    b.ls	LBB14_18
LBB14_14:                               ; %bb.result
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    cmp	x9, x10
    b.ne	LBB14_29
; %bb.15:                               ; %next.78.i100
    mov	x22, x0
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB14_30
; %bb.16:                               ; %next.87.i104
    ldr	x21, [x19]
    tbz	w24, #0, LBB14_22
; %bb.17:                               ; %bb.single.i114
    cmp	x21, #31
    mov	x0, x22
    ldp	q4, q3, [sp, #16]               ; 32-byte Folded Reload
    ldr	q5, [sp]                        ; 16-byte Reload
    b.ls	LBB14_23
    b	LBB14_29
LBB14_18:                               ; %next.692
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #26149                     ; =0x6625
    cmp	x9, x10
    b.ne	LBB14_29
; %bb.19:                               ; %next.78.i76
    mov	x22, x0
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB14_30
; %bb.20:                               ; %next.87.i80
    ldr	x2, [x19]
    tbz	w24, #0, LBB14_26
; %bb.21:                               ; %bb.single.i90
    cmp	x2, #31
    mov	x0, x22
    b.ls	LBB14_27
    b	LBB14_29
LBB14_22:                               ; %next.93.i108
    cmp	x21, #63
    and	w8, w21, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x21, #1
    csinc	w8, w8, wzr, ne
    mov	x0, x22
    ldp	q4, q3, [sp, #16]               ; 32-byte Folded Reload
    ldr	q5, [sp]                        ; 16-byte Reload
    tbnz	w8, #0, LBB14_29
LBB14_23:                               ; %next.736
Lloh156:
    adrp	x3, _sparc_fp_left@PAGE
Lloh157:
    add	x3, x3, _sparc_fp_left@PAGEOFF
    cmp	w24, #3
    b.hi	LBB14_25
; %bb.24:                               ; %next.741
Lloh158:
    adrp	x8, _sparc_fp_binary@PAGE
Lloh159:
    add	x8, x8, _sparc_fp_binary@PAGEOFF
Lloh160:
    adrp	x9, _sparc_fp_unary@PAGE
Lloh161:
    add	x9, x9, _sparc_fp_unary@PAGEOFF
    cmp	w24, #1
    csel	x1, x9, x8, hi
    add	x8, x25, #8
    dup.2d	v0, x8
    ushl.2d	v1, v0, v3
    ushl.2d	v2, v0, v4
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v2, v0
    lsr	w9, w8, #8
    fmov	s2, w8
    mov.s	v2[1], w9
    xtn2.4s	v2, v1
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], w20
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    stp	d1, d0, [x19]
    fmov	d0, x3
    dup.2d	v1, x3
    ushl.2d	v2, v1, v4
    ushl.2d	v1, v1, v5
    xtn.2s	v1, v1
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    mov.b	v2[1], w8
    mov.b	v2[2], v1[0]
    mov.s	w8, v1[1]
    mov.b	v2[3], w8
    zip1.2s	v0, v0, v2
Lloh162:
    adrp	x8, _sparc_fp_right@PAGE
Lloh163:
    add	x8, x8, _sparc_fp_right@PAGEOFF
    dup.2d	v1, x8
    ushl.2d	v2, v1, v4
    ushl.2d	v1, v1, v5
    xtn.2s	v1, v1
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v1[0]
    mov.s	w9, v1[1]
    fmov	d1, x8
    mov.b	v2[3], w9
    zip1.2s	v1, v1, v2
    stp	d0, d1, [x19, #16]
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldp	q5, q4, [sp]                    ; 32-byte Folded Reload
    ldr	q3, [sp, #32]                   ; 16-byte Reload
Lloh164:
    adrp	x3, _sparc_fp_result@PAGE
Lloh165:
    add	x3, x3, _sparc_fp_result@PAGEOFF
LBB14_25:                               ; %bb.store
    add	x8, x23, x21, lsl #2
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    uzp1.4s	v1, v1, v2
    lsr	w9, w8, #8
    add	x10, x8, #4
    fmov	s2, w8
    ushl.2d	v0, v0, v3
    mov.s	v2[1], w9
    xtn2.4s	v2, v0
    uzp1.8h	v0, v2, v1
    xtn.8b	v0, v0
    dup.2d	v1, x10
    ushl.2d	v2, v1, v3
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    lsr	w8, w10, #8
    fmov	s4, w10
    mov.s	v4[1], w8
    uzp1.4s	v1, v3, v1
    xtn2.4s	v4, v2
    uzp1.8h	v1, v4, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #8]
Lloh166:
    adrp	x8, _sparc_write_double@PAGE
Lloh167:
    add	x8, x8, _sparc_write_double@PAGEOFF
Lloh168:
    adrp	x9, _sparc_write_single@PAGE
Lloh169:
    add	x9, x9, _sparc_write_single@PAGEOFF
    tst	w24, #0x1
    csel	x1, x9, x8, ne
    mov	x2, x19
    bl	_asmx_render
    b	LBB14_9
LBB14_26:                               ; %next.93.i84
    cmp	x2, #63
    and	w8, w2, #0x1
    csinc	w8, w8, wzr, ls
    cmn	x2, #1
    csinc	w8, w8, wzr, ne
    mov	x0, x22
    tbnz	w8, #0, LBB14_29
LBB14_27:                               ; %next.703
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB14_29
; %bb.28:                               ; %next.711
Lloh170:
    adrp	x4, _sparc_fp_right@PAGE
Lloh171:
    add	x4, x4, _sparc_fp_right@PAGEOFF
    mov	x1, x19
    mov	x3, x20
    bl	_asmx_sparc_float_read
    ldr	x8, [x21, #40]
    b	LBB14_14
LBB14_29:
    mov	x0, #0                          ; =0x0
LBB14_30:                               ; %common.ret
    ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #128
    ret
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpAdd	Lloh154, Lloh155
    .loh AdrpLdr	Lloh152, Lloh153
    .loh AdrpAdrp	Lloh150, Lloh152
    .loh AdrpLdr	Lloh150, Lloh151
    .loh AdrpAdrp	Lloh148, Lloh150
    .loh AdrpLdr	Lloh148, Lloh149
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh156, Lloh157
    .loh AdrpAdd	Lloh164, Lloh165
    .loh AdrpAdd	Lloh162, Lloh163
    .loh AdrpAdd	Lloh160, Lloh161
    .loh AdrpAdd	Lloh158, Lloh159
    .loh AdrpAdd	Lloh168, Lloh169
    .loh AdrpAdd	Lloh166, Lloh167
    .loh AdrpAdd	Lloh170, Lloh171
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_sparc_float_registers          ; @sparc_float_registers
_sparc_float_registers:
    .asciz	"f0\000\000f1\000\000f2\000\000f3\000\000f4\000\000f5\000\000f6\000\000f7\000\000f8\000\000f9\000\000f10\000f11\000f12\000f13\000f14\000f15\000f16\000f17\000f18\000f19\000f20\000f21\000f22\000f23\000f24\000f25\000f26\000f27\000f28\000f29\000f30\000f31\000f32\000f33\000f34\000f35\000f36\000f37\000f38\000f39\000f40\000f41\000f42\000f43\000f44\000f45\000f46\000f47\000f48\000f49\000f50\000f51\000f52\000f53\000f54\000f55\000f56\000f57\000f58\000f59\000f60\000f61\000f62\000f63"

    .globl	_sparc_float_arguments          ; @sparc_float_arguments
_sparc_float_arguments:
    .asciz	"sparc_arg0\000sparc_arg1\000sparc_arg2\000sparc_arg3\000sparc_arg4\000sparc_arg5"

    .globl	_sparc_float_call_arguments     ; @sparc_float_call_arguments
_sparc_float_call_arguments:
    .asciz	"sparc_call0\000sparc_call1\000sparc_call2\000sparc_call3\000sparc_call4\000sparc_call5"

    .globl	_sparc_float_operations         ; @sparc_float_operations
_sparc_float_operations:
    .asciz	"fadds\000\000\000fadd\000\000\000\000\001faddd\000\000\000fadd\000\000\000\000\000fsubs\000\000\000fsub\000\000\000\000\001fsubd\000\000\000fsub\000\000\000\000\000fmuls\000\000\000fmul\000\000\000\000\001fmuld\000\000\000fmul\000\000\000\000\000fdivs\000\000\000fdiv\000\000\000\000\001fdivd\000\000\000fdiv\000\000\000\000\000fabss\000\000\000fabs\000\000\000\000\003fabsd\000\000\000fabs\000\000\000\000\002fnegs\000\000\000fneg\000\000\000\000\003fnegd\000\000\000fneg\000\000\000\000\002fsqrts\000\000sqrt\000\000\000\000\003fsqrtd\000\000sqrt\000\000\000\000\002fmovs\000\000\000mov\000\000\000\000\000\005fmovd\000\000\000mov\000\000\000\000\000\004"

    .globl	_sparc_fp_left                  ; @sparc_fp_left
_sparc_fp_left:
    .asciz	"__asmx_sparc_fp_left"

    .globl	_sparc_fp_right                 ; @sparc_fp_right
_sparc_fp_right:
    .asciz	"__asmx_sparc_fp_right"

    .globl	_sparc_fp_result                ; @sparc_fp_result
_sparc_fp_result:
    .asciz	"__asmx_sparc_fp_result"

    .globl	_sparc_read_single              ; @sparc_read_single
_sparc_read_single:
    .asciz	"    mov32 #s, #b\n"

    .globl	_sparc_read_double              ; @sparc_read_double
_sparc_read_double:
    .asciz	"    shl #s, #b, 32\n    or #s, #s, #c\n"

    .globl	_sparc_write_single             ; @sparc_write_single
_sparc_write_single:
    .asciz	"    mov32 #b, #s\n"

    .globl	_sparc_write_double             ; @sparc_write_double
_sparc_write_double:
    .asciz	"    lshr #b, #s, 32\n    mov32 #c, #s\n"

    .globl	_sparc_fp_binary                ; @sparc_fp_binary
_sparc_fp_binary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c, #d\n"

    .globl	_sparc_fp_unary                 ; @sparc_fp_unary
_sparc_fp_unary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c\n"

    .globl	_sparc_fp_return                ; @sparc_fp_return
_sparc_fp_return:
    .asciz	"    ret #s\n"

    .globl	_sparc_fp_conversions           ; @sparc_fp_conversions
_sparc_fp_conversions:
    .asciz	"fitos\000\000\000sitofp\000\000\000\000   fitod\000\000\000sitofp\000\000\000\000 @@fxtos\000\000\000sitofp\000\000\000\000@  fxtod\000\000\000sitofp\000\000\000\000@@@fstoi\000\000\000fptosi32\000\000   fdtoi\000\000\000fptosi32\000\000@ @fstox\000\000\000fptosi\000\000\000\000 @ fdtox\000\000\000fptosi\000\000\000\000@@@fstod\000\000\000fpext\000\000\000\000\000 @@fdtos\000\000\000fptrunc\000\000\000@  "

    .globl	_sparc_fp_signed_word           ; @sparc_fp_signed_word
_sparc_fp_signed_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	_sparc_fp_kill                  ; @sparc_fp_kill
_sparc_fp_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_sparc_fcc_names                ; @sparc_fcc_names
_sparc_fcc_names:
    .asciz	"fcc0\000fcc1\000fcc2\000fcc3"

    .globl	_sparc_fcc_clobbers             ; @sparc_fcc_clobbers
_sparc_fcc_clobbers:
    .asciz	"    .asmx_kill fcc0\n    .asmx_kill fcc1\n    .asmx_kill fcc2\n    .asmx_kill fcc3\n"

    .globl	_sparc_fp_compares              ; @sparc_fp_compares
_sparc_fp_compares:
    .asciz	"fcmps\000\000\000\001fcmpd\000\000\000\000fcmpes\000\000\001fcmped\000\000\000"

    .globl	_sparc_fp_branches              ; @sparc_fp_branches
_sparc_fp_branches:
    .asciz	"fbn\000\000\000\000\000\000fbne\000\000\000\000\016fblg\000\000\000\000\006fbul\000\000\000\000\nfbl\000\000\000\000\000\002fbug\000\000\000\000\ffbg\000\000\000\000\000\004fbu\000\000\000\000\000\bfba\000\000\000\000\000\017fbe\000\000\000\000\000\001fbue\000\000\000\000\tfbge\000\000\000\000\005fbuge\000\000\000\rfble\000\000\000\000\003fbule\000\000\000\013fbo\000\000\000\000\000\007"

    .globl	_sparc_fp_predicates            ; @sparc_fp_predicates
_sparc_fp_predicates:
    .asciz	"    fcmplt.f#0 __asmx_sparc_fp_less, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    fcmplt.f#0 __asmx_sparc_fp_more, __asmx_sparc_fp_right, __asmx_sparc_fp_left\n    fcmpeq.f#0 __asmx_sparc_fp_equal, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    select #s, __asmx_sparc_fp_equal, 0, 3\n    select #s, __asmx_sparc_fp_more, 2, #s\n    select #s, __asmx_sparc_fp_less, 1, #s\n"

    .globl	_sparc_fp_mask                  ; @sparc_fp_mask
_sparc_fp_mask:
    .asciz	"    shl __asmx_sparc_fp_test, 1, #s\n    and __asmx_sparc_fp_test, #0, __asmx_sparc_fp_test\n    ne __asmx_sparc_fp_test, __asmx_sparc_fp_test, 0\n"

    .globl	_sparc_fp_branch                ; @sparc_fp_branch
_sparc_fp_branch:
    .asciz	"    br __asmx_sparc_fp_test, asmx_bb_#s\n"

    .globl	_sparc_fp_jump                  ; @sparc_fp_jump
_sparc_fp_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	_sparc_fp_taken                 ; @sparc_fp_taken
_sparc_fp_taken:
    .asciz	"pt"

    .globl	_sparc_fp_not_taken             ; @sparc_fp_not_taken
_sparc_fp_not_taken:
    .asciz	"pn"

.subsections_via_symbols
