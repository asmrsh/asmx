    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_configure_vectors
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
    .globl	_asmx_configure_vectors
    .p2align	6
_asmx_configure_vectors:                ; @asmx_configure_vectors
    .cfi_startproc
; %bb.0:                                ; %entry
    ldrb	w8, [x1]
    cbz	w8, LBB0_11
; %bb.1:                                ; %next.6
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
    ldr	x19, [x0, #8]
    cbz	x19, LBB0_26
; %bb.2:                                ; %next.14
    mov	x22, x2
    ldrb	w23, [x1, #1]
    mov	x20, x0
    ldr	x21, [x0, #24]
Lloh0:
    adrp	x1, _transfer_linux@PAGE
Lloh1:
    add	x1, x1, _transfer_linux@PAGEOFF
    mov	x0, x19
    bl	_strstr
    cbz	x0, LBB0_26
; %bb.3:                                ; %next.22
Lloh2:
    adrp	x1, _transfer_x64@PAGE
Lloh3:
    add	x1, x1, _transfer_x64@PAGEOFF
    mov	x0, x19
    mov	w2, #7                          ; =0x7
    bl	_strncmp
    cbz	w0, LBB0_12
; %bb.4:                                ; %next.31
Lloh4:
    adrp	x1, _transfer_arm@PAGE
Lloh5:
    add	x1, x1, _transfer_arm@PAGEOFF
    mov	x0, x19
    mov	w2, #8                          ; =0x8
    bl	_strncmp
    cbz	w0, LBB0_16
; %bb.5:                                ; %next.40
Lloh6:
    adrp	x1, _transfer_riscv@PAGE
Lloh7:
    add	x1, x1, _transfer_riscv@PAGEOFF
    mov	x0, x19
    mov	w2, #8                          ; =0x8
    bl	_strncmp
    cbz	w0, LBB0_15
; %bb.6:                                ; %next.49
Lloh8:
    adrp	x1, _transfer_loong@PAGE
Lloh9:
    add	x1, x1, _transfer_loong@PAGEOFF
    mov	x0, x19
    mov	w2, #12                         ; =0xc
    bl	_strncmp
    cbz	w0, LBB0_15
; %bb.7:                                ; %next.58
    ldrb	w8, [x20, #104]
    cmp	w8, #1
    b.eq	LBB0_17
; %bb.8:                                ; %next.58
    cmp	w8, #2
    b.ne	LBB0_20
; %bb.9:                                ; %bb.n64
    cbnz	w23, LBB0_26
; %bb.10:                               ; %next.113
    mov	w0, #0                          ; =0x0
    ldrb	w8, [x19, #6]
    cmp	w8, #45
    cset	w8, eq
    strb	w8, [x22, #1]
    mov	w8, #3                          ; =0x3
    strb	w8, [x22]
    b	LBB0_27
LBB0_11:
    mov	w0, #0                          ; =0x0
    ret
LBB0_12:                                ; %bb.x64
    cbz	w23, LBB0_19
; %bb.13:                               ; %next.130
    cbnz	x21, LBB0_26
; %bb.14:                               ; %next.132
Lloh10:
    adrp	x0, _transfer_avx_cpu@PAGE
Lloh11:
    add	x0, x0, _transfer_avx_cpu@PAGEOFF
    b	LBB0_23
LBB0_15:                                ; %bb.integer
    mov	w0, #0                          ; =0x0
    mov	w8, #1                          ; =0x1
    strb	w8, [x22]
    mov	w8, #32                         ; =0x20
    strb	w8, [x22, #3]
    b	LBB0_27
LBB0_16:                                ; %bb.arm
    mov	w8, #16                         ; =0x10
    strb	w8, [x22, #3]
    b	LBB0_27
LBB0_17:                                ; %bb.powerpc
    mov	w8, #32                         ; =0x20
    strb	w8, [x22, #3]
Lloh12:
    adrp	x1, _transfer_power_le@PAGE
Lloh13:
    add	x1, x1, _transfer_power_le@PAGEOFF
    mov	x0, x19
    mov	w2, #12                         ; =0xc
    bl	_strncmp
    mov	w8, #2                          ; =0x2
    .p2align	6, , 4
; %bb.18:                               ; %bb.powerpc
    cmp	w0, #0
    csel	w8, wzr, w8, eq
    strb	w8, [x22]
    cbz	x21, LBB0_28
LBB0_19:
    mov	w0, #0                          ; =0x0
    b	LBB0_27
LBB0_20:                                ; %next.68
Lloh14:
    adrp	x1, _transfer_s390@PAGE
Lloh15:
    add	x1, x1, _transfer_s390@PAGEOFF
    mov	x0, x19
    mov	w2, #6                          ; =0x6
    bl	_strncmp
    mov	x8, x0
    mov	w0, #1                          ; =0x1
    cbnz	w8, LBB0_27
; %bb.21:                               ; %next.68
    cbnz	x21, LBB0_27
; %bb.22:                               ; %next.79
    mov	w8, #2                          ; =0x2
    strb	w8, [x22]
    mov	w8, #8                          ; =0x8
    strb	w8, [x22, #3]
Lloh16:
    adrp	x0, _transfer_s390_cpu@PAGE
Lloh17:
    add	x0, x0, _transfer_s390_cpu@PAGEOFF
LBB0_23:                                ; %bb.architecture
    mov	w1, #0                          ; =0x0
LBB0_24:                                ; %bb.architecture
    bl	_asmx_host_arch_flag
    mov	x8, x0
    cbz	x0, LBB0_26
; %bb.25:                               ; %next.139
    mov	w0, #0                          ; =0x0
    dup.2d	v0, x8
Lloh18:
    adrp	x8, lCPI0_0@PAGE
Lloh19:
    ldr	q1, [x8, lCPI0_0@PAGEOFF]
Lloh20:
    adrp	x8, lCPI0_1@PAGE
Lloh21:
    ldr	q2, [x8, lCPI0_1@PAGEOFF]
Lloh22:
    adrp	x8, lCPI0_2@PAGE
Lloh23:
    ldr	q3, [x8, lCPI0_2@PAGEOFF]
Lloh24:
    adrp	x8, lCPI0_3@PAGE
Lloh25:
    ldr	q4, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #88]
    b	LBB0_27
LBB0_26:
    mov	w0, #1                          ; =0x1
LBB0_27:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB0_28:                                ; %next.106
Lloh26:
    adrp	x0, _transfer_power_cpu@PAGE
Lloh27:
    add	x0, x0, _transfer_power_cpu@PAGEOFF
    mov	w1, #1                          ; =0x1
    b	LBB0_24
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdd	Lloh26, Lloh27
    .cfi_endproc
                                        ; -- End function
    .globl	_vector_transfer_type           ; -- Begin function vector_transfer_type
    .p2align	2
_vector_transfer_type:                  ; @vector_transfer_type
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x0, #12
    ccmp	x1, #1, #0, ls
    b.eq	LBB1_2
; %bb.1:                                ; %bb.native
    b	_asmx_llvm_type
LBB1_2:                                 ; %common.ret
Lloh28:
    adrp	x0, _transfer_i128@PAGE
Lloh29:
    add	x0, x0, _transfer_i128@PAGEOFF
    ret
    .loh AdrpAdd	Lloh28, Lloh29
    .cfi_endproc
                                        ; -- End function
    .globl	_vector_reverse_indices         ; -- Begin function vector_reverse_indices
    .p2align	2
_vector_reverse_indices:                ; @vector_reverse_indices
; %bb.0:                                ; %entry
    sub	x8, x0, #7
    cmp	x8, #11
    b.hi	LBB2_7
; %bb.1:                                ; %entry
Lloh30:
    adrp	x0, _transfer_reverse2@PAGE
Lloh31:
    add	x0, x0, _transfer_reverse2@PAGEOFF
Lloh32:
    adrp	x9, LJTI2_0@PAGE
Lloh33:
    add	x9, x9, LJTI2_0@PAGEOFF
    adr	x10, LBB2_2
    ldrb	w11, [x9, x8]
    add	x10, x10, x11, lsl #2
    br	x10
LBB2_2:                                 ; %bb.lanes4
Lloh34:
    adrp	x0, _transfer_reverse4@PAGE
Lloh35:
    add	x0, x0, _transfer_reverse4@PAGEOFF
    ret
LBB2_3:                                 ; %bb.lanes8
Lloh36:
    adrp	x0, _transfer_reverse8@PAGE
Lloh37:
    add	x0, x0, _transfer_reverse8@PAGEOFF
    ret
LBB2_4:                                 ; %bb.lanes16
Lloh38:
    adrp	x0, _transfer_reverse16@PAGE
Lloh39:
    add	x0, x0, _transfer_reverse16@PAGEOFF
    ret
LBB2_5:                                 ; %bb.lanes32
Lloh40:
    adrp	x0, _transfer_reverse32@PAGE
Lloh41:
    add	x0, x0, _transfer_reverse32@PAGEOFF
LBB2_6:                                 ; %common.ret
    ret
LBB2_7:                                 ; %bb.invalid
    mov	x0, #0                          ; =0x0
    ret
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .section	__TEXT,__const
LJTI2_0:
    .byte	(LBB2_4-LBB2_2)>>2
    .byte	(LBB2_3-LBB2_2)>>2
    .byte	(LBB2_2-LBB2_2)>>2
    .byte	(LBB2_6-LBB2_2)>>2
    .byte	(LBB2_2-LBB2_2)>>2
    .byte	(LBB2_6-LBB2_2)>>2
    .byte	(LBB2_5-LBB2_2)>>2
    .byte	(LBB2_4-LBB2_2)>>2
    .byte	(LBB2_3-LBB2_2)>>2
    .byte	(LBB2_2-LBB2_2)>>2
    .byte	(LBB2_3-LBB2_2)>>2
    .byte	(LBB2_2-LBB2_2)>>2
                                        ; -- End function
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_vector_transfer_width          ; -- Begin function vector_transfer_width
    .p2align	2
_vector_transfer_width:                 ; @vector_transfer_width
; %bb.0:                                ; %entry
    mov	w8, #128                        ; =0x80
    mov	w9, #256                        ; =0x100
    cmp	x0, #12
    csel	x0, x9, x8, hi
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_receive_vector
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
lCPI4_4:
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
    .globl	_asmx_receive_vector
    .p2align	2
_asmx_receive_vector:                   ; @asmx_receive_vector
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #240
    stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
    stp	x28, x27, [sp, #144]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #160]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #176]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #192]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #208]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #224]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 240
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
    mov	x19, x7
    mov	x20, x5
    mov	x21, x1
    mov	x26, x0
    ldr	x25, [sp, #240]
    ldrb	w28, [x6]
    cmp	w28, #3
    b.ne	LBB4_2
; %bb.1:                                ; %bb.n64_receive
    str	x25, [sp, #240]
    mov	x0, x26
    mov	x1, x21
    mov	x5, x20
    mov	x7, x19
    ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
    add	sp, sp, #240
    b	_asmx_receive_n64_vector
LBB4_2:                                 ; %next.202
    mov	x22, x3
    mov	x23, x6
    mov	x24, x2
    mov	x0, x21
    bl	_asmx_is_identifier
    cbz	x0, LBB4_25
; %bb.3:                                ; %next.207
    str	x25, [sp, #32]                  ; 8-byte Spill
    cmp	x26, #12
    ccmp	w28, #1, #0, ls
    b.eq	LBB4_5
; %bb.4:                                ; %bb.native.i
    mov	x0, x26
    bl	_asmx_llvm_type
    mov	x25, x0
    b	LBB4_6
LBB4_5:
Lloh42:
    adrp	x25, _transfer_i128@PAGE
Lloh43:
    add	x25, x25, _transfer_i128@PAGEOFF
LBB4_6:                                 ; %vector_transfer_type.exit
    mov	x8, x24
    mov	x9, x23
    mov	w10, #128                       ; =0x80
    mov	w11, #256                       ; =0x100
    cmp	x26, #12
    csel	x23, x11, x10, hi
    ldr	x10, [x20, #8]
    str	x10, [sp, #40]                  ; 8-byte Spill
    mov	w10, #12320                     ; =0x3020
    add	x24, x19, x10
    dup.2d	v0, x22
Lloh44:
    adrp	x10, lCPI4_0@PAGE
Lloh45:
    ldr	q4, [x10, lCPI4_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh46:
    adrp	x10, lCPI4_1@PAGE
Lloh47:
    ldr	q5, [x10, lCPI4_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh48:
    adrp	x10, lCPI4_2@PAGE
Lloh49:
    ldr	q6, [x10, lCPI4_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh50:
    adrp	x10, lCPI4_3@PAGE
Lloh51:
    ldr	q7, [x10, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    str	d8, [x19, #8192]
    cmp	x26, #13
    stp	q5, q4, [sp, #96]               ; 32-byte Folded Spill
    stp	q7, q6, [sp, #64]               ; 32-byte Folded Spill
    b.lo	LBB4_10
; %bb.7:                                ; %next.231
    ldrb	w9, [x9, #3]
    cbz	w9, LBB4_10
; %bb.8:                                ; %next.235
    dup.2d	v0, x25
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8208]
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w9
    str	d0, [x19, #8216]
Lloh52:
    adrp	x1, _transfer_load@PAGE
Lloh53:
    add	x1, x1, _transfer_load@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x27, x0
Lloh54:
    adrp	x1, _transfer_loaded@PAGE
Lloh55:
    add	x1, x1, _transfer_loaded@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x24
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldp	q7, q6, [sp, #64]               ; 32-byte Folded Reload
    ldp	q5, q4, [sp, #96]               ; 32-byte Folded Reload
    mov	x0, x27
    mov	x8, x24
    cmp	w28, #2
    b.eq	LBB4_11
LBB4_9:                                 ; %bb.order.bb.unpack_crit_edge
    dup.2d	v0, x25
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v9, v0
    mov	x24, x8
    b	LBB4_19
LBB4_10:
    mov	x0, x19
    cmp	w28, #2
    b.ne	LBB4_9
LBB4_11:                                ; %next.267
    sub	x10, x26, #7
    cmp	x10, #11
    b.hi	LBB4_17
; %bb.12:                               ; %next.267
Lloh56:
    adrp	x9, _transfer_reverse2@PAGE
Lloh57:
    add	x9, x9, _transfer_reverse2@PAGEOFF
Lloh58:
    adrp	x11, LJTI4_0@PAGE
Lloh59:
    add	x11, x11, LJTI4_0@PAGEOFF
    adr	x12, LBB4_13
    ldrb	w13, [x11, x10]
    add	x12, x12, x13, lsl #2
    br	x12
LBB4_13:                                ; %bb.lanes4.i
Lloh60:
    adrp	x9, _transfer_reverse4@PAGE
Lloh61:
    add	x9, x9, _transfer_reverse4@PAGEOFF
    b	LBB4_18
LBB4_14:                                ; %bb.lanes8.i
Lloh62:
    adrp	x9, _transfer_reverse8@PAGE
Lloh63:
    add	x9, x9, _transfer_reverse8@PAGEOFF
    b	LBB4_18
LBB4_15:                                ; %bb.lanes16.i
Lloh64:
    adrp	x9, _transfer_reverse16@PAGE
Lloh65:
    add	x9, x9, _transfer_reverse16@PAGEOFF
    b	LBB4_18
LBB4_16:                                ; %bb.lanes32.i
Lloh66:
    adrp	x9, _transfer_reverse32@PAGE
Lloh67:
    add	x9, x9, _transfer_reverse32@PAGEOFF
    b	LBB4_18
LBB4_17:                                ; %bb.invalid.i
    mov	x9, #0                          ; =0x0
LBB4_18:                                ; %vector_reverse_indices.exit
    dup.2d	v0, x25
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v9, v0
    str	d9, [x19, #8200]
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8208]
    dup.2d	v0, x9
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh68:
    adrp	x1, _transfer_shuffle@PAGE
Lloh69:
    add	x1, x1, _transfer_shuffle@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x25, x0
Lloh70:
    adrp	x1, _transfer_shuffled@PAGE
Lloh71:
    add	x1, x1, _transfer_shuffled@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x24
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldp	q7, q6, [sp, #64]               ; 32-byte Folded Reload
    ldp	q5, q4, [sp, #96]               ; 32-byte Folded Reload
    mov	x0, x25
LBB4_19:                                ; %bb.unpack
    str	d9, [x19, #8200]
    dup.2d	v0, x24
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8208]
    lsr	x8, x23, #8
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w23
    mov.b	v0[1], w8
    str	q0, [sp, #16]                   ; 16-byte Spill
    str	d0, [x19, #8216]
Lloh72:
    adrp	x1, _transfer_unpack@PAGE
Lloh73:
    add	x1, x1, _transfer_unpack@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #40]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB4_25
; %bb.20:                               ; %next.325
    mov	x27, #0                         ; =0x0
    mov	x28, #0                         ; =0x0
    mov	x8, x23
    mov	w23, #8224                      ; =0x2020
    lsr	x22, x8, #6
Lloh74:
    adrp	x8, lCPI4_4@PAGE
Lloh75:
    ldr	q0, [x8, lCPI4_4@PAGEOFF]
    str	q0, [sp]                        ; 16-byte Spill
Lloh76:
    adrp	x24, _transfer_slot@PAGE
Lloh77:
    add	x24, x24, _transfer_slot@PAGEOFF
Lloh78:
    adrp	x25, _transfer_extract@PAGE
Lloh79:
    add	x25, x25, _transfer_extract@PAGEOFF
Lloh80:
    adrp	x26, _transfer_save@PAGE
Lloh81:
    add	x26, x26, _transfer_save@PAGEOFF
LBB4_21:                                ; %bb.word
                                        ; =>This Inner Loop Header: Depth=1
    dup.2d	v0, x28
    ldp	q5, q1, [sp, #64]               ; 32-byte Folded Reload
    ushl.2d	v4, v0, v1
    ushl.2d	v3, v0, v5
    ldp	q5, q6, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v2, v0, v6
    ushl.2d	v1, v0, v5
    ldr	q0, [sp]                        ; 16-byte Reload
    tbl.16b	v0, { v1, v2, v3, v4 }, v0
    add	x8, x19, #2, lsl #12            ; =8192
    str	q0, [sp, #48]                   ; 16-byte Spill
    str	d0, [x8]
    add	x0, x19, x23
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x1, x24
    mov	x3, x21
    bl	_asmx_render
    add	x0, x19, x23
    mov	x1, x20
    ldr	x2, [sp, #32]                   ; 8-byte Reload
    bl	_asmx_write_register
    cbz	x0, LBB4_25
; %bb.22:                               ; %next.349
                                        ;   in Loop: Header=BB4_21 Depth=1
    str	d8, [x19, #8192]
    ldp	q0, q4, [sp, #48]               ; 32-byte Folded Reload
    str	d0, [x19, #8200]
    ldr	q0, [sp, #16]                   ; 16-byte Reload
    str	d0, [x19, #8208]
    dup.2d	v0, x27
    ldp	q2, q1, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldr	q3, [sp, #80]                   ; 16-byte Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x1, x25
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x23
    mov	x1, x26
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #40]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB4_25
; %bb.23:                               ; %next.391
                                        ;   in Loop: Header=BB4_21 Depth=1
    add	x28, x28, #1
    add	x27, x27, #64
    cmp	x22, x28
    b.ne	LBB4_21
; %bb.24:
    mov	w0, #0                          ; =0x0
    b	LBB4_26
LBB4_25:
    mov	w0, #1                          ; =0x1
LBB4_26:                                ; %common.ret
    ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
    add	sp, sp, #240
    ret
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdrp	Lloh44, Lloh46
    .loh AdrpLdr	Lloh44, Lloh45
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpLdr	Lloh74, Lloh75
    .cfi_endproc
    .section	__TEXT,__const
LJTI4_0:
    .byte	(LBB4_15-LBB4_13)>>2
    .byte	(LBB4_14-LBB4_13)>>2
    .byte	(LBB4_13-LBB4_13)>>2
    .byte	(LBB4_18-LBB4_13)>>2
    .byte	(LBB4_13-LBB4_13)>>2
    .byte	(LBB4_18-LBB4_13)>>2
    .byte	(LBB4_16-LBB4_13)>>2
    .byte	(LBB4_15-LBB4_13)>>2
    .byte	(LBB4_14-LBB4_13)>>2
    .byte	(LBB4_13-LBB4_13)>>2
    .byte	(LBB4_14-LBB4_13)>>2
    .byte	(LBB4_13-LBB4_13)>>2
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_send_vector
lCPI5_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI5_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI5_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI5_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI5_4:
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
    .globl	_asmx_send_vector
    .p2align	2
_asmx_send_vector:                      ; @asmx_send_vector
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #272
    stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
    stp	x28, x27, [sp, #176]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #192]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #208]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #224]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #240]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #256]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 272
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
    mov	x23, x6
    mov	x19, x5
    mov	x24, x3
    mov	x25, x1
    mov	x22, x0
    ldrb	w21, [x4]
    cmp	w21, #3
    b.ne	LBB5_2
; %bb.1:                                ; %bb.n64_send
    mov	x0, x22
    mov	x1, x25
    mov	x3, x24
    mov	x5, x19
    mov	x6, x23
    ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
    add	sp, sp, #272
    b	_asmx_send_n64_vector
LBB5_2:                                 ; %next.434
    mov	x20, x2
    mov	x0, x25
    bl	_asmx_is_identifier
    cbz	x0, LBB5_7
; %bb.3:                                ; %next.439
    cmp	x22, #12
    ccmp	w21, #1, #0, ls
    b.eq	LBB5_5
; %bb.4:                                ; %bb.native.i
    mov	x0, x22
    bl	_asmx_llvm_type
    str	x0, [sp, #24]                   ; 8-byte Spill
    b	LBB5_6
LBB5_5:
Lloh82:
    adrp	x8, _transfer_i128@PAGE
Lloh83:
    add	x8, x8, _transfer_i128@PAGEOFF
    str	x8, [sp, #24]                   ; 8-byte Spill
LBB5_6:                                 ; %vector_transfer_type.exit
    mov	w8, #128                        ; =0x80
    mov	w9, #256                        ; =0x100
    cmp	x22, #12
    csel	x28, x9, x8, hi
    ldr	x8, [x24, #8]
    str	x8, [sp, #72]                   ; 8-byte Spill
    mov	w27, #8224                      ; =0x2020
    mov	w26, #12320                     ; =0x3020
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #8192]
Lloh84:
    adrp	x1, _transfer_slot@PAGE
Lloh85:
    add	x1, x1, _transfer_slot@PAGEOFF
    add	x0, x19, x27
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x25
    bl	_asmx_render
    add	x0, x19, x27
    add	x1, x19, x26
    mov	x2, x24
    mov	x3, x23
    bl	_asmx_read_operand
    cbz	w0, LBB5_9
LBB5_7:
    mov	w0, #1                          ; =0x1
LBB5_8:                                 ; %common.ret
    ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
    add	sp, sp, #272
    ret
LBB5_9:                                 ; %next.481.peel
    dup.2d	v0, x20
Lloh86:
    adrp	x8, lCPI5_0@PAGE
Lloh87:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    str	q1, [sp, #144]                  ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh88:
    adrp	x8, lCPI5_1@PAGE
Lloh89:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    str	q2, [sp, #128]                  ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh90:
    adrp	x8, lCPI5_2@PAGE
Lloh91:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    str	q3, [sp, #112]                  ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh92:
    adrp	x8, lCPI5_3@PAGE
Lloh93:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    str	q4, [sp, #96]                   ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    lsr	x8, x28, #8
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], w28
    mov.b	v1[1], w8
    xtn.8b	v8, v0
    str	d8, [x19, #8192]
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #8200]
    str	q1, [sp, #48]                   ; 16-byte Spill
    str	d1, [x19, #8208]
    str	d0, [x19, #8216]
Lloh94:
    adrp	x1, _transfer_place@PAGE
Lloh95:
    add	x1, x1, _transfer_place@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	w8, #12320                      ; =0x3020
    add	x3, x19, x8
    mov	x0, x19
    bl	_asmx_render
    movi.2d	v0, #0xffffffffffffffff
    str	d0, [x19, #8216]
Lloh96:
    adrp	x1, _transfer_first@PAGE
Lloh97:
    add	x1, x1, _transfer_first@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #72]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_7
; %bb.10:                               ; %bb.word.preheader
    str	x28, [sp, #16]                  ; 8-byte Spill
    lsr	x26, x28, #6
    mov	w28, #1                         ; =0x1
    mov	w20, #64                        ; =0x40
Lloh98:
    adrp	x8, lCPI5_4@PAGE
Lloh99:
    ldr	q0, [x8, lCPI5_4@PAGEOFF]
    str	q0, [sp, #32]                   ; 16-byte Spill
LBB5_11:                                ; %bb.word
                                        ; =>This Inner Loop Header: Depth=1
    dup.2d	v0, x28
    ldp	q5, q1, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v4, v0, v1
    ushl.2d	v3, v0, v5
    ldp	q5, q6, [sp, #128]              ; 32-byte Folded Reload
    ushl.2d	v2, v0, v6
    ushl.2d	v1, v0, v5
    ldr	q0, [sp, #32]                   ; 16-byte Reload
    tbl.16b	v0, { v1, v2, v3, v4 }, v0
    add	x8, x19, #2, lsl #12            ; =8192
    str	q0, [sp, #80]                   ; 16-byte Spill
    str	d0, [x8]
    add	x0, x19, x27
    add	x2, x19, #2, lsl #12            ; =8192
Lloh100:
    adrp	x1, _transfer_slot@PAGE
Lloh101:
    add	x1, x1, _transfer_slot@PAGEOFF
    mov	x3, x25
    bl	_asmx_render
    add	x0, x19, x27
    mov	w27, #12320                     ; =0x3020
    add	x1, x19, x27
    mov	x2, x24
    mov	x3, x23
    bl	_asmx_read_operand
    cbnz	w0, LBB5_7
; %bb.12:                               ; %next.481
                                        ;   in Loop: Header=BB5_11 Depth=1
    str	d8, [x19, #8192]
    ldp	q0, q4, [sp, #80]               ; 32-byte Folded Reload
    str	d0, [x19, #8200]
    ldr	q0, [sp, #48]                   ; 16-byte Reload
    str	d0, [x19, #8208]
    dup.2d	v0, x20
    ldp	q2, q1, [sp, #128]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldr	q3, [sp, #112]                  ; 16-byte Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x27
    mov	x0, x19
Lloh102:
    adrp	x1, _transfer_place@PAGE
Lloh103:
    add	x1, x1, _transfer_place@PAGEOFF
    bl	_asmx_render
    sub	x28, x28, #1
    dup.2d	v0, x28
    ldp	q2, q1, [sp, #128]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #96]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
    add	x2, x19, #2, lsl #12            ; =8192
Lloh104:
    adrp	x1, _transfer_merge@PAGE
Lloh105:
    add	x1, x1, _transfer_merge@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    ldr	x1, [sp, #72]                   ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_7
; %bb.13:                               ; %next.533
                                        ;   in Loop: Header=BB5_11 Depth=1
    add	x20, x20, #64
    add	x28, x28, #2
    cmp	x28, x26
    mov	w27, #8224                      ; =0x2020
    b.ne	LBB5_11
; %bb.14:                               ; %next.540
    str	d8, [x19, #8192]
    ldr	q0, [sp, #48]                   ; 16-byte Reload
    str	d0, [x19, #8200]
    mov	w8, #-1                         ; =0xffffffff
    ldp	x9, x23, [sp, #16]              ; 16-byte Folded Reload
    add	x8, x8, x9, lsr #6
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w8
    str	d0, [x19, #8208]
Lloh106:
    adrp	x8, _transfer_out@PAGE
Lloh107:
    add	x8, x8, _transfer_out@PAGEOFF
Lloh108:
    adrp	x9, _transfer_out_raw@PAGE
Lloh109:
    add	x9, x9, _transfer_out_raw@PAGEOFF
    cmp	w21, #2
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x23
    bl	_asmx_render
    cmp	w21, #2
    ldr	x20, [sp, #72]                  ; 8-byte Reload
    b.ne	LBB5_23
; %bb.15:                               ; %next.570
    sub	x9, x22, #7
    cmp	x9, #11
    b.hi	LBB5_21
; %bb.16:                               ; %next.570
Lloh110:
    adrp	x8, _transfer_reverse2@PAGE
Lloh111:
    add	x8, x8, _transfer_reverse2@PAGEOFF
Lloh112:
    adrp	x10, LJTI5_0@PAGE
Lloh113:
    add	x10, x10, LJTI5_0@PAGEOFF
    adr	x11, LBB5_17
    ldrb	w12, [x10, x9]
    add	x11, x11, x12, lsl #2
    ldp	q5, q4, [sp, #128]              ; 32-byte Folded Reload
    ldp	q7, q6, [sp, #96]               ; 32-byte Folded Reload
    br	x11
LBB5_17:                                ; %bb.lanes4.i
Lloh114:
    adrp	x8, _transfer_reverse4@PAGE
Lloh115:
    add	x8, x8, _transfer_reverse4@PAGEOFF
    b	LBB5_22
LBB5_18:                                ; %bb.lanes8.i
Lloh116:
    adrp	x8, _transfer_reverse8@PAGE
Lloh117:
    add	x8, x8, _transfer_reverse8@PAGEOFF
    b	LBB5_22
LBB5_19:                                ; %bb.lanes16.i
Lloh118:
    adrp	x8, _transfer_reverse16@PAGE
Lloh119:
    add	x8, x8, _transfer_reverse16@PAGEOFF
    b	LBB5_22
LBB5_20:                                ; %bb.lanes32.i
Lloh120:
    adrp	x8, _transfer_reverse32@PAGE
Lloh121:
    add	x8, x8, _transfer_reverse32@PAGEOFF
    b	LBB5_22
LBB5_21:                                ; %bb.invalid.i
    mov	x8, #0                          ; =0x0
    ldp	q5, q4, [sp, #128]              ; 32-byte Folded Reload
    ldp	q7, q6, [sp, #96]               ; 32-byte Folded Reload
LBB5_22:                                ; %vector_reverse_indices.exit
    dup.2d	v0, x23
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8208]
Lloh122:
    adrp	x1, _transfer_out_shuffle@PAGE
Lloh123:
    add	x1, x1, _transfer_out_shuffle@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB5_23:                                ; %bb.complete
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB5_8
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpLdr	Lloh92, Lloh93
    .loh AdrpAdrp	Lloh90, Lloh92
    .loh AdrpLdr	Lloh90, Lloh91
    .loh AdrpAdrp	Lloh88, Lloh90
    .loh AdrpLdr	Lloh88, Lloh89
    .loh AdrpAdrp	Lloh86, Lloh88
    .loh AdrpLdr	Lloh86, Lloh87
    .loh AdrpLdr	Lloh98, Lloh99
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh122, Lloh123
    .cfi_endproc
    .section	__TEXT,__const
LJTI5_0:
    .byte	(LBB5_19-LBB5_17)>>2
    .byte	(LBB5_18-LBB5_17)>>2
    .byte	(LBB5_17-LBB5_17)>>2
    .byte	(LBB5_22-LBB5_17)>>2
    .byte	(LBB5_17-LBB5_17)>>2
    .byte	(LBB5_22-LBB5_17)>>2
    .byte	(LBB5_20-LBB5_17)>>2
    .byte	(LBB5_19-LBB5_17)>>2
    .byte	(LBB5_18-LBB5_17)>>2
    .byte	(LBB5_17-LBB5_17)>>2
    .byte	(LBB5_18-LBB5_17)>>2
    .byte	(LBB5_17-LBB5_17)>>2
                                        ; -- End function
    .globl	_transfer_i128                  ; @transfer_i128
_transfer_i128:
    .asciz	"i128"

    .globl	_transfer_linux                 ; @transfer_linux
_transfer_linux:
    .asciz	"linux-"

    .globl	_transfer_x64                   ; @transfer_x64
_transfer_x64:
    .asciz	"x86_64-"

    .globl	_transfer_arm                   ; @transfer_arm
_transfer_arm:
    .asciz	"aarch64-"

    .globl	_transfer_riscv                 ; @transfer_riscv
_transfer_riscv:
    .asciz	"riscv64-"

    .globl	_transfer_loong                 ; @transfer_loong
_transfer_loong:
    .asciz	"loongarch64-"

    .globl	_transfer_s390                  ; @transfer_s390
_transfer_s390:
    .asciz	"s390x-"

    .globl	_transfer_power_le              ; @transfer_power_le
_transfer_power_le:
    .asciz	"powerpc64le-"

    .globl	_transfer_avx_cpu               ; @transfer_avx_cpu
_transfer_avx_cpu:
    .asciz	"haswell"

    .globl	_transfer_s390_cpu              ; @transfer_s390_cpu
_transfer_s390_cpu:
    .asciz	"z13"

    .globl	_transfer_power_cpu             ; @transfer_power_cpu
_transfer_power_cpu:
    .asciz	"pwr8"

    .globl	_transfer_reverse2              ; @transfer_reverse2
_transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	_transfer_reverse4              ; @transfer_reverse4
_transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_reverse8              ; @transfer_reverse8
_transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_reverse16             ; @transfer_reverse16
_transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_reverse32             ; @transfer_reverse32
_transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_slot                  ; @transfer_slot
_transfer_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	_transfer_load                  ; @transfer_load
_transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"

    .globl	_transfer_loaded                ; @transfer_loaded
_transfer_loaded:
    .asciz	"%vecload.#0"

    .globl	_transfer_shuffle               ; @transfer_shuffle
_transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"

    .globl	_transfer_shuffled              ; @transfer_shuffled
_transfer_shuffled:
    .asciz	"%vecrev.#0"

    .globl	_transfer_unpack                ; @transfer_unpack
_transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"

    .globl	_transfer_extract               ; @transfer_extract
_transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"

    .globl	_transfer_save                  ; @transfer_save
_transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"

    .globl	_transfer_place                 ; @transfer_place
_transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"

    .globl	_transfer_first                 ; @transfer_first
_transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"

    .globl	_transfer_merge                 ; @transfer_merge
_transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"

    .globl	_transfer_out                   ; @transfer_out
_transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	_transfer_out_raw               ; @transfer_out_raw
_transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	_transfer_out_shuffle           ; @transfer_out_shuffle
_transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"

.subsections_via_symbols
