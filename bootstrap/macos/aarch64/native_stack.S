    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_reset_native_stack        ; -- Begin function asmx_reset_native_stack
    .p2align	2
_asmx_reset_native_stack:               ; @asmx_reset_native_stack
; %bb.0:                                ; %entry
    movi.2d	v0, #0000000000000000
    stur	q0, [x0, #24]
    movi.2d	v1, #0000000000000000
    str	d1, [x0, #40]
    strh	wzr, [x0, #48]
    mov	w8, #1                          ; =0x1
    strb	w8, [x0, #50]
    stur	q0, [x0, #216]
    stur	q0, [x0, #232]
    stur	q0, [x0, #248]
    add	x8, x0, #264
    str	q0, [x8]
    add	x8, x0, #280
    str	q0, [x8]
    add	x8, x0, #296
    str	q0, [x8]
    ret
                                        ; -- End function
    .globl	_frame_preserved_slot           ; -- Begin function frame_preserved_slot
    .p2align	2
_frame_preserved_slot:                  ; @frame_preserved_slot
; %bb.0:                                ; %entry
    cbz	x1, LBB1_8
; %bb.1:                                ; %bb.next.preheader
    mov	x8, x0
    ldr	x9, [x0, #216]!
    cmp	x9, x1
    b.eq	LBB1_9
; %bb.2:                                ; %next.33
    mov	x0, x8
    ldr	x9, [x0, #224]!
    cmp	x9, x1
    b.eq	LBB1_9
; %bb.3:                                ; %next.33.1
    mov	x0, x8
    ldr	x9, [x0, #232]!
    cmp	x9, x1
    b.eq	LBB1_9
; %bb.4:                                ; %next.33.2
    mov	x0, x8
    ldr	x9, [x0, #240]!
    cmp	x9, x1
    b.eq	LBB1_9
; %bb.5:                                ; %next.33.3
    mov	x0, x8
    ldr	x9, [x0, #248]!
    cmp	x9, x1
    b.eq	LBB1_9
; %bb.6:                                ; %next.33.4
    ldr	x9, [x8, #256]
    cmp	x9, x1
    b.ne	LBB1_10
; %bb.7:
    add	x0, x8, #256
    ret
LBB1_8:
    mov	x0, #0                          ; =0x0
LBB1_9:                                 ; %common.ret
    ret
LBB1_10:                                ; %next.33.5
    ldr	x9, [x8, #264]
    cmp	x9, x1
    b.ne	LBB1_12
; %bb.11:
    add	x0, x8, #264
    ret
LBB1_12:                                ; %next.33.6
    ldr	x9, [x8, #272]
    cmp	x9, x1
    b.ne	LBB1_14
; %bb.13:
    add	x0, x8, #272
    ret
LBB1_14:                                ; %next.33.7
    ldr	x9, [x8, #280]
    cmp	x9, x1
    b.ne	LBB1_16
; %bb.15:
    add	x0, x8, #280
    ret
LBB1_16:                                ; %next.33.8
    ldr	x9, [x8, #288]
    cmp	x9, x1
    b.ne	LBB1_18
; %bb.17:
    add	x0, x8, #288
    ret
LBB1_18:                                ; %next.33.9
    ldr	x9, [x8, #296]
    cmp	x9, x1
    b.ne	LBB1_20
; %bb.19:
    add	x0, x8, #296
    ret
LBB1_20:                                ; %next.33.10
    add	x9, x8, #304
    ldr	x8, [x8, #304]
    cmp	x8, x1
    csel	x0, x9, xzr, eq
    ret
                                        ; -- End function
    .globl	_asmx_x86_frame_registers       ; -- Begin function asmx_x86_frame_registers
    .p2align	2
_asmx_x86_frame_registers:              ; @asmx_x86_frame_registers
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
    ldr	x19, [x0]
    ldrb	w8, [x19]
    cmp	w8, #46
    b.eq	LBB2_13
; %bb.1:                                ; %next.56
    mov	x21, x1
    mov	x22, x2
    mov	x20, x0
Lloh0:
    adrp	x1, _frame_push@PAGE
Lloh1:
    add	x1, x1, _frame_push@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbnz	x0, LBB2_13
; %bb.2:                                ; %next.64
Lloh2:
    adrp	x1, _frame_pop@PAGE
Lloh3:
    add	x1, x1, _frame_pop@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    subs	x21, x21, #1
    ccmp	x0, #0, #0, hi
    b.ne	LBB2_13
; %bb.3:                                ; %next.77.lr.ph
    add	x22, x22, #216
    add	x23, x20, #8
    mov	w19, #1                         ; =0x1
    b	LBB2_5
LBB2_4:                                 ; %bb.advance
                                        ;   in Loop: Header=BB2_5 Depth=1
    add	x23, x23, #8
    subs	x21, x21, #1
    b.eq	LBB2_14
LBB2_5:                                 ; %next.77
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x20, [x23]
    ldrb	w8, [x20]
    cmp	w8, #37
    b.ne	LBB2_4
; %bb.6:                                ; %next.88
                                        ;   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbnz	x0, LBB2_10
; %bb.7:                                ; %next.94
                                        ;   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #52                         ; =0x34
    bl	_asmx_x86_register
    cbnz	x0, LBB2_10
; %bb.8:                                ; %next.100
                                        ;   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #50                         ; =0x32
    bl	_asmx_x86_register
    cbnz	x0, LBB2_10
; %bb.9:                                ; %next.106
                                        ;   in Loop: Header=BB2_5 Depth=1
    mov	x0, x20
    mov	w1, #49                         ; =0x31
    bl	_asmx_x86_register
LBB2_10:                                ; %bb.selected
                                        ;   in Loop: Header=BB2_5 Depth=1
    bl	_asmx_x86_preserved_index
    cmn	x0, #1
    b.eq	LBB2_4
; %bb.11:                               ; %next.117
                                        ;   in Loop: Header=BB2_5 Depth=1
    ldr	x8, [x22, x0, lsl #3]
    cbnz	x8, LBB2_4
; %bb.12:
    mov	x19, #0                         ; =0x0
    b	LBB2_14
LBB2_13:
    mov	w19, #1                         ; =0x1
LBB2_14:                                ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .cfi_endproc
                                        ; -- End function
    .globl	_frame_character                ; -- Begin function frame_character
    .p2align	2
_frame_character:                       ; @frame_character
; %bb.0:                                ; %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w0, [x8]
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function frame_write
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
    .globl	_frame_write
    .p2align	2
_frame_write:                           ; @frame_write
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x8, x2
    mov	x19, x1
    mov	x20, x0
Lloh4:
    adrp	x9, lCPI4_0@PAGE
Lloh5:
    ldr	q0, [x9, lCPI4_0@PAGEOFF]
    dup.2d	v1, x3
    ushl.2d	v0, v1, v0
Lloh6:
    adrp	x9, lCPI4_1@PAGE
Lloh7:
    ldr	q2, [x9, lCPI4_1@PAGEOFF]
    ushl.2d	v2, v1, v2
Lloh8:
    adrp	x9, lCPI4_2@PAGE
Lloh9:
    ldr	q3, [x9, lCPI4_2@PAGEOFF]
    ushl.2d	v3, v1, v3
Lloh10:
    adrp	x9, lCPI4_3@PAGE
Lloh11:
    ldr	q4, [x9, lCPI4_3@PAGEOFF]
    ushl.2d	v1, v1, v4
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x1, #8192]
    add	x2, x1, #2, lsl #12             ; =8192
    mov	x0, x1
    mov	x1, x8
    mov	x3, x4
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    mov	x8, #-1                         ; =0xffffffffffffffff
    cneg	x0, x8, ne
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_arm_frame_registers       ; -- Begin function asmx_arm_frame_registers
    .p2align	2
_asmx_arm_frame_registers:              ; @asmx_arm_frame_registers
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
    ldr	x23, [x0]
    ldrb	w8, [x23]
    cmp	w8, #46
    b.eq	LBB5_16
; %bb.1:                                ; %next.183
    mov	x19, x3
    mov	x22, x2
    mov	x20, x1
    mov	x21, x0
Lloh12:
    adrp	x1, _frame_stp@PAGE
Lloh13:
    add	x1, x1, _frame_stp@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB5_3
; %bb.2:                                ; %next.191
Lloh14:
    adrp	x1, _frame_ldp@PAGE
Lloh15:
    add	x1, x1, _frame_ldp@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB5_12
LBB5_3:
    mov	w8, #48                         ; =0x30
    mov	w9, #8                          ; =0x8
    cmp	x20, x9
    b.hs	LBB5_15
LBB5_4:                                 ; %bb.ordinary
    cmp	x20, #2
    b.lo	LBB5_16
LBB5_5:                                 ; %next.236.lr.ph
    add	x22, x22, #216
    add	x21, x21, #8
    sub	x23, x20, #1
    mov	w20, #1                         ; =0x1
    b	LBB5_7
LBB5_6:                                 ; %bb.advance
                                        ;   in Loop: Header=BB5_7 Depth=1
    add	x21, x21, #8
    subs	x23, x23, #1
    b.eq	LBB5_17
LBB5_7:                                 ; %next.236
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x0, [x21]
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	LBB5_6
; %bb.8:                                ; %next.252
                                        ;   in Loop: Header=BB5_7 Depth=1
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB5_6
; %bb.9:                                ; %next.261
                                        ;   in Loop: Header=BB5_7 Depth=1
    bl	_asmx_arm_preserved_index
    cmn	x0, #1
    b.eq	LBB5_6
; %bb.10:                               ; %next.268
                                        ;   in Loop: Header=BB5_7 Depth=1
    ldr	x8, [x22, x0, lsl #3]
    cbnz	x8, LBB5_6
; %bb.11:
    mov	x20, #0                         ; =0x0
    b	LBB5_17
LBB5_12:                                ; %next.199
Lloh16:
    adrp	x1, _frame_str@PAGE
Lloh17:
    add	x1, x1, _frame_str@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB5_14
; %bb.13:                               ; %next.207
Lloh18:
    adrp	x1, _frame_ldr@PAGE
Lloh19:
    add	x1, x1, _frame_ldr@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB5_4
LBB5_14:
    mov	w8, #32                         ; =0x20
    mov	w9, #6                          ; =0x6
    cmp	x20, x9
    b.lo	LBB5_4
LBB5_15:                                ; %next.220
    ldr	x0, [x8, x21]
Lloh20:
    adrp	x1, _frame_sp@PAGE
Lloh21:
    add	x1, x1, _frame_sp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB5_5
LBB5_16:
    mov	w20, #1                         ; =0x1
LBB5_17:                                ; %common.ret
    mov	x0, x20
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_rv_frame_registers        ; -- Begin function asmx_rv_frame_registers
    .p2align	2
_asmx_rv_frame_registers:               ; @asmx_rv_frame_registers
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
    ldr	x20, [x0]
    ldrb	w8, [x20]
    cmp	w8, #46
    b.eq	LBB6_7
; %bb.1:                                ; %next.293
    mov	x19, x0
    mov	x21, x2
    tst	x3, #0x1
    ccmp	x1, #7, #0, ne
    b.eq	LBB6_3
; %bb.2:                                ; %bb.ordinary
    mov	x22, x1
    cmp	x1, #2
    b.lo	LBB6_7
    b	LBB6_9
LBB6_3:                                 ; %next.300
    mov	x22, x1
Lloh22:
    adrp	x1, _frame_sd@PAGE
Lloh23:
    add	x1, x1, _frame_sd@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB6_5
; %bb.4:                                ; %next.308
Lloh24:
    adrp	x1, _frame_ld@PAGE
Lloh25:
    add	x1, x1, _frame_ld@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB6_9
LBB6_5:                                 ; %bb.stack_base
    ldr	x20, [x19, #40]
Lloh26:
    adrp	x1, _frame_sp@PAGE
Lloh27:
    add	x1, x1, _frame_sp@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB6_7
; %bb.6:                                ; %risc_frame_register.exit
Lloh28:
    adrp	x1, _frame_x2@PAGE
Lloh29:
    add	x1, x1, _frame_x2@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB6_9
LBB6_7:
    mov	w0, #1                          ; =0x1
LBB6_8:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB6_9:                                 ; %next.330.lr.ph
    add	x20, x21, #216
    add	x19, x19, #8
    sub	x21, x22, #1
    b	LBB6_11
LBB6_10:                                ; %bb.advance
                                        ;   in Loop: Header=BB6_11 Depth=1
    add	x19, x19, #8
    subs	x21, x21, #1
    b.eq	LBB6_7
LBB6_11:                                ; %next.330
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x0, [x19]
    ldrb	w8, [x0]
    cmp	w8, #120
    b.eq	LBB6_13
; %bb.12:                               ; %next.330
                                        ;   in Loop: Header=BB6_11 Depth=1
    cmp	w8, #115
    b.ne	LBB6_10
LBB6_13:                                ; %next.346
                                        ;   in Loop: Header=BB6_11 Depth=1
    bl	_asmx_rv_register
    cbz	x0, LBB6_10
; %bb.14:                               ; %next.351
                                        ;   in Loop: Header=BB6_11 Depth=1
    bl	_asmx_rv_preserved_index
    cmn	x0, #1
    b.eq	LBB6_10
; %bb.15:                               ; %next.358
                                        ;   in Loop: Header=BB6_11 Depth=1
    ldr	x8, [x20, x0, lsl #3]
    cbnz	x8, LBB6_10
; %bb.16:
    mov	x0, #0                          ; =0x0
    b	LBB6_8
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function frame_release
lCPI7_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI7_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI7_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI7_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI7_4:
    .byte	0                               ; 0x0
    .byte	8                               ; 0x8
    .byte	16                              ; 0x10
    .byte	24                              ; 0x18
    .byte	32                              ; 0x20
    .byte	40                              ; 0x28
    .byte	48                              ; 0x30
    .byte	56                              ; 0x38
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_frame_release
    .p2align	2
_frame_release:                         ; @frame_release
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #144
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
    ldr	x8, [x1, #216]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.1:                                ; %next.384
    ldr	x8, [x1, #224]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.2:                                ; %next.384.1
    ldr	x8, [x1, #232]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.3:                                ; %next.384.2
    ldr	x8, [x1, #240]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.4:                                ; %next.384.3
    ldr	x8, [x1, #248]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.5:                                ; %next.384.4
    ldr	x8, [x1, #256]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.6:                                ; %next.384.5
    ldr	x8, [x1, #264]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.7:                                ; %next.384.6
    ldr	x8, [x1, #272]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.8:                                ; %next.384.7
    ldr	x8, [x1, #280]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.9:                                ; %next.384.8
    ldr	x8, [x1, #288]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.10:                               ; %next.384.9
    ldr	x8, [x1, #296]
    cmp	x8, x4
    b.hi	LBB7_12
; %bb.11:                               ; %next.384.10
    ldr	x8, [x1, #304]
    cmp	x8, x4
    b.ls	LBB7_14
LBB7_12:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB7_13:                                ; %common.ret
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
LBB7_14:                                ; %next.384.11
    dup.2d	v0, x4
Lloh30:
    adrp	x8, lCPI7_0@PAGE
Lloh31:
    ldr	q1, [x8, lCPI7_0@PAGEOFF]
    str	q1, [sp, #64]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh32:
    adrp	x8, lCPI7_1@PAGE
Lloh33:
    ldr	q2, [x8, lCPI7_1@PAGEOFF]
    str	q2, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh34:
    adrp	x8, lCPI7_2@PAGE
Lloh35:
    ldr	q3, [x8, lCPI7_2@PAGEOFF]
    str	q3, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh36:
    adrp	x8, lCPI7_3@PAGE
Lloh37:
    ldr	q4, [x8, lCPI7_3@PAGEOFF]
    str	q4, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1, #24]
    ldr	x8, [x1, #32]
    cmp	x4, x8
    b.hs	LBB7_16
; %bb.15:                               ; %next.400
    movi.2d	v0, #0000000000000000
    str	d0, [x1, #32]
LBB7_16:                                ; %bb.word.preheader
    cmp	x3, x4
    b.ls	LBB7_20
; %bb.17:
    mov	x19, x0
    mov	x22, x4
Lloh38:
    adrp	x8, lCPI7_4@PAGE
Lloh39:
    ldr	q0, [x8, lCPI7_4@PAGEOFF]
    str	q0, [sp]                        ; 16-byte Spill
Lloh40:
    adrp	x20, _frame_ir_kill@PAGE
Lloh41:
    add	x20, x20, _frame_ir_kill@PAGEOFF
LBB7_18:                                ; %next.407
                                        ; =>This Inner Loop Header: Depth=1
    mov	x23, x3
    dup.2d	v0, x3
    ldp	q5, q1, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v4, v0, v1
    ushl.2d	v3, v0, v5
    ldp	q5, q6, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v2, v0, v6
    ushl.2d	v1, v0, v5
    ldr	q0, [sp]                        ; 16-byte Reload
    tbl.16b	v0, { v1, v2, v3, v4 }, v0
    str	d0, [x2, #8192]
    mov	x21, x2
    add	x2, x2, #2, lsl #12             ; =8192
    mov	x0, x21
    mov	x1, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x24, x21
    mov	x0, x21
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB7_12
; %bb.19:                               ; %bb.word
                                        ;   in Loop: Header=BB7_18 Depth=1
    sub	x3, x23, #8
    cmp	x3, x22
    mov	x2, x24
    mov	w0, #1                          ; =0x1
    b.hi	LBB7_18
    b	LBB7_13
LBB7_20:
    mov	w0, #1                          ; =0x1
    b	LBB7_13
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpLdr	Lloh38, Lloh39
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_emit_x86_call_clobbers    ; -- Begin function asmx_emit_x86_call_clobbers
    .p2align	2
_asmx_emit_x86_call_clobbers:           ; @asmx_emit_x86_call_clobbers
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
Lloh42:
    adrp	x1, _frame_x86_clobbers@PAGE
Lloh43:
    add	x1, x1, _frame_x86_clobbers@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x21, x0
    mov	x0, #0                          ; =0x0
    bl	_asmx_x86_packed_name
    mov	x3, x0
Lloh44:
    adrp	x20, _frame_x86_fp_clobbers@PAGE
Lloh45:
    add	x20, x20, _frame_x86_fp_clobbers@PAGEOFF
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #1                          ; =0x1
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #2                          ; =0x2
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #3                          ; =0x3
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #4                          ; =0x4
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #5                          ; =0x5
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #6                          ; =0x6
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #7                          ; =0x7
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #8                          ; =0x8
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #9                          ; =0x9
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #10                         ; =0xa
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #11                         ; =0xb
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #12                         ; =0xc
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #13                         ; =0xd
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #14                         ; =0xe
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x21, x0
    mov	w0, #15                         ; =0xf
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh42, Lloh43
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function frame_direct_call
lCPI9_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI9_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI9_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI9_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_frame_direct_call
    .p2align	2
_frame_direct_call:                     ; @frame_direct_call
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #224
    stp	x28, x27, [sp, #128]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #144]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #160]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #176]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #192]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #208]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 224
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
    mov	x19, x5
    mov	x23, x4
    mov	x21, x3
    cmp	x2, #2
    b.eq	LBB9_2
; %bb.1:                                ; %next.470
    tst	x6, #0x1
    ccmp	x21, #3, #0, ne
    b.ne	LBB9_11
LBB9_2:                                 ; %bb.alignment
    ldr	x8, [x23, #24]
    cbz	x7, LBB9_10
; %bb.3:                                ; %bb.tail_alignment
    cbnz	x8, LBB9_11
; %bb.4:                                ; %next.508
    ldrb	w8, [x23, #50]
    cbz	w8, LBB9_11
; %bb.5:                                ; %next.512
    cmp	x21, #1
    b.eq	LBB9_15
LBB9_6:                                 ; %next.523
    mov	x20, x2
    mov	x22, x7
    str	x0, [sp, #56]                   ; 8-byte Spill
    mov	x0, x21
    mov	x24, x1
    mov	x1, #0                          ; =0x0
    mov	x26, x6
    bl	_asmx_native_parameter
    mov	x8, x24
    mov	x24, x0
    ldr	x25, [x8, #8]
    cbz	x26, LBB9_20
; %bb.7:                                ; %next.525
    cmp	x21, #2
    b.ne	LBB9_23
; %bb.8:                                ; %bb.arm_pointer
    mov	x0, x25
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB9_11
; %bb.9:                                ; %next.546
    mov	x27, x0
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB9_11
    b	LBB9_24
LBB9_10:                                ; %next.483
    ldrb	w9, [x23, #49]
    cbz	w9, LBB9_13
LBB9_11:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB9_12:                                ; %common.ret
    ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
    add	sp, sp, #224
    ret
LBB9_13:                                ; %next.487
    and	x8, x8, #0xf
    cmp	x21, #1
    b.ne	LBB9_17
; %bb.14:                               ; %bb.x86_alignment
    cmp	x8, #8
    b.ne	LBB9_11
LBB9_15:                                ; %bb.x86_pointer
    mov	x22, x7
    str	x0, [sp, #56]                   ; 8-byte Spill
    ldr	x25, [x1, #8]
    ldrb	w8, [x25]
    cmp	w8, #42
    b.ne	LBB9_19
; %bb.16:                               ; %next.558
    add	x0, x25, #1
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    mov	x27, x0
Lloh46:
    adrp	x24, _frame_rax@PAGE
Lloh47:
    add	x24, x24, _frame_rax@PAGEOFF
    cbnz	x27, LBB9_24
    b	LBB9_11
LBB9_17:                                ; %next.491
    cbnz	x8, LBB9_11
; %bb.18:                               ; %next.493
    ldr	x8, [x23, #32]
    cbnz	x8, LBB9_6
    b	LBB9_11
LBB9_19:
Lloh48:
    adrp	x24, _frame_rax@PAGE
Lloh49:
    add	x24, x24, _frame_rax@PAGEOFF
LBB9_20:                                ; %bb.direct_contract
    mov	x0, x25
    mov	x1, x23
    bl	_asmx_get_native_call_signature
    cbz	x0, LBB9_11
; %bb.21:                               ; %next.599
    ldr	x8, [x0, #8]
    cmp	x8, #2
    b.hi	LBB9_11
; %bb.22:
    mov	x27, #0                         ; =0x0
    b	LBB9_27
LBB9_23:                                ; %next.529
    mov	x0, x8
    mov	x1, x20
    mov	x2, x19
    mov	x3, x22
    bl	_frame_rv_indirect_pointer
    mov	x27, x0
    cbz	x27, LBB9_11
LBB9_24:                                ; %next.566
    mov	w8, #8000                       ; =0x1f40
    add	x25, x19, x8
    ldr	x2, [x23, #144]
    mov	x0, x25
    mov	x1, x19
    bl	_asmx_native_indirect_name
    mov	x0, x25
    mov	x1, x23
    bl	_asmx_get_native_signature
    cbz	x0, LBB9_11
; %bb.25:                               ; %next.584
    ldr	x8, [x0, #8]
    cmp	x8, #3
    b.ne	LBB9_11
; %bb.26:                               ; %next.590
    mov	w8, #4                          ; =0x4
    str	x8, [x0, #8]
LBB9_27:                                ; %bb.register_contract
    mov	x20, x0
    mov	x1, x21
    bl	_asmx_native_word_contract
    cbz	x0, LBB9_11
; %bb.28:                               ; %next.612
    mov	x12, x20
    ldr	x26, [x20]
    ldr	x11, [x20, #16]
    mov	x8, x22
    cbz	x22, LBB9_30
; %bb.29:                               ; %next.618
    ldr	x9, [x23, #152]
    cmp	x11, #1
    csinc	x10, x11, xzr, hi
    cmp	x9, #1
    csinc	x9, x9, xzr, hi
    cmp	x9, x10
    b.ne	LBB9_11
LBB9_30:                                ; %bb.register_result
    stp	x25, x27, [sp, #8]              ; 16-byte Folded Spill
    stp	x12, x24, [sp, #32]             ; 16-byte Folded Spill
    str	x11, [sp, #48]                  ; 8-byte Spill
    and	x9, x11, #0xfffffffffffffffe
    str	x9, [sp, #24]                   ; 8-byte Spill
    mov	x28, x19
    cbz	x26, LBB9_45
; %bb.31:                               ; %next.651.lr.ph
    mov	x20, #0                         ; =0x0
    ldr	x9, [sp, #32]                   ; 8-byte Reload
    add	x27, x9, #24
Lloh50:
    adrp	x9, lCPI9_0@PAGE
Lloh51:
    ldr	q0, [x9, lCPI9_0@PAGEOFF]
    str	q0, [sp, #112]                  ; 16-byte Spill
Lloh52:
    adrp	x9, lCPI9_1@PAGE
Lloh53:
    ldr	q0, [x9, lCPI9_1@PAGEOFF]
    str	q0, [sp, #96]                   ; 16-byte Spill
    mov	x22, x26
Lloh54:
    adrp	x9, lCPI9_2@PAGE
Lloh55:
    ldr	q0, [x9, lCPI9_2@PAGEOFF]
    str	q0, [sp, #80]                   ; 16-byte Spill
    mov	x28, x19
Lloh56:
    adrp	x9, lCPI9_3@PAGE
Lloh57:
    ldr	q0, [x9, lCPI9_3@PAGEOFF]
    str	q0, [sp, #64]                   ; 16-byte Spill
    b	LBB9_36
LBB9_32:                                ; %bb.next_float
                                        ;   in Loop: Header=BB9_36 Depth=1
    mov	x8, x24
LBB9_33:                                ; %bb.next_float
                                        ;   in Loop: Header=BB9_36 Depth=1
    mov	x28, x0
LBB9_34:                                ; %bb.next_float
                                        ;   in Loop: Header=BB9_36 Depth=1
    add	x20, x20, #1
LBB9_35:                                ; %bb.next_prepared
                                        ;   in Loop: Header=BB9_36 Depth=1
    add	x27, x27, #1
    subs	x22, x22, #1
    b.eq	LBB9_45
LBB9_36:                                ; %next.651
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w9, [x27]
    cmp	w9, #4
    b.lo	LBB9_35
; %bb.37:                               ; %next.660
                                        ;   in Loop: Header=BB9_36 Depth=1
    cmp	x21, #1
    b.ne	LBB9_40
; %bb.38:                               ; %bb.prepare_sse
                                        ;   in Loop: Header=BB9_36 Depth=1
    cmp	w9, #4
    b.eq	LBB9_34
; %bb.39:                               ; %next.694
                                        ;   in Loop: Header=BB9_36 Depth=1
    cmp	w9, #6
    mov	w9, #2                          ; =0x2
    csel	x24, x9, xzr, hi
    mov	x0, x20
    mov	x25, x8
    bl	_asmx_x86_packed_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x0, x28
    mov	x3, x24
    bl	_asmx_x86_sync_low
    mov	x8, x25
    b	LBB9_33
LBB9_40:                                ; %next.662
                                        ;   in Loop: Header=BB9_36 Depth=1
    cmp	x21, #2
    b.ne	LBB9_43
; %bb.41:                               ; %bb.prepare_neon
                                        ;   in Loop: Header=BB9_36 Depth=1
    cmp	w9, #7
    b.lo	LBB9_34
; %bb.42:                               ; %next.714
                                        ;   in Loop: Header=BB9_36 Depth=1
    mov	x0, x20
    mov	x24, x8
    bl	_asmx_arm_fp_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x0, x28
    mov	x3, #0                          ; =0x0
    bl	_asmx_arm_vector_low
    b	LBB9_32
LBB9_43:                                ; %next.664
                                        ;   in Loop: Header=BB9_36 Depth=1
    cmp	w9, #4
    b.ne	LBB9_34
; %bb.44:                               ; %next.668
                                        ;   in Loop: Header=BB9_36 Depth=1
    mov	x0, x21
    mov	x1, x20
    mov	w2, #4                          ; =0x4
    mov	x24, x8
    bl	_asmx_native_fp_register
    dup.2d	v0, x20
    ldp	q5, q4, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #64]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x28
Lloh58:
    adrp	x1, _frame_ir_rv_unbox@PAGE
Lloh59:
    add	x1, x1, _frame_ir_rv_unbox@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    b	LBB9_32
LBB9_45:                                ; %bb.write_call
Lloh60:
    adrp	x9, _frame_ir_fp_temp@PAGE
Lloh61:
    add	x9, x9, _frame_ir_fp_temp@PAGEOFF
Lloh62:
    adrp	x10, _frame_ir_vector_temp@PAGE
Lloh63:
    add	x10, x10, _frame_ir_vector_temp@PAGEOFF
    ldr	x11, [sp, #24]                  ; 8-byte Reload
    cmp	x11, #4
    ldr	x11, [sp, #40]                  ; 8-byte Reload
    csel	x9, x9, x11, eq
    ldr	x11, [sp, #48]                  ; 8-byte Reload
    cmp	x11, #6
    csel	x9, x10, x9, hi
    str	x9, [sp]                        ; 8-byte Spill
    dup.2d	v0, x9
Lloh64:
    adrp	x9, lCPI9_0@PAGE
Lloh65:
    ldr	q4, [x9, lCPI9_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh66:
    adrp	x9, lCPI9_1@PAGE
Lloh67:
    ldr	q5, [x9, lCPI9_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh68:
    adrp	x9, lCPI9_2@PAGE
Lloh69:
    ldr	q6, [x9, lCPI9_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh70:
    adrp	x9, lCPI9_3@PAGE
Lloh71:
    ldr	q7, [x9, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    ldr	x9, [sp, #16]                   ; 8-byte Reload
    stp	q5, q4, [sp, #96]               ; 32-byte Folded Spill
    stp	q7, q6, [sp, #64]               ; 32-byte Folded Spill
    mov	x22, x8
    cbz	x9, LBB9_47
; %bb.46:                               ; %next.746
    dup.2d	v0, x9
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8208]
Lloh72:
    adrp	x8, _frame_ir_icall_void@PAGE
Lloh73:
    add	x8, x8, _frame_ir_icall_void@PAGEOFF
Lloh74:
    adrp	x9, _frame_ir_icall@PAGE
Lloh75:
    add	x9, x9, _frame_ir_icall@PAGEOFF
    b	LBB9_48
LBB9_47:
Lloh76:
    adrp	x8, _frame_ir_call_void@PAGE
Lloh77:
    add	x8, x8, _frame_ir_call_void@PAGEOFF
Lloh78:
    adrp	x9, _frame_ir_call@PAGE
Lloh79:
    add	x9, x9, _frame_ir_call@PAGEOFF
LBB9_48:                                ; %bb.call_format
    cmp	x11, #6
    csel	x1, x8, x9, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x28
    ldr	x3, [sp, #8]                    ; 8-byte Reload
    bl	_asmx_render
    cbz	x26, LBB9_60
; %bb.49:                               ; %next.769.lr.ph
    mov	x20, #0                         ; =0x0
    mov	x25, #0                         ; =0x0
    ldr	x8, [sp, #32]                   ; 8-byte Reload
    add	x24, x8, #24
Lloh80:
    adrp	x27, _frame_ir_parameter@PAGE
Lloh81:
    add	x27, x27, _frame_ir_parameter@PAGEOFF
    ldp	q2, q1, [sp, #96]               ; 32-byte Folded Reload
    ldp	q4, q3, [sp, #64]               ; 32-byte Folded Reload
    b	LBB9_54
LBB9_50:                                ; %next.778
                                        ;   in Loop: Header=BB9_54 Depth=1
    mov	x28, x0
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_native_parameter
    cbz	x0, LBB9_11
; %bb.51:                               ; %next.785
                                        ;   in Loop: Header=BB9_54 Depth=1
    mov	x3, x0
    add	x20, x20, #1
LBB9_52:                                ; %bb.regular_argument
                                        ;   in Loop: Header=BB9_54 Depth=1
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x28
    mov	x1, x27
LBB9_53:                                ; %bb.next_argument
                                        ;   in Loop: Header=BB9_54 Depth=1
    bl	_asmx_render
    add	x24, x24, #1
    subs	x26, x26, #1
    ldp	q2, q1, [sp, #96]               ; 32-byte Folded Reload
    ldp	q4, q3, [sp, #64]               ; 32-byte Folded Reload
    b.eq	LBB9_60
LBB9_54:                                ; %next.769
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w2, [x24]
    cmp	w2, #3
    b.ls	LBB9_50
; %bb.55:                               ; %bb.floating_argument
                                        ;   in Loop: Header=BB9_54 Depth=1
    cmp	x21, #3
    b.ne	LBB9_58
; %bb.56:                               ; %bb.floating_argument
                                        ;   in Loop: Header=BB9_54 Depth=1
    cmp	w2, #4
    b.ne	LBB9_58
; %bb.57:                               ; %bb.unboxed_argument
                                        ;   in Loop: Header=BB9_54 Depth=1
    dup.2d	v0, x25
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    add	x8, x19, #2, lsl #12            ; =8192
    str	d0, [x8]
    add	x25, x25, #1
    add	x2, x19, #2, lsl #12            ; =8192
Lloh82:
    adrp	x1, _frame_ir_rv_argument@PAGE
Lloh83:
    add	x1, x1, _frame_ir_rv_argument@PAGEOFF
    mov	x3, #0                          ; =0x0
    b	LBB9_53
LBB9_58:                                ; %next.794
                                        ;   in Loop: Header=BB9_54 Depth=1
    mov	x28, x0
    mov	x0, x21
    mov	x1, x25
    bl	_asmx_native_fp_register
    cbz	x0, LBB9_11
; %bb.59:                               ; %next.803
                                        ;   in Loop: Header=BB9_54 Depth=1
    mov	x3, x0
    add	x25, x25, #1
    b	LBB9_52
LBB9_60:                                ; %bb.call_end
    cbz	x22, LBB9_63
; %bb.61:                               ; %next.833
Lloh84:
    adrp	x8, _frame_ir_tail_return@PAGE
Lloh85:
    add	x8, x8, _frame_ir_tail_return@PAGEOFF
Lloh86:
    adrp	x9, _frame_ir_tail_void@PAGE
Lloh87:
    add	x9, x9, _frame_ir_tail_void@PAGEOFF
    ldr	x10, [sp, #48]                  ; 8-byte Reload
    cmp	x10, #6
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    ldr	x3, [sp]                        ; 8-byte Reload
    bl	_asmx_render
    mov	w22, #2                         ; =0x2
LBB9_62:                                ; %common.ret.sink.split
    mov	x0, x19
    ldr	x1, [sp, #56]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    csinv	x0, x22, xzr, ne
    b	LBB9_12
LBB9_63:                                ; %bb.clobbers
    cmp	x21, #1
    ldr	x26, [sp, #48]                  ; 8-byte Reload
    b.ne	LBB9_65
; %bb.64:                               ; %bb.x86_clobbers
    strb	wzr, [x23, #40]
    add	x1, x19, #2, lsl #12            ; =8192
    bl	_asmx_emit_x86_call_clobbers
    mov	x20, x0
    ldr	x24, [sp, #40]                  ; 8-byte Reload
    b	LBB9_68
LBB9_65:                                ; %next.872
    strb	wzr, [x23, #50]
Lloh88:
    adrp	x8, _frame_rv_clobbers@PAGE
Lloh89:
    add	x8, x8, _frame_rv_clobbers@PAGEOFF
Lloh90:
    adrp	x9, _frame_arm_clobbers@PAGE
Lloh91:
    add	x9, x9, _frame_arm_clobbers@PAGEOFF
    cmp	x21, #2
    csel	x1, x9, x8, eq
Lloh92:
    adrp	x8, _frame_rv_fp_clobbers@PAGE
Lloh93:
    add	x8, x8, _frame_rv_fp_clobbers@PAGEOFF
Lloh94:
    adrp	x9, _frame_arm_fp_clobbers@PAGE
Lloh95:
    add	x9, x9, _frame_arm_fp_clobbers@PAGEOFF
    csel	x20, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x1, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x20, x0
    cmp	x21, #2
    ldr	x24, [sp, #40]                  ; 8-byte Reload
    b.ne	LBB9_68
; %bb.66:                               ; %next.917.preheader
    mov	x23, #0                         ; =0x0
Lloh96:
    adrp	x25, _frame_arm_fp_upper@PAGE
Lloh97:
    add	x25, x25, _frame_arm_fp_upper@PAGEOFF
LBB9_67:                                ; %next.917
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	_asmx_arm_fp_name
    mov	x3, x0
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x20
    mov	x1, x25
    bl	_asmx_render
    mov	x20, x0
    add	x23, x23, #1
    cmp	x23, #32
    b.ne	LBB9_67
LBB9_68:                                ; %bb.assign_result
    cmp	x26, #3
    b.ls	LBB9_74
; %bb.69:                               ; %bb.result_code
Lloh98:
    adrp	x1, _frame_ir_kill_result@PAGE
Lloh99:
    add	x1, x1, _frame_ir_kill_result@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x20
    mov	x3, x24
    bl	_asmx_render
    cmp	x26, #6
    b.ls	LBB9_77
; %bb.70:                               ; %bb.vector_copy
    mov	w8, #2                          ; =0x2
    mov	w9, #4                          ; =0x4
    cmp	x26, #12
    csel	x23, x9, x8, hi
    mov	x22, x0
    mov	x0, x21
    mov	x1, #0                          ; =0x0
    mov	x2, x26
    bl	_asmx_native_fp_register
    mov	x20, x0
    mov	x0, x22
    mov	x24, #0                         ; =0x0
Lloh100:
    adrp	x22, _frame_ir_vector_copy@PAGE
Lloh101:
    add	x22, x22, _frame_ir_vector_copy@PAGEOFF
    add	x25, x19, #2, lsl #12           ; =8192
LBB9_71:                                ; %next.1017
                                        ; =>This Inner Loop Header: Depth=1
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w24
    str	d0, [x25]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x1, x22
    mov	x3, x20
    bl	_asmx_render
    add	x24, x24, #1
    cmp	x23, x24
    b.ne	LBB9_71
; %bb.72:                               ; %bb.finish_vector
    cmp	x21, #1
    b.ne	LBB9_81
; %bb.73:                               ; %next.1034
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x2, x20
    mov	w3, #3                          ; =0x3
    bl	_asmx_x86_sync_low
    mov	w22, #1                         ; =0x1
    b	LBB9_62
LBB9_74:                                ; %next.940
    mov	w22, #1                         ; =0x1
    cmp	x21, #3
    b.ne	LBB9_62
; %bb.75:                               ; %next.940
    cmp	x26, #2
    b.ne	LBB9_62
; %bb.76:                               ; %next.960.thread
Lloh102:
    adrp	x1, _frame_ir_signed@PAGE
Lloh103:
    add	x1, x1, _frame_ir_signed@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x20
    mov	x3, x24
    bl	_asmx_render
    mov	w22, #1                         ; =0x1
    b	LBB9_62
LBB9_77:                                ; %next.960
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    cmp	x8, #4
    b.ne	LBB9_82
; %bb.78:                               ; %next.962
    mov	x22, x0
    mov	x0, x21
    mov	x1, #0                          ; =0x0
    mov	x2, x26
    bl	_asmx_native_fp_register
    mov	x20, x0
Lloh104:
    adrp	x1, _frame_ir_fp_copy@PAGE
Lloh105:
    add	x1, x1, _frame_ir_fp_copy@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x22
    mov	x3, x20
    bl	_asmx_render
    cmp	x21, #3
    b.ne	LBB9_83
; %bb.79:                               ; %next.962
    cmp	x26, #4
    b.ne	LBB9_83
; %bb.80:                               ; %bb.box_result
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x2, x20
    bl	_asmx_rv_box_float
    mov	w22, #1                         ; =0x1
    b	LBB9_62
LBB9_81:                                ; %bb.unpack_neon
    mov	w22, #1                         ; =0x1
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x2, x20
    mov	w3, #1                          ; =0x1
    bl	_asmx_arm_vector_low
    b	LBB9_62
LBB9_82:
    mov	w22, #1                         ; =0x1
    b	LBB9_62
LBB9_83:                                ; %next.985
    mov	w22, #1                         ; =0x1
    cmp	x21, #1
    b.ne	LBB9_62
; %bb.84:                               ; %next.985
    cmp	x26, #5
    b.ne	LBB9_62
; %bb.85:                               ; %next.992
    mov	x20, x0
    mov	x0, #0                          ; =0x0
    bl	_asmx_x86_packed_name
    mov	x2, x0
    mov	w22, #1                         ; =0x1
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x0, x20
    mov	w3, #1                          ; =0x1
    bl	_asmx_x86_sync_low
    b	LBB9_62
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdrp	Lloh68, Lloh70
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdrp	Lloh66, Lloh68
    .loh AdrpLdr	Lloh66, Lloh67
    .loh AdrpAdrp	Lloh64, Lloh66
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh104, Lloh105
    .cfi_endproc
                                        ; -- End function
    .globl	_x86_frame_instruction          ; -- Begin function x86_frame_instruction
    .p2align	2
_x86_frame_instruction:                 ; @x86_frame_instruction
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
    mov	x21, x3
    mov	x23, x2
    mov	x22, x1
    mov	x20, x0
    ldr	x24, [x1]
Lloh106:
    adrp	x1, _frame_call@PAGE
Lloh107:
    add	x1, x1, _frame_call@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbnz	x0, LBB10_2
; %bb.1:                                ; %next.1084
Lloh108:
    adrp	x1, _frame_callq@PAGE
Lloh109:
    add	x1, x1, _frame_callq@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB10_3
LBB10_2:                                ; %bb.call_form
    mov	x0, x20
    mov	x1, x22
    mov	x2, x23
    mov	w3, #1                          ; =0x1
    mov	x4, x21
    mov	x5, x19
    mov	x6, #0                          ; =0x0
    mov	x7, #0                          ; =0x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_direct_call
LBB10_3:                                ; %next.1092
Lloh110:
    adrp	x1, _frame_push@PAGE
Lloh111:
    add	x1, x1, _frame_push@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    mov	x25, x0
    cbnz	x0, LBB10_5
; %bb.4:                                ; %next.1100
Lloh112:
    adrp	x1, _frame_pop@PAGE
Lloh113:
    add	x1, x1, _frame_pop@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB10_15
LBB10_5:                                ; %bb.push_pop
    cmp	x23, #2
    b.ne	LBB10_7
; %bb.6:                                ; %next.1152
    ldrb	w8, [x21, #49]
    cbz	w8, LBB10_9
LBB10_7:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB10_8:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB10_9:                                ; %next.1156
    ldr	x0, [x22, #8]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbz	x0, LBB10_7
; %bb.10:                               ; %next.1164
    mov	x22, x0
    bl	_asmx_x86_preserved_index
    lsl	x8, x0, #3
    add	x26, x8, #216
    ldr	x23, [x21, #24]
    cbz	x25, LBB10_27
; %bb.11:                               ; %next.1177
    add	x3, x23, #8
    cmp	x3, #1, lsl #12                 ; =4096
    b.hi	LBB10_7
; %bb.12:                               ; %next.1183
    cmn	x0, #1
    b.eq	LBB10_34
; %bb.13:                               ; %next.1185
    ldr	x8, [x26, x21]
    cbnz	x8, LBB10_7
; %bb.14:                               ; %next.1190
    lsr	x8, x3, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w3
    mov.b	v0[1], w8
    str	d0, [x26, x21]
    b	LBB10_35
LBB10_15:                               ; %next.1108
Lloh114:
    adrp	x1, _frame_subq@PAGE
Lloh115:
    add	x1, x1, _frame_subq@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    mov	x25, x0
    cbnz	x0, LBB10_17
; %bb.16:                               ; %next.1116
Lloh116:
    adrp	x1, _frame_addq@PAGE
Lloh117:
    add	x1, x1, _frame_addq@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB10_31
LBB10_17:                               ; %bb.adjust
    cmp	x23, #4
    b.ne	LBB10_33
; %bb.18:                               ; %next.1269
    ldr	x0, [x22, #24]
Lloh118:
    adrp	x1, _frame_rsp@PAGE
Lloh119:
    add	x1, x1, _frame_rsp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB10_8
; %bb.19:                               ; %next.1279
    ldrb	w8, [x21, #49]
    cbnz	w8, LBB10_7
; %bb.20:                               ; %next.1283
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB10_7
; %bb.21:                               ; %next.1291
    ldr	x8, [x22, #8]
    ldrb	w9, [x8]
    cmp	w9, #36
    b.ne	LBB10_7
; %bb.22:                               ; %next.1299
    add	x0, x8, #1
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB10_7
; %bb.23:                               ; %next.1308
    ldr	x8, [x19]
    tst	x8, #0x7
    mov	w9, #4096                       ; =0x1000
    ccmp	x8, x9, #2, eq
    b.hi	LBB10_7
; %bb.24:                               ; %next.1318
    ldr	x3, [x21, #24]
    cbz	x25, LBB10_55
; %bb.25:                               ; %bb.expand
    add	x8, x3, x8
    cmp	x8, #1, lsl #12                 ; =4096
    b.hi	LBB10_7
; %bb.26:                               ; %next.1350
    lsr	x9, x8, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w8
    mov.b	v0[1], w9
    str	d0, [x21, #24]
    mov	w0, #1                          ; =0x1
    b	LBB10_8
LBB10_27:                               ; %bb.pop_word
    subs	x24, x23, #8
    b.lo	LBB10_7
; %bb.28:                               ; %next.1215
    mov	x25, x0
    mov	x0, x21
    mov	x1, x23
    bl	_frame_preserved_slot
    cmn	x25, #1
    b.eq	LBB10_37
; %bb.29:                               ; %next.1222
    add	x8, x26, x21
    cmp	x0, x8
    b.ne	LBB10_7
; %bb.30:                               ; %next.1230
    movi.2d	v0, #0000000000000000
    str	d0, [x8]
    b	LBB10_38
LBB10_31:                               ; %next.1124
Lloh120:
    adrp	x1, _frame_movq@PAGE
Lloh121:
    add	x1, x1, _frame_movq@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB10_8
; %bb.32:                               ; %bb.move
    sub	x23, x23, #6
    cmp	x23, #1
    b.ls	LBB10_41
LBB10_33:
    mov	x0, #0                          ; =0x0
    b	LBB10_8
LBB10_34:                               ; %next.1183.bb.push_value_crit_edge
    lsr	x8, x3, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w3
    mov.b	v0[1], w8
LBB10_35:                               ; %bb.push_value
Lloh122:
    adrp	x2, _frame_ir_push@PAGE
Lloh123:
    add	x2, x2, _frame_ir_push@PAGEOFF
    str	d0, [x21, #24]
    mov	x0, x20
    mov	x1, x19
    mov	x4, x22
LBB10_36:                               ; %bb.push_value
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_write
LBB10_37:                               ; %bb.pop_ordinary
    cbnz	x0, LBB10_7
LBB10_38:                               ; %bb.pop_value
Lloh124:
    adrp	x2, _frame_ir_pop@PAGE
Lloh125:
    add	x2, x2, _frame_ir_pop@PAGEOFF
    mov	x0, x20
    mov	x1, x19
    mov	x3, x23
    mov	x4, x22
    bl	_frame_write
    cmn	x0, #1
    b.eq	LBB10_8
; %bb.39:                               ; %next.1250
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    mov	x3, x23
    mov	x4, x24
LBB10_40:                               ; %next.1327
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_release
LBB10_41:                               ; %next.1360
    mov	x8, x22
    ldr	x9, [x8, #8]!
    ldrb	w24, [x9]
    cmp	w24, #37
    mov	w9, #3                          ; =0x3
    csinc	x26, x9, xzr, eq
    add	x9, x26, x23
    lsl	x25, x9, #3
    ldr	x0, [x8, x25]
Lloh126:
    adrp	x1, _frame_rsp@PAGE
Lloh127:
    add	x1, x1, _frame_rsp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB10_8
; %bb.42:                               ; %next.1386
    ldrb	w8, [x21, #49]
    cbnz	w8, LBB10_7
; %bb.43:                               ; %next.1390
    cbz	x23, LBB10_46
; %bb.44:                               ; %next.1392
    ldr	x0, [x22, x26, lsl #3]
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB10_7
; %bb.45:                               ; %bb.address
    ldr	x8, [x19]
    tst	x8, #0x7
    b.ne	LBB10_7
    b	LBB10_47
LBB10_46:
    mov	x8, #0                          ; =0x0
LBB10_47:                               ; %next.1410
    ldr	x9, [x21, #24]
    subs	x23, x9, x8
    b.ls	LBB10_7
; %bb.48:                               ; %next.1417
    cmp	w24, #37
    b.ne	LBB10_50
; %bb.49:                               ; %next.1422
    mov	x0, x21
    mov	x1, x23
    bl	_frame_preserved_slot
    cbnz	x0, LBB10_7
LBB10_50:                               ; %bb.brackets
    ldr	x8, [x25, x22]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB10_7
; %bb.51:                               ; %next.1438
    add	x8, x22, x25
    ldr	x8, [x8, #16]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB10_7
; %bb.52:                               ; %next.1449
    add	x8, x25, #24
    cmp	w24, #37
    mov	w9, #16                         ; =0x10
    csel	x8, x9, x8, eq
    ldr	x8, [x8, x22]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB10_7
; %bb.53:                               ; %next.1463
    add	x8, x25, #32
    cmp	w24, #37
    mov	w9, #8                          ; =0x8
    csel	x8, x9, x8, eq
    ldr	x0, [x8, x22]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbz	x0, LBB10_7
; %bb.54:                               ; %next.1479
    mov	x4, x0
Lloh128:
    adrp	x8, _frame_ir_load@PAGE
Lloh129:
    add	x8, x8, _frame_ir_load@PAGEOFF
Lloh130:
    adrp	x9, _frame_ir_store@PAGE
Lloh131:
    add	x9, x9, _frame_ir_store@PAGEOFF
    cmp	w24, #37
    csel	x2, x9, x8, eq
    mov	x0, x20
    mov	x1, x19
    mov	x3, x23
    b	LBB10_36
LBB10_55:                               ; %next.1322
    subs	x4, x3, x8
    b.lo	LBB10_7
; %bb.56:                               ; %next.1327
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    b	LBB10_40
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdd	Lloh128, Lloh129
    .cfi_endproc
                                        ; -- End function
    .globl	_risc_frame_register            ; -- Begin function risc_frame_register
    .p2align	2
_risc_frame_register:                   ; @risc_frame_register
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
    mov	x20, x2
    mov	x21, x1
    mov	x19, x0
Lloh132:
    adrp	x8, _frame_ra@PAGE
Lloh133:
    add	x8, x8, _frame_ra@PAGEOFF
Lloh134:
    adrp	x9, _frame_x30@PAGE
Lloh135:
    add	x9, x9, _frame_x30@PAGEOFF
    cmp	x1, #2
    csel	x8, x9, x8, eq
Lloh136:
    adrp	x9, _frame_sp@PAGE
Lloh137:
    add	x9, x9, _frame_sp@PAGEOFF
    cmp	x2, #0
    csel	x1, x8, x9, eq
    bl	_asmx_streq
    cmp	x21, #2
    ccmp	x0, #0, #0, ne
    b.eq	LBB11_2
; %bb.1:                                ; %bb.done
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB11_2:                                ; %next.1525
Lloh138:
    adrp	x8, _frame_x2@PAGE
Lloh139:
    add	x8, x8, _frame_x2@PAGEOFF
Lloh140:
    adrp	x9, _frame_x1@PAGE
Lloh141:
    add	x9, x9, _frame_x1@PAGEOFF
    cmp	x20, #0
    csel	x1, x9, x8, eq
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_asmx_streq
    .loh AdrpAdd	Lloh136, Lloh137
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh138, Lloh139
    .cfi_endproc
                                        ; -- End function
    .globl	_frame_rv_indirect_pointer      ; -- Begin function frame_rv_indirect_pointer
    .p2align	2
_frame_rv_indirect_pointer:             ; @frame_rv_indirect_pointer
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
    mov	x20, x0
    ldr	x0, [x0, #8]
    cmp	x1, #2
    b.ne	LBB12_3
LBB12_1:                                ; %bb.register
    bl	_asmx_rv_register
    cbz	x0, LBB12_19
; %bb.2:                                ; %next.1634
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB12_19
    b	LBB12_20
LBB12_3:                                ; %next.1540
    mov	x22, x1
    mov	x19, x2
    cbz	x3, LBB12_6
; %bb.4:                                ; %bb.verifies_tail
    bl	_asmx_rv_register
    cbz	x0, LBB12_19
; %bb.5:                                ; %next.1556
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB12_8
    b	LBB12_19
LBB12_6:                                ; %next.1544
Lloh142:
    adrp	x1, _frame_ra@PAGE
Lloh143:
    add	x1, x1, _frame_ra@PAGEOFF
    mov	x21, x0
    bl	_asmx_streq
    cbnz	x0, LBB12_8
; %bb.7:                                ; %risc_frame_register.exit
Lloh144:
    adrp	x1, _frame_x1@PAGE
Lloh145:
    add	x1, x1, _frame_x1@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB12_19
LBB12_8:                                ; %bb.link_verified
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB12_19
; %bb.9:                                ; %next.1570
    cmp	x22, #4
    b.eq	LBB12_21
; %bb.10:                               ; %next.1570
    cmp	x22, #6
    b.eq	LBB12_15
; %bb.11:                               ; %next.1570
    cmp	x22, #7
    b.ne	LBB12_19
; %bb.12:                               ; %next.1582
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB12_19
; %bb.13:                               ; %next.1590
    ldr	x8, [x20, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB12_19
; %bb.14:
    mov	w8, #40                         ; =0x28
    mov	w9, #24                         ; =0x18
    b	LBB12_17
LBB12_15:                               ; %bb.displacement
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB12_19
; %bb.16:
    mov	w8, #24                         ; =0x18
    mov	w9, #40                         ; =0x28
LBB12_17:                               ; %bb.zero
    ldr	x21, [x20, x8]
    ldr	x0, [x20, x9]
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB12_19
; %bb.18:                               ; %next.1621
    ldr	x8, [x19]
    cbz	x8, LBB12_22
LBB12_19:                               ; %bb.invalid
    mov	x0, #0                          ; =0x0
LBB12_20:                               ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB12_21:                               ; %bb.register_form
    ldr	x0, [x20, #24]
    b	LBB12_1
LBB12_22:
    mov	x0, x21
    b	LBB12_1
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh144, Lloh145
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lift_tail                 ; -- Begin function asmx_lift_tail
    .p2align	2
_asmx_lift_tail:                        ; @asmx_lift_tail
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
    cmp	x2, #2
    b.hs	LBB13_2
LBB13_1:                                ; %common.ret
    mov	x0, #0                          ; =0x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB13_2:                                ; %next.1653
    mov	x19, x5
    mov	x20, x4
    mov	x21, x3
    mov	x22, x2
    mov	x23, x1
    mov	x24, x0
    ldp	x26, x25, [x1]
    cmp	x3, #3
    b.eq	LBB13_10
; %bb.3:                                ; %next.1653
    cmp	x21, #2
    b.eq	LBB13_8
; %bb.4:                                ; %next.1653
    cmp	x21, #1
    b.ne	LBB13_1
; %bb.5:                                ; %bb.x86
Lloh146:
    adrp	x1, _frame_jmp@PAGE
Lloh147:
    add	x1, x1, _frame_jmp@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbnz	x0, LBB13_7
; %bb.6:                                ; %next.1666
Lloh148:
    adrp	x1, _frame_jmpq@PAGE
Lloh149:
    add	x1, x1, _frame_jmpq@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB13_1
LBB13_7:                                ; %bb.x86_operand
    ldrb	w8, [x25]
    cmp	w8, #42
    b.ne	LBB13_18
    b	LBB13_9
LBB13_8:                                ; %bb.arm
Lloh150:
    adrp	x1, _frame_br@PAGE
Lloh151:
    add	x1, x1, _frame_br@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB13_17
LBB13_9:
    mov	w6, #1                          ; =0x1
    b	LBB13_20
LBB13_10:                               ; %bb.rv
Lloh152:
    adrp	x1, _frame_tail@PAGE
Lloh153:
    add	x1, x1, _frame_tail@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbnz	x0, LBB13_19
; %bb.11:                               ; %next.1704
Lloh154:
    adrp	x1, _frame_j@PAGE
Lloh155:
    add	x1, x1, _frame_j@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbnz	x0, LBB13_18
; %bb.12:                               ; %next.1712
Lloh156:
    adrp	x1, _frame_jr@PAGE
Lloh157:
    add	x1, x1, _frame_jr@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbnz	x0, LBB13_9
; %bb.13:                               ; %next.1720
Lloh158:
    adrp	x1, _frame_jalr@PAGE
Lloh159:
    add	x1, x1, _frame_jalr@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cmp	x22, #2
    b.eq	LBB13_1
; %bb.14:                               ; %next.1720
    cbz	x0, LBB13_1
; %bb.15:                               ; %next.1732
    mov	x0, x25
    bl	_asmx_rv_register
    cbz	x0, LBB13_1
; %bb.16:                               ; %next.1737
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB13_9
    b	LBB13_1
LBB13_17:                               ; %next.1688
Lloh160:
    adrp	x1, _frame_b@PAGE
Lloh161:
    add	x1, x1, _frame_b@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB13_1
LBB13_18:                               ; %bb.named_branch
    mov	x0, x25
    mov	x1, x20
    bl	_asmx_get_native_call_signature
    cbz	x0, LBB13_1
LBB13_19:
    mov	x6, #0                          ; =0x0
LBB13_20:                               ; %common.ret.sink.split
    mov	x0, x24
    mov	x1, x23
    mov	x2, x22
    mov	x3, x21
    mov	x4, x20
    mov	x5, x19
    mov	w7, #1                          ; =0x1
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_direct_call
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh148, Lloh149
    .loh AdrpAdd	Lloh150, Lloh151
    .loh AdrpAdd	Lloh152, Lloh153
    .loh AdrpAdd	Lloh154, Lloh155
    .loh AdrpAdd	Lloh156, Lloh157
    .loh AdrpAdd	Lloh158, Lloh159
    .loh AdrpAdd	Lloh160, Lloh161
    .cfi_endproc
                                        ; -- End function
    .globl	_risc_frame_instruction         ; -- Begin function risc_frame_instruction
    .p2align	2
_risc_frame_instruction:                ; @risc_frame_instruction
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
    mov	x19, x5
    mov	x20, x4
    mov	x22, x3
    mov	x24, x2
    mov	x23, x1
    mov	x21, x0
    ldr	x26, [x1]
Lloh162:
    adrp	x8, _frame_call@PAGE
Lloh163:
    add	x8, x8, _frame_call@PAGEOFF
Lloh164:
    adrp	x9, _frame_bl@PAGE
Lloh165:
    add	x9, x9, _frame_bl@PAGEOFF
    cmp	x3, #2
    csel	x1, x9, x8, eq
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB14_2
; %bb.1:                                ; %bb.call_form
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x22
    mov	x4, x20
    mov	x5, x19
    mov	x6, #0                          ; =0x0
    b	LBB14_4
LBB14_2:                                ; %next.1808
Lloh166:
    adrp	x8, _frame_jalr@PAGE
Lloh167:
    add	x8, x8, _frame_jalr@PAGEOFF
Lloh168:
    adrp	x9, _frame_blr@PAGE
Lloh169:
    add	x9, x9, _frame_blr@PAGEOFF
    cmp	x22, #2
    csel	x1, x9, x8, eq
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB14_5
; %bb.3:                                ; %bb.indirect_call
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x22
    mov	x4, x20
    mov	x5, x19
    mov	w6, #1                          ; =0x1
LBB14_4:                                ; %bb.call_form
    mov	x7, #0                          ; =0x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_direct_call
LBB14_5:                                ; %next.1821
Lloh170:
    adrp	x8, _frame_addi@PAGE
Lloh171:
    add	x8, x8, _frame_addi@PAGEOFF
Lloh172:
    adrp	x9, _frame_add@PAGE
Lloh173:
    add	x9, x9, _frame_add@PAGEOFF
    cmp	x22, #2
    csel	x1, x9, x8, eq
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB14_12
LBB14_6:                                ; %bb.adjust
    cmp	x24, #6
    b.ne	LBB14_39
; %bb.7:                                ; %next.1897
    mov	x25, x0
    ldr	x24, [x23, #8]
Lloh174:
    adrp	x1, _frame_sp@PAGE
Lloh175:
    add	x1, x1, _frame_sp@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cmp	x22, #2
    ccmp	x0, #0, #0, ne
    b.ne	LBB14_9
; %bb.8:                                ; %next.1525.i
Lloh176:
    adrp	x1, _frame_x2@PAGE
Lloh177:
    add	x1, x1, _frame_x2@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
LBB14_9:                                ; %risc_frame_register.exit
    cbz	x0, LBB14_40
; %bb.10:                               ; %next.1907
    ldrb	w8, [x20, #49]
    cbz	w8, LBB14_41
LBB14_11:
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB14_40
LBB14_12:                               ; %next.1834
    cmp	x22, #2
    b.ne	LBB14_16
; %bb.13:                               ; %next.1836
Lloh178:
    adrp	x1, _frame_sub@PAGE
Lloh179:
    add	x1, x1, _frame_sub@PAGEOFF
    mov	x25, x0
    mov	x0, x26
    bl	_asmx_streq
    mov	x8, x0
    mov	x0, x25
    cbnz	x8, LBB14_6
; %bb.14:                               ; %next.1844
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x20
    mov	x4, x19
    bl	_arm_frame_special
    cbnz	x0, LBB14_40
; %bb.15:
Lloh180:
    adrp	x1, _frame_str@PAGE
Lloh181:
    add	x1, x1, _frame_str@PAGEOFF
    b	LBB14_17
LBB14_16:
Lloh182:
    adrp	x1, _frame_sd@PAGE
Lloh183:
    add	x1, x1, _frame_sd@PAGEOFF
LBB14_17:                               ; %bb.memory
    mov	x0, x26
    bl	_asmx_streq
    mov	x25, x0
    cbnz	x0, LBB14_19
; %bb.18:                               ; %next.2006
Lloh184:
    adrp	x8, _frame_ld@PAGE
Lloh185:
    add	x8, x8, _frame_ld@PAGEOFF
Lloh186:
    adrp	x9, _frame_ldr@PAGE
Lloh187:
    add	x9, x9, _frame_ldr@PAGEOFF
    cmp	x22, #2
    csel	x1, x9, x8, eq
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB14_40
LBB14_19:                               ; %bb.memory_form
    cmp	x22, #2
    b.ne	LBB14_28
; %bb.20:                               ; %next.2021
    cmp	x24, #8
    b.eq	LBB14_22
; %bb.21:                               ; %next.2021
    cmp	x24, #6
    b.ne	LBB14_39
LBB14_22:                               ; %next.2030
    ldr	x0, [x23, #32]
    mov	w1, #2                          ; =0x2
    mov	w2, #1                          ; =0x1
    bl	_risc_frame_register
    cbz	x0, LBB14_40
; %bb.23:                               ; %next.2040
    ldrb	w8, [x20, #24]
    tst	w8, #0xf
    b.ne	LBB14_11
; %bb.24:                               ; %next.2046
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	LBB14_11
; %bb.25:                               ; %next.2054
    mov	w8, #40                         ; =0x28
    mov	w9, #56                         ; =0x38
    cmp	x24, #8
    csel	x8, x9, x8, eq
    ldr	x8, [x8, x23]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	LBB14_11
; %bb.26:                               ; %next.2065
    cmp	x24, #6
    b.ne	LBB14_51
; %bb.27:
    mov	x8, #0                          ; =0x0
    b	LBB14_35
LBB14_28:                               ; %bb.rv_memory
    cmp	x24, #7
    b.ne	LBB14_39
; %bb.29:                               ; %next.2088
    ldr	x0, [x23, #40]
    mov	x1, x22
    mov	w2, #1                          ; =0x1
    bl	_risc_frame_register
    cbz	x0, LBB14_40
; %bb.30:                               ; %next.2098
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB14_11
; %bb.31:                               ; %next.2106
    ldr	x8, [x23, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB14_11
; %bb.32:                               ; %next.2114
    ldr	x0, [x23, #24]
LBB14_33:                               ; %bb.displacement_value
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB14_11
; %bb.34:                               ; %next.2123
    ldr	x8, [x19]
LBB14_35:                               ; %bb.memory_address
    ldrb	w9, [x20, #49]
    cbnz	w9, LBB14_11
; %bb.36:                               ; %next.2129
    ldr	x9, [x23, #16]
    ldrb	w9, [x9]
    tst	x8, #0x7
    mov	w10, #44                        ; =0x2c
    ccmp	w9, w10, #0, eq
    b.ne	LBB14_11
; %bb.37:                               ; %next.2141
    ldr	x9, [x20, #24]
    subs	x2, x9, x8
    b.ls	LBB14_11
; %bb.38:                               ; %next.2148
    ldr	x1, [x23, #8]
    mov	x0, x21
    mov	x3, x22
    mov	x4, x20
    mov	x5, x19
    mov	x6, x25
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_risc_frame_slot
LBB14_39:
    mov	x0, #0                          ; =0x0
LBB14_40:                               ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB14_41:                               ; %next.1911
    ldr	x0, [x23, #24]
    mov	x1, x22
    mov	w2, #1                          ; =0x1
    bl	_risc_frame_register
    cbz	x0, LBB14_11
; %bb.42:                               ; %next.1921
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB14_11
; %bb.43:                               ; %next.1929
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB14_11
; %bb.44:                               ; %next.1937
    ldr	x8, [x23, #40]
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB14_11
; %bb.45:                               ; %next.1953
    ldr	x8, [x19]
    cmp	x22, #2
    b.ne	LBB14_48
; %bb.46:                               ; %next.1957
    tbnz	x8, #63, LBB14_11
; %bb.47:                               ; %next.1961
    cmp	x25, #0
    cneg	x8, x8, eq
LBB14_48:                               ; %bb.width
    tst	x8, #0x7
    b.ne	LBB14_11
; %bb.49:                               ; %next.1971
    ldr	x3, [x20, #24]
    sub	x4, x3, x8
    cmp	x4, #1, lsl #12                 ; =4096
    b.hi	LBB14_11
; %bb.50:                               ; %next.1980
    mov	x0, x21
    mov	x1, x20
    mov	x2, x19
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_release
LBB14_51:                               ; %next.2067
    ldr	x8, [x23, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB14_11
; %bb.52:                               ; %next.2075
    ldr	x8, [x23, #48]
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    b	LBB14_33
    .loh AdrpAdd	Lloh164, Lloh165
    .loh AdrpAdd	Lloh162, Lloh163
    .loh AdrpAdd	Lloh168, Lloh169
    .loh AdrpAdd	Lloh166, Lloh167
    .loh AdrpAdd	Lloh172, Lloh173
    .loh AdrpAdd	Lloh170, Lloh171
    .loh AdrpAdd	Lloh174, Lloh175
    .loh AdrpAdd	Lloh176, Lloh177
    .loh AdrpAdd	Lloh178, Lloh179
    .loh AdrpAdd	Lloh180, Lloh181
    .loh AdrpAdd	Lloh182, Lloh183
    .loh AdrpAdd	Lloh186, Lloh187
    .loh AdrpAdd	Lloh184, Lloh185
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function risc_frame_slot
lCPI15_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI15_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI15_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI15_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_risc_frame_slot
    .p2align	2
_risc_frame_slot:                       ; @risc_frame_slot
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
    mov	x23, x6
    mov	x19, x5
    mov	x22, x4
    mov	x25, x3
    mov	x21, x2
    mov	x24, x1
    mov	x20, x0
    cbz	x2, LBB15_21
; %bb.1:                                ; %bb.next.preheader.i
    mov	x8, x22
    ldr	x9, [x8, #216]!
    cmp	x9, x21
    b.eq	LBB15_19
; %bb.2:                                ; %next.33.i
    mov	x8, x22
    ldr	x9, [x8, #224]!
    cmp	x9, x21
    b.eq	LBB15_19
; %bb.3:                                ; %next.33.1.i
    mov	x8, x22
    ldr	x9, [x8, #232]!
    cmp	x9, x21
    b.eq	LBB15_19
; %bb.4:                                ; %next.33.2.i
    mov	x8, x22
    ldr	x9, [x8, #240]!
    cmp	x9, x21
    b.eq	LBB15_19
; %bb.5:                                ; %next.33.3.i
    mov	x8, x22
    ldr	x9, [x8, #248]!
    cmp	x9, x21
    b.eq	LBB15_19
; %bb.6:                                ; %next.33.4.i
    ldr	x8, [x22, #256]
    cmp	x8, x21
    b.ne	LBB15_8
; %bb.7:
    add	x8, x22, #256
    b	LBB15_19
LBB15_8:                                ; %next.33.5.i
    ldr	x8, [x22, #264]
    cmp	x8, x21
    b.ne	LBB15_10
; %bb.9:
    add	x8, x22, #264
    b	LBB15_19
LBB15_10:                               ; %next.33.6.i
    ldr	x8, [x22, #272]
    cmp	x8, x21
    b.ne	LBB15_12
; %bb.11:
    add	x8, x22, #272
    b	LBB15_19
LBB15_12:                               ; %next.33.7.i
    ldr	x8, [x22, #280]
    cmp	x8, x21
    b.ne	LBB15_14
; %bb.13:
    add	x8, x22, #280
    b	LBB15_19
LBB15_14:                               ; %next.33.8.i
    ldr	x8, [x22, #288]
    cmp	x8, x21
    b.ne	LBB15_16
; %bb.15:
    add	x8, x22, #288
    b	LBB15_19
LBB15_16:                               ; %next.33.9.i
    ldr	x8, [x22, #296]
    cmp	x8, x21
    b.ne	LBB15_18
; %bb.17:
    add	x8, x22, #296
    b	LBB15_19
LBB15_18:                               ; %next.33.10.i
    add	x8, x22, #304
    ldr	x9, [x22, #304]
    cmp	x9, x21
    csel	x8, x8, xzr, eq
LBB15_19:                               ; %frame_preserved_slot.exit
    cbz	x8, LBB15_21
; %bb.20:                               ; %frame_preserved_slot.exit
    tbnz	w23, #0, LBB15_48
LBB15_21:                               ; %next.2191
Lloh188:
    adrp	x8, _frame_ra@PAGE
Lloh189:
    add	x8, x8, _frame_ra@PAGEOFF
Lloh190:
    adrp	x9, _frame_x30@PAGE
Lloh191:
    add	x9, x9, _frame_x30@PAGEOFF
    cmp	x25, #2
    csel	x1, x9, x8, eq
    mov	x0, x24
    bl	_asmx_streq
    cmp	x25, #2
    ccmp	x0, #0, #0, ne
    b.ne	LBB15_23
; %bb.22:                               ; %next.1525.i
Lloh192:
    adrp	x1, _frame_x1@PAGE
Lloh193:
    add	x1, x1, _frame_x1@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
LBB15_23:                               ; %risc_frame_register.exit
    cbz	x0, LBB15_27
; %bb.24:                               ; %next.2201
    cbz	x23, LBB15_35
; %bb.25:                               ; %bb.save_link
    ldrb	w8, [x22, #50]
    mov	x0, #-1                         ; =0xffffffffffffffff
    cbz	w8, LBB15_49
; %bb.26:                               ; %next.2217
    dup.2d	v0, x21
Lloh194:
    adrp	x8, lCPI15_0@PAGE
Lloh195:
    ldr	q1, [x8, lCPI15_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh196:
    adrp	x8, lCPI15_1@PAGE
Lloh197:
    ldr	q2, [x8, lCPI15_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh198:
    adrp	x8, lCPI15_2@PAGE
Lloh199:
    ldr	q3, [x8, lCPI15_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh200:
    adrp	x8, lCPI15_3@PAGE
Lloh201:
    ldr	q4, [x8, lCPI15_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22, #32]
    str	d0, [x19, #8192]
Lloh202:
    adrp	x1, _frame_ir_kill@PAGE
Lloh203:
    add	x1, x1, _frame_ir_kill@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    mov	x8, x0
    mov	x0, #-1                         ; =0xffffffffffffffff
    cmn	w8, #1
    cneg	x0, x0, ne
    b	LBB15_49
LBB15_27:                               ; %bb.value_register
    mov	x0, x24
    cmp	x25, #2
    b.ne	LBB15_37
; %bb.28:                               ; %bb.arm_name
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB15_48
; %bb.29:                               ; %next.2251
    mov	x24, x0
    bl	_asmx_arm_preserved_index
    cmn	x0, #1
    b.eq	LBB15_39
LBB15_30:                               ; %next.2258
    lsl	x8, x0, #3
    add	x9, x22, #216
    ldr	x10, [x9, x8]
    cbz	x23, LBB15_41
; %bb.31:                               ; %bb.save_preserved
    cbz	x10, LBB15_43
; %bb.32:                               ; %next.2287.thread92
    ldr	x8, [x22, #32]!
    cmp	x8, x21
    b.ne	LBB15_34
LBB15_33:                               ; %next.2305
    movi.2d	v0, #0000000000000000
    str	d0, [x22]
LBB15_34:                               ; %bb.output
Lloh204:
    adrp	x1, _frame_ir_store@PAGE
Lloh205:
    add	x1, x1, _frame_ir_store@PAGEOFF
    b	LBB15_51
LBB15_35:                               ; %next.2203
    ldr	x8, [x22, #32]
    cmp	x8, x21
    b.ne	LBB15_48
; %bb.36:                               ; %next.2210
    mov	w0, #1                          ; =0x1
    strb	w0, [x22, #50]
    b	LBB15_49
LBB15_37:                               ; %next.2235
    bl	_asmx_rv_register
    cbz	x0, LBB15_48
; %bb.38:                               ; %next.2240
    mov	x24, x0
    bl	_asmx_rv_preserved_index
    cmn	x0, #1
    b.ne	LBB15_30
LBB15_39:                               ; %next.2287
    ldr	x8, [x22, #32]!
    cmp	x8, x21
    cbz	x23, LBB15_44
; %bb.40:                               ; %bb.store
    b.eq	LBB15_33
    b	LBB15_34
LBB15_41:                               ; %next.2267
    cmp	x21, x10
    b.ne	LBB15_45
; %bb.42:                               ; %bb.restore_preserved
    movi.2d	v0, #0000000000000000
    str	d0, [x9, x8]
Lloh206:
    adrp	x1, _frame_ir_pop@PAGE
Lloh207:
    add	x1, x1, _frame_ir_pop@PAGEOFF
    b	LBB15_51
LBB15_43:                               ; %next.2276
    dup.2d	v0, x21
Lloh208:
    adrp	x10, lCPI15_0@PAGE
Lloh209:
    ldr	q1, [x10, lCPI15_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh210:
    adrp	x10, lCPI15_1@PAGE
Lloh211:
    ldr	q2, [x10, lCPI15_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh212:
    adrp	x10, lCPI15_2@PAGE
Lloh213:
    ldr	q3, [x10, lCPI15_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh214:
    adrp	x10, lCPI15_3@PAGE
Lloh215:
    ldr	q4, [x10, lCPI15_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, x9]
Lloh216:
    adrp	x1, _frame_ir_push@PAGE
Lloh217:
    add	x1, x1, _frame_ir_push@PAGEOFF
    b	LBB15_51
LBB15_44:                               ; %next.2294
    b.ne	LBB15_47
    b	LBB15_48
LBB15_45:                               ; %next.2272
    cbz	x10, LBB15_48
; %bb.46:                               ; %next.2287.thread
    ldr	x8, [x22, #32]
    cmp	x8, x21
    b.eq	LBB15_48
LBB15_47:                               ; %next.2296
    ldrb	w8, [x24]
    cmp	w8, #48
    b.ne	LBB15_50
LBB15_48:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB15_49:                               ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB15_50:
Lloh218:
    adrp	x1, _frame_ir_load@PAGE
Lloh219:
    add	x1, x1, _frame_ir_load@PAGEOFF
LBB15_51:                               ; %bb.output
    dup.2d	v0, x21
Lloh220:
    adrp	x8, lCPI15_0@PAGE
Lloh221:
    ldr	q1, [x8, lCPI15_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh222:
    adrp	x8, lCPI15_1@PAGE
Lloh223:
    ldr	q2, [x8, lCPI15_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh224:
    adrp	x8, lCPI15_2@PAGE
Lloh225:
    ldr	q3, [x8, lCPI15_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh226:
    adrp	x8, lCPI15_3@PAGE
Lloh227:
    ldr	q4, [x8, lCPI15_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x24
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    mov	x8, #-1                         ; =0xffffffffffffffff
    cneg	x0, x8, ne
    b	LBB15_49
    .loh AdrpAdd	Lloh190, Lloh191
    .loh AdrpAdd	Lloh188, Lloh189
    .loh AdrpAdd	Lloh192, Lloh193
    .loh AdrpAdd	Lloh202, Lloh203
    .loh AdrpLdr	Lloh200, Lloh201
    .loh AdrpAdrp	Lloh198, Lloh200
    .loh AdrpLdr	Lloh198, Lloh199
    .loh AdrpAdrp	Lloh196, Lloh198
    .loh AdrpLdr	Lloh196, Lloh197
    .loh AdrpAdrp	Lloh194, Lloh196
    .loh AdrpLdr	Lloh194, Lloh195
    .loh AdrpAdd	Lloh204, Lloh205
    .loh AdrpAdd	Lloh206, Lloh207
    .loh AdrpAdd	Lloh216, Lloh217
    .loh AdrpLdr	Lloh214, Lloh215
    .loh AdrpAdrp	Lloh212, Lloh214
    .loh AdrpLdr	Lloh212, Lloh213
    .loh AdrpAdrp	Lloh210, Lloh212
    .loh AdrpLdr	Lloh210, Lloh211
    .loh AdrpAdrp	Lloh208, Lloh210
    .loh AdrpLdr	Lloh208, Lloh209
    .loh AdrpAdd	Lloh218, Lloh219
    .loh AdrpLdr	Lloh226, Lloh227
    .loh AdrpAdrp	Lloh224, Lloh226
    .loh AdrpLdr	Lloh224, Lloh225
    .loh AdrpAdrp	Lloh222, Lloh224
    .loh AdrpLdr	Lloh222, Lloh223
    .loh AdrpAdrp	Lloh220, Lloh222
    .loh AdrpLdr	Lloh220, Lloh221
    .cfi_endproc
                                        ; -- End function
    .globl	_arm_frame_special              ; -- Begin function arm_frame_special
    .p2align	2
_arm_frame_special:                     ; @arm_frame_special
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
    mov	x21, x3
    mov	x25, x2
    mov	x22, x1
    mov	x20, x0
    ldr	x24, [x1]
Lloh228:
    adrp	x1, _frame_stp@PAGE
Lloh229:
    add	x1, x1, _frame_stp@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    mov	x23, x0
    cbnz	x0, LBB16_2
; %bb.1:                                ; %next.2337
Lloh230:
    adrp	x1, _frame_ldp@PAGE
Lloh231:
    add	x1, x1, _frame_ldp@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB16_19
LBB16_2:                                ; %bb.pair
    cmp	x25, #8
    b.hs	LBB16_4
LBB16_3:
    mov	x0, #0                          ; =0x0
    b	LBB16_42
LBB16_4:                                ; %next.2407
    ldr	x0, [x22, #48]
Lloh232:
    adrp	x1, _frame_sp@PAGE
Lloh233:
    add	x1, x1, _frame_sp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB16_42
; %bb.5:                                ; %next.2417
    ldrb	w8, [x21, #49]
    cbnz	w8, LBB16_41
; %bb.6:                                ; %next.2421
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB16_41
; %bb.7:                                ; %next.2429
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB16_41
; %bb.8:                                ; %next.2437
    ldr	x8, [x22, #40]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	LBB16_41
; %bb.9:                                ; %next.2445
    ldr	x24, [x21, #24]
    ldr	x8, [x22, #56]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.eq	LBB16_25
; %bb.10:                               ; %next.2445
    cmp	w8, #44
    b.ne	LBB16_41
; %bb.11:                               ; %next.2460
    and	x8, x25, #0xfffffffffffffffe
    cmp	x8, #10
    b.ne	LBB16_41
; %bb.12:                               ; %next.2469
    ldr	x8, [x22, #72]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	LBB16_41
; %bb.13:                               ; %next.2477
    ldr	x8, [x22, #64]
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB16_41
; %bb.14:                               ; %next.2486
    ldr	x8, [x19]
    cmp	x25, #11
    b.ne	LBB16_32
; %bb.15:                               ; %next.2490
    ldr	x9, [x22, #80]
    ldrb	w9, [x9]
    mov	x0, #-1                         ; =0xffffffffffffffff
    cmp	w9, #33
    b.ne	LBB16_42
; %bb.16:                               ; %next.2490
    tbz	x8, #63, LBB16_42
; %bb.17:                               ; %next.2502
    sub	x25, x24, x8
    cmp	x25, #1, lsl #12                ; =4096
    b.hi	LBB16_42
; %bb.18:                               ; %next.2509
    mov	x8, #0                          ; =0x0
    lsr	x9, x25, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w25
    mov.b	v0[1], w9
    str	d0, [x21, #24]
    mov	x24, x25
    b	LBB16_33
LBB16_19:                               ; %next.2345
Lloh234:
    adrp	x1, _frame_mov@PAGE
Lloh235:
    add	x1, x1, _frame_mov@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cmp	x25, #4
    ccmp	x0, #0, #4, eq
    b.eq	LBB16_3
; %bb.20:                               ; %next.2357
    ldr	x0, [x22, #8]
Lloh236:
    adrp	x1, _frame_x29@PAGE
Lloh237:
    add	x1, x1, _frame_x29@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB16_42
; %bb.21:                               ; %next.2367
    ldr	x0, [x22, #24]
Lloh238:
    adrp	x1, _frame_sp@PAGE
Lloh239:
    add	x1, x1, _frame_sp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB16_42
; %bb.22:                               ; %next.2377
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB16_41
; %bb.23:                               ; %next.2385
    ldr	x8, [x21, #296]
    cbz	x8, LBB16_41
; %bb.24:                               ; %next.2389
Lloh240:
    adrp	x2, _frame_ir_kill_result@PAGE
Lloh241:
    add	x2, x2, _frame_ir_kill_result@PAGEOFF
Lloh242:
    adrp	x4, _frame_x29@PAGE
Lloh243:
    add	x4, x4, _frame_x29@PAGEOFF
    mov	x0, x20
    mov	x1, x19
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_write
LBB16_25:                               ; %bb.after_bracket
    cmp	x25, #8
    b.eq	LBB16_31
; %bb.26:                               ; %bb.after_bracket
    cmp	x25, #10
    b.ne	LBB16_41
; %bb.27:                               ; %next.2521
    ldr	x8, [x22, #64]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB16_41
; %bb.28:                               ; %next.2529
    ldr	x8, [x22, #72]
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x0, x8, x9, ne
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB16_41
; %bb.29:                               ; %next.2538
    ldr	x8, [x19]
    subs	x25, x24, x8
    b.lo	LBB16_41
; %bb.30:                               ; %next.2545
    mov	x8, #0                          ; =0x0
    b	LBB16_33
LBB16_31:
    mov	x8, #0                          ; =0x0
LBB16_32:                               ; %bb.access
    mov	x25, x24
LBB16_33:                               ; %bb.access
    orr	w9, w24, w25
    mov	x0, #-1                         ; =0xffffffffffffffff
    tst	x9, #0xf
    b.ne	LBB16_42
; %bb.34:                               ; %bb.access
    and	x9, x8, #0x7
    cbnz	x9, LBB16_42
; %bb.35:                               ; %bb.access
    subs	x26, x24, x8
    b.ls	LBB16_42
; %bb.36:                               ; %next.2566
    cmp	x26, #16
    b.lo	LBB16_42
; %bb.37:                               ; %next.2573
    ldr	x1, [x22, #8]
    mov	x0, x20
    mov	x2, x26
    mov	w3, #2                          ; =0x2
    mov	x4, x21
    mov	x5, x19
    mov	x6, x23
    bl	_risc_frame_slot
    cmp	x0, #1
    b.ne	LBB16_41
; %bb.38:                               ; %next.2593
    sub	x2, x26, #8
    ldr	x1, [x22, #24]
    mov	x0, x20
    mov	w3, #2                          ; =0x2
    mov	x4, x21
    mov	x5, x19
    mov	x6, x23
    bl	_risc_frame_slot
    cmp	x0, #1
    b.ne	LBB16_41
; %bb.39:                               ; %next.2615
    cmp	x24, x25
    b.ne	LBB16_43
; %bb.40:
    mov	w0, #1                          ; =0x1
    b	LBB16_42
LBB16_41:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB16_42:                               ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB16_43:                               ; %next.2620
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    mov	x3, x24
    mov	x4, x25
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_frame_release
    .loh AdrpAdd	Lloh228, Lloh229
    .loh AdrpAdd	Lloh230, Lloh231
    .loh AdrpAdd	Lloh232, Lloh233
    .loh AdrpAdd	Lloh234, Lloh235
    .loh AdrpAdd	Lloh236, Lloh237
    .loh AdrpAdd	Lloh238, Lloh239
    .loh AdrpAdd	Lloh242, Lloh243
    .loh AdrpAdd	Lloh240, Lloh241
    .cfi_endproc
                                        ; -- End function
    .globl	_arm_stack_offset               ; -- Begin function arm_stack_offset
    .p2align	2
_arm_stack_offset:                      ; @arm_stack_offset
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x0
    ldrb	w9, [x8], #1
    cmp	w9, #35
    csel	x0, x0, x8, ne
    b	_asmx_literal
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lift_stack                ; -- Begin function asmx_lift_stack
    .p2align	2
_asmx_lift_stack:                       ; @asmx_lift_stack
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x4
    cmp	x3, #1
    b.ne	LBB18_3
; %bb.1:                                ; %next.2661
    mov	x3, x19
    mov	x4, x5
    bl	_x86_frame_instruction
    cmp	x0, #1
    b.ne	LBB18_5
; %bb.2:                                ; %next.2676
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #40]
    b	LBB18_4
LBB18_3:                                ; %bb.risc
    mov	x4, x19
    bl	_risc_frame_instruction
    cmp	x0, #1
    b.ne	LBB18_5
LBB18_4:                                ; %bb.used
    mov	w0, #1                          ; =0x1
    strb	w0, [x19, #48]
LBB18_5:                                ; %bb.done
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_frame_call                     ; @frame_call
_frame_call:
    .asciz	"call"

    .globl	_frame_callq                    ; @frame_callq
_frame_callq:
    .asciz	"callq"

    .globl	_frame_bl                       ; @frame_bl
_frame_bl:
    .asciz	"bl"

    .globl	_frame_blr                      ; @frame_blr
_frame_blr:
    .asciz	"blr"

    .globl	_frame_jalr                     ; @frame_jalr
_frame_jalr:
    .asciz	"jalr"

    .globl	_frame_jmp                      ; @frame_jmp
_frame_jmp:
    .asciz	"jmp"

    .globl	_frame_jmpq                     ; @frame_jmpq
_frame_jmpq:
    .asciz	"jmpq"

    .globl	_frame_b                        ; @frame_b
_frame_b:
    .asciz	"b"

    .globl	_frame_br                       ; @frame_br
_frame_br:
    .asciz	"br"

    .globl	_frame_j                        ; @frame_j
_frame_j:
    .asciz	"j"

    .globl	_frame_jr                       ; @frame_jr
_frame_jr:
    .asciz	"jr"

    .globl	_frame_tail                     ; @frame_tail
_frame_tail:
    .asciz	"tail"

    .globl	_frame_push                     ; @frame_push
_frame_push:
    .asciz	"pushq"

    .globl	_frame_pop                      ; @frame_pop
_frame_pop:
    .asciz	"popq"

    .globl	_frame_subq                     ; @frame_subq
_frame_subq:
    .asciz	"subq"

    .globl	_frame_addq                     ; @frame_addq
_frame_addq:
    .asciz	"addq"

    .globl	_frame_movq                     ; @frame_movq
_frame_movq:
    .asciz	"movq"

    .globl	_frame_sub                      ; @frame_sub
_frame_sub:
    .asciz	"sub"

    .globl	_frame_add                      ; @frame_add
_frame_add:
    .asciz	"add"

    .globl	_frame_addi                     ; @frame_addi
_frame_addi:
    .asciz	"addi"

    .globl	_frame_str                      ; @frame_str
_frame_str:
    .asciz	"str"

    .globl	_frame_ldr                      ; @frame_ldr
_frame_ldr:
    .asciz	"ldr"

    .globl	_frame_stp                      ; @frame_stp
_frame_stp:
    .asciz	"stp"

    .globl	_frame_ldp                      ; @frame_ldp
_frame_ldp:
    .asciz	"ldp"

    .globl	_frame_mov                      ; @frame_mov
_frame_mov:
    .asciz	"mov"

    .globl	_frame_x29                      ; @frame_x29
_frame_x29:
    .asciz	"x29"

    .globl	_frame_sd                       ; @frame_sd
_frame_sd:
    .asciz	"sd"

    .globl	_frame_ld                       ; @frame_ld
_frame_ld:
    .asciz	"ld"

    .globl	_frame_rsp                      ; @frame_rsp
_frame_rsp:
    .asciz	"%rsp"

    .globl	_frame_sp                       ; @frame_sp
_frame_sp:
    .asciz	"sp"

    .globl	_frame_x2                       ; @frame_x2
_frame_x2:
    .asciz	"x2"

    .globl	_frame_ra                       ; @frame_ra
_frame_ra:
    .asciz	"ra"

    .globl	_frame_x1                       ; @frame_x1
_frame_x1:
    .asciz	"x1"

    .globl	_frame_x30                      ; @frame_x30
_frame_x30:
    .asciz	"x30"

    .globl	_frame_rax                      ; @frame_rax
_frame_rax:
    .asciz	"rax"

    .globl	_frame_ir_call                  ; @frame_ir_call
_frame_ir_call:
    .asciz	"    call #b, #s"

    .globl	_frame_ir_call_void             ; @frame_ir_call_void
_frame_ir_call_void:
    .asciz	"    call_void #s"

    .globl	_frame_ir_icall                 ; @frame_ir_icall
_frame_ir_icall:
    .asciz	"    .asmx_icall #b, #s, #c"

    .globl	_frame_ir_icall_void            ; @frame_ir_icall_void
_frame_ir_icall_void:
    .asciz	"    .asmx_icall_void #s, #c"

    .globl	_frame_ir_tail_return           ; @frame_ir_tail_return
_frame_ir_tail_return:
    .asciz	"\n    ret #s\n"

    .globl	_frame_ir_tail_void             ; @frame_ir_tail_void
_frame_ir_tail_void:
    .asciz	"\n    ret\n"

    .globl	_frame_ir_parameter             ; @frame_ir_parameter
_frame_ir_parameter:
    .asciz	", #s"

    .globl	_frame_ir_store                 ; @frame_ir_store
_frame_ir_store:
    .asciz	"    mov __asmx_stack_#0, #s\n"

    .globl	_frame_ir_load                  ; @frame_ir_load
_frame_ir_load:
    .asciz	"    mov #s, __asmx_stack_#0\n"

    .globl	_frame_ir_push                  ; @frame_ir_push
_frame_ir_push:
    .asciz	"    .asmx_stack_copy __asmx_stack_#0, #s\n"

    .globl	_frame_ir_pop                   ; @frame_ir_pop
_frame_ir_pop:
    .asciz	"    .asmx_stack_copy #s, __asmx_stack_#0\n"

    .globl	_frame_ir_kill                  ; @frame_ir_kill
_frame_ir_kill:
    .asciz	"    .asmx_kill __asmx_stack_#0\n"

    .globl	_frame_ir_kill_result           ; @frame_ir_kill_result
_frame_ir_kill_result:
    .asciz	"    .asmx_kill #s\n"

    .globl	_frame_ir_signed                ; @frame_ir_signed
_frame_ir_signed:
    .asciz	"    mov32s #s, #s\n"

    .globl	_frame_ir_fp_copy               ; @frame_ir_fp_copy
_frame_ir_fp_copy:
    .asciz	"    mov #s, __asmx_call_result\n"

    .globl	_frame_ir_fp_temp               ; @frame_ir_fp_temp
_frame_ir_fp_temp:
    .asciz	"__asmx_call_result"

    .globl	_frame_ir_vector_temp           ; @frame_ir_vector_temp
_frame_ir_vector_temp:
    .asciz	"__asmx_call_vector"

    .globl	_frame_ir_vector_copy           ; @frame_ir_vector_copy
_frame_ir_vector_copy:
    .asciz	"    mov __asmx_v_#s_#0, __asmx_v___asmx_call_vector_#0\n"

    .globl	_frame_arm_fp_upper             ; @frame_arm_fp_upper
_frame_arm_fp_upper:
    .asciz	"    .asmx_kill __asmx_v_#s_1\n"

    .globl	_frame_ir_rv_unbox              ; @frame_ir_rv_unbox
_frame_ir_rv_unbox:
    .asciz	"    lshr __asmx_call_top, #b, 32\n    eq __asmx_call_boxed, __asmx_call_top, 0xffffffff\n    select __asmx_call_fp_#0, __asmx_call_boxed, #b, 0x7fc00000\n"

    .globl	_frame_ir_rv_argument           ; @frame_ir_rv_argument
_frame_ir_rv_argument:
    .asciz	", __asmx_call_fp_#0"

    .globl	_frame_x86_fp_clobbers          ; @frame_x86_fp_clobbers
_frame_x86_fp_clobbers:
    .asciz	"    .asmx_kill #s_f32\n    .asmx_kill #s_mid\n    .asmx_kill #s_lo\n    .asmx_kill __asmx_v_#s_1\n    .asmx_kill __asmx_v_#s_2\n    .asmx_kill __asmx_v_#s_3\n"

    .globl	_frame_arm_fp_clobbers          ; @frame_arm_fp_clobbers
_frame_arm_fp_clobbers:
    .asciz	"    .asmx_kill v0\n    .asmx_kill v1\n    .asmx_kill v2\n    .asmx_kill v3\n    .asmx_kill v4\n    .asmx_kill v5\n    .asmx_kill v6\n    .asmx_kill v7\n    .asmx_kill v16\n    .asmx_kill v17\n    .asmx_kill v18\n    .asmx_kill v19\n    .asmx_kill v20\n    .asmx_kill v21\n    .asmx_kill v22\n    .asmx_kill v23\n    .asmx_kill v24\n    .asmx_kill v25\n    .asmx_kill v26\n    .asmx_kill v27\n    .asmx_kill v28\n    .asmx_kill v29\n    .asmx_kill v30\n    .asmx_kill v31\n"

    .globl	_frame_rv_fp_clobbers           ; @frame_rv_fp_clobbers
_frame_rv_fp_clobbers:
    .asciz	"    .asmx_kill freg0\n    .asmx_kill freg1\n    .asmx_kill freg2\n    .asmx_kill freg3\n    .asmx_kill freg4\n    .asmx_kill freg5\n    .asmx_kill freg6\n    .asmx_kill freg7\n    .asmx_kill freg10\n    .asmx_kill freg11\n    .asmx_kill freg12\n    .asmx_kill freg13\n    .asmx_kill freg14\n    .asmx_kill freg15\n    .asmx_kill freg16\n    .asmx_kill freg17\n    .asmx_kill freg28\n    .asmx_kill freg29\n    .asmx_kill freg30\n    .asmx_kill freg31\n"

    .globl	_frame_x86_clobbers             ; @frame_x86_clobbers
_frame_x86_clobbers:
    .asciz	"\n    .asmx_kill rcx\n    .asmx_kill rdx\n    .asmx_kill rdi\n    .asmx_kill rsi\n    .asmx_kill r8\n    .asmx_kill r9\n    .asmx_kill r10\n    .asmx_kill r11\n"

    .globl	_frame_arm_clobbers             ; @frame_arm_clobbers
_frame_arm_clobbers:
    .asciz	"\n    .asmx_kill x1\n    .asmx_kill x2\n    .asmx_kill x3\n    .asmx_kill x4\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x8\n    .asmx_kill x9\n    .asmx_kill x10\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill __asmx_a64_n\n    .asmx_kill __asmx_a64_z\n    .asmx_kill __asmx_a64_c\n    .asmx_kill __asmx_a64_v\n\n"

    .globl	_frame_rv_clobbers              ; @frame_rv_clobbers
_frame_rv_clobbers:
    .asciz	"\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill x28\n    .asmx_kill x29\n    .asmx_kill x30\n    .asmx_kill x31\n"

.subsections_via_symbols
