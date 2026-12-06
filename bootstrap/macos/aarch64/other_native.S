    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_other_register            ; -- Begin function asmx_other_register
    .p2align	2
_asmx_other_register:                   ; @asmx_other_register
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
    mov	x20, x3
    mov	x19, x2
    ldrb	w8, [x0]
    cmp	x1, #11
    b.ls	LBB0_7
; %bb.1:                                ; %bb.mips_register
    cmp	w8, #36
    b.ne	LBB0_21
; %bb.2:                                ; %next.163
Lloh0:
    adrp	x1, _loong_zero_register@PAGE
Lloh1:
    add	x1, x1, _loong_zero_register@PAGEOFF
    mov	x21, x0
    bl	_asmx_streq
    cbnz	x0, LBB0_11
; %bb.3:                                ; %next.171
    add	x0, x21, #1
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB0_21
; %bb.4:                                ; %next.180
    ldr	x8, [x19]
    cbz	x8, LBB0_11
; %bb.5:                                ; %next.180
    cmp	x8, #1
    b.eq	LBB0_21
; %bb.6:                                ; %next.188
    and	x9, x8, #0xfffffffffffffffe
    cmp	x9, #24
    ccmp	x8, #16, #0, ne
    b.hs	LBB0_21
    b	LBB0_33
LBB0_7:                                 ; %next.9
    cmp	x1, #8
    b.eq	LBB0_13
; %bb.8:                                ; %next.9
    cmp	x1, #9
    b.ne	LBB0_18
; %bb.9:                                ; %bb.loong_register
    cmp	w8, #36
    b.ne	LBB0_21
; %bb.10:                               ; %next.84
Lloh2:
    adrp	x1, _loong_zero_register@PAGE
Lloh3:
    add	x1, x1, _loong_zero_register@PAGEOFF
    mov	x21, x0
    bl	_asmx_streq
    cbz	x0, LBB0_23
LBB0_11:                                ; %bb.constant_zero
    cbnz	x20, LBB0_21
; %bb.12:
Lloh4:
    adrp	x0, _other_zero@PAGE
Lloh5:
    add	x0, x0, _other_zero@PAGEOFF
    b	LBB0_22
LBB0_13:                                ; %bb.s390_register
    cmp	w8, #37
    b.ne	LBB0_21
; %bb.14:                               ; %next.52
    ldrb	w8, [x0, #1]
    cmp	w8, #114
    b.ne	LBB0_21
; %bb.15:                               ; %next.58
    add	x0, x0, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB0_21
; %bb.16:                               ; %next.67
    ldr	x8, [x19]
    cmp	x8, #6
    b.hi	LBB0_21
; %bb.17:                               ; %next.73
    tst	x20, #0x1
    ccmp	x8, #6, #0, ne
    b.eq	LBB0_21
    b	LBB0_33
LBB0_18:                                ; %next.17
    cmp	w8, #37
    cinc	x8, x0, eq
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #114
    csel	x0, x8, x9, ne
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB0_21
; %bb.19:                               ; %next.36
    ldr	x8, [x19]
    cbz	x8, LBB0_33
; %bb.20:                               ; %next.40
    sub	x9, x8, #13
    cmn	x9, #10
    b.hs	LBB0_33
LBB0_21:                                ; %bb.invalid
    mov	x0, #0                          ; =0x0
LBB0_22:                                ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB0_23:                                ; %next.92
    mov	x8, x21
    ldrb	w9, [x21, #1]
    cmp	w9, #97
    b.eq	LBB0_30
; %bb.24:                               ; %next.92
    cmp	w9, #116
    b.eq	LBB0_29
; %bb.25:                               ; %next.92
    cmp	w9, #114
    b.ne	LBB0_21
; %bb.26:                               ; %next.108
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB0_21
; %bb.27:                               ; %next.115
    ldr	x8, [x19]
    cbz	x8, LBB0_11
; %bb.28:                               ; %next.121
    sub	x9, x8, #21
    cmn	x9, #17
    b.lo	LBB0_21
    b	LBB0_33
LBB0_29:                                ; %bb.loong_temporary
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    b	LBB0_21
LBB0_30:                                ; %bb.loong_argument
    add	x0, x8, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB0_21
; %bb.31:                               ; %next.136
    ldr	x8, [x19]
    cmp	x8, #7
    b.hi	LBB0_21
; %bb.32:                               ; %next.142
    add	x8, x8, #4
LBB0_33:                                ; %bb.found
Lloh6:
    adrp	x9, _common_registers@PAGE
Lloh7:
    add	x9, x9, _common_registers@PAGEOFF
    add	x0, x9, x8, lsl #2
    b	LBB0_22
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_other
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
    .globl	_asmx_lower_other
    .p2align	2
_asmx_lower_other:                      ; @asmx_lower_other
    .cfi_startproc
; %bb.0:                                ; %entry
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
    mov	x19, x1
    mov	x8, x0
    ldr	x0, [x2]
    cmp	x3, #1
    b.eq	LBB1_6
; %bb.1:                                ; %entry
    mov	x22, x2
    cmp	x3, #2
    b.ne	LBB1_9
; %bb.2:                                ; %bb.return_register
    cmp	x4, #11
    b.ls	LBB1_17
; %bb.3:                                ; %bb.mips_return
    mov	x21, x8
Lloh8:
    adrp	x1, _mips_jr@PAGE
Lloh9:
    add	x1, x1, _mips_jr@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB1_46
; %bb.4:                                ; %next.505
    ldr	x20, [x22, #8]
Lloh10:
    adrp	x1, _mips_return_alias@PAGE
Lloh11:
    add	x1, x1, _mips_return_alias@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB1_25
; %bb.5:                                ; %next.515
Lloh12:
    adrp	x1, _mips_return_reg@PAGE
Lloh13:
    add	x1, x1, _mips_return_reg@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB1_25
    b	LBB1_46
LBB1_6:                                 ; %bb.return_single
    cmp	x4, #8
    ccmp	x4, #11, #2, ne
    b.hi	LBB1_45
; %bb.7:                                ; %next.452
    mov	x21, x8
    cmp	x4, #9
    b.ne	LBB1_26
; %bb.8:                                ; %bb.loong_return_single
Lloh14:
    adrp	x1, _other_loong_ret@PAGE
Lloh15:
    add	x1, x1, _other_loong_ret@PAGEOFF
    bl	_asmx_streq
    cbnz	x0, LBB1_21
    b	LBB1_46
LBB1_9:                                 ; %next.236
    and	x9, x3, #0xfffffffffffffffd
    cmp	x9, #4
    b.ne	LBB1_45
; %bb.10:                               ; %next.245
    mov	x28, x3
    mov	x25, x8
    cmp	x4, #11
Lloh16:
    adrp	x8, _ppc_codes@PAGE
Lloh17:
    add	x8, x8, _ppc_codes@PAGEOFF
Lloh18:
    adrp	x9, _s390_codes@PAGE
Lloh19:
    add	x9, x9, _s390_codes@PAGEOFF
    cset	w10, hi
    cmp	x4, #8
    csel	x8, x9, x8, eq
Lloh20:
    adrp	x9, _loong_codes@PAGE
Lloh21:
    add	x9, x9, _loong_codes@PAGEOFF
    cmp	x4, #9
    csel	x8, x9, x8, eq
    csinc	w27, w10, wzr, ne
Lloh22:
    adrp	x9, _mips_codes@PAGE
Lloh23:
    add	x9, x9, _mips_codes@PAGEOFF
    mov	x24, x4
    cmp	x4, #11
    csel	x1, x9, x8, hi
    mov	x23, x0
    mov	w2, #24                         ; =0x18
    bl	_asmx_x86_find
    cbz	x0, LBB1_46
; %bb.11:                               ; %next.263
    mov	x20, x0
    ldrb	w26, [x0, #20]
    ldr	x0, [x22, #8]
    mov	x1, x24
    mov	x2, x19
    mov	w3, #1                          ; =0x1
    bl	_asmx_other_register
    cbz	x0, LBB1_46
; %bb.12:                               ; %next.279
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB1_45
; %bb.13:                               ; %next.287
    str	x0, [sp, #8]                    ; 8-byte Spill
    ldr	x21, [x22, #24]
    cmp	w26, #105
    b.ne	LBB1_30
; %bb.14:                               ; %bb.move_constant
    mov	x0, x21
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB1_46
; %bb.15:                               ; %next.353
    tbz	w27, #0, LBB1_34
; %bb.16:
    mov	x0, x25
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    b	LBB1_35
LBB1_17:                                ; %next.474
    cmp	x4, #9
    b.ne	LBB1_22
; %bb.18:                               ; %bb.loong_return_register
    mov	x21, x8
Lloh24:
    adrp	x1, _other_loong_jr@PAGE
Lloh25:
    add	x1, x1, _other_loong_jr@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB1_46
; %bb.19:                               ; %next.532
    ldr	x20, [x22, #8]
Lloh26:
    adrp	x1, _other_loong_ra@PAGE
Lloh27:
    add	x1, x1, _other_loong_ra@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB1_21
; %bb.20:                               ; %next.542
Lloh28:
    adrp	x1, _other_loong_r1@PAGE
Lloh29:
    add	x1, x1, _other_loong_r1@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB1_46
LBB1_21:
Lloh30:
    adrp	x1, _other_loong_return@PAGE
Lloh31:
    add	x1, x1, _other_loong_return@PAGEOFF
    b	LBB1_28
LBB1_22:                                ; %next.476
    cmp	x4, #8
    b.ne	LBB1_45
; %bb.23:                               ; %next.478
    mov	x21, x8
Lloh32:
    adrp	x1, _other_s390_br@PAGE
Lloh33:
    add	x1, x1, _other_s390_br@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB1_46
; %bb.24:                               ; %next.486
    ldr	x0, [x22, #8]
Lloh34:
    adrp	x1, _other_s390_ret_reg@PAGE
Lloh35:
    add	x1, x1, _other_s390_ret_reg@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB1_46
LBB1_25:
Lloh36:
    adrp	x1, _other_s390_return@PAGE
Lloh37:
    add	x1, x1, _other_s390_return@PAGEOFF
    b	LBB1_28
LBB1_26:                                ; %next.454
Lloh38:
    adrp	x1, _other_ppc_ret@PAGE
Lloh39:
    add	x1, x1, _other_ppc_ret@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB1_46
; %bb.27:
Lloh40:
    adrp	x1, _other_ppc_return@PAGE
Lloh41:
    add	x1, x1, _other_ppc_return@PAGEOFF
LBB1_28:                                ; %common.ret.sink.split
    mov	w20, #2                         ; =0x2
    mov	x0, x21
LBB1_29:                                ; %common.ret.sink.split
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x20
    b	LBB1_46
LBB1_30:                                ; %next.293
    mov	x0, x21
    mov	x1, x24
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_other_register
    cbz	x0, LBB1_46
; %bb.31:                               ; %next.303
    mov	x21, x0
    cmp	w26, #102
    b.eq	LBB1_37
; %bb.32:                               ; %next.303
    cmp	w26, #109
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    b.ne	LBB1_40
; %bb.33:
    mov	x0, x25
    b	LBB1_35
LBB1_34:                                ; %bb.check_constant
    ldr	x8, [x19]
    sub	x8, x8, #2048
    cmn	x8, #1, lsl #12                 ; =4096
    mov	x0, x25
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    b.lo	LBB1_45
LBB1_35:                                ; %bb.emit_move
    cmp	x28, #4
    b.ne	LBB1_45
; %bb.36:
Lloh42:
    adrp	x1, _other_move@PAGE
Lloh43:
    add	x1, x1, _other_move@PAGEOFF
    b	LBB1_39
LBB1_37:                                ; %bb.inplace_binary
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    mov	x9, x8
    cmp	x28, #4
    mov	x0, x25
    b.ne	LBB1_45
LBB1_38:                                ; %bb.emit_binary
    dup.2d	v0, x21
Lloh44:
    adrp	x10, lCPI1_0@PAGE
Lloh45:
    ldr	q1, [x10, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh46:
    adrp	x10, lCPI1_1@PAGE
Lloh47:
    ldr	q2, [x10, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh48:
    adrp	x10, lCPI1_2@PAGE
Lloh49:
    ldr	q3, [x10, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh50:
    adrp	x10, lCPI1_3@PAGE
Lloh51:
    ldr	q4, [x10, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #24]
Lloh52:
    adrp	x1, _other_binary@PAGE
Lloh53:
    add	x1, x1, _other_binary@PAGEOFF
    mov	x21, x9
LBB1_39:                                ; %bb.emit
    add	x9, x20, #8
    dup.2d	v0, x9
Lloh54:
    adrp	x9, lCPI1_0@PAGE
Lloh55:
    ldr	q1, [x9, lCPI1_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh56:
    adrp	x9, lCPI1_1@PAGE
Lloh57:
    ldr	q3, [x9, lCPI1_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh58:
    adrp	x9, lCPI1_2@PAGE
Lloh59:
    ldr	q5, [x9, lCPI1_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh60:
    adrp	x9, lCPI1_3@PAGE
Lloh61:
    ldr	q7, [x9, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x8
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19]
    dup.2d	v0, x21
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    mov	w20, #1                         ; =0x1
    b	LBB1_29
LBB1_40:                                ; %next.311
    cmp	x28, #6
    b.ne	LBB1_45
; %bb.41:                               ; %next.315
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB1_45
; %bb.42:                               ; %next.323
    ldr	x22, [x22, #40]
    cmp	w26, #107
    b.ne	LBB1_47
; %bb.43:                               ; %bb.binary_constant
    mov	x0, x22
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB1_46
; %bb.44:                               ; %next.387
    ldr	x8, [x19]
    sub	x8, x8, #2048
    cmn	x8, #1, lsl #12                 ; =4096
    b.hs	LBB1_49
LBB1_45:
    mov	x0, #0                          ; =0x0
LBB1_46:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB1_47:                                ; %next.329
    mov	x0, x22
    mov	x1, x24
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_other_register
    cbz	x0, LBB1_46
; %bb.48:                               ; %next.339
    cmp	w26, #114
    csel	x9, x0, x21, eq
    csel	x21, x21, x0, eq
    b	LBB1_56
LBB1_49:                                ; %next.398
    tbnz	w27, #0, LBB1_54
; %bb.50:                               ; %next.403
    ldrb	w8, [x21, #1]
    cmp	w8, #48
    b.ne	LBB1_54
; %bb.51:                               ; %next.409
Lloh62:
    adrp	x1, _ppc_addi@PAGE
Lloh63:
    add	x1, x1, _ppc_addi@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB1_53
; %bb.52:                               ; %next.417
Lloh64:
    adrp	x1, _ppc_subi@PAGE
Lloh65:
    add	x1, x1, _ppc_subi@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB1_54
LBB1_53:                                ; %bb.zero_base
Lloh66:
    adrp	x9, _other_zero@PAGE
Lloh67:
    add	x9, x9, _other_zero@PAGEOFF
    b	LBB1_55
LBB1_54:
    mov	x9, x21
LBB1_55:                                ; %bb.emit_binary
    mov	x21, x22
LBB1_56:                                ; %bb.emit_binary
    mov	x0, x25
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    b	LBB1_38
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdrp	Lloh44, Lloh46
    .loh AdrpLdr	Lloh44, Lloh45
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh66, Lloh67
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_ppc_codes                      ; @ppc_codes
_ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_loong_codes                    ; @loong_codes
_loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_s390_codes                     ; @s390_codes
_s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_mips_codes                     ; @mips_codes
_mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_common_registers               ; @common_registers
_common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"

    .globl	_other_move                     ; @other_move
_other_move:
    .asciz	"    #a #b, #c\n"

    .globl	_other_binary                   ; @other_binary
_other_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_other_ppc_ret                  ; @other_ppc_ret
_other_ppc_ret:
    .asciz	"blr"

    .globl	_other_ppc_return               ; @other_ppc_return
_other_ppc_return:
    .asciz	"    ret r3\n"

    .globl	_other_s390_br                  ; @other_s390_br
_other_s390_br:
    .asciz	"br"

    .globl	_other_s390_ret_reg             ; @other_s390_ret_reg
_other_s390_ret_reg:
    .asciz	"%r14"

    .globl	_other_s390_return              ; @other_s390_return
_other_s390_return:
    .asciz	"    ret r2\n"

    .globl	_other_loong_ret                ; @other_loong_ret
_other_loong_ret:
    .asciz	"ret"

    .globl	_other_loong_jr                 ; @other_loong_jr
_other_loong_jr:
    .asciz	"jr"

    .globl	_other_loong_ra                 ; @other_loong_ra
_other_loong_ra:
    .asciz	"$ra"

    .globl	_other_loong_r1                 ; @other_loong_r1
_other_loong_r1:
    .asciz	"$r1"

    .globl	_other_loong_return             ; @other_loong_return
_other_loong_return:
    .asciz	"    ret r4\n"

    .globl	_other_zero                     ; @other_zero
_other_zero:
    .asciz	"0"

    .globl	_ppc_addi                       ; @ppc_addi
_ppc_addi:
    .asciz	"addi"

    .globl	_ppc_subi                       ; @ppc_subi
_ppc_subi:
    .asciz	"subi"

    .globl	_loong_zero_register            ; @loong_zero_register
_loong_zero_register:
    .asciz	"$zero"

    .globl	_mips_jr                        ; @mips_jr
_mips_jr:
    .asciz	"jr"

    .globl	_mips_return_alias              ; @mips_return_alias
_mips_return_alias:
    .asciz	"$ra"

    .globl	_mips_return_reg                ; @mips_return_reg
_mips_return_reg:
    .asciz	"$31"

.subsections_via_symbols
