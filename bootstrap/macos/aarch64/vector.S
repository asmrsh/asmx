    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_vector_table              ; -- Begin function asmx_vector_table
    .p2align	2
_asmx_vector_table:                     ; @asmx_vector_table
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
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB0_5
; %bb.3:                                ; %next.13
                                        ;   in Loop: Header=BB0_2 Depth=1
    add	x19, x19, x20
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
    .globl	_asmx_vector_short              ; -- Begin function asmx_vector_short
    .p2align	2
_asmx_vector_short:                     ; @asmx_vector_short
; %bb.0:                                ; %entry
    mov	x8, x0
    mov	w9, #97                         ; =0x61
    mov	w0, #1                          ; =0x1
LBB1_1:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w10, [x8], #1
    cbz	w10, LBB1_4
; %bb.2:                                ; %next.25
                                        ;   in Loop: Header=BB1_1 Depth=1
    subs	x9, x9, #1
    b.ne	LBB1_1
; %bb.3:
    mov	x0, #0                          ; =0x0
LBB1_4:                                 ; %common.ret
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_expand_native_vector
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
    .globl	_asmx_expand_native_vector
    .p2align	2
_asmx_expand_native_vector:             ; @asmx_expand_native_vector
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #144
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
    mov	x19, x7
    mov	x22, x6
    mov	x23, x5
    mov	x24, x4
    mov	x20, x1
    mov	x21, x0
    dup.2d	v0, x2
Lloh0:
    adrp	x8, lCPI2_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    str	q1, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh2:
    adrp	x8, lCPI2_1@PAGE
Lloh3:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    str	q2, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh4:
    adrp	x8, lCPI2_2@PAGE
Lloh5:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    str	q3, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh6:
    adrp	x8, lCPI2_3@PAGE
Lloh7:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    str	q4, [sp]                        ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1]
    add	x25, x1, #144
Lloh8:
    adrp	x1, _vector_native_token@PAGE
Lloh9:
    add	x1, x1, _vector_native_token@PAGEOFF
    add	x0, x20, #144
    mov	x2, x20
    bl	_asmx_render
    dup.2d	v0, x25
    ldp	q6, q5, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v5
    ushl.2d	v2, v0, v6
    ldp	q16, q7, [sp]                   ; 32-byte Folded Reload
    ushl.2d	v3, v0, v7
    ushl.2d	v0, v0, v16
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x2, x20
    str	d0, [x2, #80]!
    dup.2d	v0, x24
    ushl.2d	v1, v0, v5
    ushl.2d	v2, v0, v6
    ushl.2d	v3, v0, v7
    ushl.2d	v0, v0, v16
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #88]
Lloh10:
    adrp	x8, _vector_native_comma@PAGE
Lloh11:
    add	x8, x8, _vector_native_comma@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
    ushl.2d	v2, v0, v16
    ushl.2d	v0, v0, v7
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    mov.b	v2[1], w8
    mov.b	v2[2], v0[0]
    mov.s	w8, v0[1]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    dup.2d	v1, x23
    str	d0, [x20, #96]
    ushl.2d	v2, v1, v5
    ushl.2d	v3, v1, v6
    ushl.2d	v4, v1, v7
    ushl.2d	v1, v1, v16
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v3, v2
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    str	d1, [x20, #104]
    dup.2d	v1, x22
    str	d0, [x20, #112]
    ushl.2d	v0, v1, v5
    ushl.2d	v2, v1, v6
    ushl.2d	v3, v1, v7
    ushl.2d	v1, v1, v16
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x20, #120]
    mov	w8, #4                          ; =0x4
    mov	w9, #6                          ; =0x6
    cmp	x19, #0
    csel	x3, x9, x8, eq
    mov	x0, x21
    mov	x1, x20
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #144
    b	_asmx_vector_expand
    .loh AdrpAdd	Lloh10, Lloh11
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
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_vector_expand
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
    .globl	_asmx_vector_expand
    .p2align	2
_asmx_vector_expand:                    ; @asmx_vector_expand
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #368
    stp	d15, d14, [sp, #208]            ; 16-byte Folded Spill
    stp	d13, d12, [sp, #224]            ; 16-byte Folded Spill
    stp	d11, d10, [sp, #240]            ; 16-byte Folded Spill
    stp	d9, d8, [sp, #256]              ; 16-byte Folded Spill
    stp	x28, x27, [sp, #272]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #288]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #304]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #320]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #336]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #352]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 368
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
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    .cfi_offset b10, -120
    .cfi_offset b11, -128
    .cfi_offset b12, -136
    .cfi_offset b13, -144
    .cfi_offset b14, -152
    .cfi_offset b15, -160
    ldr	x21, [x2]
    ldrb	w8, [x21]
    cmp	w8, #118
    b.ne	LBB3_2
; %bb.1:                                ; %next.102
    cmp	x3, #4
    b.hs	LBB3_4
LBB3_2:
    mov	x8, #0                          ; =0x0
LBB3_3:                                 ; %common.ret
    mov	x0, x8
    ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #272]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #256]              ; 16-byte Folded Reload
    ldp	d11, d10, [sp, #240]            ; 16-byte Folded Reload
    ldp	d13, d12, [sp, #224]            ; 16-byte Folded Reload
    ldp	d15, d14, [sp, #208]            ; 16-byte Folded Reload
    add	sp, sp, #368
    ret
LBB3_4:                                 ; %next.117.preheader
    ldr	x20, [x2, #8]
    add	x22, x21, #1
    mov	w25, #2                         ; =0x2
    str	x1, [sp, #200]                  ; 8-byte Spill
    mov	x23, x0
    mov	x27, x2
    mov	x19, x3
LBB3_5:                                 ; %next.117
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w28, [x22]
    cbz	w28, LBB3_10
; %bb.6:                                ; %next.113
                                        ;   in Loop: Header=BB3_5 Depth=1
    mov	x8, x22
    add	x22, x22, #1
    cmp	w28, #46
    b.ne	LBB3_5
; %bb.7:                                ; %bb.get_shape
    strb	wzr, [x8]
Lloh12:
    adrp	x24, _vector_shapes@PAGE+8
Lloh13:
    add	x24, x24, _vector_shapes@PAGEOFF+8
LBB3_8:                                 ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    sub	x0, x24, #8
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB3_18
; %bb.9:                                ; %next.13.i
                                        ;   in Loop: Header=BB3_8 Depth=1
    ldrb	w8, [x24, #4]
    add	x24, x24, #12
    cbnz	w8, LBB3_8
    b	LBB3_2
LBB3_10:
    mov	x26, #0                         ; =0x0
    mov	x22, #0                         ; =0x0
    str	xzr, [sp, #160]                 ; 8-byte Spill
    str	xzr, [sp, #176]                 ; 8-byte Spill
LBB3_11:                                ; %bb.get_operation
Lloh14:
    adrp	x24, _vector_operations@PAGE
Lloh15:
    add	x24, x24, _vector_operations@PAGEOFF
LBB3_12:                                ; %next.6.i465
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB3_14
; %bb.13:                               ; %next.13.i470
                                        ;   in Loop: Header=BB3_12 Depth=1
    ldrb	w8, [x24, #48]!
    cbnz	w8, LBB3_12
    b	LBB3_15
LBB3_14:                                ; %asmx_vector_table.exit475
    cbnz	x24, LBB3_25
LBB3_15:                                ; %next.6.i476.preheader
Lloh16:
    adrp	x24, _vector_extended@PAGE
Lloh17:
    add	x24, x24, _vector_extended@PAGEOFF
LBB3_16:                                ; %next.6.i476
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB3_20
; %bb.17:                               ; %next.13.i481
                                        ;   in Loop: Header=BB3_16 Depth=1
    ldrb	w8, [x24, #48]!
    cbnz	w8, LBB3_16
    b	LBB3_21
LBB3_18:                                ; %asmx_vector_table.exit
    cmp	x24, #8
    b.eq	LBB3_2
; %bb.19:                               ; %next.132
    ldrb	w9, [x24]
    ldrb	w10, [x24, #1]
    ldrb	w8, [x24, #2]
    cmp	w8, #102
    cset	w26, eq
    str	x9, [sp, #176]                  ; 8-byte Spill
    str	x10, [sp, #160]                 ; 8-byte Spill
    umull	x8, w10, w9
    lsr	x25, x8, #6
    mov	x22, x25
    b	LBB3_11
LBB3_20:                                ; %asmx_vector_table.exit486
    cbnz	x24, LBB3_25
LBB3_21:                                ; %next.6.i487.preheader
Lloh18:
    adrp	x24, _vector_arithmetic@PAGE
Lloh19:
    add	x24, x24, _vector_arithmetic@PAGEOFF
LBB3_22:                                ; %next.6.i487
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB3_24
; %bb.23:                               ; %next.13.i492
                                        ;   in Loop: Header=BB3_22 Depth=1
    ldrb	w8, [x24, #48]!
    cbnz	w8, LBB3_22
    b	LBB3_2
LBB3_24:                                ; %asmx_vector_table.exit497
    cbz	x24, LBB3_2
LBB3_25:                                ; %bb.classify
    str	x22, [sp, #144]                 ; 8-byte Spill
    ldrb	w22, [x24, #44]
    cmp	w22, #108
    b.eq	LBB3_27
; %bb.26:                               ; %bb.classify
    cmp	w22, #115
    b.ne	LBB3_34
LBB3_27:                                ; %bb.memory
    cmp	x19, #6
    b.ne	LBB3_2
; %bb.28:                               ; %next.1019
    ldr	x8, [x27, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_2
; %bb.29:                               ; %next.1027
    ldr	x8, [x27, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_2
; %bb.30:                               ; %next.1035
    ldr	x8, [x27, #24]
    ldr	x9, [x27, #40]
    cmp	w22, #108
    csel	x21, x20, x9, eq
    csel	x19, x9, x8, eq
    csel	x20, x8, x20, eq
    mov	x0, x21
    bl	_asmx_is_identifier
    cbz	x0, LBB3_2
; %bb.31:                               ; %bb.next.i554.preheader
    mov	x9, #0                          ; =0x0
    ldr	x2, [sp, #200]                  ; 8-byte Reload
LBB3_32:                                ; %bb.next.i554
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21, x9]
    cbz	w8, LBB3_43
; %bb.33:                               ; %next.25.i560
                                        ;   in Loop: Header=BB3_32 Depth=1
    mov	x8, #0                          ; =0x0
    add	x9, x9, #1
    cmp	x9, #97
    b.ne	LBB3_32
    b	LBB3_3
LBB3_34:                                ; %next.182
    cbz	w28, LBB3_2
; %bb.35:                               ; %next.184
    mov	x0, x20
    bl	_asmx_is_identifier
    cbz	x0, LBB3_2
; %bb.36:                               ; %bb.next.i.preheader
    mov	x12, #0                         ; =0x0
    ldr	x9, [sp, #200]                  ; 8-byte Reload
    mov	x0, x23
    mov	x11, x27
    mov	x10, x19
LBB3_37:                                ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x20, x12]
    cbz	w8, LBB3_39
; %bb.38:                               ; %next.25.i
                                        ;   in Loop: Header=BB3_37 Depth=1
    mov	x8, #0                          ; =0x0
    add	x12, x12, #1
    cmp	x12, #97
    b.ne	LBB3_37
    b	LBB3_3
LBB3_39:                                ; %next.194
    ldr	x8, [x11, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_2
; %bb.40:                               ; %next.202
    mov	x12, #0                         ; =0x0
    ldr	x25, [x11, #24]
LBB3_41:                                ; %bb.next.i499
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x25, x12]
    cbz	w8, LBB3_46
; %bb.42:                               ; %next.25.i505
                                        ;   in Loop: Header=BB3_41 Depth=1
    mov	x8, #0                          ; =0x0
    add	x12, x12, #1
    cmp	x12, #97
    b.ne	LBB3_41
    b	LBB3_3
LBB3_43:                                ; %bb.next.i565.preheader
    mov	x9, #0                          ; =0x0
LBB3_44:                                ; %bb.next.i565
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x20, x9]
    cbz	w8, LBB3_97
; %bb.45:                               ; %next.25.i571
                                        ;   in Loop: Header=BB3_44 Depth=1
    mov	x8, #0                          ; =0x0
    add	x9, x9, #1
    cmp	x9, #97
    b.ne	LBB3_44
    b	LBB3_3
LBB3_46:                                ; %next.209
    cmp	w22, #112
    b.ne	LBB3_100
; %bb.47:                               ; %bb.splat
    mov	x12, #0                         ; =0x0
    mov	x14, #0                         ; =0x0
    mov	x13, #0                         ; =0x0
    mov	x19, #0                         ; =0x0
    mov	x21, #0                         ; =0x0
    mov	x8, #0                          ; =0x0
    cmp	x10, #4
    b.ne	LBB3_3
LBB3_48:                                ; %bb.initialize
    str	x14, [sp, #96]                  ; 8-byte Spill
    str	x13, [sp, #128]                 ; 8-byte Spill
    str	x12, [sp, #24]                  ; 8-byte Spill
    str	x21, [sp, #112]                 ; 8-byte Spill
    mov	x8, #-1                         ; =0xffffffffffffffff
    ldr	x11, [sp, #176]                 ; 8-byte Reload
    lsl	x10, x8, x11
    cmp	x11, #64
    csinv	x24, x8, x10, eq
    ldr	x8, [sp, #144]                  ; 8-byte Reload
    cbz	x8, LBB3_51
; %bb.49:                               ; %next.566.lr.ph
    mov	x28, #0                         ; =0x0
Lloh20:
    adrp	x23, _vector_init@PAGE
Lloh21:
    add	x23, x23, _vector_init@PAGEOFF
    ldr	x21, [sp, #144]                 ; 8-byte Reload
LBB3_50:                                ; %next.566
                                        ; =>This Inner Loop Header: Depth=1
    lsr	x8, x28, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w28
    mov.b	v0[1], w8
    str	d0, [x9]
    mov	x1, x23
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldr	x9, [sp, #200]                  ; 8-byte Reload
    add	x28, x28, #1
    cmp	x21, x28
    b.ne	LBB3_50
LBB3_51:                                ; %bb.lane_loop.preheader
    ldr	x11, [sp, #160]                 ; 8-byte Reload
    cbz	x11, LBB3_148
; %bb.52:                               ; %next.585.lr.ph
    mov	x23, #0                         ; =0x0
    dup.2d	v0, x25
Lloh22:
    adrp	x8, lCPI3_0@PAGE
Lloh23:
    ldr	q19, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v19
Lloh24:
    adrp	x8, lCPI3_1@PAGE
Lloh25:
    ldr	q18, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v18
Lloh26:
    adrp	x8, lCPI3_2@PAGE
Lloh27:
    ldr	q20, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v20
Lloh28:
    adrp	x8, lCPI3_3@PAGE
Lloh29:
    ldr	q21, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v21
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    dup.2d	v1, x24
    ushl.2d	v2, v1, v19
    ushl.2d	v3, v1, v18
    ushl.2d	v4, v1, v20
    ushl.2d	v1, v1, v21
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v3, v2
    uzp1.8h	v1, v2, v1
    mov	w8, #64                         ; =0x40
    ldr	x9, [sp, #176]                  ; 8-byte Reload
    sub	x8, x8, x9
    dup.2d	v2, x8
    ushl.2d	v3, v2, v19
    ushl.2d	v4, v2, v18
    ushl.2d	v5, v2, v20
    ushl.2d	v2, v2, v21
    uzp1.4s	v2, v2, v5
    uzp1.4s	v3, v4, v3
    uzp1.8h	v2, v3, v2
    dup.2d	v3, x19
    mov	x19, x9
    ushl.2d	v4, v3, v19
    ushl.2d	v5, v3, v18
    ushl.2d	v6, v3, v20
    ushl.2d	v3, v3, v21
    uzp1.4s	v3, v3, v6
    uzp1.4s	v4, v5, v4
    uzp1.8h	v3, v4, v3
    ldr	x8, [sp, #96]                   ; 8-byte Reload
    dup.2d	v4, x8
    ushl.2d	v5, v4, v19
    ushl.2d	v6, v4, v18
    ushl.2d	v7, v4, v20
    ushl.2d	v4, v4, v21
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    ldr	x8, [sp, #112]                  ; 8-byte Reload
    dup.2d	v6, x8
    ushl.2d	v5, v6, v19
    cmp	w22, #113
    ccmp	x26, #0, #0, eq
    cset	w8, ne
    str	w8, [sp, #20]                   ; 4-byte Spill
    sub	w8, w19, #1
    mov	w9, #1                          ; =0x1
Lloh30:
    adrp	x10, _vector_pack@PAGE
Lloh31:
    add	x10, x10, _vector_pack@PAGEOFF
    ushl.2d	v7, v6, v18
    ushl.2d	v16, v6, v20
    ushl.2d	v6, v6, v21
    uzp1.4s	v6, v6, v16
    lsl	x8, x9, x8
    uzp1.4s	v5, v7, v5
    ldr	x9, [sp, #128]                  ; 8-byte Reload
    dup.2d	v7, x9
    uzp1.8h	v5, v5, v6
    ushl.2d	v6, v7, v19
    ushl.2d	v16, v7, v18
    ushl.2d	v17, v7, v20
    ushl.2d	v7, v7, v21
    uzp1.4s	v7, v7, v17
    sub	x9, x8, #1
    uzp1.4s	v6, v16, v6
    uzp1.8h	v6, v6, v7
    dup.2d	v7, x8
    ushl.2d	v16, v7, v19
    stp	q20, q18, [sp, #48]             ; 32-byte Folded Spill
    ushl.2d	v17, v7, v18
    ushl.2d	v18, v7, v20
    ushl.2d	v7, v7, v21
    uzp1.4s	v7, v7, v18
    lsr	w8, w9, #8
    uzp1.4s	v16, v17, v16
    uzp1.8h	v7, v16, v7
    dup.2d	v16, x9
    str	q21, [sp, #32]                  ; 16-byte Spill
    ushl.2d	v17, v16, v21
    ushl.2d	v18, v16, v20
    uzp1.4s	v17, v17, v18
    fmov	s18, w9
    xtn.8b	v8, v0
    xtn.8b	v9, v1
    xtn.8b	v10, v2
    add	x26, x27, #56
    mov	x27, x10
    xtn.8b	v11, v3
    xtn.8b	v12, v4
    xtn.8b	v13, v5
    lsl	x9, x11, #1
    str	x9, [sp, #96]                   ; 8-byte Spill
    xtn.8b	v14, v6
    xtn.8b	v0, v7
    str	d0, [sp, #8]                    ; 8-byte Spill
    str	q19, [sp, #80]                  ; 16-byte Spill
    ushl.2d	v0, v16, v19
    mov.s	v18[1], w8
    xtn2.4s	v18, v0
    uzp1.8h	v0, v18, v17
    str	x11, [sp, #160]                 ; 8-byte Spill
    mov	x24, x11
    xtn.8b	v15, v0
    b	LBB3_56
LBB3_53:                                ; %bb.make_splat
                                        ;   in Loop: Header=BB3_56 Depth=1
    and	x28, x23, #0x3f
    mov	x21, x9
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    str	d8, [x2]
Lloh32:
    adrp	x1, _vector_broadcast@PAGE
Lloh33:
    add	x1, x1, _vector_broadcast@PAGEOFF
LBB3_54:                                ; %bb.pack
                                        ;   in Loop: Header=BB3_56 Depth=1
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_55:                                ; %bb.pack
                                        ;   in Loop: Header=BB3_56 Depth=1
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w28
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    stp	d9, d0, [x2]
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w21
    ldr	x8, [sp, #128]                  ; 8-byte Reload
    mov.b	v0[1], w8
    str	d0, [x2, #16]
    mov	x1, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x26, x26, #16
    add	x23, x23, x19
    subs	x24, x24, #1
    b.eq	LBB3_148
LBB3_56:                                ; %next.585
                                        ; =>This Inner Loop Header: Depth=1
    and	x10, x23, #0x3f
    lsr	x9, x23, #6
    lsr	x8, x23, #14
    cmp	w22, #112
    str	x8, [sp, #128]                  ; 8-byte Spill
    b.eq	LBB3_53
; %bb.57:                               ; %next.596
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #104
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    b.ne	LBB3_63
; %bb.58:                               ; %bb.shuffle_lane
                                        ;   in Loop: Header=BB3_56 Depth=1
    and	x28, x23, #0x3f
    ldur	x8, [x26, #-8]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_2
; %bb.59:                               ; %next.888
                                        ;   in Loop: Header=BB3_56 Depth=1
    mov	x21, x9
    mov	x19, x0
    ldr	x0, [x26]
    mov	x1, x2
    bl	_asmx_literal
    cbz	x0, LBB3_2
; %bb.60:                               ; %next.900
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #200]                 ; 8-byte Reload
    ldr	x8, [x27]
    ldr	x9, [sp, #96]                   ; 8-byte Reload
    cmp	x8, x9
    ldr	x9, [sp, #160]                  ; 8-byte Reload
    b.hs	LBB3_2
; %bb.61:                               ; %next.909
                                        ;   in Loop: Header=BB3_56 Depth=1
    mov	x0, x19
    cmp	x8, x9
    csel	x9, xzr, x9, lo
    ldr	x10, [sp, #112]                 ; 8-byte Reload
    csel	x10, x25, x10, lo
    sub	x8, x8, x9
    ldr	x19, [sp, #176]                 ; 8-byte Reload
    mul	x8, x8, x19
    lsr	x9, x8, #6
    dup.2d	v0, x10
    ldp	q2, q1, [sp, #64]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    lsr	x10, x8, #14
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], w9
    mov.b	v1[1], w10
    stp	d0, d1, [x27]
    and	w8, w8, #0x3f
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w8
    stp	d0, d9, [x27, #16]
Lloh34:
    adrp	x1, _vector_left@PAGE
Lloh35:
    add	x1, x1, _vector_left@PAGEOFF
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh36:
    adrp	x1, _vector_shuffle_value@PAGE
Lloh37:
    add	x1, x1, _vector_shuffle_value@PAGEOFF
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_62:                                ; %bb.pack
                                        ;   in Loop: Header=BB3_56 Depth=1
Lloh38:
    adrp	x27, _vector_pack@PAGE
Lloh39:
    add	x27, x27, _vector_pack@PAGEOFF
    b	LBB3_55
LBB3_63:                                ; %next.600
                                        ;   in Loop: Header=BB3_56 Depth=1
    movi.2d	v0, #0000000000000000
    mov	x21, x9
    mov.b	v0[0], w9
    mov.b	v0[1], w8
    stp	d8, d0, [x2]
    movi.2d	v0, #0000000000000000
    and	x28, x23, #0x3f
    mov.b	v0[0], w10
    stp	d0, d9, [x2, #16]
Lloh40:
    adrp	x1, _vector_left@PAGE
Lloh41:
    add	x1, x1, _vector_left@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w22, #81
    b.gt	LBB3_66
; %bb.64:                               ; %next.600
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #65
    b.eq	LBB3_73
; %bb.65:                               ; %next.600
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #76
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    b.eq	LBB3_69
    b	LBB3_71
LBB3_66:                                ; %next.600
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #82
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    b.eq	LBB3_69
; %bb.67:                               ; %next.600
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #117
    b.ne	LBB3_71
; %bb.68:                               ; %bb.unary_lane
                                        ;   in Loop: Header=BB3_56 Depth=1
    str	d11, [x2]
Lloh42:
    adrp	x1, _vector_unary@PAGE
Lloh43:
    add	x1, x1, _vector_unary@PAGEOFF
    b	LBB3_54
LBB3_69:                                ; %next.783
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    cbz	x8, LBB3_74
; %bb.70:                               ; %bb.zero_lane
                                        ;   in Loop: Header=BB3_56 Depth=1
Lloh44:
    adrp	x1, _vector_zero_lane@PAGE
Lloh45:
    add	x1, x1, _vector_zero_lane@PAGEOFF
    b	LBB3_54
LBB3_71:                                ; %next.639
                                        ;   in Loop: Header=BB3_56 Depth=1
    str	d13, [x2]
Lloh46:
    adrp	x1, _vector_right@PAGE
Lloh47:
    add	x1, x1, _vector_right@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w22, #110
    b.ne	LBB3_75
; %bb.72:                               ; %next.697.thread
                                        ;   in Loop: Header=BB3_56 Depth=1
Lloh48:
    adrp	x1, _vector_invert_right@PAGE
Lloh49:
    add	x1, x1, _vector_invert_right@PAGEOFF
    ldr	x27, [sp, #200]                 ; 8-byte Reload
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    str	d11, [x27]
Lloh50:
    adrp	x1, _vector_binary@PAGE
Lloh51:
    add	x1, x1, _vector_binary@PAGEOFF
    mov	x2, x27
Lloh52:
    adrp	x27, _vector_pack@PAGE
Lloh53:
    add	x27, x27, _vector_pack@PAGEOFF
    b	LBB3_54
LBB3_73:                                ; %bb.arithmetic_shift
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #200]                 ; 8-byte Reload
    str	d10, [x27]
Lloh54:
    adrp	x1, _vector_extend_left@PAGE
Lloh55:
    add	x1, x1, _vector_extend_left@PAGEOFF
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x2, x27
Lloh56:
    adrp	x27, _vector_pack@PAGE
Lloh57:
    add	x27, x27, _vector_pack@PAGEOFF
LBB3_74:                                ; %bb.bounded_shift
                                        ;   in Loop: Header=BB3_56 Depth=1
    stp	d11, d12, [x2]
Lloh58:
    adrp	x1, _vector_shift@PAGE
Lloh59:
    add	x1, x1, _vector_shift@PAGEOFF
    b	LBB3_54
LBB3_75:                                ; %next.655
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	w8, [sp, #20]                   ; 4-byte Reload
    tbz	w8, #0, LBB3_78
; %bb.76:                               ; %bb.binary_lane
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #102
    b.ne	LBB3_81
; %bb.77:                               ; %bb.fused_lane
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #200]                 ; 8-byte Reload
    str	d14, [x27]
Lloh60:
    adrp	x1, _vector_third@PAGE
Lloh61:
    add	x1, x1, _vector_third@PAGEOFF
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    str	d11, [x27]
Lloh62:
    adrp	x1, _vector_fma_lane@PAGE
Lloh63:
    add	x1, x1, _vector_fma_lane@PAGEOFF
    b	LBB3_93
LBB3_78:                                ; %next.697.thread690
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #200]                 ; 8-byte Reload
    str	d10, [x27]
Lloh64:
    adrp	x1, _vector_extend_left@PAGE
Lloh65:
    add	x1, x1, _vector_extend_left@PAGEOFF
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh66:
    adrp	x1, _vector_extend_right@PAGE
Lloh67:
    add	x1, x1, _vector_extend_right@PAGEOFF
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    str	d11, [x27]
Lloh68:
    adrp	x1, _vector_binary@PAGE
Lloh69:
    add	x1, x1, _vector_binary@PAGEOFF
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_79:                                ; %bb.compare_lane
                                        ;   in Loop: Header=BB3_56 Depth=1
Lloh70:
    adrp	x27, _vector_pack@PAGE
Lloh71:
    add	x27, x27, _vector_pack@PAGEOFF
LBB3_80:                                ; %bb.compare_lane
                                        ;   in Loop: Header=BB3_56 Depth=1
Lloh72:
    adrp	x1, _vector_mask_lane@PAGE
Lloh73:
    add	x1, x1, _vector_mask_lane@PAGEOFF
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    b	LBB3_54
LBB3_81:                                ; %next.697
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    str	d11, [x2]
Lloh74:
    adrp	x1, _vector_binary@PAGE
Lloh75:
    add	x1, x1, _vector_binary@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w22, #88
    b.gt	LBB3_86
; %bb.82:                               ; %next.697
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #83
    b.eq	LBB3_89
; %bb.83:                               ; %next.697
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #85
    b.eq	LBB3_91
; %bb.84:                               ; %next.697
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #88
    b.ne	LBB3_95
; %bb.85:                               ; %bb.saturate_uadd
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    str	d9, [x2]
Lloh76:
    adrp	x1, _vector_uadd_sat@PAGE
Lloh77:
    add	x1, x1, _vector_uadd_sat@PAGEOFF
    b	LBB3_94
LBB3_86:                                ; %next.697
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #89
    b.eq	LBB3_90
; %bb.87:                               ; %next.697
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #99
    b.eq	LBB3_96
; %bb.88:                               ; %next.697
                                        ;   in Loop: Header=BB3_56 Depth=1
    cmp	w22, #113
    ldr	x19, [sp, #176]                 ; 8-byte Reload
Lloh78:
    adrp	x27, _vector_pack@PAGE
Lloh79:
    add	x27, x27, _vector_pack@PAGEOFF
    b.eq	LBB3_80
    b	LBB3_55
LBB3_89:                                ; %bb.saturate_ssub
                                        ;   in Loop: Header=BB3_56 Depth=1
Lloh80:
    adrp	x1, _vector_ssub_delta@PAGE
Lloh81:
    add	x1, x1, _vector_ssub_delta@PAGEOFF
    b	LBB3_92
LBB3_90:                                ; %bb.saturate_usub
                                        ;   in Loop: Header=BB3_56 Depth=1
Lloh82:
    adrp	x1, _vector_usub_sat@PAGE
Lloh83:
    add	x1, x1, _vector_usub_sat@PAGEOFF
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    b	LBB3_94
LBB3_91:                                ;   in Loop: Header=BB3_56 Depth=1
Lloh84:
    adrp	x1, _vector_sadd_delta@PAGE
Lloh85:
    add	x1, x1, _vector_sadd_delta@PAGEOFF
LBB3_92:                                ; %bb.saturate_signed
                                        ;   in Loop: Header=BB3_56 Depth=1
    ldr	x27, [sp, #200]                 ; 8-byte Reload
    mov	x2, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldr	d0, [sp, #8]                    ; 8-byte Reload
    stp	d0, d15, [x27]
Lloh86:
    adrp	x1, _vector_signed_sat@PAGE
Lloh87:
    add	x1, x1, _vector_signed_sat@PAGEOFF
LBB3_93:                                ; %bb.pack
                                        ;   in Loop: Header=BB3_56 Depth=1
    mov	x2, x27
LBB3_94:                                ; %bb.pack
                                        ;   in Loop: Header=BB3_56 Depth=1
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_95:                                ;   in Loop: Header=BB3_56 Depth=1
    ldr	x19, [sp, #176]                 ; 8-byte Reload
    b	LBB3_62
LBB3_96:                                ;   in Loop: Header=BB3_56 Depth=1
    ldr	x19, [sp, #176]                 ; 8-byte Reload
    b	LBB3_79
LBB3_97:                                ; %bb.next.i576.preheader
    mov	x9, #0                          ; =0x0
LBB3_98:                                ; %bb.next.i576
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x19, x9]
    cbz	w8, LBB3_104
; %bb.99:                               ; %next.25.i582
                                        ;   in Loop: Header=BB3_98 Depth=1
    mov	x8, #0                          ; =0x0
    add	x9, x9, #1
    cmp	x9, #97
    b.ne	LBB3_98
    b	LBB3_3
LBB3_100:                               ; %next.213
    mov	x0, x25
    bl	_asmx_is_identifier
    cbz	x0, LBB3_2
; %bb.101:                              ; %next.218
    cmp	w22, #117
    ldr	x9, [sp, #200]                  ; 8-byte Reload
    b.ne	LBB3_107
; %bb.102:                              ; %bb.unary_shape
    mov	x0, x23
    mov	x12, #0                         ; =0x0
    mov	x14, #0                         ; =0x0
    mov	x13, #0                         ; =0x0
    mov	x21, #0                         ; =0x0
    mov	x8, #0                          ; =0x0
    cmp	x19, #4
    b.ne	LBB3_3
LBB3_103:                               ; %bb.find_operation
    mov	w8, #32                         ; =0x20
    mov	w10, #20                        ; =0x14
    ldr	x11, [sp, #176]                 ; 8-byte Reload
    cmp	x11, #32
    csel	x8, x10, x8, eq
    mov	w10, #12                        ; =0xc
    cmp	x26, #0
    csel	x8, x10, x8, eq
    add	x19, x24, x8
    ldrb	w8, [x19]
    cbnz	w8, LBB3_48
    b	LBB3_2
LBB3_104:                               ; %next.1067
    dup.2d	v0, x20
Lloh88:
    adrp	x8, lCPI3_0@PAGE
Lloh89:
    ldr	q4, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh90:
    adrp	x8, lCPI3_1@PAGE
Lloh91:
    ldr	q5, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh92:
    adrp	x8, lCPI3_2@PAGE
Lloh93:
    ldr	q6, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh94:
    adrp	x8, lCPI3_3@PAGE
Lloh95:
    ldr	q7, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x19
    stp	q7, q6, [sp, #128]              ; 32-byte Folded Spill
    ushl.2d	v2, v1, v6
    ushl.2d	v3, v1, v7
    uzp1.4s	v2, v3, v2
    stp	q5, q4, [sp, #160]              ; 32-byte Folded Spill
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    uzp1.4s	v1, v1, v3
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x2]
Lloh96:
    adrp	x1, _vector_pointer@PAGE
Lloh97:
    add	x1, x1, _vector_pointer@PAGEOFF
    mov	x0, x23
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh98:
    adrp	x8, _vector_store@PAGE
Lloh99:
    add	x8, x8, _vector_store@PAGEOFF
Lloh100:
    adrp	x9, _vector_load@PAGE
Lloh101:
    add	x9, x9, _vector_load@PAGEOFF
    cmp	w22, #108
    csel	x20, x9, x8, eq
    cbz	x25, LBB3_156
; %bb.105:                              ; %next.1095.lr.ph
    mov	x19, #0                         ; =0x0
    dup.2d	v0, x21
    ldp	q2, q1, [sp, #160]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #128]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
LBB3_106:                               ; %next.1095
                                        ; =>This Inner Loop Header: Depth=1
    lsr	x8, x19, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w19
    mov.b	v0[1], w8
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    stp	d8, d0, [x2]
    lsl	w8, w19, #3
    lsr	x9, x19, #5
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w8
    mov.b	v0[1], w9
    str	d0, [x2, #16]
    mov	x1, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x19, x19, #1
    cmp	x25, x19
    b.ne	LBB3_106
    b	LBB3_152
LBB3_107:                               ; %next.222
    cmp	x19, #6
    b.lo	LBB3_2
; %bb.108:                              ; %next.226
    mov	x8, x27
    ldr	x9, [x27, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB3_2
; %bb.109:                              ; %next.234
    ldr	x21, [x8, #40]
    cmp	w22, #103
    b.gt	LBB3_118
; %bb.110:                              ; %next.234
    cmp	w22, #101
    b.eq	LBB3_131
; %bb.111:                              ; %next.234
    cmp	w22, #102
    b.ne	LBB3_124
; %bb.112:                              ; %bb.fma_shape
    cmp	x19, #8
    b.ne	LBB3_2
; %bb.113:                              ; %next.278
    ldr	x8, [x27, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_2
; %bb.114:                              ; %next.286
    ldr	x0, [x27, #56]
    mov	x19, x0
    bl	_asmx_is_identifier
    cbz	x0, LBB3_2
; %bb.115:                              ; %bb.next.i510.preheader
    mov	x9, #0                          ; =0x0
    mov	x10, x19
LBB3_116:                               ; %bb.next.i510
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x10, x9]
    cbz	w8, LBB3_157
; %bb.117:                              ; %next.25.i516
                                        ;   in Loop: Header=BB3_116 Depth=1
    mov	x8, #0                          ; =0x0
    add	x9, x9, #1
    cmp	x9, #97
    mov	x10, x19
    b.ne	LBB3_116
    b	LBB3_3
LBB3_118:                               ; %next.234
    cmp	w22, #104
    b.eq	LBB3_136
; %bb.119:                              ; %next.234
    cmp	w22, #105
    b.ne	LBB3_124
; %bb.120:                              ; %bb.insert
    cmp	x19, #8
    b.ne	LBB3_2
; %bb.121:                              ; %bb.next.i543.preheader
    mov	x10, #0                         ; =0x0
    mov	x9, x27
    mov	x11, x21
LBB3_122:                               ; %bb.next.i543
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x11, x10]
    cbz	w8, LBB3_141
; %bb.123:                              ; %next.25.i549
                                        ;   in Loop: Header=BB3_122 Depth=1
    mov	x8, #0                          ; =0x0
    add	x10, x10, #1
    cmp	x10, #97
    b.ne	LBB3_122
    b	LBB3_3
LBB3_124:                               ; %next.252
    cmp	x19, #6
    b.ne	LBB3_2
; %bb.125:                              ; %next.256
    mov	x19, #0                         ; =0x0
    sub	w8, w22, #65
    cmp	w8, #17
    b.hi	LBB3_157
; %bb.126:                              ; %next.256
    mov	w9, #2049                       ; =0x801
    movk	w9, #2, lsl #16
    lsr	w8, w9, w8
    tbz	w8, #0, LBB3_157
; %bb.127:                              ; %bb.shift_shape
    mov	x0, x21
    ldr	x1, [sp, #200]                  ; 8-byte Reload
    bl	_asmx_literal
    cbz	x0, LBB3_2
; %bb.128:                              ; %next.315
    ldr	x8, [sp, #200]                  ; 8-byte Reload
    ldr	x8, [x8]
    cbz	x8, LBB3_130
; %bb.129:                              ; %next.315
    ldrb	w9, [x21]
    cmp	w9, #45
    b.eq	LBB3_2
LBB3_130:                               ; %next.328
    mov	x13, #0                         ; =0x0
    ldr	x10, [sp, #176]                 ; 8-byte Reload
    sub	x9, x10, #1
    cmp	x8, x10
    csel	x14, x9, x8, hs
    cset	w12, hs
    ldr	x9, [sp, #200]                  ; 8-byte Reload
    mov	x0, x23
    b	LBB3_103
LBB3_131:                               ; %bb.extract
    cmp	x19, #6
    b.ne	LBB3_2
; %bb.132:                              ; %next.376
    mov	x0, x21
    ldr	x1, [sp, #200]                  ; 8-byte Reload
    bl	_asmx_literal
    cbz	x0, LBB3_2
; %bb.133:                              ; %next.383
    ldr	x8, [sp, #200]                  ; 8-byte Reload
    ldr	x8, [x8]
    ldr	x9, [sp, #160]                  ; 8-byte Reload
    cmp	x8, x9
    b.hs	LBB3_2
; %bb.134:                              ; %next.390
    ldr	x19, [sp, #176]                 ; 8-byte Reload
    mul	x8, x8, x19
    lsr	x9, x8, #6
    dup.2d	v0, x20
Lloh102:
    adrp	x10, lCPI3_0@PAGE
Lloh103:
    ldr	q5, [x10, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v5
Lloh104:
    adrp	x10, lCPI3_1@PAGE
Lloh105:
    ldr	q2, [x10, lCPI3_1@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh106:
    adrp	x10, lCPI3_2@PAGE
Lloh107:
    ldr	q6, [x10, lCPI3_2@PAGEOFF]
    ushl.2d	v4, v0, v6
Lloh108:
    adrp	x10, lCPI3_3@PAGE
Lloh109:
    ldr	q7, [x10, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x25
    stp	q6, q5, [sp, #144]              ; 32-byte Folded Spill
    ushl.2d	v3, v1, v5
    ushl.2d	v2, v1, v2
    ushl.2d	v4, v1, v6
    str	q7, [sp, #128]                  ; 16-byte Spill
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v2, v3
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    stp	d0, d1, [x2]
    lsr	x10, x8, #14
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w9
    mov.b	v0[1], w10
    movi.2d	v1, #0000000000000000
    and	w8, w8, #0x3f
    mov.b	v1[0], w8
    stp	d0, d1, [x2, #16]
Lloh110:
    adrp	x1, _vector_extract@PAGE
Lloh111:
    add	x1, x1, _vector_extract@PAGEOFF
    mov	x0, x23
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	x19, #64
    b.eq	LBB3_156
; %bb.135:                              ; %next.422
    mov	x8, #-1                         ; =0xffffffffffffffff
    ldr	x9, [sp, #176]                  ; 8-byte Reload
    lsl	x8, x8, x9
    mvn	x8, x8
    dup.2d	v0, x8
    ldp	q3, q1, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ldr	q2, [sp, #128]                  ; 16-byte Reload
    ushl.2d	v2, v0, v2
    ushl.2d	v0, v0, v3
    uzp1.4s	v0, v2, v0
    lsr	w9, w8, #8
    fmov	s2, w8
    mov.s	v2[1], w9
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    str	d0, [x2, #8]
Lloh112:
    adrp	x1, _vector_extract_mask@PAGE
Lloh113:
    add	x1, x1, _vector_extract_mask@PAGEOFF
    b	LBB3_155
LBB3_136:                               ; %bb.shuffle
    ldr	x8, [sp, #160]                  ; 8-byte Reload
    lsl	x8, x8, #1
    add	x8, x8, #6
    cmp	x19, x8
    b.ne	LBB3_2
; %bb.137:                              ; %next.362
    mov	x0, x21
    bl	_asmx_is_identifier
    cbz	x0, LBB3_2
; %bb.138:                              ; %bb.next.i532.preheader
    mov	x10, #0                         ; =0x0
    ldr	x9, [sp, #200]                  ; 8-byte Reload
    mov	x0, x23
LBB3_139:                               ; %bb.next.i532
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21, x10]
    cbz	w8, LBB3_161
; %bb.140:                              ; %next.25.i538
                                        ;   in Loop: Header=BB3_139 Depth=1
    mov	x8, #0                          ; =0x0
    add	x10, x10, #1
    cmp	x10, #97
    b.ne	LBB3_139
    b	LBB3_3
LBB3_141:                               ; %next.447
    ldr	x8, [x9, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_2
; %bb.142:                              ; %next.455
    ldr	x0, [x27, #56]
    ldr	x1, [sp, #200]                  ; 8-byte Reload
    bl	_asmx_literal
    cbz	x0, LBB3_2
; %bb.143:                              ; %next.464
    ldr	x8, [sp, #200]                  ; 8-byte Reload
    ldr	x27, [x8]
    ldr	x8, [sp, #160]                  ; 8-byte Reload
    cmp	x27, x8
    b.hs	LBB3_2
; %bb.144:                              ; %bb.insert_copy.preheader
    adrp	x26, lCPI3_0@PAGE
    adrp	x19, lCPI3_1@PAGE
    adrp	x24, lCPI3_2@PAGE
    ldr	x8, [sp, #144]                  ; 8-byte Reload
    cbz	x8, LBB3_147
; %bb.145:                              ; %next.476.lr.ph
    mov	x28, #0                         ; =0x0
    dup.2d	v0, x25
    ldr	q1, [x26, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
    ldr	q2, [x19, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
    ldr	q3, [x24, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh114:
    adrp	x8, lCPI3_3@PAGE
Lloh115:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
Lloh116:
    adrp	x25, _vector_insert_copy@PAGE
Lloh117:
    add	x25, x25, _vector_insert_copy@PAGEOFF
LBB3_146:                               ; %next.476
                                        ; =>This Inner Loop Header: Depth=1
    lsr	x8, x28, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w28
    mov.b	v0[1], w8
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    stp	d8, d0, [x2]
    mov	x0, x23
    mov	x1, x25
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x23, x0
    add	x28, x28, #1
    ldr	x8, [sp, #144]                  ; 8-byte Reload
    cmp	x8, x28
    b.ne	LBB3_146
LBB3_147:                               ; %bb.insert_lane
    mov	x8, #-1                         ; =0xffffffffffffffff
    ldr	x13, [sp, #176]                 ; 8-byte Reload
    lsl	x9, x8, x13
    mul	x10, x27, x13
    lsr	x11, x10, #6
    and	x27, x10, #0x3f
    lsr	x12, x10, #14
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w11
    mov.b	v0[1], w12
    mov.16b	v4, v0
    str	q0, [sp, #96]                   ; 16-byte Spill
    dup.2d	v0, x21
    ldr	q5, [x26, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v5
    str	q5, [sp, #80]                   ; 16-byte Spill
    ldr	q2, [x19, lCPI3_1@PAGEOFF]
    str	q2, [sp, #160]                  ; 16-byte Spill
    ushl.2d	v2, v0, v2
    ldr	q7, [x24, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v7
    str	q7, [sp, #112]                  ; 16-byte Spill
Lloh118:
    adrp	x11, lCPI3_3@PAGE
Lloh119:
    ldr	q6, [x11, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v6
    str	q6, [sp, #128]                  ; 16-byte Spill
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    cmp	x13, #64
    csinv	x19, x8, x9, eq
    lsl	x8, x19, x10
    mvn	x8, x8
    dup.2d	v0, x8
    ushl.2d	v1, v0, v6
    ushl.2d	v2, v0, v7
    uzp1.4s	v1, v1, v2
    lsr	w9, w8, #8
    fmov	s2, w8
    mov.s	v2[1], w9
    ushl.2d	v0, v0, v5
    xtn2.4s	v2, v0
    uzp1.8h	v0, v2, v1
    xtn.8b	v0, v0
    ldr	x24, [sp, #200]                 ; 8-byte Reload
    stp	d4, d0, [x24]
Lloh120:
    adrp	x1, _vector_insert_clear@PAGE
Lloh121:
    add	x1, x1, _vector_insert_clear@PAGEOFF
    mov	x0, x23
    mov	x2, x24
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    dup.2d	v0, x19
    ldr	q1, [sp, #80]                   ; 16-byte Reload
    ushl.2d	v1, v0, v1
    ldr	q2, [sp, #160]                  ; 16-byte Reload
    ushl.2d	v2, v0, v2
    ldp	q3, q4, [sp, #112]              ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    stp	d8, d0, [x24]
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w27
    str	d0, [x24, #16]
    ldr	q0, [sp, #96]                   ; 16-byte Reload
    str	d0, [x24, #24]
Lloh122:
    adrp	x1, _vector_insert_value@PAGE
Lloh123:
    add	x1, x1, _vector_insert_value@PAGEOFF
    mov	x2, x24
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_148:                               ; %bb.result_start
    ldr	x8, [sp, #144]                  ; 8-byte Reload
    cbz	x8, LBB3_156
; %bb.149:                              ; %next.998.lr.ph
    mov	x19, #0                         ; =0x0
    dup.2d	v0, x20
Lloh124:
    adrp	x8, lCPI3_0@PAGE
Lloh125:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh126:
    adrp	x8, lCPI3_1@PAGE
Lloh127:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh128:
    adrp	x8, lCPI3_2@PAGE
Lloh129:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh130:
    adrp	x8, lCPI3_3@PAGE
Lloh131:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
Lloh132:
    adrp	x23, _vector_result@PAGE
Lloh133:
    add	x23, x23, _vector_result@PAGEOFF
    ldr	x25, [sp, #144]                 ; 8-byte Reload
LBB3_150:                               ; %next.998
                                        ; =>This Inner Loop Header: Depth=1
    lsr	x8, x19, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w19
    mov.b	v0[1], w8
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    stp	d8, d0, [x2]
    mov	x1, x23
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x19, x19, #1
    cmp	x25, x19
    b.ne	LBB3_150
; %bb.151:
    mov	x21, x20
LBB3_152:
    ldr	x2, [sp, #200]                  ; 8-byte Reload
    mov	w8, #1                          ; =0x1
    cmp	w22, #115
    b.eq	LBB3_3
; %bb.153:                              ; %bb.clear_high
    cmp	x25, #1
    b.ne	LBB3_3
; %bb.154:                              ; %next.1124
    dup.2d	v0, x21
Lloh134:
    adrp	x8, lCPI3_0@PAGE
Lloh135:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh136:
    adrp	x8, lCPI3_1@PAGE
Lloh137:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh138:
    adrp	x8, lCPI3_2@PAGE
Lloh139:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh140:
    adrp	x8, lCPI3_3@PAGE
Lloh141:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x2]
Lloh142:
    adrp	x1, _vector_clear_high@PAGE
Lloh143:
    add	x1, x1, _vector_clear_high@PAGEOFF
LBB3_155:                               ; %common.ret
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_156:                               ; %common.ret
    mov	w8, #1                          ; =0x1
    b	LBB3_3
LBB3_157:                               ; %bb.right_register
    mov	x0, x21
    bl	_asmx_is_identifier
    cbz	x0, LBB3_2
; %bb.158:                              ; %bb.next.i521.preheader
    mov	x9, #0                          ; =0x0
    mov	x10, x21
LBB3_159:                               ; %bb.next.i521
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x10, x9]
    cbz	w8, LBB3_162
; %bb.160:                              ; %next.25.i527
                                        ;   in Loop: Header=BB3_159 Depth=1
    mov	x8, #0                          ; =0x0
    add	x9, x9, #1
    cmp	x9, #97
    mov	x10, x21
    b.ne	LBB3_159
    b	LBB3_3
LBB3_161:
    mov	x12, #0                         ; =0x0
    mov	x14, #0                         ; =0x0
    mov	x13, #0                         ; =0x0
    mov	x19, #0                         ; =0x0
    b	LBB3_48
LBB3_162:
    mov	x12, #0                         ; =0x0
    mov	x14, #0                         ; =0x0
    ldr	x9, [sp, #200]                  ; 8-byte Reload
    mov	x0, x23
    mov	x13, x19
    b	LBB3_103
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpLdr	Lloh94, Lloh95
    .loh AdrpAdrp	Lloh92, Lloh94
    .loh AdrpLdr	Lloh92, Lloh93
    .loh AdrpAdrp	Lloh90, Lloh92
    .loh AdrpLdr	Lloh90, Lloh91
    .loh AdrpAdrp	Lloh88, Lloh90
    .loh AdrpLdr	Lloh88, Lloh89
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpLdr	Lloh108, Lloh109
    .loh AdrpAdrp	Lloh106, Lloh108
    .loh AdrpLdr	Lloh106, Lloh107
    .loh AdrpAdrp	Lloh104, Lloh106
    .loh AdrpLdr	Lloh104, Lloh105
    .loh AdrpAdrp	Lloh102, Lloh104
    .loh AdrpLdr	Lloh102, Lloh103
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpLdr	Lloh114, Lloh115
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpLdr	Lloh118, Lloh119
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpLdr	Lloh130, Lloh131
    .loh AdrpAdrp	Lloh128, Lloh130
    .loh AdrpLdr	Lloh128, Lloh129
    .loh AdrpAdrp	Lloh126, Lloh128
    .loh AdrpLdr	Lloh126, Lloh127
    .loh AdrpAdrp	Lloh124, Lloh126
    .loh AdrpLdr	Lloh124, Lloh125
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpLdr	Lloh140, Lloh141
    .loh AdrpAdrp	Lloh138, Lloh140
    .loh AdrpLdr	Lloh138, Lloh139
    .loh AdrpAdrp	Lloh136, Lloh138
    .loh AdrpLdr	Lloh136, Lloh137
    .loh AdrpAdrp	Lloh134, Lloh136
    .loh AdrpLdr	Lloh134, Lloh135
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_vector_shapes                  ; @vector_shapes
_vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_operations              ; @vector_operations
_vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_extended                ; @vector_extended
_vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_arithmetic              ; @vector_arithmetic
_vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_pointer                 ; @vector_pointer
_vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"

    .globl	_vector_load                    ; @vector_load
_vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"

    .globl	_vector_store                   ; @vector_store
_vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"

    .globl	_vector_clear_high              ; @vector_clear_high
_vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"

    .globl	_vector_native_token            ; @vector_native_token
_vector_native_token:
    .asciz	"#a.#s"

    .globl	_vector_native_comma            ; @vector_native_comma
_vector_native_comma:
    .asciz	","

    .globl	_vector_init                    ; @vector_init
_vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"

    .globl	_vector_left                    ; @vector_left
_vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"

    .globl	_vector_right                   ; @vector_right
_vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"

    .globl	_vector_binary                  ; @vector_binary
_vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"

    .globl	_vector_broadcast               ; @vector_broadcast
_vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"

    .globl	_vector_pack                    ; @vector_pack
_vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"

    .globl	_vector_result                  ; @vector_result
_vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"

    .globl	_vector_extract                 ; @vector_extract
_vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"

    .globl	_vector_extract_mask            ; @vector_extract_mask
_vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"

    .globl	_vector_insert_copy             ; @vector_insert_copy
_vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"

    .globl	_vector_insert_clear            ; @vector_insert_clear
_vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"

    .globl	_vector_insert_value            ; @vector_insert_value
_vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"

    .globl	_vector_shuffle_value           ; @vector_shuffle_value
_vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"

    .globl	_vector_unary                   ; @vector_unary
_vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"

    .globl	_vector_shift                   ; @vector_shift
_vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"

    .globl	_vector_zero_lane               ; @vector_zero_lane
_vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"

    .globl	_vector_fma_lane                ; @vector_fma_lane
_vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"

    .globl	_vector_third                   ; @vector_third
_vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"

    .globl	_vector_invert_right            ; @vector_invert_right
_vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"

    .globl	_vector_extend_left             ; @vector_extend_left
_vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"

    .globl	_vector_extend_right            ; @vector_extend_right
_vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"

    .globl	_vector_mask_lane               ; @vector_mask_lane
_vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"

    .globl	_vector_uadd_sat                ; @vector_uadd_sat
_vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"

    .globl	_vector_usub_sat                ; @vector_usub_sat
_vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"

    .globl	_vector_sadd_delta              ; @vector_sadd_delta
_vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"

    .globl	_vector_ssub_delta              ; @vector_ssub_delta
_vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"

    .globl	_vector_signed_sat              ; @vector_signed_sat
_vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"

.subsections_via_symbols
