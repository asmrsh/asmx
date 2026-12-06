    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_native_data_section       ; -- Begin function asmx_native_data_section
    .p2align	2
_asmx_native_data_section:              ; @asmx_native_data_section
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
    ldrb	w8, [x0]
    cmp	w8, #46
    b.ne	LBB0_6
; %bb.1:                                ; %next.11.preheader
    mov	x19, x0
Lloh0:
    adrp	x21, _native_data_sections@PAGE
Lloh1:
    add	x21, x21, _native_data_sections@PAGEOFF
    add	x23, x21, #9
    mov	w20, #1                         ; =0x1
    b	LBB0_3
LBB0_2:                                 ; %bb.advance
                                        ;   in Loop: Header=BB0_3 Depth=1
    mov	x21, x23
    ldrb	w8, [x23], #9
    cbz	w8, LBB0_6
LBB0_3:                                 ; %next.11
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	_strlen
    mov	x22, x0
    mov	x0, x19
    mov	x1, x21
    mov	x2, x22
    bl	_strncmp
    cbnz	w0, LBB0_2
; %bb.4:                                ; %next.23
                                        ;   in Loop: Header=BB0_3 Depth=1
    ldrb	w8, [x19, x22]
    cbz	w8, LBB0_7
; %bb.5:                                ; %next.23
                                        ;   in Loop: Header=BB0_3 Depth=1
    cmp	w8, #46
    b.ne	LBB0_2
    b	LBB0_7
LBB0_6:
    mov	x20, #0                         ; =0x0
LBB0_7:                                 ; %common.ret
    mov	x0, x20
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_data_line          ; -- Begin function asmx_native_data_line
    .p2align	2
_asmx_native_data_line:                 ; @asmx_native_data_line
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
    mov	x19, x2
    mov	x22, x1
    mov	x21, x0
    ldr	x20, [x0]
Lloh2:
    adrp	x1, _native_data_section_directive@PAGE
Lloh3:
    add	x1, x1, _native_data_section_directive@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB1_3
; %bb.1:                                ; %next.52
    cmp	x22, #2
    b.hs	LBB1_9
LBB1_2:                                 ; %bb.invalid
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB1_25
LBB1_3:                                 ; %bb.direct_section
    ldrb	w8, [x20]
    cmp	w8, #46
    b.ne	LBB1_15
; %bb.4:                                ; %next.11.i32.preheader
Lloh4:
    adrp	x23, _native_data_sections@PAGE
Lloh5:
    add	x23, x23, _native_data_sections@PAGEOFF
    add	x25, x23, #9
    b	LBB1_6
LBB1_5:                                 ; %bb.advance.i38
                                        ;   in Loop: Header=BB1_6 Depth=1
    mov	x23, x25
    ldrb	w8, [x25], #9
    cbz	w8, LBB1_15
LBB1_6:                                 ; %next.11.i32
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	_strlen
    mov	x24, x0
    mov	x0, x20
    mov	x1, x23
    mov	x2, x24
    bl	_strncmp
    cbnz	w0, LBB1_5
; %bb.7:                                ; %next.23.i43
                                        ;   in Loop: Header=BB1_6 Depth=1
    ldrb	w8, [x20, x24]
    cbz	w8, LBB1_19
; %bb.8:                                ; %next.23.i43
                                        ;   in Loop: Header=BB1_6 Depth=1
    cmp	w8, #46
    b.ne	LBB1_5
    b	LBB1_19
LBB1_9:                                 ; %next.56
    ldr	x20, [x21, #8]
    ldrb	w8, [x20]
    cmp	w8, #46
    b.ne	LBB1_20
; %bb.10:                               ; %next.11.i.preheader
Lloh6:
    adrp	x21, _native_data_sections@PAGE
Lloh7:
    add	x21, x21, _native_data_sections@PAGEOFF
    add	x23, x21, #9
    b	LBB1_12
LBB1_11:                                ; %bb.advance.i
                                        ;   in Loop: Header=BB1_12 Depth=1
    mov	x21, x23
    ldrb	w8, [x23], #9
    cbz	w8, LBB1_20
LBB1_12:                                ; %next.11.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	_strlen
    mov	x22, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x22
    bl	_strncmp
    cbnz	w0, LBB1_11
; %bb.13:                               ; %next.23.i
                                        ;   in Loop: Header=BB1_12 Depth=1
    ldrb	w8, [x20, x22]
    cbz	w8, LBB1_19
; %bb.14:                               ; %next.23.i
                                        ;   in Loop: Header=BB1_12 Depth=1
    cmp	w8, #46
    b.ne	LBB1_11
    b	LBB1_19
LBB1_15:                                ; %next.86
    cbz	x19, LBB1_24
; %bb.16:                               ; %next.88
Lloh8:
    adrp	x1, _native_data_text_section@PAGE
Lloh9:
    add	x1, x1, _native_data_text_section@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB1_23
; %bb.17:                               ; %next.96
    cmp	x22, #2
    b.ne	LBB1_26
; %bb.18:                               ; %next.100
    ldr	x8, [x21, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB1_26
LBB1_19:                                ; %common.ret.loopexit66
    mov	w0, #1                          ; =0x1
    b	LBB1_25
LBB1_20:                                ; %next.63
    cbz	x19, LBB1_24
; %bb.21:                               ; %next.65
Lloh10:
    adrp	x1, _native_data_stack@PAGE
Lloh11:
    add	x1, x1, _native_data_stack@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB1_23
; %bb.22:                               ; %next.73
Lloh12:
    adrp	x1, _native_data_stack_quoted@PAGE
Lloh13:
    add	x1, x1, _native_data_stack_quoted@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB1_2
LBB1_23:
    mov	w0, #2                          ; =0x2
    b	LBB1_25
LBB1_24:
    mov	x0, #0                          ; =0x0
LBB1_25:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB1_26:                                ; %next.113.preheader
Lloh14:
    adrp	x19, _native_data_directives@PAGE
Lloh15:
    add	x19, x19, _native_data_directives@PAGEOFF
LBB1_27:                                ; %next.113
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x19
    bl	_asmx_streq
    cbnz	x0, LBB1_19
; %bb.28:                               ; %next.120
                                        ;   in Loop: Header=BB1_27 Depth=1
    mov	x0, x19
    bl	_strlen
    add	x19, x19, x0
    ldrb	w8, [x19, #1]!
    cbnz	w8, LBB1_27
    b	LBB1_2
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_data_address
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
    .globl	_asmx_lower_data_address
    .p2align	2
_asmx_lower_data_address:               ; @asmx_lower_data_address
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #4
    b.ne	LBB2_7
; %bb.1:                                ; %next.141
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
    mov	x21, x2
    mov	x22, x0
    mov	x19, x1
Lloh16:
    adrp	x8, _native_data_rv_adr@PAGE
Lloh17:
    add	x8, x8, _native_data_rv_adr@PAGEOFF
Lloh18:
    adrp	x9, _native_data_a64_adr@PAGE
Lloh19:
    add	x9, x9, _native_data_a64_adr@PAGEOFF
    mov	x23, x4
    cmp	x4, #2
    csel	x1, x9, x8, eq
    ldr	x0, [x2]
    bl	_asmx_streq
    cbz	x0, LBB2_13
; %bb.2:                                ; %next.158
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_6
; %bb.3:                                ; %next.166
    ldr	x20, [x21, #24]
    mov	x0, x20
    bl	_asmx_is_data_name
    cbz	x0, LBB2_13
; %bb.4:                                ; %next.173
    ldr	x0, [x21, #8]
    cmp	x23, #2
    b.ne	LBB2_8
; %bb.5:                                ; %bb.a64
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    mov	x8, x0
    cbnz	x0, LBB2_9
LBB2_6:
    mov	x0, #0                          ; =0x0
    b	LBB2_13
LBB2_7:
    mov	x0, #0                          ; =0x0
    ret
LBB2_8:                                 ; %next.177
    bl	_asmx_rv_register
    mov	x8, x0
    cbz	x0, LBB2_6
LBB2_9:                                 ; %next.188
    mov	x0, x22
    ldrb	w9, [x8]
    cmp	w9, #48
    b.ne	LBB2_11
; %bb.10:                               ; %bb.skip
    strb	wzr, [x0]
    b	LBB2_12
LBB2_11:                                ; %next.194
    dup.2d	v0, x8
Lloh20:
    adrp	x8, lCPI2_0@PAGE
Lloh21:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh22:
    adrp	x8, lCPI2_1@PAGE
Lloh23:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh24:
    adrp	x8, lCPI2_2@PAGE
Lloh25:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh26:
    adrp	x8, lCPI2_3@PAGE
Lloh27:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
Lloh28:
    adrp	x1, _native_data_address@PAGE
Lloh29:
    add	x1, x1, _native_data_address@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
LBB2_12:
    mov	w0, #1                          ; =0x1
LBB2_13:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .cfi_endproc
                                        ; -- End function
    .globl	_native_data_character          ; -- Begin function native_data_character
    .p2align	2
_native_data_character:                 ; @native_data_character
; %bb.0:                                ; %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w0, [x8]
    ret
                                        ; -- End function
    .globl	_asmx_arm_page_begin            ; -- Begin function asmx_arm_page_begin
    .p2align	2
_asmx_arm_page_begin:                   ; @asmx_arm_page_begin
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
    mov	x19, x3
    mov	x21, x1
    mov	x22, x0
    cmp	x1, #7
    b.eq	LBB4_2
; %bb.1:                                ; %entry
    cmp	x21, #4
    b.ne	LBB4_6
LBB4_2:                                 ; %next.236
    mov	x20, x2
    ldr	x0, [x22]
Lloh30:
    adrp	x1, _native_data_adrp@PAGE
Lloh31:
    add	x1, x1, _native_data_adrp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_7
; %bb.3:                                ; %next.246
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_6
; %bb.4:                                ; %next.254
    ldr	x0, [x22, #8]
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB4_7
; %bb.5:                                ; %next.264
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	LBB4_8
LBB4_6:
    mov	x0, #0                          ; =0x0
LBB4_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB4_8:                                 ; %next.270
    add	x8, x22, #24
    cmp	x21, #7
    b.ne	LBB4_13
; %bb.9:                                ; %next.272
    ldr	x8, [x8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB4_6
; %bb.10:                               ; %next.280
    mov	x23, x0
    ldr	x0, [x22, #32]
Lloh32:
    adrp	x1, _native_data_got@PAGE
Lloh33:
    add	x1, x1, _native_data_got@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_7
; %bb.11:                               ; %next.290
    ldr	x8, [x22, #40]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB4_6
; %bb.12:                               ; %next.298
    add	x8, x22, #48
    b	LBB4_14
LBB4_13:
    mov	x23, x0
LBB4_14:                                ; %bb.save_symbol
    ldr	x22, [x8]
    mov	x0, x22
    bl	_asmx_is_data_name
    cbz	x0, LBB4_7
; %bb.15:                               ; %next.307
    cmp	x21, #7
    cset	w21, eq
    mov	x0, x22
    bl	_strlen
    add	x2, x0, #1
    mov	x0, x20
    mov	x1, x22
    bl	_memcpy
    strb	w21, [x19, #40]
    mov	x0, x23
    b	LBB4_7
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .cfi_endproc
                                        ; -- End function
    .globl	_native_data_lo_address         ; -- Begin function native_data_lo_address
    .p2align	2
_native_data_lo_address:                ; @native_data_lo_address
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
    mov	x21, x4
    mov	x19, x3
    mov	x22, x2
    mov	x20, x0
    lsl	x24, x1, #3
    add	x23, x24, x0
    ldr	x0, [x23]
    mov	w1, #120                        ; =0x78
    mov	x2, x4
    bl	_asmx_arm_register
    cbz	x0, LBB5_7
; %bb.1:                                ; %next.343
    mov	x1, x0
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB5_7
; %bb.2:                                ; %next.350
    add	x8, x20, x24
    ldr	x9, [x8, #8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB5_7
; %bb.3:                                ; %next.361
    ldr	x8, [x8, #16]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB5_7
; %bb.4:                                ; %next.372
    ldr	x0, [x23, #24]
    ldrb	w8, [x21, #40]
Lloh34:
    adrp	x9, _native_data_got_lo12@PAGE
Lloh35:
    add	x9, x9, _native_data_got_lo12@PAGEOFF
Lloh36:
    adrp	x10, _native_data_lo12@PAGE
Lloh37:
    add	x10, x10, _native_data_lo12@PAGEOFF
    cmp	w8, #0
    csel	x1, x10, x9, eq
    bl	_asmx_streq
    cbz	x0, LBB5_7
; %bb.5:                                ; %next.392
    add	x8, x20, x24
    ldr	x8, [x8, #32]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB5_7
; %bb.6:                                ; %next.403
    ldr	x0, [x23, #40]
    mov	x1, x19
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_asmx_streq
LBB5_7:                                 ; %common.ret
    mov	x0, #0                          ; =0x0
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_arm_page_pair
lCPI6_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI6_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI6_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI6_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_arm_page_pair
    .p2align	2
_asmx_arm_page_pair:                    ; @asmx_arm_page_pair
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 96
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
    mov	x21, x5
    mov	x19, x4
    mov	x23, x2
    mov	x20, x1
    ldr	x24, [x2]
    ldrb	w8, [x1, #40]
    cbz	w8, LBB6_9
; %bb.1:                                ; %bb.got_load
    cmp	x3, #11
    b.ne	LBB6_38
; %bb.2:                                ; %next.493
    mov	x22, x0
Lloh38:
    adrp	x1, _native_data_ldr@PAGE
Lloh39:
    add	x1, x1, _native_data_ldr@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB6_39
; %bb.3:                                ; %next.501
    mov	x0, x23
    mov	w1, #4                          ; =0x4
    mov	x2, x19
    mov	x3, x21
    mov	x4, x20
    bl	_native_data_lo_address
    cbz	x0, LBB6_39
; %bb.4:                                ; %next.513
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB6_38
; %bb.5:                                ; %next.521
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	LBB6_38
; %bb.6:                                ; %next.529
    ldr	x8, [x23, #80]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	LBB6_38
; %bb.7:                                ; %next.537
    ldr	x0, [x23, #8]
    mov	w1, #120                        ; =0x78
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB6_39
; %bb.8:                                ; %next.547
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB6_38
    b	LBB6_26
LBB6_9:                                 ; %next.428
    mov	x25, x3
    mov	x22, x0
Lloh40:
    adrp	x1, _native_data_a64_add@PAGE
Lloh41:
    add	x1, x1, _native_data_a64_add@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB6_16
; %bb.10:                               ; %next.436
    cmp	x25, #9
    b.ne	LBB6_38
; %bb.11:                               ; %next.440
    mov	x0, x23
    mov	w1, #3                          ; =0x3
    mov	x2, x19
    mov	x3, x21
    mov	x4, x20
    bl	_native_data_lo_address
    cbz	x0, LBB6_39
; %bb.12:                               ; %next.452
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB6_38
; %bb.13:                               ; %next.460
    ldr	x0, [x23, #8]
    mov	w1, #120                        ; =0x78
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB6_39
; %bb.14:                               ; %next.470
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	LBB6_26
; %bb.15:
    mov	x0, x22
    b	LBB6_28
LBB6_16:                                ; %bb.transfer
    cmp	x25, #11
    b.ne	LBB6_38
; %bb.17:                               ; %next.575.preheader
Lloh42:
    adrp	x25, _native_data_a64_memory@PAGE
Lloh43:
    add	x25, x25, _native_data_a64_memory@PAGEOFF
LBB6_18:                                ; %next.575
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x25
    mov	x1, x24
    bl	_asmx_streq
    cbnz	x0, LBB6_20
; %bb.19:                               ; %next.582
                                        ;   in Loop: Header=BB6_18 Depth=1
    ldrb	w8, [x25, #8]!
    cbnz	w8, LBB6_18
    b	LBB6_38
LBB6_20:                                ; %bb.read_transfer
    ldrb	w24, [x25, #6]
    mov	x0, x23
    mov	w1, #4                          ; =0x4
    mov	x2, x19
    mov	x3, x21
    mov	x4, x20
    bl	_native_data_lo_address
    cbz	x0, LBB6_39
; %bb.21:                               ; %next.602
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB6_38
; %bb.22:                               ; %next.610
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	LBB6_38
; %bb.23:                               ; %next.618
    ldr	x8, [x23, #80]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	LBB6_38
; %bb.24:                               ; %next.626
    and	x26, x24, #0x7
    ldr	x0, [x23, #8]
    ldrb	w1, [x0]
    sub	w8, w1, #119
    cmp	w8, #2
    b.hs	LBB6_30
; %bb.25:                               ; %bb.integer_transfer
    cmp	w1, #119
    cset	w27, eq
    mov	x2, x20
    bl	_asmx_arm_register
    b	LBB6_32
LBB6_26:                                ; %next.476
    mov	x23, x0
    dup.2d	v0, x0
Lloh44:
    adrp	x8, lCPI6_0@PAGE
Lloh45:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh46:
    adrp	x8, lCPI6_1@PAGE
Lloh47:
    ldr	q2, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh48:
    adrp	x8, lCPI6_2@PAGE
Lloh49:
    ldr	q3, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh50:
    adrp	x8, lCPI6_3@PAGE
Lloh51:
    ldr	q4, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #8]
Lloh52:
    adrp	x1, _native_data_address@PAGE
Lloh53:
    add	x1, x1, _native_data_address@PAGEOFF
    mov	x0, x22
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_render
LBB6_27:                                ; %next.727
    mov	x21, x0
    mov	x0, x19
    mov	x1, x23
    bl	_asmx_streq
    mov	x8, x0
    mov	x0, x21
    cbnz	x8, LBB6_29
LBB6_28:                                ; %bb.kill_page
Lloh54:
    adrp	x1, _native_data_page_kill@PAGE
Lloh55:
    add	x1, x1, _native_data_page_kill@PAGEOFF
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_render
LBB6_29:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB6_39
LBB6_30:                                ; %next.639
    cbnz	x26, LBB6_38
; %bb.31:                               ; %next.641
    cmp	w1, #115
    cset	w27, eq
    mov	w8, #4                          ; =0x4
    cinc	x1, x8, ne
    mov	x2, x20
    bl	_asmx_arm_float_register
LBB6_32:                                ; %bb.native_width
    mov	x23, x0
    cbz	x0, LBB6_38
; %bb.33:                               ; %next.661
    ldrb	w25, [x23]
    and	x9, x24, #0x8
    cmp	w25, #48
    ccmp	x9, #0, #0, eq
    b.eq	LBB6_38
; %bb.34:                               ; %next.672
    mov	x8, x22
    mov	x0, #0                          ; =0x0
Lloh56:
    adrp	x9, _native_data_width64@PAGE
Lloh57:
    add	x9, x9, _native_data_width64@PAGEOFF
Lloh58:
    adrp	x10, _native_data_width32@PAGE
Lloh59:
    add	x10, x10, _native_data_width32@PAGEOFF
    cmp	w27, #0
    csel	x22, x10, x9, ne
    cmp	x26, #1
    b.gt	LBB6_40
; %bb.35:                               ; %next.672
    cbz	x26, LBB6_44
; %bb.36:                               ; %next.672
    cmp	x26, #1
    b.ne	LBB6_39
; %bb.37:                               ; %bb.byte
Lloh60:
    adrp	x22, _native_data_width8@PAGE
Lloh61:
    add	x22, x22, _native_data_width8@PAGEOFF
    b	LBB6_44
LBB6_38:
    mov	x0, #0                          ; =0x0
LBB6_39:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB6_40:                                ; %next.672
    cmp	x26, #2
    b.eq	LBB6_43
; %bb.41:                               ; %next.672
    cmp	x26, #3
    b.ne	LBB6_39
; %bb.42:                               ; %bb.signed
Lloh62:
    adrp	x22, _native_data_signed32@PAGE
Lloh63:
    add	x22, x22, _native_data_signed32@PAGEOFF
    b	LBB6_44
LBB6_43:                                ; %bb.half
Lloh64:
    adrp	x22, _native_data_width16@PAGE
Lloh65:
    add	x22, x22, _native_data_width16@PAGEOFF
LBB6_44:                                ; %bb.emit
Lloh66:
    adrp	x1, _native_data_address_temp@PAGE
Lloh67:
    add	x1, x1, _native_data_address_temp@PAGEOFF
    mov	x0, x8
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_render
    dup.2d	v0, x23
Lloh68:
    adrp	x8, lCPI6_0@PAGE
Lloh69:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh70:
    adrp	x8, lCPI6_1@PAGE
Lloh71:
    ldr	q2, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh72:
    adrp	x8, lCPI6_2@PAGE
Lloh73:
    ldr	q3, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh74:
    adrp	x8, lCPI6_3@PAGE
Lloh75:
    ldr	q4, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #8]
Lloh76:
    adrp	x8, _native_data_page_store@PAGE
Lloh77:
    add	x8, x8, _native_data_page_store@PAGEOFF
Lloh78:
    adrp	x9, _native_data_page_load@PAGE
Lloh79:
    add	x9, x9, _native_data_page_load@PAGEOFF
    ands	x21, x24, #0x8
    csel	x1, x9, x8, eq
    mov	x2, x20
    mov	x3, x22
    bl	_asmx_render
    cmp	w25, #118
    ccmp	x21, #0, #0, eq
    b.eq	LBB6_46
; %bb.45:                               ; %bb.join
    tbz	w24, #3, LBB6_27
    b	LBB6_28
LBB6_46:                                ; %next.717
    mov	x1, x20
    mov	x2, x23
    mov	w3, #2                          ; =0x2
    bl	_asmx_arm_vector_low
    b	LBB6_27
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
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdrp	Lloh74, Lloh76
    .loh AdrpLdr	Lloh74, Lloh75
    .loh AdrpAdrp	Lloh72, Lloh74
    .loh AdrpLdr	Lloh72, Lloh73
    .loh AdrpAdrp	Lloh70, Lloh72
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdrp	Lloh68, Lloh70
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_arm_address         ; -- Begin function asmx_lower_arm_address
    .p2align	2
_asmx_lower_arm_address:                ; @asmx_lower_arm_address
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 96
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
    mov	x20, x4
    mov	x23, x3
    mov	x21, x2
    mov	x19, x1
    mov	x22, x0
    add	x2, x1, #256
    mov	x0, x21
    mov	x1, x3
    mov	x3, x19
    bl	_asmx_arm_page_begin
    cbz	x0, LBB7_4
; %bb.1:                                ; %next.764
    mov	x24, x0
    ldrb	w3, [x19, #40]
    add	x2, x19, #256
    mov	x0, x20
    mov	x1, x24
    bl	_asmx_remember_address
    cbz	x0, LBB7_19
; %bb.2:                                ; %next.777
Lloh80:
    adrp	x1, _native_data_page_kill@PAGE
Lloh81:
    add	x1, x1, _native_data_page_kill@PAGEOFF
    mov	x0, x22
    mov	x2, x19
    mov	x3, x24
    bl	_asmx_render
LBB7_3:                                 ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB7_20
LBB7_4:                                 ; %bb.maybe_low
    ldr	x8, [x20, #64]
    cbz	x8, LBB7_12
; %bb.5:                                ; %next.792
    orr	x8, x23, #0x2
    cmp	x8, #11
    b.ne	LBB7_13
; %bb.6:                                ; %next.801
    mov	w8, #24                         ; =0x18
    mov	w9, #32                         ; =0x20
    cmp	x23, #11
    csel	x8, x9, x8, eq
    ldr	x0, [x8, x21]
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB7_19
; %bb.7:                                ; %next.814
    mov	x24, x0
    mov	x0, x20
    mov	x1, x24
    bl	_asmx_address_register
    cbz	x0, LBB7_19
; %bb.8:                                ; %next.821
    mov	x25, x0
    ldr	x8, [x0]
    ldr	x26, [x8, #16]
    ldr	x27, [x8, #32]
    ldr	x0, [x21, #8]
    ldrb	w8, [x0]
    cmp	w8, #119
    mov	w8, #119                        ; =0x77
    cinc	x1, x8, ne
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB7_10
; %bb.9:                                ; %next.844
    mov	x1, x0
    mov	x0, x20
    bl	_asmx_address_register
    cmp	x0, #0
    ccmp	x0, x25, #4, ne
    b.ne	LBB7_19
LBB7_10:                                ; %bb.apply
    strb	w27, [x19, #40]
    mov	x0, x22
    mov	x1, x19
    mov	x2, x21
    mov	x3, x23
    mov	x4, x24
    mov	x5, x26
    bl	_asmx_arm_page_pair
    cbz	x0, LBB7_19
; %bb.11:                               ; %next.877
    mov	x0, x25
    bl	_asmx_discard_address
    b	LBB7_3
LBB7_12:
    mov	x0, #0                          ; =0x0
    b	LBB7_20
LBB7_13:                                ; %bb.ordinary_alu
    cmp	x23, #4
    b.lo	LBB7_19
; %bb.14:                               ; %next.884
    ldr	x22, [x21]
Lloh82:
    adrp	x23, _native_data_page_safe@PAGE
Lloh83:
    add	x23, x23, _native_data_page_safe@PAGEOFF
LBB7_15:                                ; %next.891
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB7_17
; %bb.16:                               ; %bb.look_alu
                                        ;   in Loop: Header=BB7_15 Depth=1
    ldrb	w8, [x23, #4]!
    cbnz	w8, LBB7_15
    b	LBB7_19
LBB7_17:                                ; %bb.checked_alu
    ldr	x0, [x21, #8]
    ldrb	w8, [x0]
    cmp	w8, #119
    mov	w8, #119                        ; =0x77
    cinc	x1, x8, ne
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB7_19
; %bb.18:                               ; %next.917
    mov	x1, x0
    mov	x0, x20
    bl	_asmx_address_register
    cbz	x0, LBB7_20
LBB7_19:                                ; %bb.invalid
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB7_20:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh82, Lloh83
    .cfi_endproc
                                        ; -- End function
    .globl	_native_data_text               ; -- Begin function native_data_text
    .p2align	2
_native_data_text:                      ; @native_data_text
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
    .globl	_native_external_data           ; -- Begin function native_external_data
    .p2align	2
_native_external_data:                  ; @native_external_data
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 96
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
    mov	x21, x1
    mov	x22, x0
    mov	x19, #0                         ; =0x0
    mov	x23, x1
    ldr	x24, [x23], #120
    add	x26, x0, #56
    mov	w27, #-2                        ; =0xfffffffe
LBB9_1:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x26, [x26]
    cbz	x26, LBB9_6
; %bb.2:                                ; %next.952
                                        ;   in Loop: Header=BB9_1 Depth=1
    ldr	x25, [x26, #8]
    mov	x0, x25
    mov	x1, x22
    bl	_asmx_get_native_signature
    cbnz	x0, LBB9_5
; %bb.3:                                ; %next.961
                                        ;   in Loop: Header=BB9_1 Depth=1
    ldr	x28, [x26, #16]
    cmp	x28, #0
    cinc	w1, w27, eq
    add	x3, x21, #104
    mov	x0, x25
    mov	w2, #1                          ; =0x1
    mov	x4, x23
    bl	_asmx_reference_function
    cbz	w0, LBB9_5
; %bb.4:                                ; %next.980
                                        ;   in Loop: Header=BB9_1 Depth=1
    orr	x19, x28, x19
    cmp	x28, #0
Lloh84:
    adrp	x8, _native_thread_external@PAGE
Lloh85:
    add	x8, x8, _native_thread_external@PAGEOFF
Lloh86:
    adrp	x9, _native_section_external@PAGE
Lloh87:
    add	x9, x9, _native_section_external@PAGEOFF
    csel	x1, x9, x8, eq
    add	x2, x20, #2, lsl #12            ; =8192
    mov	x0, x20
    mov	x3, x25
    bl	_asmx_render
    mov	x0, x20
    mov	x1, x24
    bl	_fputs
    cmn	w0, #1
    b.ne	LBB9_1
LBB9_5:
    mov	x19, #-1                        ; =0xffffffffffffffff
LBB9_6:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh84, Lloh85
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function native_data_blob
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
    .globl	_native_data_blob
    .p2align	2
_native_data_blob:                      ; @native_data_blob
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #160
    stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 160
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
    mov	x19, x4
    mov	x21, x1
    mov	x20, x0
    ldp	x22, x8, [x2, #8]
Lloh88:
    adrp	x9, _native_thread_local@PAGE
Lloh89:
    add	x9, x9, _native_thread_local@PAGEOFF
    ldr	x23, [x2, #64]
Lloh90:
    adrp	x10, _native_section_public@PAGE
Lloh91:
    add	x10, x10, _native_section_public@PAGEOFF
    tst	x8, #0x400
    dup.2d	v0, x3
    csel	x3, x10, x9, eq
Lloh92:
    adrp	x9, lCPI10_0@PAGE
Lloh93:
    ldr	q4, [x9, lCPI10_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh94:
    adrp	x9, lCPI10_1@PAGE
Lloh95:
    ldr	q5, [x9, lCPI10_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh96:
    adrp	x9, lCPI10_2@PAGE
Lloh97:
    ldr	q6, [x9, lCPI10_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh98:
    adrp	x9, lCPI10_3@PAGE
Lloh99:
    ldr	q7, [x9, lCPI10_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    ldp	x25, x24, [x2, #32]
    str	d0, [x4, #8192]
    dup.2d	v0, x24
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x4, #8200]
Lloh100:
    adrp	x9, _native_section_global@PAGE
Lloh101:
    add	x9, x9, _native_section_global@PAGEOFF
Lloh102:
    adrp	x10, _native_section_const@PAGE
Lloh103:
    add	x10, x10, _native_section_const@PAGEOFF
    tst	x8, #0x1
    csel	x8, x10, x9, eq
    dup.2d	v0, x8
    stp	q5, q4, [sp, #32]               ; 32-byte Folded Spill
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    stp	q7, q6, [sp]                    ; 32-byte Folded Spill
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x4, #8208]
Lloh104:
    adrp	x1, _native_section_header@PAGE
Lloh105:
    add	x1, x1, _native_section_header@PAGEOFF
    add	x2, x4, #2, lsl #12             ; =8192
    mov	x0, x4
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB10_13
; %bb.1:                                ; %next.1066
    cmp	x22, #8
    b.eq	LBB10_10
; %bb.2:                                ; %next.1070
    cbz	x24, LBB10_10
; %bb.3:                                ; %next.1128.i
Lloh106:
    adrp	x0, _native_section_open@PAGE
Lloh107:
    add	x0, x0, _native_section_open@PAGEOFF
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB10_13
; %bb.4:                                ; %bb.byte.i.preheader
    add	x25, x25, x21
    mov	w21, #1                         ; =0x1
Lloh108:
    adrp	x26, _native_section_hex@PAGE
Lloh109:
    add	x26, x26, _native_section_hex@PAGEOFF
    mov	w27, #92                        ; =0x5c
    mov	w28, #240                       ; =0xf0
    mov	w22, #1                         ; =0x1
    mov	x8, x19
    b	LBB10_6
LBB10_5:                                ; %bb.byte.i.backedge
                                        ;   in Loop: Header=BB10_6 Depth=1
    add	x22, x22, #1
LBB10_6:                                ; %bb.byte.i
                                        ; =>This Inner Loop Header: Depth=1
    add	x9, x25, x22
    ldurb	w9, [x9, #-1]
    lsr	x10, x9, #4
    and	x9, x9, #0xf
    ldrb	w10, [x10, x26]
    ldrb	w9, [x9, x26]
    strb	w27, [x8]
    strb	w10, [x8, #1]
    strb	w9, [x8, #2]
    add	x8, x8, #3
    sub	x9, x8, x19
    cmp	x22, x24
    ccmp	x9, x28, #2, lo
    b.lo	LBB10_5
; %bb.7:                                ; %bb.flush.i
                                        ;   in Loop: Header=BB10_6 Depth=1
    strb	wzr, [x8]
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB10_14
; %bb.8:                                ; %next.1184.i
                                        ;   in Loop: Header=BB10_6 Depth=1
    mov	x8, x19
    cmp	x22, x24
    b.lo	LBB10_5
; %bb.9:
Lloh110:
    adrp	x0, _native_section_close@PAGE
Lloh111:
    add	x0, x0, _native_section_close@PAGEOFF
    b	LBB10_11
LBB10_10:                               ; %bb.zero
Lloh112:
    adrp	x0, _native_section_zero@PAGE
Lloh113:
    add	x0, x0, _native_section_zero@PAGEOFF
LBB10_11:                               ; %bb.zero
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB10_13
; %bb.12:                               ; %bb.align
    cmp	x23, #1
    csinc	x8, x23, xzr, hi
    sub	x9, x8, #1
    tst	x8, x9
    b.eq	LBB10_15
LBB10_13:
    mov	w21, #1                         ; =0x1
LBB10_14:                               ; %common.ret
    mov	x0, x21
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
LBB10_15:                               ; %next.1102
    dup.2d	v0, x8
    ldp	q2, q1, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
Lloh114:
    adrp	x1, _native_section_align@PAGE
Lloh115:
    add	x1, x1, _native_section_align@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    cset	w21, eq
    b	LBB10_14
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdrp	Lloh98, Lloh100
    .loh AdrpLdr	Lloh98, Lloh99
    .loh AdrpAdrp	Lloh96, Lloh98
    .loh AdrpLdr	Lloh96, Lloh97
    .loh AdrpAdrp	Lloh94, Lloh96
    .loh AdrpLdr	Lloh94, Lloh95
    .loh AdrpAdrp	Lloh92, Lloh94
    .loh AdrpLdr	Lloh92, Lloh93
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh114, Lloh115
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_emit_native_hex           ; -- Begin function asmx_emit_native_hex
    .p2align	2
_asmx_emit_native_hex:                  ; @asmx_emit_native_hex
; %bb.0:                                ; %entry
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    mov	x19, x0
    cbz	x2, LBB11_7
; %bb.1:                                ; %next.1128
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
Lloh116:
    adrp	x0, _native_section_open@PAGE
Lloh117:
    add	x0, x0, _native_section_open@PAGEOFF
    mov	x1, x19
    bl	_fputs
    mov	w23, #1                         ; =0x1
    cmn	w0, #1
    b.eq	LBB11_9
; %bb.2:                                ; %bb.byte.preheader
Lloh118:
    adrp	x25, _native_section_hex@PAGE
Lloh119:
    add	x25, x25, _native_section_hex@PAGEOFF
    mov	w26, #92                        ; =0x5c
    mov	w27, #240                       ; =0xf0
    mov	w28, #1                         ; =0x1
    mov	x8, x20
Lloh120:
    adrp	x24, _native_section_close@PAGE
Lloh121:
    add	x24, x24, _native_section_close@PAGEOFF
    b	LBB11_4
LBB11_3:                                ; %bb.byte.backedge
                                        ;   in Loop: Header=BB11_4 Depth=1
    add	x28, x28, #1
LBB11_4:                                ; %bb.byte
                                        ; =>This Inner Loop Header: Depth=1
    add	x9, x22, x28
    ldurb	w9, [x9, #-1]
    lsr	x10, x9, #4
    and	x9, x9, #0xf
    ldrb	w10, [x10, x25]
    ldrb	w9, [x9, x25]
    strb	w26, [x8]
    strb	w10, [x8, #1]
    strb	w9, [x8, #2]
    add	x8, x8, #3
    sub	x9, x8, x20
    cmp	x28, x21
    ccmp	x9, x27, #2, lo
    b.lo	LBB11_3
; %bb.5:                                ; %bb.flush
                                        ;   in Loop: Header=BB11_4 Depth=1
    strb	wzr, [x8]
    mov	x0, x20
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB11_9
; %bb.6:                                ; %next.1184
                                        ;   in Loop: Header=BB11_4 Depth=1
    mov	x8, x20
    cmp	x28, x21
    b.lo	LBB11_3
    b	LBB11_8
LBB11_7:
Lloh122:
    adrp	x24, _native_section_zero@PAGE
Lloh123:
    add	x24, x24, _native_section_zero@PAGEOFF
LBB11_8:                                ; %bb.finish
    mov	x0, x24
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    cset	w23, eq
LBB11_9:                                ; %bb.done
    mov	x0, x23
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh122, Lloh123
                                        ; -- End function
    .globl	_native_data_symbol             ; -- Begin function native_data_symbol
    .p2align	2
_native_data_symbol:                    ; @native_data_symbol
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
    mov	x20, x6
    mov	x21, x5
    mov	x19, x4
    mov	x23, x3
    mov	x22, x2
    mov	x24, x1
    mov	x26, x0
    mov	w8, #8240                       ; =0x2030
    ldrb	w27, [x6, x8]
    mov	w8, #8241                       ; =0x2031
    ldrb	w25, [x6, x8]
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x25
    bl	_asmx_elf_word
    cbz	x0, LBB12_7
; %bb.1:                                ; %next.1219
    mov	x2, x0
    mov	x0, x24
    mov	x1, x22
    bl	_asmx_elf_string
    cbz	x0, LBB12_15
; %bb.2:                                ; %next.1228
    mov	x22, x0
    cbz	w27, LBB12_4
; %bb.3:                                ; %bb.elf64
    ldrb	w28, [x26, #4]
    ldrb	w27, [x26, #5]
    mov	x0, x26
    mov	w1, #8                          ; =0x8
    mov	w2, #8                          ; =0x8
    mov	x3, x25
    bl	_asmx_elf_word
    mov	x24, x0
    mov	x0, x26
    mov	w1, #16                         ; =0x10
    mov	w2, #8                          ; =0x8
    b	LBB12_5
LBB12_4:                                ; %next.1230
    ldrb	w28, [x26, #12]
    ldrb	w27, [x26, #13]
    mov	x0, x26
    mov	w1, #4                          ; =0x4
    mov	w2, #4                          ; =0x4
    mov	x3, x25
    bl	_asmx_elf_word
    mov	x24, x0
    mov	x0, x26
    mov	w1, #8                          ; =0x8
    mov	w2, #4                          ; =0x4
LBB12_5:                                ; %bb.metadata
    mov	x3, x25
    bl	_asmx_elf_word
    mov	w8, w28
    lsr	x26, x8, #4
    ands	x8, x8, #0xf
    cset	w9, eq
    cmp	x8, #6
    csinc	w9, w9, wzr, ne
    ldrb	w10, [x22]
    cmp	w10, #36
    ccmp	x26, #0, #0, eq
    b.ne	LBB12_8
; %bb.6:                                ; %bb.metadata
    tbz	w9, #0, LBB12_8
LBB12_7:
    mov	x25, #0                         ; =0x0
    b	LBB12_16
LBB12_8:                                ; %next.1291
    str	x24, [sp, #8]                   ; 8-byte Spill
    ldr	x24, [x23, #16]
    cmp	x8, #2
    cset	w8, lo
    tst	x24, #0x400
    csel	w8, w8, w9, eq
    mov	w25, #1                         ; =0x1
    cmp	w28, #47
    b.hi	LBB12_16
; %bb.9:                                ; %next.1291
    cbz	w8, LBB12_16
; %bb.10:                               ; %next.1313
    tbnz	w27, #0, LBB12_15
; %bb.11:                               ; %next.1324
    ldr	x8, [x23, #40]
    ldr	x9, [sp, #8]                    ; 8-byte Reload
    subs	x8, x8, x9
    ccmp	x0, x8, #2, hs
    b.hi	LBB12_15
; %bb.12:                               ; %next.1339
    mov	x23, x0
Lloh124:
    adrp	x1, _native_section_reserved@PAGE
Lloh125:
    add	x1, x1, _native_section_reserved@PAGEOFF
    mov	x0, x22
    mov	w2, #10                         ; =0xa
    bl	_strncmp
    cbz	w0, LBB12_15
; %bb.13:                               ; %next.1348
    tst	x24, #0x400
    mov	w8, #-2                         ; =0xfffffffe
    cinc	w1, w8, eq
    mov	w25, #1                         ; =0x1
    add	x3, x21, #104
    add	x4, x21, #120
    mov	x0, x22
    mov	w2, #1                          ; =0x1
    bl	_asmx_reference_function
    cbz	w0, LBB12_16
; %bb.14:                               ; %next.1366
    and	w8, w27, #0x3
Lloh126:
    adrp	x9, _native_section_public@PAGE
Lloh127:
    add	x9, x9, _native_section_public@PAGEOFF
Lloh128:
    adrp	x10, _native_section_weak@PAGE
Lloh129:
    add	x10, x10, _native_section_weak@PAGEOFF
    cmp	x26, #2
    csel	x10, x10, x9, eq
Lloh130:
    adrp	x11, _native_section_local@PAGE
Lloh131:
    add	x11, x11, _native_section_local@PAGEOFF
    cmp	x26, #0
    csel	x6, x11, x10, eq
Lloh132:
    adrp	x10, _native_section_hidden@PAGE
Lloh133:
    add	x10, x10, _native_section_hidden@PAGEOFF
    ccmp	w8, #2, #0, ne
    csel	x7, x9, x10, ne
Lloh134:
    adrp	x8, _native_thread_alias@PAGE
Lloh135:
    add	x8, x8, _native_thread_alias@PAGEOFF
    tst	x24, #0x400
    csel	x8, x9, x8, eq
    str	x8, [sp]
    mov	x0, x21
    mov	x1, x20
    mov	x2, x22
    mov	x3, x23
    mov	x4, x19
    ldr	x5, [sp, #8]                    ; 8-byte Reload
    bl	_native_data_alias
    b	LBB12_17
LBB12_15:
    mov	w25, #1                         ; =0x1
LBB12_16:                               ; %common.ret
    mov	x0, x25
LBB12_17:                               ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdd	Lloh128, Lloh129
    .loh AdrpAdd	Lloh126, Lloh127
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function native_data_alias
lCPI13_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI13_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI13_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI13_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_native_data_alias
    .p2align	2
_native_data_alias:                     ; @native_data_alias
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #112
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
    mov	x21, x5
    mov	x22, x4
    mov	x8, x2
    mov	x19, x1
    mov	x20, x0
    dup.2d	v0, x3
Lloh136:
    adrp	x9, lCPI13_0@PAGE
Lloh137:
    ldr	q6, [x9, lCPI13_0@PAGEOFF]
    ushl.2d	v1, v0, v6
    str	q6, [sp, #48]                   ; 16-byte Spill
Lloh138:
    adrp	x9, lCPI13_1@PAGE
Lloh139:
    ldr	q7, [x9, lCPI13_1@PAGEOFF]
    ushl.2d	v2, v0, v7
    str	q7, [sp, #32]                   ; 16-byte Spill
Lloh140:
    adrp	x9, lCPI13_2@PAGE
Lloh141:
    ldr	q4, [x9, lCPI13_2@PAGEOFF]
    ushl.2d	v3, v0, v4
    str	q4, [sp, #16]                   ; 16-byte Spill
Lloh142:
    adrp	x9, lCPI13_3@PAGE
Lloh143:
    ldr	q5, [x9, lCPI13_3@PAGEOFF]
    ushl.2d	v0, v0, v5
    str	q5, [sp]                        ; 16-byte Spill
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1, #8192]
    dup.2d	v0, x6
    ushl.2d	v1, v0, v6
    ushl.2d	v2, v0, v7
    ushl.2d	v3, v0, v4
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1, #8200]
    dup.2d	v0, x7
    ushl.2d	v1, v0, v6
    ushl.2d	v2, v0, v7
    ushl.2d	v3, v0, v4
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1, #8208]
    add	x9, sp, #112
    ld1r.2d	{ v0 }, [x9]
    ushl.2d	v1, v0, v6
    ushl.2d	v2, v0, v7
    ushl.2d	v3, v0, v4
    ushl.2d	v0, v0, v5
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1, #8216]
Lloh144:
    adrp	x1, _native_alias_head@PAGE
Lloh145:
    add	x1, x1, _native_alias_head@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x8
    bl	_asmx_render
    dup.2d	v0, x22
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    dup.2d	v0, x21
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh146:
    adrp	x1, _native_alias_tail@PAGE
Lloh147:
    add	x1, x1, _native_alias_tail@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldr	x1, [x20]
    mov	x0, x19
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpLdr	Lloh142, Lloh143
    .loh AdrpAdrp	Lloh140, Lloh142
    .loh AdrpLdr	Lloh140, Lloh141
    .loh AdrpAdrp	Lloh138, Lloh140
    .loh AdrpLdr	Lloh138, Lloh139
    .loh AdrpAdrp	Lloh136, Lloh138
    .loh AdrpLdr	Lloh136, Lloh137
    .cfi_endproc
                                        ; -- End function
    .globl	_native_data_symbols            ; -- Begin function native_data_symbols
    .p2align	2
_native_data_symbols:                   ; @native_data_symbols
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #160
    stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 160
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
    mov	w8, #8240                       ; =0x2030
    ldrb	w20, [x7, x8]
    cmp	w20, #0
    mov	w8, #24                         ; =0x18
    mov	w9, #16                         ; =0x10
    csel	x28, x9, x8, eq
    ldr	x8, [x4, #72]
    cmp	x8, x28
    b.ne	LBB14_17
; %bb.1:                                ; %next.1495
    mov	x19, x7
    mov	x22, x3
    mov	x23, x2
    mov	x25, x0
    str	x5, [sp, #48]                   ; 8-byte Spill
    mov	x27, x6
    mov	w8, #8241                       ; =0x2031
    ldrb	w26, [x7, x8]
    ldp	x21, x24, [x4, #32]
    ldr	x3, [x4, #48]
    str	x1, [sp, #32]                   ; 8-byte Spill
    mov	x4, x22
    bl	_asmx_elf_section
    cbz	x0, LBB14_17
; %bb.2:                                ; %next.1520
    ldr	x8, [x22, #8]
    cmp	x8, #3
    b.ne	LBB14_17
; %bb.3:                                ; %next.1526
    cmp	w20, #0
    mov	w8, #6                          ; =0x6
    mov	w9, #14                         ; =0xe
    csel	x8, x9, x8, eq
    str	x8, [sp, #56]                   ; 8-byte Spill
    cbz	x24, LBB14_19
; %bb.4:                                ; %next.1542.lr.ph
    add	x21, x21, x25
    ldp	x9, x8, [x22, #32]
    str	x9, [sp, #16]                   ; 8-byte Spill
    stp	x27, x8, [sp]                   ; 16-byte Folded Spill
    ldr	x8, [x23, #56]
    str	x8, [sp, #40]                   ; 8-byte Spill
    cmp	w20, #0
    mov	w8, #4                          ; =0x4
    mov	w9, #12                         ; =0xc
    csel	x8, x9, x8, eq
    str	x8, [sp, #24]                   ; 8-byte Spill
    mov	w27, #1                         ; =0x1
    b	LBB14_6
LBB14_5:                                ; %bb.advance
                                        ;   in Loop: Header=BB14_6 Depth=1
    add	x21, x21, x28
    cbz	x24, LBB14_19
LBB14_6:                                ; %next.1542
                                        ; =>This Inner Loop Header: Depth=1
    subs	x24, x24, x28
    b.lo	LBB14_18
; %bb.7:                                ; %next.1550
                                        ;   in Loop: Header=BB14_6 Depth=1
    mov	x0, x21
    ldr	x1, [sp, #56]                   ; 8-byte Reload
    mov	w2, #2                          ; =0x2
    mov	x3, x26
    bl	_asmx_elf_word
    cbz	x0, LBB14_12
; %bb.8:                                ; %next.1560
                                        ;   in Loop: Header=BB14_6 Depth=1
    mov	x20, x0
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    cmp	x0, x8
    b.hs	LBB14_5
; %bb.9:                                ; %next.1565
                                        ;   in Loop: Header=BB14_6 Depth=1
    ldr	x8, [sp, #48]                   ; 8-byte Reload
    ldrb	w8, [x20, x8]
    cbz	w8, LBB14_5
; %bb.10:                               ; %next.1570
                                        ;   in Loop: Header=BB14_6 Depth=1
    mov	x0, x25
    ldr	x1, [sp, #32]                   ; 8-byte Reload
    mov	x2, x23
    mov	x3, x20
    mov	x4, x22
    bl	_asmx_elf_section
    cbz	x0, LBB14_18
; %bb.11:                               ; %next.1583
                                        ;   in Loop: Header=BB14_6 Depth=1
    ldp	x2, x8, [sp, #8]                ; 16-byte Folded Reload
    add	x1, x8, x25
    mov	x0, x21
    mov	x3, x22
    mov	x4, x20
    ldr	x5, [sp]                        ; 8-byte Reload
    mov	x6, x19
    bl	_native_data_symbol
    cbz	x0, LBB14_5
    b	LBB14_18
LBB14_12:                               ; %bb.undefined
                                        ;   in Loop: Header=BB14_6 Depth=1
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    ldrb	w8, [x8, x21]
    and	w8, w8, #0xf
    cmp	w8, #6
    b.ne	LBB14_5
; %bb.13:                               ; %next.1611
                                        ;   in Loop: Header=BB14_6 Depth=1
    mov	x0, x21
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x26
    bl	_asmx_elf_word
    cbz	x0, LBB14_18
; %bb.14:                               ; %next.1620
                                        ;   in Loop: Header=BB14_6 Depth=1
    mov	x2, x0
    ldp	x1, x8, [sp, #8]                ; 16-byte Folded Reload
    add	x0, x8, x25
    bl	_asmx_elf_string
    cbz	x0, LBB14_18
; %bb.15:                               ; %next.1629
                                        ;   in Loop: Header=BB14_6 Depth=1
    ldr	x8, [sp]                        ; 8-byte Reload
    ldr	x1, [x8, #144]
    bl	_asmx_find_native_external_data
    cbz	x0, LBB14_5
; %bb.16:                               ; %next.1638
                                        ;   in Loop: Header=BB14_6 Depth=1
    str	x27, [x0, #16]
    b	LBB14_5
LBB14_17:
    mov	w27, #1                         ; =0x1
LBB14_18:                               ; %common.ret
    mov	x0, x27
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
LBB14_19:
    mov	x27, #0                         ; =0x0
    b	LBB14_18
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_native_elf_data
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
    .globl	_asmx_emit_native_elf_data
    .p2align	2
_asmx_emit_native_elf_data:             ; @asmx_emit_native_elf_data
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #208
    stp	x28, x27, [sp, #112]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #128]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #144]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #160]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #176]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #192]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 208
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
    mov	x22, x4
    mov	x21, x3
    mov	x23, x2
    mov	x24, x1
    mov	x25, x0
    mov	w27, #8248                      ; =0x2038
    ldr	x8, [x2]
    cmp	x8, #2
    cset	w8, eq
    mov	w9, #8240                       ; =0x2030
    strb	w8, [x4, x9]
    ldr	x8, [x2, #8]
    cmp	x8, #2
    cset	w8, eq
    mov	w9, #8241                       ; =0x2031
    strb	w8, [x4, x9]
    ldp	x26, x3, [x2, #56]
    add	x4, x4, x27
    bl	_asmx_elf_section
    cbz	x0, LBB15_4
; %bb.1:                                ; %next.1685
    ldr	x8, [x22, #8280]
    str	x8, [sp, #96]                   ; 8-byte Spill
    ldr	x8, [x22, #8288]
    str	x8, [sp, #80]                   ; 8-byte Spill
    mov	w28, #1                         ; =0x1
    mov	x0, x26
    mov	w1, #1                          ; =0x1
    bl	_calloc
    cbz	x0, LBB15_28
; %bb.2:                                ; %bb.sections.preheader
    mov	x19, x0
    cmp	x26, #2
    b.lo	LBB15_18
; %bb.3:                                ; %next.1703.lr.ph
    stp	x21, xzr, [sp, #32]             ; 16-byte Folded Spill
    str	x19, [sp, #72]                  ; 8-byte Spill
    str	xzr, [sp, #48]                  ; 8-byte Spill
    mov	w28, #1                         ; =0x1
    b	LBB15_9
LBB15_4:
    mov	w28, #1                         ; =0x1
    b	LBB15_28
LBB15_5:                                ; %next.1743
                                        ;   in Loop: Header=BB15_9 Depth=1
    ldr	x19, [x22, #8264]
    and	x8, x19, #0x6
    cmp	x8, #2
    b.ne	LBB15_24
; %bb.6:                                ; %next.1751
                                        ;   in Loop: Header=BB15_9 Depth=1
    mov	x0, x20
Lloh148:
    adrp	x1, _native_section_relro@PAGE
Lloh149:
    add	x1, x1, _native_section_relro@PAGEOFF
    mov	w2, #12                         ; =0xc
    bl	_strncmp
    cmp	w0, #0
    mov	w8, #1                          ; =0x1
    cinc	w8, w8, eq
    ands	x9, x19, #0x400
    ldr	x10, [sp, #40]                  ; 8-byte Reload
    orr	x10, x9, x10
    mov	w9, #3                          ; =0x3
    csel	w8, w8, w9, eq
    ldr	x9, [sp, #72]                   ; 8-byte Reload
    strb	w8, [x28, x9]
    ldr	x8, [sp, #48]                   ; 8-byte Reload
    add	x8, x8, #1
    stp	x10, x8, [sp, #40]              ; 16-byte Folded Spill
LBB15_7:                                ; %bb.next_section
                                        ;   in Loop: Header=BB15_9 Depth=1
    mov	w27, #8248                      ; =0x2038
LBB15_8:                                ; %bb.next_section
                                        ;   in Loop: Header=BB15_9 Depth=1
    add	x28, x28, #1
    cmp	x28, x26
    b.eq	LBB15_29
LBB15_9:                                ; %next.1703
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB15_15 Depth 2
    add	x4, x22, x27
    mov	x0, x25
    mov	x1, x24
    mov	x2, x23
    mov	x3, x28
    bl	_asmx_elf_section
    cbz	x0, LBB15_24
; %bb.10:                               ; %next.1716
                                        ;   in Loop: Header=BB15_9 Depth=1
    ldr	x8, [x22, #8256]
    cmp	x8, #8
    ccmp	x8, #1, #4, ne
    b.ne	LBB15_8
; %bb.11:                               ; %next.1727
                                        ;   in Loop: Header=BB15_9 Depth=1
    ldr	x2, [x22, x27]
    ldr	x8, [sp, #96]                   ; 8-byte Reload
    add	x0, x8, x25
    ldr	x1, [sp, #80]                   ; 8-byte Reload
    bl	_asmx_elf_string
    cbz	x0, LBB15_24
; %bb.12:                               ; %next.1738
                                        ;   in Loop: Header=BB15_9 Depth=1
    mov	x20, x0
    ldrb	w8, [x0]
    cmp	w8, #46
    b.ne	LBB15_8
; %bb.13:                               ; %next.11.i.preheader
                                        ;   in Loop: Header=BB15_9 Depth=1
Lloh150:
    adrp	x19, _native_data_sections@PAGE
Lloh151:
    add	x19, x19, _native_data_sections@PAGEOFF
    add	x27, x19, #9
    b	LBB15_15
LBB15_14:                               ; %bb.advance.i
                                        ;   in Loop: Header=BB15_15 Depth=2
    mov	x19, x27
    ldrb	w8, [x27], #9
    cbz	w8, LBB15_7
LBB15_15:                               ; %next.11.i
                                        ;   Parent Loop BB15_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x19
    bl	_strlen
    mov	x21, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x21
    bl	_strncmp
    cbnz	w0, LBB15_14
; %bb.16:                               ; %next.23.i
                                        ;   in Loop: Header=BB15_15 Depth=2
    ldrb	w8, [x20, x21]
    cbz	w8, LBB15_5
; %bb.17:                               ; %next.23.i
                                        ;   in Loop: Header=BB15_15 Depth=2
    cmp	w8, #46
    b.ne	LBB15_14
    b	LBB15_5
LBB15_18:
    mov	x27, #0                         ; =0x0
    mov	x20, #0                         ; =0x0
LBB15_19:                               ; %bb.externals
    ldr	x0, [x21, #144]
    mov	x1, x21
    mov	x2, x22
    bl	_native_external_data
    tbnz	x0, #63, LBB15_26
; %bb.20:                               ; %next.1984
    orr	x8, x0, x20
    cbz	x8, LBB15_40
; %bb.21:                               ; %next.1989
    ldr	x8, [x21, #136]
    ldr	x0, [x8, #8]
    cbz	x0, LBB15_23
; %bb.22:                               ; %next.1995
Lloh152:
    adrp	x1, _native_thread_target@PAGE
Lloh153:
    add	x1, x1, _native_thread_target@PAGEOFF
    bl	_strstr
    cbz	x0, LBB15_26
LBB15_23:                               ; %bb.tls_declaration
    ldr	x1, [x21]
Lloh154:
    adrp	x0, _native_thread_intrinsic@PAGE
Lloh155:
    add	x0, x0, _native_thread_intrinsic@PAGEOFF
    bl	_fputs
    cmn	w0, #1
    cset	w28, eq
    b	LBB15_27
LBB15_24:
    mov	x27, #0                         ; =0x0
LBB15_25:
    ldr	x19, [sp, #72]                  ; 8-byte Reload
LBB15_26:
    mov	w28, #1                         ; =0x1
LBB15_27:                               ; %common.ret.sink.split
    mov	x0, x27
    bl	_free
    mov	x0, x19
    bl	_free
LBB15_28:                               ; %common.ret
    mov	x0, x28
    ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #128]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #112]            ; 16-byte Folded Reload
    add	sp, sp, #208
    ret
LBB15_29:                               ; %bb.relocation_check
    ldr	x8, [sp, #48]                   ; 8-byte Reload
    cbz	x8, LBB15_41
; %bb.30:                               ; %next.1780
    mov	x0, x26
    mov	w1, #8                          ; =0x8
    bl	_calloc
    mov	x27, x0
    cbz	x0, LBB15_47
; %bb.31:                               ; %next.1791.lr.ph
Lloh156:
    adrp	x8, lCPI15_0@PAGE
Lloh157:
    ldr	q0, [x8, lCPI15_0@PAGEOFF]
    str	q0, [sp, #96]                   ; 16-byte Spill
Lloh158:
    adrp	x8, lCPI15_1@PAGE
Lloh159:
    ldr	q0, [x8, lCPI15_1@PAGEOFF]
    str	q0, [sp, #16]                   ; 16-byte Spill
Lloh160:
    adrp	x8, lCPI15_2@PAGE
Lloh161:
    ldr	q0, [x8, lCPI15_2@PAGEOFF]
    str	q0, [sp, #80]                   ; 16-byte Spill
    mov	w28, #1                         ; =0x1
Lloh162:
    adrp	x8, lCPI15_3@PAGE
Lloh163:
    ldr	q0, [x8, lCPI15_3@PAGEOFF]
    str	q0, [sp, #48]                   ; 16-byte Spill
    b	LBB15_33
LBB15_32:                               ; %bb.next_relocation
                                        ;   in Loop: Header=BB15_33 Depth=1
    add	x28, x28, #1
    cmp	x26, x28
    b.eq	LBB15_49
LBB15_33:                               ; %next.1791
                                        ; =>This Inner Loop Header: Depth=1
    mov	w8, #8248                       ; =0x2038
    add	x4, x22, x8
    mov	x0, x25
    mov	x1, x24
    mov	x2, x23
    mov	x3, x28
    bl	_asmx_elf_section
    cbz	x0, LBB15_25
; %bb.34:                               ; %next.1804
                                        ;   in Loop: Header=BB15_33 Depth=1
    ldr	x8, [x22, #8256]
    cmp	x8, #9
    ccmp	x8, #4, #4, ne
    b.ne	LBB15_32
; %bb.35:                               ; %next.1815
                                        ;   in Loop: Header=BB15_33 Depth=1
    ldr	x8, [x22, #8304]
    cmp	x8, x26
    b.hs	LBB15_25
; %bb.36:                               ; %next.1822
                                        ;   in Loop: Header=BB15_33 Depth=1
    ldr	x9, [sp, #72]                   ; 8-byte Reload
    ldrb	w9, [x8, x9]
    cbz	w9, LBB15_32
; %bb.37:                               ; %next.1822
                                        ;   in Loop: Header=BB15_33 Depth=1
    cmp	w9, #3
    b.eq	LBB15_25
; %bb.38:                               ; %next.1831
                                        ;   in Loop: Header=BB15_33 Depth=1
    lsl	x8, x8, #3
    ldr	x9, [x8, x27]
    cbnz	x9, LBB15_25
; %bb.39:                               ; %next.1838
                                        ;   in Loop: Header=BB15_33 Depth=1
    dup.2d	v0, x28
    ldp	q3, q1, [sp, #80]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ldr	q2, [sp, #16]                   ; 16-byte Reload
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ldr	q4, [sp, #48]                   ; 16-byte Reload
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8, x27]
    b	LBB15_32
LBB15_40:
    mov	x28, #0                         ; =0x0
    b	LBB15_27
LBB15_41:
    mov	x27, #0                         ; =0x0
LBB15_42:                               ; %next.1931.lr.ph
    mov	w28, #1                         ; =0x1
    mov	w20, #1                         ; =0x1
    ldr	x19, [sp, #72]                  ; 8-byte Reload
    ldr	x21, [sp, #32]                  ; 8-byte Reload
    b	LBB15_44
LBB15_43:                               ; %bb.next_table
                                        ;   in Loop: Header=BB15_44 Depth=1
    add	x20, x20, #1
    cmp	x26, x20
    b.eq	LBB15_48
LBB15_44:                               ; %next.1931
                                        ; =>This Inner Loop Header: Depth=1
    mov	w8, #8328                       ; =0x2088
    add	x4, x22, x8
    mov	x0, x25
    mov	x1, x24
    mov	x2, x23
    mov	x3, x20
    bl	_asmx_elf_section
    cbz	x0, LBB15_27
; %bb.45:                               ; %next.1944
                                        ;   in Loop: Header=BB15_44 Depth=1
    ldr	x8, [x22, #8336]
    cmp	x8, #2
    b.ne	LBB15_43
; %bb.46:                               ; %next.1950
                                        ;   in Loop: Header=BB15_44 Depth=1
    mov	w8, #8248                       ; =0x2038
    add	x3, x22, x8
    mov	w8, #8328                       ; =0x2088
    add	x4, x22, x8
    mov	x0, x25
    mov	x1, x24
    mov	x2, x23
    mov	x5, x19
    mov	x6, x21
    mov	x7, x22
    bl	_native_data_symbols
    cbz	x0, LBB15_43
    b	LBB15_27
LBB15_47:
    mov	w28, #1                         ; =0x1
    ldr	x19, [sp, #72]                  ; 8-byte Reload
    b	LBB15_27
LBB15_48:
    ldr	x20, [sp, #40]                  ; 8-byte Reload
    b	LBB15_19
LBB15_49:                               ; %bb.emit
    ldr	x8, [sp, #32]                   ; 8-byte Reload
    ldr	x8, [x8]
    str	x8, [sp, #16]                   ; 8-byte Spill
    add	x19, x27, #8
    mov	x20, #-2                        ; =0xfffffffffffffffe
    mov	w28, #1                         ; =0x1
    b	LBB15_52
LBB15_50:                               ; %next.1888
                                        ;   in Loop: Header=BB15_52 Depth=1
    mov	w8, #8248                       ; =0x2038
    add	x2, x22, x8
    ldr	x0, [sp, #16]                   ; 8-byte Reload
    mov	x1, x25
    mov	x3, x28
    mov	x4, x22
    bl	_native_data_blob
    cbnz	x0, LBB15_25
LBB15_51:                               ; %bb.next_blob
                                        ;   in Loop: Header=BB15_52 Depth=1
    add	x28, x28, #1
    add	x19, x19, #8
    cmp	x26, x28
    b.eq	LBB15_42
LBB15_52:                               ; %next.1851
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x8, [sp, #72]                   ; 8-byte Reload
    ldrb	w21, [x8, x28]
    cbz	w21, LBB15_51
; %bb.53:                               ; %next.1856
                                        ;   in Loop: Header=BB15_52 Depth=1
    mov	w8, #8248                       ; =0x2038
    add	x4, x22, x8
    mov	x0, x25
    mov	x1, x24
    mov	x2, x23
    mov	x3, x28
    bl	_asmx_elf_section
    cbz	x0, LBB15_25
; %bb.54:                               ; %next.1869
                                        ;   in Loop: Header=BB15_52 Depth=1
    ldr	x8, [x22, #8264]
    cmp	w21, #2
    cinc	x9, x20, ne
    dup.2d	v0, x8
    fmov	d1, x9
    and.16b	v1, v0, v1
    ldp	q3, q2, [sp, #80]               ; 32-byte Folded Reload
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ldr	q4, [sp, #48]                   ; 16-byte Reload
    ushl.2d	v4, v0, v4
    ushr.2d	v0, v0, #8
    mov.d	v1[1], v0[1]
    uzp1.4s	v0, v4, v3
    uzp1.4s	v1, v1, v2
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22, #8264]
    ldr	x5, [x19]
    cbz	x5, LBB15_50
; %bb.55:                               ; %bb.emit_relocated
                                        ;   in Loop: Header=BB15_52 Depth=1
    and	w8, w8, w9
    and	x8, x8, #0x1
    str	x8, [sp]
    mov	x0, x25
    mov	x1, x24
    mov	x2, x23
    ldr	x3, [sp, #72]                   ; 8-byte Reload
    mov	x4, x28
    ldr	x6, [sp, #32]                   ; 8-byte Reload
    mov	x7, x22
    bl	_asmx_emit_native_relocated
    cbz	x0, LBB15_51
    b	LBB15_25
    .loh AdrpAdd	Lloh148, Lloh149
    .loh AdrpAdd	Lloh150, Lloh151
    .loh AdrpAdd	Lloh152, Lloh153
    .loh AdrpAdd	Lloh154, Lloh155
    .loh AdrpLdr	Lloh162, Lloh163
    .loh AdrpAdrp	Lloh160, Lloh162
    .loh AdrpLdr	Lloh160, Lloh161
    .loh AdrpAdrp	Lloh158, Lloh160
    .loh AdrpLdr	Lloh158, Lloh159
    .loh AdrpAdrp	Lloh156, Lloh158
    .loh AdrpLdr	Lloh156, Lloh157
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_native_data_sections           ; @native_data_sections
_native_data_sections:
    .asciz	".data\000\000\000\000.bss\000\000\000\000\000.rodata\000\000.sdata\000\000\000.sbss\000\000\000\000.srodata\000.tdata\000\000\000.tbss\000\000\000\000"

    .globl	_native_section_header          ; @native_section_header
_native_section_header:
    .asciz	"@asmx.data.#0 = private #s#c [#1 x i8] "

    .globl	_native_section_global          ; @native_section_global
_native_section_global:
    .asciz	"global"

    .globl	_native_section_const           ; @native_section_const
_native_section_const:
    .asciz	"constant"

    .globl	_native_section_open            ; @native_section_open
_native_section_open:
    .asciz	"c\""

    .globl	_native_section_close           ; @native_section_close
_native_section_close:
    .asciz	"\""

    .globl	_native_section_zero            ; @native_section_zero
_native_section_zero:
    .asciz	"zeroinitializer"

    .globl	_native_section_align           ; @native_section_align
_native_section_align:
    .asciz	", align #0\n"

    .globl	_native_section_hex             ; @native_section_hex
_native_section_hex:
    .ascii	"0123456789ABCDEF"

    .globl	_native_section_public          ; @native_section_public
_native_section_public:
    .space	1

    .globl	_native_section_local           ; @native_section_local
_native_section_local:
    .asciz	"private"

    .globl	_native_section_weak            ; @native_section_weak
_native_section_weak:
    .asciz	"weak"

    .globl	_native_section_hidden          ; @native_section_hidden
_native_section_hidden:
    .asciz	" hidden"

    .globl	_native_section_reserved        ; @native_section_reserved
_native_section_reserved:
    .asciz	"asmx.data."

    .globl	_native_section_relro           ; @native_section_relro
_native_section_relro:
    .asciz	".data.rel.ro"

    .globl	_native_thread_local            ; @native_thread_local
_native_thread_local:
    .asciz	"thread_local "

    .globl	_native_thread_alias            ; @native_thread_alias
_native_thread_alias:
    .asciz	" thread_local"

    .globl	_native_thread_intrinsic        ; @native_thread_intrinsic
_native_thread_intrinsic:
    .asciz	"declare ptr @llvm.threadlocal.address.p0(ptr)\n"

    .globl	_native_thread_target           ; @native_thread_target
_native_thread_target:
    .asciz	"-linux-"

    .globl	_native_alias_head              ; @native_alias_head
_native_alias_head:
    .asciz	"@#s = #b#c#d alias [#0 x i8], ptr getelementptr (i8, ptr @asmx.data."

    .globl	_native_alias_tail              ; @native_alias_tail
_native_alias_tail:
    .asciz	"#1, i64 #3)\n"

    .globl	_native_section_external        ; @native_section_external
_native_section_external:
    .asciz	"@#s = external global i8\n"

    .globl	_native_thread_external         ; @native_thread_external
_native_thread_external:
    .asciz	"@#s = external thread_local global i8\n"

    .globl	_native_data_text_section       ; @native_data_text_section
_native_data_text_section:
    .asciz	".text"

    .globl	_native_data_section_directive  ; @native_data_section_directive
_native_data_section_directive:
    .asciz	".section"

    .globl	_native_data_stack              ; @native_data_stack
_native_data_stack:
    .asciz	".note.GNU-stack"

    .globl	_native_data_stack_quoted       ; @native_data_stack_quoted
_native_data_stack_quoted:
    .asciz	"\".note.GNU-stack\""

    .globl	_native_data_a64_adr            ; @native_data_a64_adr
_native_data_a64_adr:
    .asciz	"adr"

    .globl	_native_data_rv_adr             ; @native_data_rv_adr
_native_data_rv_adr:
    .asciz	"lla"

    .globl	_native_data_address            ; @native_data_address
_native_data_address:
    .asciz	"    addr #b, #s\n"

    .globl	_native_data_adrp               ; @native_data_adrp
_native_data_adrp:
    .asciz	"adrp"

    .globl	_native_data_a64_add            ; @native_data_a64_add
_native_data_a64_add:
    .asciz	"add"

    .globl	_native_data_lo12               ; @native_data_lo12
_native_data_lo12:
    .asciz	"lo12"

    .globl	_native_data_got                ; @native_data_got
_native_data_got:
    .asciz	"got"

    .globl	_native_data_got_lo12           ; @native_data_got_lo12
_native_data_got_lo12:
    .asciz	"got_lo12"

    .globl	_native_data_ldr                ; @native_data_ldr
_native_data_ldr:
    .asciz	"ldr"

    .globl	_native_data_page_safe          ; @native_data_page_safe
_native_data_page_safe:
    .asciz	"add\000sub\000and\000orr\000eor\000mov\000mul\000lsl\000lsr\000asr\000"

    .globl	_native_data_a64_memory         ; @native_data_a64_memory
_native_data_a64_memory:
    .asciz	"ldr\000\000\000\000\000ldrb\000\000\001\000ldrh\000\000\002\000ldrsw\000\003\000str\000\000\000\b\000strb\000\000\t\000strh\000\000\n\000"

    .globl	_native_data_address_temp       ; @native_data_address_temp
_native_data_address_temp:
    .asciz	"    addr __asmx_page_address, #s\n"

    .globl	_native_data_page_kill          ; @native_data_page_kill
_native_data_page_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_native_data_page_load          ; @native_data_page_load
_native_data_page_load:
    .asciz	"    load#s #b, __asmx_page_address, 0\n"

    .globl	_native_data_page_store         ; @native_data_page_store
_native_data_page_store:
    .asciz	"    store#s __asmx_page_address, 0, #b\n"

    .globl	_native_data_width8             ; @native_data_width8
_native_data_width8:
    .asciz	"8"

    .globl	_native_data_width16            ; @native_data_width16
_native_data_width16:
    .asciz	"16"

    .globl	_native_data_width32            ; @native_data_width32
_native_data_width32:
    .asciz	"32"

    .globl	_native_data_signed32           ; @native_data_signed32
_native_data_signed32:
    .asciz	"32s"

    .globl	_native_data_width64            ; @native_data_width64
_native_data_width64:
    .asciz	"64"

    .globl	_native_data_directives         ; @native_data_directives
_native_data_directives:
    .asciz	".globl\000.global\000.local\000.hidden\000.weak\000.type\000.size\000.p2align\000.balign\000.align\000.byte\000.value\000.short\000.hword\000.word\000.long\000.quad\000.xword\000.dword\000.gpdword\000.2byte\000.4byte\000.8byte\000.zero\000.space\000.skip\000.ascii\000.asciz\000.string\000.ident\000.addrsig\000.addrsig_sym\000"

.subsections_via_symbols
