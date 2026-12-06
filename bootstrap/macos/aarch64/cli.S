    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_cli_lookup                ; -- Begin function asmx_cli_lookup
    .p2align	2
_asmx_cli_lookup:                       ; @asmx_cli_lookup
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
Lloh0:
    adrp	x1, _cli_extern@PAGE
Lloh1:
    add	x1, x1, _cli_extern@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB0_2
; %bb.1:
    mov	w0, #100                        ; =0x64
    b	LBB0_10
LBB0_2:                                 ; %next.8
Lloh2:
    adrp	x1, _cli_extern_data@PAGE
Lloh3:
    add	x1, x1, _cli_extern_data@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_4
; %bb.3:
    mov	w0, #101                        ; =0x65
    b	LBB0_10
LBB0_4:                                 ; %next.16
Lloh4:
    adrp	x1, _cli_indirect@PAGE
Lloh5:
    add	x1, x1, _cli_indirect@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_6
; %bb.5:
    mov	w0, #102                        ; =0x66
    b	LBB0_10
LBB0_6:                                 ; %next.29.preheader
Lloh6:
    adrp	x20, _cli_options@PAGE
Lloh7:
    add	x20, x20, _cli_options@PAGEOFF
LBB0_7:                                 ; %next.29
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_9
; %bb.8:                                ; %next.36
                                        ;   in Loop: Header=BB0_7 Depth=1
    ldrb	w8, [x20, #24]!
    cbnz	w8, LBB0_7
    b	LBB0_10
LBB0_9:                                 ; %bb.found
    ldrb	w0, [x20, #16]
LBB0_10:                                ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_cli_architecture          ; -- Begin function asmx_cli_architecture
    .p2align	2
_asmx_cli_architecture:                 ; @asmx_cli_architecture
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
    mov	x19, #0                         ; =0x0
Lloh8:
    adrp	x21, _cli_architectures@PAGE
Lloh9:
    add	x21, x21, _cli_architectures@PAGEOFF
LBB1_1:                                 ; %next.52
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB1_4
; %bb.2:                                ; %next.59
                                        ;   in Loop: Header=BB1_1 Depth=1
    ldrb	w8, [x21, #16]!
    add	x19, x19, #1
    cbnz	w8, LBB1_1
; %bb.3:
    mov	x19, #-1                        ; =0xffffffffffffffff
LBB1_4:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_triple             ; -- Begin function asmx_native_triple
    .p2align	2
_asmx_native_triple:                    ; @asmx_native_triple
; %bb.0:                                ; %entry
    sub	x8, x0, #1
    cmp	x8, #15
    b.hi	LBB2_2
; %bb.1:                                ; %switch.lookup
Lloh10:
    adrp	x9, l_switch.table.asmx_target_triple@PAGE
Lloh11:
    add	x9, x9, l_switch.table.asmx_target_triple@PAGEOFF
    ldr	x0, [x9, x8, lsl #3]
    ret
LBB2_2:
    mov	x0, #0                          ; =0x0
    ret
    .loh AdrpAdd	Lloh10, Lloh11
                                        ; -- End function
    .globl	_asmx_target_triple             ; -- Begin function asmx_target_triple
    .p2align	2
_asmx_target_triple:                    ; @asmx_target_triple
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
    mov	x19, x0
Lloh12:
    adrp	x20, _cli_architectures@PAGE
Lloh13:
    add	x20, x20, _cli_architectures@PAGEOFF
    mov	x21, #-1                        ; =0xffffffffffffffff
LBB3_1:                                 ; %next.52.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB3_3
; %bb.2:                                ; %next.59.i
                                        ;   in Loop: Header=BB3_1 Depth=1
    ldrb	w8, [x20, #16]!
    add	x21, x21, #1
    cbnz	w8, LBB3_1
    b	LBB3_5
LBB3_3:                                 ; %asmx_cli_architecture.exit
    cmp	x21, #15
    b.hi	LBB3_5
; %bb.4:                                ; %switch.lookup
Lloh14:
    adrp	x8, l_switch.table.asmx_target_triple@PAGE
Lloh15:
    add	x8, x8, l_switch.table.asmx_target_triple@PAGEOFF
    ldr	x19, [x8, x21, lsl #3]
LBB3_5:                                 ; %asmx_native_triple.exit
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .globl	_cli_has_prefix                 ; -- Begin function cli_has_prefix
    .p2align	2
_cli_has_prefix:                        ; @cli_has_prefix
; %bb.0:                                ; %entry
    ldrb	w10, [x1]
    cbz	w10, LBB4_5
; %bb.1:                                ; %next.136.preheader
    mov	x8, x0
    add	x9, x1, #1
    mov	w0, #1                          ; =0x1
LBB4_2:                                 ; %next.136
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x8], #1
    cmp	w11, w10
    b.ne	LBB4_6
; %bb.3:                                ; %next.143
                                        ;   in Loop: Header=BB4_2 Depth=1
    ldrb	w10, [x9], #1
    cbnz	w10, LBB4_2
; %bb.4:                                ; %common.ret
    ret
LBB4_5:
    mov	w0, #1                          ; =0x1
    ret
LBB4_6:
    mov	x0, #0                          ; =0x0
    ret
                                        ; -- End function
    .globl	_asmx_target_class              ; -- Begin function asmx_target_class
    .p2align	2
_asmx_target_class:                     ; @asmx_target_class
; %bb.0:                                ; %entry
    mov	w9, #112                        ; =0x70
Lloh16:
    adrp	x8, _prefix_powerpc@PAGE+1
Lloh17:
    add	x8, x8, _prefix_powerpc@PAGEOFF+1
    mov	x10, x0
LBB5_1:                                 ; %next.136.i
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.ne	LBB5_4
; %bb.2:                                ; %next.143.i
                                        ;   in Loop: Header=BB5_1 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, LBB5_1
; %bb.3:
    mov	w0, #1                          ; =0x1
    ret
LBB5_4:                                 ; %next.136.i10.preheader
    mov	w9, #109                        ; =0x6d
Lloh18:
    adrp	x8, _prefix_mips64@PAGE+1
Lloh19:
    add	x8, x8, _prefix_mips64@PAGEOFF+1
    mov	x10, x0
LBB5_5:                                 ; %next.136.i10
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.ne	LBB5_8
; %bb.6:                                ; %next.143.i18
                                        ;   in Loop: Header=BB5_5 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, LBB5_5
; %bb.7:
    mov	w0, #2                          ; =0x2
    ret
LBB5_8:                                 ; %next.136.i25.preheader
    mov	w9, #116                        ; =0x74
Lloh20:
    adrp	x8, _prefix_thumb@PAGE+1
Lloh21:
    add	x8, x8, _prefix_thumb@PAGEOFF+1
    mov	x10, x0
LBB5_9:                                 ; %next.136.i25
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.ne	LBB5_12
; %bb.10:                               ; %next.143.i33
                                        ;   in Loop: Header=BB5_9 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, LBB5_9
; %bb.11:
    mov	w0, #3                          ; =0x3
    ret
LBB5_12:                                ; %next.136.i40.preheader
    mov	w9, #115                        ; =0x73
Lloh22:
    adrp	x8, _prefix_sparc@PAGE+1
Lloh23:
    add	x8, x8, _prefix_sparc@PAGEOFF+1
LBB5_13:                                ; %next.136.i40
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w10, [x0], #1
    cmp	w10, w9
    b.ne	LBB5_16
; %bb.14:                               ; %next.143.i48
                                        ;   in Loop: Header=BB5_13 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, LBB5_13
; %bb.15:
    mov	w0, #4                          ; =0x4
    ret
LBB5_16:
    mov	w0, #0                          ; =0x0
    ret
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_cli
lCPI6_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI6_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI6_2:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI6_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_cli
    .p2align	2
_asmx_cli:                              ; @asmx_cli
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
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
Lloh24:
    adrp	x8, lCPI6_0@PAGE
Lloh25:
    ldr	q3, [x8, lCPI6_0@PAGEOFF]
Lloh26:
    adrp	x8, _cli_clang_default@PAGE
Lloh27:
    add	x8, x8, _cli_clang_default@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
Lloh28:
    adrp	x8, lCPI6_1@PAGE
Lloh29:
    ldr	q4, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v2, v0, v4
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    ushl.2d	v0, v0, v3
    xtn.2s	v0, v0
    mov.s	w9, v0[1]
    mov.b	v0[1], w9
    mov.b	v0[2], v2[0]
    mov.b	v0[3], w8
    zip1.2s	v0, v1, v0
    str	d0, [x2, #16]
Lloh30:
    adrp	x8, _cli_emit_default@PAGE
Lloh31:
    add	x8, x8, _cli_emit_default@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
    stp	q4, q3, [sp, #32]               ; 32-byte Folded Spill
    ushl.2d	v2, v0, v3
    ushl.2d	v0, v0, v4
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    mov.b	v2[1], w8
    mov.b	v2[2], v0[0]
    mov.s	w8, v0[1]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    str	d0, [x2, #56]
    cmp	w0, #2
    b.ne	LBB6_4
; %bb.1:                                ; %next.204
    mov	x24, x0
    mov	x0, x22
    mov	x1, x20
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_elf_word
    mov	x23, x0
Lloh32:
    adrp	x1, _cli_help@PAGE
Lloh33:
    add	x1, x1, _cli_help@PAGEOFF
    bl	_asmx_streq
    cbnz	x0, LBB6_3
; %bb.2:                                ; %next.221
Lloh34:
    adrp	x1, _cli_help_short@PAGE
Lloh35:
    add	x1, x1, _cli_help_short@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB6_68
LBB6_3:
    mov	w0, #2                          ; =0x2
    b	LBB6_70
LBB6_4:                                 ; %bb.argument.preheader
    b.lo	LBB6_66
LBB6_5:                                 ; %next.242.lr.ph
    mov	w25, w0
Lloh36:
    adrp	x23, _cli_stop@PAGE
Lloh37:
    add	x23, x23, _cli_stop@PAGEOFF
Lloh38:
    adrp	x8, lCPI6_2@PAGE
Lloh39:
    ldr	q0, [x8, lCPI6_2@PAGEOFF]
    str	q0, [sp, #16]                   ; 16-byte Spill
Lloh40:
    adrp	x8, lCPI6_3@PAGE
Lloh41:
    ldr	q0, [x8, lCPI6_3@PAGEOFF]
    str	q0, [sp]                        ; 16-byte Spill
    mov	w24, #1                         ; =0x1
LBB6_6:                                 ; %next.242
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_15 Depth 2
                                        ;     Child Loop BB6_31 Depth 2
                                        ;     Child Loop BB6_34 Depth 2
                                        ;     Child Loop BB6_53 Depth 2
    mul	x1, x24, x20
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_elf_word
    mov	x27, x0
    ldrb	w8, [x0]
    cmp	w8, #45
    b.ne	LBB6_10
; %bb.7:                                ; %next.260
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x23
    mov	x1, x27
    bl	_asmx_streq
    cbz	x0, LBB6_13
; %bb.8:                                ; %bb.last_input
                                        ;   in Loop: Header=BB6_6 Depth=1
    add	x8, x24, #2
    cmp	x8, x25
    b.ne	LBB6_67
; %bb.9:                                ; %next.429
                                        ;   in Loop: Header=BB6_6 Depth=1
    add	x24, x24, #1
    mul	x1, x24, x20
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_elf_word
    mov	x27, x0
LBB6_10:                                ; %bb.input
                                        ;   in Loop: Header=BB6_6 Depth=1
    ldr	x8, [x21]
    cbnz	x8, LBB6_67
; %bb.11:                               ; %next.445
                                        ;   in Loop: Header=BB6_6 Depth=1
    dup.2d	v0, x27
    ldp	q2, q1, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q3, q4, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21]
LBB6_12:                                ; %bb.next
                                        ;   in Loop: Header=BB6_6 Depth=1
    add	x24, x24, #1
    cmp	x24, x25
    b.lo	LBB6_6
    b	LBB6_66
LBB6_13:                                ; %next.268
                                        ;   in Loop: Header=BB6_6 Depth=1
    ldrb	w8, [x27, #1]
    cbz	w8, LBB6_10
; %bb.14:                               ; %bb.split.preheader
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x28, x27
    ldrb	w8, [x28]
    cbz	w8, LBB6_17
LBB6_15:                                ; %bb.split
                                        ;   Parent Loop BB6_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    cmp	w8, #61
    b.eq	LBB6_19
; %bb.16:                               ; %next.281
                                        ;   in Loop: Header=BB6_15 Depth=2
    add	x28, x28, #1
    ldrb	w8, [x28]
    cbnz	w8, LBB6_15
LBB6_17:                                ; %bb.separate
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
Lloh42:
    adrp	x1, _cli_extern@PAGE
Lloh43:
    add	x1, x1, _cli_extern@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB6_23
; %bb.18:                               ;   in Loop: Header=BB6_6 Depth=1
    mov	w26, #100                       ; =0x64
    b	LBB6_38
LBB6_19:                                ; %bb.attached
                                        ;   in Loop: Header=BB6_6 Depth=1
    strb	wzr, [x28]
    mov	x0, x27
Lloh44:
    adrp	x1, _cli_extern@PAGE
Lloh45:
    add	x1, x1, _cli_extern@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB6_21
; %bb.20:                               ;   in Loop: Header=BB6_6 Depth=1
    mov	w26, #100                       ; =0x64
    b	LBB6_27
LBB6_21:                                ; %next.8.i
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
Lloh46:
    adrp	x1, _cli_extern_data@PAGE
Lloh47:
    add	x1, x1, _cli_extern_data@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB6_25
; %bb.22:                               ;   in Loop: Header=BB6_6 Depth=1
    mov	w26, #101                       ; =0x65
    b	LBB6_27
LBB6_23:                                ; %next.8.i90
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
Lloh48:
    adrp	x1, _cli_extern_data@PAGE
Lloh49:
    add	x1, x1, _cli_extern_data@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB6_28
; %bb.24:                               ;   in Loop: Header=BB6_6 Depth=1
    mov	w26, #101                       ; =0x65
    b	LBB6_38
LBB6_25:                                ; %next.16.i
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
Lloh50:
    adrp	x1, _cli_indirect@PAGE
Lloh51:
    add	x1, x1, _cli_indirect@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB6_30
; %bb.26:                               ;   in Loop: Header=BB6_6 Depth=1
    mov	w26, #102                       ; =0x66
LBB6_27:                                ; %asmx_cli_lookup.exit.thread
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	w8, #61                         ; =0x3d
    strb	w8, [x28], #1
    b	LBB6_41
LBB6_28:                                ; %next.16.i93
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
Lloh52:
    adrp	x1, _cli_indirect@PAGE
Lloh53:
    add	x1, x1, _cli_indirect@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB6_33
; %bb.29:                               ;   in Loop: Header=BB6_6 Depth=1
    mov	w26, #102                       ; =0x66
    b	LBB6_38
LBB6_30:                                ; %next.29.i.preheader
                                        ;   in Loop: Header=BB6_6 Depth=1
Lloh54:
    adrp	x26, _cli_options@PAGE
Lloh55:
    add	x26, x26, _cli_options@PAGEOFF
LBB6_31:                                ; %next.29.i
                                        ;   Parent Loop BB6_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x27
    mov	x1, x26
    bl	_asmx_streq
    cbnz	x0, LBB6_36
; %bb.32:                               ; %next.36.i
                                        ;   in Loop: Header=BB6_31 Depth=2
    ldrb	w8, [x26, #24]!
    cbnz	w8, LBB6_31
    b	LBB6_71
LBB6_33:                                ; %next.29.i96.preheader
                                        ;   in Loop: Header=BB6_6 Depth=1
Lloh56:
    adrp	x28, _cli_options@PAGE
Lloh57:
    add	x28, x28, _cli_options@PAGEOFF
LBB6_34:                                ; %next.29.i96
                                        ;   Parent Loop BB6_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x27
    mov	x1, x28
    bl	_asmx_streq
    cbnz	x0, LBB6_37
; %bb.35:                               ; %next.36.i105
                                        ;   in Loop: Header=BB6_34 Depth=2
    mov	x26, #0                         ; =0x0
    ldrb	w8, [x28, #24]!
    cbnz	w8, LBB6_34
    b	LBB6_38
LBB6_36:                                ; %asmx_cli_lookup.exit
                                        ;   in Loop: Header=BB6_6 Depth=1
    ldrb	w26, [x26, #16]
    mov	w8, #61                         ; =0x3d
    strb	w8, [x28], #1
    cbnz	x26, LBB6_41
    b	LBB6_67
LBB6_37:                                ; %bb.found.i100
                                        ;   in Loop: Header=BB6_6 Depth=1
    ldrb	w26, [x28, #16]
LBB6_38:                                ; %asmx_cli_lookup.exit110
                                        ;   in Loop: Header=BB6_6 Depth=1
    add	x24, x24, #1
    cmp	x24, x25
    b.hs	LBB6_67
; %bb.39:                               ; %next.302
                                        ;   in Loop: Header=BB6_6 Depth=1
    mul	x1, x24, x20
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_elf_word
    ldrb	w8, [x0]
    cmp	w8, #45
    ccmp	x26, #0, #4, ne
    b.eq	LBB6_67
; %bb.40:                               ;   in Loop: Header=BB6_6 Depth=1
    mov	x28, x0
LBB6_41:                                ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #98
    b.le	LBB6_45
; %bb.42:                               ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #100
    b.gt	LBB6_49
; %bb.43:                               ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #99
    b.eq	LBB6_56
; %bb.44:                               ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #100
    b.eq	LBB6_48
    b	LBB6_55
LBB6_45:                                ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #96
    b.eq	LBB6_52
; %bb.46:                               ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #97
    b.eq	LBB6_59
; %bb.47:                               ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #98
    b.ne	LBB6_55
LBB6_48:                                ; %bb.source_signature
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #100
    cset	w1, eq
    mov	x0, x28
    bl	_asmx_native_signature_cli
    cbz	w0, LBB6_12
    b	LBB6_67
LBB6_49:                                ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #101
    b.eq	LBB6_58
; %bb.50:                               ; %next.322
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #102
    b.ne	LBB6_55
; %bb.51:                               ; %bb.indirect_signature
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x28
    bl	_asmx_native_indirect_cli
    cbz	w0, LBB6_12
    b	LBB6_67
LBB6_52:                                ; %next.52.i.preheader
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x26, #0                         ; =0x0
Lloh58:
    adrp	x27, _cli_architectures@PAGE
Lloh59:
    add	x27, x27, _cli_architectures@PAGEOFF
LBB6_53:                                ; %next.52.i
                                        ;   Parent Loop BB6_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x28
    mov	x1, x27
    bl	_asmx_streq
    cbnz	x0, LBB6_62
; %bb.54:                               ; %next.59.i
                                        ;   in Loop: Header=BB6_53 Depth=2
    ldrb	w8, [x27, #16]!
    sub	x26, x26, #1
    cbnz	w8, LBB6_53
    b	LBB6_70
LBB6_55:                                ; %next.350
                                        ;   in Loop: Header=BB6_6 Depth=1
    dup.2d	v0, x28
    ldp	q2, q1, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q3, q4, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x26, x21]
    b	LBB6_12
LBB6_56:                                ; %bb.os_runtime
                                        ;   in Loop: Header=BB6_6 Depth=1
Lloh60:
    adrp	x0, _cli_system@PAGE
Lloh61:
    add	x0, x0, _cli_system@PAGEOFF
    mov	x1, x28
    bl	_asmx_streq
    cbz	x0, LBB6_64
; %bb.57:                               ; %bb.system_runtime
                                        ;   in Loop: Header=BB6_6 Depth=1
    strb	wzr, [x21, #74]
    b	LBB6_12
LBB6_58:                                ; %bb.source_data
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	x0, x28
    bl	_asmx_native_external_data_cli
    cbz	w0, LBB6_12
    b	LBB6_67
LBB6_59:                                ; %bb.source_arity
                                        ;   in Loop: Header=BB6_6 Depth=1
    add	x1, x21, #64
    mov	x0, x28
    bl	_asmx_literal
    cbz	x0, LBB6_70
; %bb.60:                               ; %next.373
                                        ;   in Loop: Header=BB6_6 Depth=1
    ldur	x8, [x21, #64]
    cmp	x8, #8
    b.hi	LBB6_67
; %bb.61:                               ; %next.379
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	w8, #1                          ; =0x1
    strb	w8, [x21, #73]
    b	LBB6_12
LBB6_62:                                ; %asmx_cli_architecture.exit
                                        ;   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #1
    b.eq	LBB6_67
; %bb.63:                               ; %next.361
                                        ;   in Loop: Header=BB6_6 Depth=1
    neg	x8, x26
    strb	w8, [x21, #72]
    b	LBB6_12
LBB6_64:                                ; %next.408
                                        ;   in Loop: Header=BB6_6 Depth=1
Lloh62:
    adrp	x0, _cli_external@PAGE
Lloh63:
    add	x0, x0, _cli_external@PAGEOFF
    mov	x1, x28
    bl	_asmx_streq
    cbz	x0, LBB6_70
; %bb.65:                               ; %next.416
                                        ;   in Loop: Header=BB6_6 Depth=1
    mov	w8, #1                          ; =0x1
    strb	w8, [x21, #74]
    b	LBB6_12
LBB6_66:
    mov	w0, #1                          ; =0x1
    b	LBB6_70
LBB6_67:
    mov	x0, #0                          ; =0x0
    b	LBB6_70
LBB6_68:                                ; %next.229
Lloh64:
    adrp	x1, _cli_version@PAGE
Lloh65:
    add	x1, x1, _cli_version@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    mov	x8, x0
    mov	x0, x24
    cbz	x8, LBB6_5
; %bb.69:
    mov	w0, #3                          ; =0x3
LBB6_70:                                ; %common.ret
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
LBB6_71:                                ; %asmx_cli_lookup.exit.thread115
    mov	x0, #0                          ; =0x0
    mov	w8, #61                         ; =0x3d
    strb	w8, [x28]
    b	LBB6_70
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh64, Lloh65
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_cli_options                    ; @cli_options
_cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_cli_architectures              ; @cli_architectures
_cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"

    .globl	_cli_help                       ; @cli_help
_cli_help:
    .asciz	"--help"

    .globl	_cli_help_short                 ; @cli_help_short
_cli_help_short:
    .asciz	"-h"

    .globl	_cli_version                    ; @cli_version
_cli_version:
    .asciz	"--version"

    .globl	_cli_stop                       ; @cli_stop
_cli_stop:
    .asciz	"--"

    .globl	_cli_clang_default              ; @cli_clang_default
_cli_clang_default:
    .asciz	"clang"

    .globl	_cli_emit_default               ; @cli_emit_default
_cli_emit_default:
    .asciz	"asm"

    .globl	_cli_system                     ; @cli_system
_cli_system:
    .asciz	"system"

    .globl	_cli_external                   ; @cli_external
_cli_external:
    .asciz	"external"

    .globl	_cli_extern                     ; @cli_extern
_cli_extern:
    .asciz	"--extern"

    .globl	_cli_extern_data                ; @cli_extern_data
_cli_extern_data:
    .asciz	"--extern-data"

    .globl	_cli_indirect                   ; @cli_indirect
_cli_indirect:
    .asciz	"--indirect"

    .globl	_triple_x86_64                  ; @triple_x86_64
_triple_x86_64:
    .asciz	"x86_64-linux-gnu"

    .globl	_triple_aarch64                 ; @triple_aarch64
_triple_aarch64:
    .asciz	"aarch64-linux-gnu"

    .globl	_triple_riscv64                 ; @triple_riscv64
_triple_riscv64:
    .asciz	"riscv64-linux-gnu"

    .globl	_triple_armv7                   ; @triple_armv7
_triple_armv7:
    .asciz	"armv7-linux-gnueabihf"

    .globl	_triple_thumbv7                 ; @triple_thumbv7
_triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"

    .globl	_triple_powerpc64le             ; @triple_powerpc64le
_triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"

    .globl	_triple_powerpc64               ; @triple_powerpc64
_triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"

    .globl	_triple_s390x                   ; @triple_s390x
_triple_s390x:
    .asciz	"s390x-linux-gnu"

    .globl	_triple_loongarch64             ; @triple_loongarch64
_triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"

    .globl	_triple_i386                    ; @triple_i386
_triple_i386:
    .asciz	"i386-linux-gnu"

    .globl	_triple_riscv32                 ; @triple_riscv32
_triple_riscv32:
    .asciz	"riscv32-linux-gnu"

    .globl	_triple_mips64                  ; @triple_mips64
_triple_mips64:
    .asciz	"mips64-linux-gnuabi64"

    .globl	_triple_mips64el                ; @triple_mips64el
_triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"

    .globl	_triple_mips                    ; @triple_mips
_triple_mips:
    .asciz	"mips-linux-gnu"

    .globl	_triple_mipsel                  ; @triple_mipsel
_triple_mipsel:
    .asciz	"mipsel-linux-gnu"

    .globl	_triple_sparc                   ; @triple_sparc
_triple_sparc:
    .asciz	"sparcv9-linux-gnu"

    .globl	_prefix_powerpc                 ; @prefix_powerpc
_prefix_powerpc:
    .asciz	"powerpc64"

    .globl	_prefix_mips64                  ; @prefix_mips64
_prefix_mips64:
    .asciz	"mips64"

    .globl	_prefix_thumb                   ; @prefix_thumb
_prefix_thumb:
    .asciz	"thumb"

    .globl	_prefix_sparc                   ; @prefix_sparc
_prefix_sparc:
    .asciz	"sparc"

    .section	__DATA,__const
    .p2align	3, 0x0                          ; @switch.table.asmx_target_triple
l_switch.table.asmx_target_triple:
    .quad	_triple_x86_64
    .quad	_triple_aarch64
    .quad	_triple_riscv64
    .quad	_triple_armv7
    .quad	_triple_thumbv7
    .quad	_triple_powerpc64le
    .quad	_triple_powerpc64
    .quad	_triple_s390x
    .quad	_triple_loongarch64
    .quad	_triple_i386
    .quad	_triple_riscv32
    .quad	_triple_mips64
    .quad	_triple_mips64el
    .quad	_triple_mips
    .quad	_triple_mipsel
    .quad	_triple_sparc

.subsections_via_symbols
