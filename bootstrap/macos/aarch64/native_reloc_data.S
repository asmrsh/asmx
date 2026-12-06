    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function native_reloc_target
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
    .globl	_native_reloc_target
    .p2align	2
_native_reloc_target:                   ; @native_reloc_target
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
    ldr	x8, [x0, #136]
    ldr	x22, [x8, #8]
    cbz	x22, LBB0_12
; %bb.1:                                ; %next.8
    mov	x21, x2
    mov	x20, x1
    mov	x19, x0
Lloh0:
    adrp	x1, _reloc_x32@PAGE
Lloh1:
    add	x1, x1, _reloc_x32@PAGEOFF
    mov	x0, x22
    bl	_strstr
    cbnz	x0, LBB0_3
; %bb.2:                                ; %next.18
Lloh2:
    adrp	x1, _reloc_ilp32@PAGE
Lloh3:
    add	x1, x1, _reloc_ilp32@PAGEOFF
    mov	x0, x22
    bl	_strstr
    cbz	x0, LBB0_4
LBB0_3:                                 ; %bb.incompatible
    mov	x0, #0                          ; =0x0
Lloh4:
    adrp	x8, _reloc_wrong_target32_be@PAGE
Lloh5:
    add	x8, x8, _reloc_wrong_target32_be@PAGEOFF
Lloh6:
    adrp	x9, _reloc_wrong_target32_le@PAGE
Lloh7:
    add	x9, x9, _reloc_wrong_target32_le@PAGEOFF
Lloh8:
    adrp	x10, _reloc_wrong_target_be@PAGE
Lloh9:
    add	x10, x10, _reloc_wrong_target_be@PAGEOFF
Lloh10:
    adrp	x11, _reloc_wrong_target@PAGE
Lloh11:
    add	x11, x11, _reloc_wrong_target@PAGEOFF
    cmp	x21, #0
    csel	x8, x9, x8, eq
    csel	x9, x11, x10, eq
    cmp	x20, #8
    csel	x8, x9, x8, eq
    dup.2d	v0, x8
Lloh12:
    adrp	x8, lCPI0_0@PAGE
Lloh13:
    ldr	q1, [x8, lCPI0_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh14:
    adrp	x8, lCPI0_1@PAGE
Lloh15:
    ldr	q2, [x8, lCPI0_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh16:
    adrp	x8, lCPI0_2@PAGE
Lloh17:
    ldr	q3, [x8, lCPI0_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh18:
    adrp	x8, lCPI0_3@PAGE
Lloh19:
    ldr	q4, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #152]
    b	LBB0_13
LBB0_4:                                 ; %next.26
Lloh20:
    adrp	x8, _reloc_targets32_be@PAGE
Lloh21:
    add	x8, x8, _reloc_targets32_be@PAGEOFF
Lloh22:
    adrp	x9, _reloc_targets32_le@PAGE
Lloh23:
    add	x9, x9, _reloc_targets32_le@PAGEOFF
    cmp	x21, #0
    csel	x8, x9, x8, eq
Lloh24:
    adrp	x9, _reloc_targets64_be@PAGE
Lloh25:
    add	x9, x9, _reloc_targets64_be@PAGEOFF
Lloh26:
    adrp	x10, _reloc_targets64_le@PAGE
Lloh27:
    add	x10, x10, _reloc_targets64_le@PAGEOFF
    csel	x9, x10, x9, eq
    cmp	x20, #8
    csel	x23, x9, x8, eq
    ldrb	w8, [x23]
    cbnz	w8, LBB0_10
LBB0_5:                                 ; %next.75.preheader
Lloh28:
    adrp	x23, _reloc_other_targets@PAGE
Lloh29:
    add	x23, x23, _reloc_other_targets@PAGEOFF
LBB0_6:                                 ; %next.75
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	_strlen
    mov	x24, x0
    mov	x0, x22
    mov	x1, x23
    mov	x2, x24
    bl	_strncmp
    cbz	w0, LBB0_3
; %bb.7:                                ; %next.87
                                        ;   in Loop: Header=BB0_6 Depth=1
    add	x23, x23, x24
    ldrb	w8, [x23, #1]!
    cbnz	w8, LBB0_6
; %bb.8:
    mov	x0, #0                          ; =0x0
    b	LBB0_13
LBB0_9:                                 ; %bb.advance
                                        ;   in Loop: Header=BB0_10 Depth=1
    add	x23, x23, x24
    ldrb	w8, [x23, #1]!
    cbz	w8, LBB0_5
LBB0_10:                                ; %next.46
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	_strlen
    mov	x24, x0
    mov	x0, x22
    mov	x1, x23
    mov	x2, x24
    bl	_strncmp
    cbnz	w0, LBB0_9
; %bb.11:                               ; %next.58
                                        ;   in Loop: Header=BB0_10 Depth=1
    ldrb	w8, [x22, x24]
    cmp	w8, #45
    b.ne	LBB0_9
LBB0_12:
    mov	w0, #1                          ; =0x1
LBB0_13:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh28, Lloh29
    .cfi_endproc
                                        ; -- End function
    .globl	_native_reloc_write             ; -- Begin function native_reloc_write
    .p2align	2
_native_reloc_write:                    ; @native_reloc_write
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
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function native_reloc_symbol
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
    .globl	_native_reloc_symbol
    .p2align	2
_native_reloc_symbol:                   ; @native_reloc_symbol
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
    mov	w8, #12                         ; =0xc
    mov	w9, #4                          ; =0x4
    cmp	x7, #8
    csel	x8, x9, x8, eq
    ldrb	w8, [x8, x0]
    and	w25, w8, #0xf
    cmp	w25, #6
    b.eq	LBB2_15
; %bb.1:                                ; %next.146
    mov	x22, x4
    mov	x21, x1
    mov	x20, x2
    mov	x27, x3
    mov	x26, x5
    mov	x24, x6
    ldr	x19, [sp, #96]
    mov	w8, #14                         ; =0xe
    mov	w9, #6                          ; =0x6
    mov	x28, x7
    cmp	x7, #8
    csel	x1, x9, x8, eq
    mov	x23, x0
    mov	w2, #2                          ; =0x2
    mov	x3, x19
    bl	_asmx_elf_word
    cmp	x0, x22
    b.hs	LBB2_15
; %bb.2:                                ; %next.161
    cmp	w25, #3
    b.ne	LBB2_5
; %bb.3:                                ; %bb.anonymous
    ldrb	w8, [x0, x27]
    cmp	w8, #0
    ccmp	w8, #3, #4, ne
    b.eq	LBB2_15
; %bb.4:                                ; %next.249
    ldr	x20, [x24, #24]!
    mov	x21, x0
    mov	x0, x23
    mov	x1, x28
    mov	x2, x28
    mov	x3, x19
    bl	_asmx_elf_word
    mov	x8, x24
    dup.2d	v0, x21
    add	x19, x0, x20
Lloh30:
    adrp	x9, lCPI2_0@PAGE
Lloh31:
    ldr	q1, [x9, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh32:
    adrp	x9, lCPI2_1@PAGE
Lloh33:
    ldr	q2, [x9, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh34:
    adrp	x9, lCPI2_2@PAGE
Lloh35:
    ldr	q3, [x9, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh36:
    adrp	x9, lCPI2_3@PAGE
Lloh37:
    ldr	q4, [x9, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    stur	d0, [x24, #-8]
    b	LBB2_19
LBB2_5:                                 ; %next.165
    mov	x22, x0
    mov	x0, x23
    mov	x1, #0                          ; =0x0
    mov	w2, #4                          ; =0x4
    mov	x3, x19
    bl	_asmx_elf_word
    cbz	x0, LBB2_15
; %bb.6:                                ; %next.174
    mov	x2, x0
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_elf_string
    cbz	x0, LBB2_15
; %bb.7:                                ; %next.183
    mov	x19, x0
    bl	_asmx_is_data_name
    cbz	x0, LBB2_15
; %bb.8:                                ; %next.188
    cbz	x22, LBB2_12
; %bb.9:                                ; %next.190
    ldrb	w8, [x22, x27]
    cmp	w8, #3
    b.eq	LBB2_15
; %bb.10:                               ; %next.190
    cbnz	w8, LBB2_17
; %bb.11:                               ; %next.195
    ldr	x1, [x26, #144]
    mov	x0, x19
    bl	_asmx_get_native_signature
    cbnz	x0, LBB2_14
    b	LBB2_15
LBB2_12:                                ; %bb.external
    ldr	x20, [x26, #144]
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_find_native_external_data
    mov	x8, x24
    cbnz	x0, LBB2_18
; %bb.13:                               ; %next.217
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_get_native_signature
    cbz	x0, LBB2_15
LBB2_14:                                ; %next.204
    mov	x8, x24
    ldr	x9, [x24, #24]
    cbz	x9, LBB2_18
LBB2_15:
    mov	w0, #1                          ; =0x1
LBB2_16:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB2_17:                                ; %next.232
    cmp	w25, #1
    mov	x8, x24
    b.hi	LBB2_15
LBB2_18:                                ; %bb.named
    add	x8, x8, #8
LBB2_19:                                ; %common.ret.sink.split
    mov	x0, #0                          ; =0x0
    dup.2d	v0, x19
Lloh38:
    adrp	x9, lCPI2_0@PAGE
Lloh39:
    ldr	q1, [x9, lCPI2_0@PAGEOFF]
Lloh40:
    adrp	x9, lCPI2_1@PAGE
Lloh41:
    ldr	q2, [x9, lCPI2_1@PAGEOFF]
Lloh42:
    adrp	x9, lCPI2_2@PAGE
Lloh43:
    ldr	q3, [x9, lCPI2_2@PAGEOFF]
Lloh44:
    adrp	x9, lCPI2_3@PAGE
Lloh45:
    ldr	q4, [x9, lCPI2_3@PAGEOFF]
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8]
    b	LBB2_16
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpLdr	Lloh44, Lloh45
    .loh AdrpAdrp	Lloh42, Lloh44
    .loh AdrpLdr	Lloh42, Lloh43
    .loh AdrpAdrp	Lloh40, Lloh42
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function native_reloc_unpack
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
    .globl	_native_reloc_unpack
    .p2align	2
_native_reloc_unpack:                   ; @native_reloc_unpack
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #304
    stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 304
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
    stp	x4, x6, [sp, #192]              ; 16-byte Folded Spill
    stp	x2, x3, [sp, #176]              ; 16-byte Folded Spill
    ldr	x24, [x1, #120]
    mov	w8, #16                         ; =0x10
    mov	w9, #24                         ; =0x18
    cmp	x7, #8
    csel	x20, x9, x8, eq
    mov	w8, #255                        ; =0xff
    mov	w9, #-1                         ; =0xffffffff
    csel	x10, x9, x8, eq
    mov	w8, #8                          ; =0x8
    mov	w9, #32                         ; =0x20
    csel	x8, x9, x8, eq
    stp	x8, x10, [sp, #16]              ; 16-byte Folded Spill
    cbz	x24, LBB3_13
; %bb.1:                                ; %next.339.lr.ph
    mov	x19, x7
    mov	x21, x5
    mov	x23, #0                         ; =0x0
    ldp	x26, x10, [sp, #304]
    ldp	x8, x9, [x1, #192]
    stp	x9, x10, [sp, #160]             ; 16-byte Folded Spill
    add	x8, x8, x0
    stp	x8, x0, [sp, #144]              ; 16-byte Folded Spill
    ldp	x9, x8, [x1, #272]
    stp	x8, x9, [sp, #128]              ; 16-byte Folded Spill
    ldr	x27, [x1, #152]
    ldr	x8, [x1, #112]
    add	x28, x8, x0
    ldp	x8, x25, [x1, #32]
    add	x8, x8, x0
    str	x8, [sp, #120]                  ; 8-byte Spill
Lloh46:
    adrp	x8, lCPI3_0@PAGE
Lloh47:
    ldr	q0, [x8, lCPI3_0@PAGEOFF]
    str	q0, [sp, #96]                   ; 16-byte Spill
Lloh48:
    adrp	x8, lCPI3_1@PAGE
Lloh49:
    ldr	q0, [x8, lCPI3_1@PAGEOFF]
    str	q0, [sp, #80]                   ; 16-byte Spill
Lloh50:
    adrp	x8, lCPI3_2@PAGE
Lloh51:
    ldr	q0, [x8, lCPI3_2@PAGEOFF]
    str	q0, [sp, #64]                   ; 16-byte Spill
Lloh52:
    adrp	x8, lCPI3_3@PAGE
Lloh53:
    ldr	q0, [x8, lCPI3_3@PAGEOFF]
    str	q0, [sp, #48]                   ; 16-byte Spill
    lsl	x9, x7, #1
    ldr	x8, [x1, #88]
    stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
LBB3_2:                                 ; %next.339
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x28
    mov	x1, #0                          ; =0x0
    mov	x2, x19
    mov	x3, x26
    bl	_asmx_elf_word
    cmp	x0, x23
    b.lo	LBB3_14
; %bb.3:                                ; %next.339
                                        ;   in Loop: Header=BB3_2 Depth=1
    mov	x22, x0
    cmp	x25, x0
    b.lo	LBB3_14
; %bb.4:                                ; %next.339
                                        ;   in Loop: Header=BB3_2 Depth=1
    sub	x8, x25, x22
    cmp	x8, x19
    mov	w0, #1                          ; =0x1
    b.lo	LBB3_15
; %bb.5:                                ; %next.365
                                        ;   in Loop: Header=BB3_2 Depth=1
    ldr	x8, [sp, #168]                  ; 8-byte Reload
    cbz	x8, LBB3_7
; %bb.6:                                ; %bb.reversed_info
                                        ;   in Loop: Header=BB3_2 Depth=1
    mov	x0, x28
    mov	w1, #8                          ; =0x8
    mov	w2, #4                          ; =0x4
    mov	x3, #0                          ; =0x0
    bl	_asmx_elf_word
    mov	x23, x0
    mov	x0, x28
    mov	w1, #12                         ; =0xc
    mov	w2, #4                          ; =0x4
    mov	w3, #1                          ; =0x1
    bl	_asmx_elf_word
    b	LBB3_8
LBB3_7:                                 ; %next.367
                                        ;   in Loop: Header=BB3_2 Depth=1
    mov	x0, x28
    mov	x1, x19
    mov	x2, x19
    mov	x3, x26
    bl	_asmx_elf_word
    mov	x8, x0
    ldp	x9, x10, [sp, #16]              ; 16-byte Folded Reload
    and	x0, x0, x10
    lsr	x23, x8, x9
LBB3_8:                                 ; %bb.validate
                                        ;   in Loop: Header=BB3_2 Depth=1
    ldr	x8, [sp, #200]                  ; 8-byte Reload
    cmp	x0, x8
    b.ne	LBB3_14
; %bb.9:                                ; %next.399
                                        ;   in Loop: Header=BB3_2 Depth=1
    mul	x23, x23, x20
    ldr	x8, [sp, #160]                  ; 8-byte Reload
    mov	w0, #1                          ; =0x1
    subs	x8, x8, x23
    b.ls	LBB3_15
; %bb.10:                               ; %next.399
                                        ;   in Loop: Header=BB3_2 Depth=1
    cmp	x8, x20
    b.lo	LBB3_15
; %bb.11:                               ; %next.415
                                        ;   in Loop: Header=BB3_2 Depth=1
    ldr	x8, [sp, #32]                   ; 8-byte Reload
    cmp	x8, #9
    ldr	x8, [sp, #120]                  ; 8-byte Reload
    csel	x0, x8, x28, eq
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    csel	x1, x22, x8, eq
    mov	x2, x19
    mov	x3, x26
    bl	_asmx_elf_word
    sxtw	x8, w0
    dup.2d	v0, x22
    ldp	q5, q4, [sp, #80]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21]
    cmp	x19, #8
    csel	x8, x0, x8, eq
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #24]
    str	x26, [sp]
    ldp	x9, x8, [sp, #144]              ; 16-byte Folded Reload
    add	x0, x9, x23
    ldp	x2, x9, [sp, #128]              ; 16-byte Folded Reload
    add	x1, x9, x8
    ldp	x4, x3, [sp, #176]              ; 16-byte Folded Reload
    ldr	x5, [sp, #192]                  ; 8-byte Reload
    mov	x6, x21
    mov	x7, x19
    bl	_native_reloc_symbol
    cbnz	x0, LBB3_14
; %bb.12:                               ; %next.468
                                        ;   in Loop: Header=BB3_2 Depth=1
    add	x23, x22, x19
    add	x28, x28, x27
    add	x21, x21, #32
    subs	x24, x24, x27
    b.ne	LBB3_2
LBB3_13:
    mov	x0, #0                          ; =0x0
    b	LBB3_15
LBB3_14:
    mov	w0, #1                          ; =0x1
LBB3_15:                                ; %common.ret
    ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
    add	sp, sp, #304
    ret
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function native_reloc_list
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
    .globl	_native_reloc_list
    .p2align	2
_native_reloc_list:                     ; @native_reloc_list
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #176
    stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 176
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
    mov	x19, x7
    mov	x20, x6
    mov	x21, x5
    mov	x22, x4
    mov	x23, x3
    mov	x24, x2
    str	x1, [sp, #8]                    ; 8-byte Spill
    mov	x26, x0
    mov	x25, #0                         ; =0x0
Lloh54:
    adrp	x8, _reloc_bytes_value@PAGE
Lloh55:
    add	x8, x8, _reloc_bytes_value@PAGEOFF
Lloh56:
    adrp	x9, _reloc_bytes_type@PAGE
Lloh57:
    add	x9, x9, _reloc_bytes_type@PAGEOFF
    cmp	x6, #0
    csel	x27, x9, x8, eq
Lloh58:
    adrp	x8, lCPI4_0@PAGE
Lloh59:
    ldr	q0, [x8, lCPI4_0@PAGEOFF]
    str	q0, [sp, #64]                   ; 16-byte Spill
Lloh60:
    adrp	x8, lCPI4_1@PAGE
Lloh61:
    ldr	q0, [x8, lCPI4_1@PAGEOFF]
    str	q0, [sp, #48]                   ; 16-byte Spill
Lloh62:
    adrp	x8, lCPI4_2@PAGE
Lloh63:
    ldr	q0, [x8, lCPI4_2@PAGEOFF]
    str	q0, [sp, #32]                   ; 16-byte Spill
Lloh64:
    adrp	x8, lCPI4_3@PAGE
Lloh65:
    ldr	q0, [x8, lCPI4_3@PAGEOFF]
    str	q0, [sp, #16]                   ; 16-byte Spill
    mov	x8, x24
    cbz	x22, LBB4_2
LBB4_1:                                 ; %next.493
    ldr	x8, [x23]
LBB4_2:                                 ; %bb.chunk
                                        ; =>This Inner Loop Header: Depth=1
    sub	x28, x8, x25
    dup.2d	v0, x28
    ldp	q2, q1, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #8192]
    add	x2, x21, #2, lsl #12            ; =8192
    mov	x0, x21
    mov	x1, x27
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x21
    mov	x1, x26
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB4_10
; %bb.3:                                ; %next.525
                                        ;   in Loop: Header=BB4_2 Depth=1
    cbz	x20, LBB4_7
; %bb.4:                                ; %next.527
                                        ;   in Loop: Header=BB4_2 Depth=1
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    add	x1, x25, x8
    mov	x0, x26
    mov	x2, x28
    mov	x3, x21
    bl	_asmx_emit_native_hex
    cbz	x22, LBB4_11
; %bb.5:                                ; %next.527
                                        ;   in Loop: Header=BB4_2 Depth=1
    cbnz	x0, LBB4_11
; %bb.6:                                ; %bb.pointer_value
                                        ;   in Loop: Header=BB4_2 Depth=1
    add	x8, x23, #24
    ld1r.2d	{ v0 }, [x8]
    ldp	q5, q4, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #8192]
    add	x8, x23, #16
    ld1r.2d	{ v0 }, [x8]
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #8200]
    ldr	x3, [x23, #8]
    cmp	x3, #0
Lloh66:
    adrp	x8, _reloc_pointer_named@PAGE
Lloh67:
    add	x8, x8, _reloc_pointer_named@PAGEOFF
Lloh68:
    adrp	x9, _reloc_pointer_section@PAGE
Lloh69:
    add	x9, x9, _reloc_pointer_section@PAGEOFF
    csel	x1, x9, x8, eq
    add	x2, x21, #2, lsl #12            ; =8192
    mov	x0, x21
    bl	_asmx_render
    mov	x0, x21
    b	LBB4_8
LBB4_7:                                 ; %bb.pointer
                                        ;   in Loop: Header=BB4_2 Depth=1
Lloh70:
    adrp	x0, _reloc_pointer_type@PAGE
Lloh71:
    add	x0, x0, _reloc_pointer_type@PAGEOFF
    cbz	x22, LBB4_12
LBB4_8:                                 ; %bb.advance
                                        ;   in Loop: Header=BB4_2 Depth=1
    mov	x1, x26
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB4_10
; %bb.9:                                ; %next.585
                                        ;   in Loop: Header=BB4_2 Depth=1
    ldr	x8, [x23], #32
    add	x25, x8, x19
    sub	x22, x22, #1
    mov	x8, x24
    cbnz	x22, LBB4_1
    b	LBB4_2
LBB4_10:
    mov	w0, #1                          ; =0x1
LBB4_11:                                ; %bb.done
    ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
    add	sp, sp, #176
    ret
LBB4_12:
    mov	x0, #0                          ; =0x0
    b	LBB4_11
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdrp	Lloh62, Lloh64
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdrp	Lloh60, Lloh62
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh70, Lloh71
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_emit_native_relocated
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
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_emit_native_relocated
    .p2align	2
_asmx_emit_native_relocated:            ; @asmx_emit_native_relocated
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #192
    stp	x28, x27, [sp, #96]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #112]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 192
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
    mov	x19, x7
    mov	x24, x6
    mov	x25, x5
    str	x4, [sp, #64]                   ; 8-byte Spill
    mov	x26, x2
    mov	x28, x1
    str	x0, [sp, #88]                   ; 8-byte Spill
    ldp	x20, x9, [x2]
    cmp	x9, #2
    cset	w27, eq
    mov	w8, #4                          ; =0x4
    mov	w10, #8                         ; =0x8
    cmp	x20, #2
    csel	x21, x10, x8, eq
    ldr	x8, [x2, #24]
    b.ne	LBB5_6
; %bb.1:                                ; %bb.wide_machine
    mov	w22, #1                         ; =0x1
    cmp	x8, #61
    b.gt	LBB5_9
; %bb.2:                                ; %bb.wide_machine
    cmp	x8, #21
    b.gt	LBB5_16
; %bb.3:                                ; %bb.wide_machine
    cmp	x8, #8
    b.eq	LBB5_34
; %bb.4:                                ; %bb.wide_machine
    cmp	x8, #21
    b.ne	LBB5_33
; %bb.5:                                ; %bb.powerpc
    str	x3, [sp, #48]                   ; 8-byte Spill
    mov	x23, #0                         ; =0x0
    mov	w22, #38                        ; =0x26
    b	LBB5_22
LBB5_6:                                 ; %next.619
    mov	x23, #0                         ; =0x0
    mov	w22, #1                         ; =0x1
    cmp	x8, #39
    b.gt	LBB5_13
; %bb.7:                                ; %next.619
    cmp	x8, #3
    b.eq	LBB5_15
; %bb.8:                                ; %next.619
    cmp	x8, #8
    b.eq	LBB5_21
    b	LBB5_33
LBB5_9:                                 ; %bb.wide_machine
    cmp	x8, #242
    b.gt	LBB5_19
; %bb.10:                               ; %bb.wide_machine
    cmp	x8, #62
    b.eq	LBB5_35
; %bb.11:                               ; %bb.wide_machine
    cmp	x8, #183
    b.ne	LBB5_33
; %bb.12:                               ; %bb.arm64
    str	x3, [sp, #48]                   ; 8-byte Spill
    mov	x23, #0                         ; =0x0
    mov	w22, #257                       ; =0x101
    b	LBB5_22
LBB5_13:                                ; %next.619
    cmp	x8, #243
    b.eq	LBB5_15
; %bb.14:                               ; %next.619
    cmp	x8, #40
    b.eq	LBB5_21
    b	LBB5_33
LBB5_15:
    str	x3, [sp, #48]                   ; 8-byte Spill
    b	LBB5_22
LBB5_16:                                ; %bb.wide_machine
    cmp	x8, #22
    b.eq	LBB5_36
; %bb.17:                               ; %bb.wide_machine
    cmp	x8, #43
    b.ne	LBB5_33
; %bb.18:                               ; %bb.sparc
    str	x3, [sp, #48]                   ; 8-byte Spill
    mov	x23, #0                         ; =0x0
    mov	w22, #32                        ; =0x20
    b	LBB5_22
LBB5_19:                                ; %bb.wide_machine
    cmp	x8, #243
    b.eq	LBB5_21
; %bb.20:                               ; %bb.wide_machine
    cmp	x8, #258
    b.ne	LBB5_33
LBB5_21:                                ; %bb.arm_or_mips
    str	x3, [sp, #48]                   ; 8-byte Spill
    mov	x23, #0                         ; =0x0
    mov	w22, #2                         ; =0x2
LBB5_22:                                ; %bb.check_target
    mov	x0, x24
    mov	x1, x21
    mov	x2, x27
    bl	_native_reloc_target
    cbz	x0, LBB5_32
; %bb.23:                               ; %next.632
    mov	w8, #8408                       ; =0x20d8
    add	x4, x19, x8
    ldr	x0, [sp, #88]                   ; 8-byte Reload
    mov	x1, x28
    mov	x2, x26
    ldr	x3, [sp, #64]                   ; 8-byte Reload
    bl	_asmx_elf_section
    cbz	x0, LBB5_32
; %bb.24:                               ; %next.653
    ldr	x8, [x19, #8416]
    cmp	x8, #1
    b.ne	LBB5_32
; %bb.25:                               ; %next.659
    mov	w8, #8488                       ; =0x2128
    add	x4, x19, x8
    ldr	x0, [sp, #88]                   ; 8-byte Reload
    mov	x1, x28
    mov	x2, x26
    mov	x3, x25
    bl	_asmx_elf_section
    cbz	x0, LBB5_32
; %bb.26:                               ; %next.672
    ldr	x8, [x19, #8496]
    cmp	x8, #9
    b.eq	LBB5_28
; %bb.27:                               ; %next.672
    cmp	x8, #4
    b.ne	LBB5_32
LBB5_28:                                ; %next.683
    cmp	x20, #2
    b.ne	LBB5_30
; %bb.29:                               ; %next.683
    cmp	x8, #9
    b.eq	LBB5_32
LBB5_30:                                ; %next.688
    cmp	x8, #4
    csel	x8, x21, xzr, eq
    add	x8, x8, x21, lsl #1
    ldr	x9, [x19, #8560]
    cmp	x9, x8
    b.ne	LBB5_32
; %bb.31:                               ; %next.703
    ldr	x9, [x19, #8528]
    udiv	x25, x9, x8
    msub	x8, x25, x8, x9
    cbz	x8, LBB5_37
LBB5_32:
    mov	w22, #1                         ; =0x1
LBB5_33:                                ; %common.ret
    mov	x0, x22
    ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
    add	sp, sp, #192
    ret
LBB5_34:                                ; %bb.mips64
    str	x3, [sp, #48]                   ; 8-byte Spill
    cmp	x9, #2
    cset	w23, ne
    mov	w22, #18                        ; =0x12
    b	LBB5_22
LBB5_35:
    str	x3, [sp, #48]                   ; 8-byte Spill
    mov	x23, #0                         ; =0x0
    b	LBB5_22
LBB5_36:                                ; %bb.s390x
    str	x3, [sp, #48]                   ; 8-byte Spill
    mov	x23, #0                         ; =0x0
    mov	w22, #22                        ; =0x16
    b	LBB5_22
LBB5_37:                                ; %next.710
    mov	w8, #8568                       ; =0x2178
    ldr	x3, [x19, #8536]
    add	x4, x19, x8
    ldr	x0, [sp, #88]                   ; 8-byte Reload
    mov	x1, x28
    mov	x2, x26
    bl	_asmx_elf_section
    cbz	x0, LBB5_32
; %bb.38:                               ; %next.728
    ldr	x8, [x19, #8576]
    cmp	x8, #2
    b.ne	LBB5_32
; %bb.39:                               ; %next.734
    ldr	x8, [x19, #8640]
    mov	w9, #16                         ; =0x10
    mov	w10, #24                        ; =0x18
    cmp	x20, #2
    csel	x9, x10, x9, eq
    cmp	x8, x9
    b.ne	LBB5_32
; %bb.40:                               ; %next.743
    mov	w8, #8648                       ; =0x21c8
    ldr	x3, [x19, #8616]
    add	x4, x19, x8
    ldr	x0, [sp, #88]                   ; 8-byte Reload
    mov	x1, x28
    mov	x2, x26
    bl	_asmx_elf_section
    cbz	x0, LBB5_32
; %bb.41:                               ; %next.758
    ldr	x8, [x19, #8656]
    cmp	x8, #3
    b.ne	LBB5_32
; %bb.42:                               ; %next.764
    mov	x0, x25
    mov	w1, #32                         ; =0x20
    bl	_calloc
    cbz	x0, LBB5_32
; %bb.43:                               ; %next.770
    mov	x28, x0
    ldr	x2, [x26, #56]
    stp	x27, x23, [sp]
    mov	w8, #8408                       ; =0x20d8
    add	x1, x19, x8
    ldr	x0, [sp, #88]                   ; 8-byte Reload
    ldr	x3, [sp, #48]                   ; 8-byte Reload
    mov	x4, x24
    mov	x5, x28
    mov	x6, x22
    mov	x7, x21
    bl	_native_reloc_unpack
    cbz	x0, LBB5_46
LBB5_44:
    mov	w22, #1                         ; =0x1
LBB5_45:                                ; %bb.release
    mov	x0, x28
    bl	_free
    b	LBB5_33
LBB5_46:                                ; %next.795
    ldr	x8, [sp, #192]
    ldr	x24, [x24]
    ldr	x20, [x19, #8440]
Lloh72:
    adrp	x9, _reloc_global@PAGE
Lloh73:
    add	x9, x9, _reloc_global@PAGEOFF
    ldr	x26, [x19, #8448]
Lloh74:
    adrp	x10, _reloc_constant@PAGE
Lloh75:
    add	x10, x10, _reloc_constant@PAGEOFF
    ldr	x11, [sp, #64]                  ; 8-byte Reload
    dup.2d	v0, x11
    cmp	x8, #0
    csel	x3, x10, x9, eq
Lloh76:
    adrp	x8, lCPI5_0@PAGE
Lloh77:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    str	q1, [sp, #64]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh78:
    adrp	x8, lCPI5_1@PAGE
Lloh79:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    str	q2, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh80:
    adrp	x8, lCPI5_2@PAGE
Lloh81:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    str	q3, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh82:
    adrp	x8, lCPI5_3@PAGE
Lloh83:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    str	q4, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
Lloh84:
    adrp	x1, _reloc_section_header@PAGE
Lloh85:
    add	x1, x1, _reloc_section_header@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x24
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_44
; %bb.47:                               ; %next.832
    ldr	x8, [sp, #88]                   ; 8-byte Reload
    add	x1, x20, x8
    mov	x0, x24
    mov	x2, x26
    mov	x3, x28
    mov	x4, x25
    mov	x5, x19
    mov	x6, #0                          ; =0x0
    mov	x7, x21
    bl	_native_reloc_list
    cbz	x0, LBB5_49
LBB5_48:
    mov	x22, x0
    b	LBB5_45
LBB5_49:                                ; %next.850
Lloh86:
    adrp	x0, _reloc_list_bridge@PAGE
Lloh87:
    add	x0, x0, _reloc_list_bridge@PAGEOFF
    mov	x1, x24
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB5_44
; %bb.50:                               ; %next.858
    ldr	x8, [sp, #88]                   ; 8-byte Reload
    add	x1, x20, x8
    mov	x0, x24
    mov	x2, x26
    mov	x3, x28
    mov	x4, x25
    mov	x5, x19
    mov	w6, #1                          ; =0x1
    mov	x7, x21
    bl	_native_reloc_list
    cbnz	x0, LBB5_48
; %bb.51:                               ; %next.876
    ldr	x8, [x19, #8472]
    cmp	x8, #1
    csinc	x8, x8, xzr, hi
    sub	x9, x8, #1
    tst	x8, x9
    b.ne	LBB5_44
; %bb.52:                               ; %next.888
    dup.2d	v0, x8
    ldp	q2, q1, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #16]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
Lloh88:
    adrp	x1, _reloc_list_finish@PAGE
Lloh89:
    add	x1, x1, _reloc_list_finish@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x24
    bl	_fputs
    cmn	w0, #1
    cset	w22, eq
    b	LBB5_45
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpAdrp	Lloh80, Lloh82
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdrp	Lloh78, Lloh80
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdrp	Lloh76, Lloh78
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh88, Lloh89
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_reloc_targets64_le             ; @reloc_targets64_le
_reloc_targets64_le:
    .asciz	"x86_64\000aarch64\000arm64\000riscv64\000loongarch64\000powerpc64le\000mips64el\000"

    .globl	_reloc_targets64_be             ; @reloc_targets64_be
_reloc_targets64_be:
    .asciz	"powerpc64\000s390x\000mips64\000sparc64\000sparcv9\000aarch64_be\000"

    .globl	_reloc_targets32_le             ; @reloc_targets32_le
_reloc_targets32_le:
    .asciz	"i386\000i486\000i586\000i686\000arm\000armv7\000thumb\000thumbv7\000riscv32\000mipsel\000wasm32\000"

    .globl	_reloc_targets32_be             ; @reloc_targets32_be
_reloc_targets32_be:
    .asciz	"mips\000armeb\000armebv7\000thumbeb\000powerpc\000sparc\000"

    .globl	_reloc_other_targets            ; @reloc_other_targets
_reloc_other_targets:
    .asciz	"x86_64-\000aarch64-\000arm64-\000riscv64-\000loongarch64-\000s390x-\000powerpc64-\000powerpc64le-\000mips64-\000mips64el-\000sparcv9-\000sparc64-\000i386-\000i686-\000armv7-\000thumbv7-\000riscv32-\000wasm32-\000mips-\000mipsel-\000"

    .globl	_reloc_wrong_target             ; @reloc_wrong_target
_reloc_wrong_target:
    .asciz	"asmx: source data pointer relocations require a 64-bit little-endian target\n"

    .globl	_reloc_wrong_target_be          ; @reloc_wrong_target_be
_reloc_wrong_target_be:
    .asciz	"asmx: source data pointer relocations require a 64-bit big-endian target\n"

    .globl	_reloc_wrong_target32_le        ; @reloc_wrong_target32_le
_reloc_wrong_target32_le:
    .asciz	"asmx: source data pointer relocations require a 32-bit little-endian target\n"

    .globl	_reloc_wrong_target32_be        ; @reloc_wrong_target32_be
_reloc_wrong_target32_be:
    .asciz	"asmx: source data pointer relocations require a 32-bit big-endian target\n"

    .globl	_reloc_x32                      ; @reloc_x32
_reloc_x32:
    .asciz	"x32"

    .globl	_reloc_ilp32                    ; @reloc_ilp32
_reloc_ilp32:
    .asciz	"ilp32"

    .globl	_reloc_section_header           ; @reloc_section_header
_reloc_section_header:
    .asciz	"@asmx.data.#0 = private #s <{ "

    .globl	_reloc_global                   ; @reloc_global
_reloc_global:
    .asciz	"global"

    .globl	_reloc_constant                 ; @reloc_constant
_reloc_constant:
    .asciz	"constant"

    .globl	_reloc_bytes_type               ; @reloc_bytes_type
_reloc_bytes_type:
    .asciz	"[#0 x i8]"

    .globl	_reloc_bytes_value              ; @reloc_bytes_value
_reloc_bytes_value:
    .asciz	"[#0 x i8] "

    .globl	_reloc_pointer_type             ; @reloc_pointer_type
_reloc_pointer_type:
    .asciz	", ptr, "

    .globl	_reloc_pointer_named            ; @reloc_pointer_named
_reloc_pointer_named:
    .asciz	", ptr getelementptr (i8, ptr @#s, i64 #0), "

    .globl	_reloc_pointer_section          ; @reloc_pointer_section
_reloc_pointer_section:
    .asciz	", ptr getelementptr (i8, ptr @asmx.data.#1, i64 #0), "

    .globl	_reloc_list_bridge              ; @reloc_list_bridge
_reloc_list_bridge:
    .asciz	" }> <{ "

    .globl	_reloc_list_finish              ; @reloc_list_finish
_reloc_list_finish:
    .asciz	" }>, align #0\n"

.subsections_via_symbols
