    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_native_fp_register        ; -- Begin function asmx_native_fp_register
    .p2align	2
_asmx_native_fp_register:               ; @asmx_native_fp_register
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x0, #1
    b.eq	LBB0_5
; %bb.1:                                ; %entry
    cmp	x0, #3
    b.eq	LBB0_4
; %bb.2:                                ; %entry
    cmp	x0, #16
    b.ne	LBB0_7
; %bb.3:                                ; %bb.sparc_fp
    mov	x0, x1
    mov	x1, x2
    b	_asmx_sparc_fp_argument
LBB0_4:                                 ; %bb.riscv
    add	x0, x1, #10
    b	_asmx_rv_fp_name
LBB0_5:                                 ; %bb.sse
    mov	x0, x1
    cmp	x2, #6
    b.ls	LBB0_8
; %bb.6:                                ; %bb.packed
    b	_asmx_x86_packed_name
LBB0_7:                                 ; %next.14
    mov	x0, x1
    b	_asmx_arm_fp_name
LBB0_8:                                 ; %next.23
    mov	x1, x2
    b	_asmx_x86_fp_name
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_parameter          ; -- Begin function asmx_native_parameter
    .p2align	2
_asmx_native_parameter:                 ; @asmx_native_parameter
; %bb.0:                                ; %entry
    cmp	x0, #16
    b.ne	LBB1_3
; %bb.1:                                ; %bb.sparc_out
    cmp	x1, #5
    b.hi	LBB1_9
; %bb.2:                                ; %next.105
Lloh0:
    adrp	x8, _native_out_parameters@PAGE
Lloh1:
    add	x8, x8, _native_out_parameters@PAGEOFF
    add	x0, x8, x1, lsl #2
    ret
LBB1_3:                                 ; %next.55
    and	x8, x0, #0xfffffffffffffffe
    cmp	x8, #14
    b.ne	LBB1_6
; %bb.4:                                ; %bb.mips_o32
    cmp	x1, #3
    b.hi	LBB1_9
; %bb.5:                                ; %next.93
Lloh2:
    adrp	x8, _native_o32_parameters@PAGE
Lloh3:
    add	x8, x8, _native_o32_parameters@PAGEOFF
    add	x0, x8, x1, lsl #2
    ret
LBB1_6:                                 ; %next.61
    sub	x8, x0, #1
    cmp	x1, #7
    ccmp	x8, #12, #2, ls
    b.hi	LBB1_9
; %bb.7:                                ; %next.72
Lloh4:
    adrp	x9, _native_arguments@PAGE
Lloh5:
    add	x9, x9, _native_arguments@PAGEOFF
    add	x9, x9, x1, lsl #2
    add	x0, x9, x8, lsl #5
    ldrb	w8, [x0]
    cbz	w8, LBB1_9
; %bb.8:                                ; %common.ret
    ret
LBB1_9:                                 ; %bb.missing
    mov	x0, #0                          ; =0x0
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_native_header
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
    .globl	_asmx_native_header
    .p2align	2
_asmx_native_header:                    ; @asmx_native_header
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
    mov	x20, x4
    mov	x21, x3
    mov	x22, x2
    mov	x3, x1
    str	x0, [sp]                        ; 8-byte Spill
    cbz	x4, LBB2_2
; %bb.1:                                ; %next.128
    ldr	x28, [x20, #16]
    b	LBB2_3
LBB2_2:
    mov	x28, #0                         ; =0x0
LBB2_3:                                 ; %bb.header
Lloh6:
    adrp	x1, _native_open@PAGE
Lloh7:
    add	x1, x1, _native_open@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    bl	_asmx_render
    mov	x8, #-6                         ; =0xfffffffffffffffa
    and	x8, x22, x8
    stp	x8, x20, [sp, #8]               ; 16-byte Folded Spill
    cbz	x21, LBB2_36
; %bb.4:                                ; %next.156.lr.ph
    mov	x24, #0                         ; =0x0
    mov	x27, #0                         ; =0x0
    str	xzr, [sp, #112]                 ; 8-byte Spill
    cmp	x8, #10
    cset	w8, eq
Lloh8:
    adrp	x9, _native_arguments@PAGE
Lloh9:
    add	x9, x9, _native_arguments@PAGEOFF
    sub	x10, x22, #1
    add	x9, x9, x10, lsl #5
    orr	x8, x28, x8
    stp	x9, x8, [sp, #24]               ; 16-byte Folded Spill
    add	x8, x20, #24
    str	x8, [sp, #40]                   ; 8-byte Spill
Lloh10:
    adrp	x25, _native_rv32_pair_names@PAGE
Lloh11:
    add	x25, x25, _native_rv32_pair_names@PAGEOFF
Lloh12:
    adrp	x8, lCPI2_0@PAGE
Lloh13:
    ldr	q0, [x8, lCPI2_0@PAGEOFF]
    str	q0, [sp, #96]                   ; 16-byte Spill
Lloh14:
    adrp	x8, lCPI2_1@PAGE
Lloh15:
    ldr	q0, [x8, lCPI2_1@PAGEOFF]
    str	q0, [sp, #80]                   ; 16-byte Spill
Lloh16:
    adrp	x8, lCPI2_2@PAGE
Lloh17:
    ldr	q0, [x8, lCPI2_2@PAGEOFF]
    str	q0, [sp, #64]                   ; 16-byte Spill
Lloh18:
    adrp	x8, lCPI2_3@PAGE
Lloh19:
    ldr	q0, [x8, lCPI2_3@PAGEOFF]
    str	q0, [sp, #48]                   ; 16-byte Spill
    b	LBB2_9
LBB2_5:                                 ; %bb.riscv.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #112]                  ; 8-byte Reload
    add	x0, x8, #10
    bl	_asmx_rv_fp_name
    mov	x23, x0
    cbz	x0, LBB2_83
LBB2_6:                                 ; %next.231
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #112]                  ; 8-byte Reload
    add	x8, x8, #1
    str	x8, [sp, #112]                  ; 8-byte Spill
LBB2_7:                                 ; %bb.typed_parameter
                                        ;   in Loop: Header=BB2_9 Depth=1
    mov	x0, x20
    bl	_asmx_type_name
    mov	x3, x0
    dup.2d	v0, x23
    ldp	q2, q1, [sp, #80]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #48]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x26
Lloh20:
    adrp	x1, _native_typed_parameter@PAGE
Lloh21:
    add	x1, x1, _native_typed_parameter@PAGEOFF
LBB2_8:                                 ; %bb.advance
                                        ;   in Loop: Header=BB2_9 Depth=1
    bl	_asmx_render
    add	x24, x24, #1
    add	x25, x25, #10
    cmp	x21, x24
    b.eq	LBB2_36
LBB2_9:                                 ; %next.156
                                        ; =>This Inner Loop Header: Depth=1
    cbz	x24, LBB2_11
; %bb.10:                               ; %next.158
                                        ;   in Loop: Header=BB2_9 Depth=1
    add	x2, x19, #2, lsl #12            ; =8192
Lloh22:
    adrp	x1, _native_separator@PAGE
Lloh23:
    add	x1, x1, _native_separator@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB2_11:                                ; %bb.parameter_name
                                        ;   in Loop: Header=BB2_9 Depth=1
    cbz	x28, LBB2_17
; %bb.12:                               ; %bb.explicit_type
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    ldrb	w20, [x8, x24]
    cmp	w20, #3
    b.ls	LBB2_18
; %bb.13:                               ; %bb.floating_parameter
                                        ;   in Loop: Header=BB2_9 Depth=1
    mov	x26, x0
    cmp	x22, #1
    b.eq	LBB2_32
; %bb.14:                               ; %bb.floating_parameter
                                        ;   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #3
    b.eq	LBB2_5
; %bb.15:                               ; %bb.floating_parameter
                                        ;   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #16
    b.ne	LBB2_34
; %bb.16:                               ; %bb.sparc_fp.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    mov	x0, x24
    mov	x1, x20
    bl	_asmx_sparc_fp_argument
    mov	x23, x0
    cbnz	x0, LBB2_6
    b	LBB2_83
LBB2_17:                                ;   in Loop: Header=BB2_9 Depth=1
    mov	w20, #2                         ; =0x2
LBB2_18:                                ; %bb.integer_parameter
                                        ;   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #16
    b.ne	LBB2_20
; %bb.19:                               ; %bb.sparc_out.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    mov	x8, x24
Lloh24:
    adrp	x9, _native_out_parameters@PAGE
Lloh25:
    add	x9, x9, _native_out_parameters@PAGEOFF
    cmp	x24, #5
    b.ls	LBB2_22
    b	LBB2_83
LBB2_20:                                ; %next.55.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    and	x8, x22, #0xfffffffffffffffe
    cmp	x8, #14
    b.ne	LBB2_26
; %bb.21:                               ; %bb.mips_o32.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    mov	x8, x27
Lloh26:
    adrp	x9, _native_o32_parameters@PAGE
Lloh27:
    add	x9, x9, _native_o32_parameters@PAGEOFF
    cmp	x27, #3
    b.hi	LBB2_83
LBB2_22:                                ; %asmx_native_parameter.exit
                                        ;   in Loop: Header=BB2_9 Depth=1
    adds	x23, x9, x8, lsl #2
    b.eq	LBB2_83
LBB2_23:                                ; %bb.ordinary_parameter
                                        ;   in Loop: Header=BB2_9 Depth=1
    add	x27, x27, #1
    ldr	x8, [sp, #32]                   ; 8-byte Reload
    cbz	x8, LBB2_25
; %bb.24:                               ;   in Loop: Header=BB2_9 Depth=1
    mov	x26, x0
    b	LBB2_7
LBB2_25:                                ; %next.208
                                        ;   in Loop: Header=BB2_9 Depth=1
    add	x2, x19, #2, lsl #12            ; =8192
Lloh28:
    adrp	x1, _native_parameter@PAGE
Lloh29:
    add	x1, x1, _native_parameter@PAGEOFF
    mov	x3, x23
    b	LBB2_8
LBB2_26:                                ; %next.61.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    mov	w8, #1                          ; =0x1
    sub	x9, x22, #1
    cmp	x9, #12
    b.hi	LBB2_96
; %bb.27:                               ; %next.61.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    cmp	x27, #7
    b.hi	LBB2_96
; %bb.28:                               ; %next.72.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    add	x23, x8, x27, lsl #2
    ldrb	w8, [x23]
    cbz	w8, LBB2_83
; %bb.29:                               ; %next.189
                                        ;   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #11
    b.ne	LBB2_23
; %bb.30:                               ; %next.189
                                        ;   in Loop: Header=BB2_9 Depth=1
    cmp	x20, #1
    b.ne	LBB2_23
; %bb.31:                               ; %next.198
                                        ;   in Loop: Header=BB2_9 Depth=1
    mov	x26, x0
    add	x27, x27, #2
    mov	x23, x25
    b	LBB2_7
LBB2_32:                                ; %bb.sse.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    cmp	w20, #6
    b.ls	LBB2_35
; %bb.33:                               ; %bb.packed.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldr	x0, [sp, #112]                  ; 8-byte Reload
    bl	_asmx_x86_packed_name
    mov	x23, x0
    cbnz	x0, LBB2_6
    b	LBB2_83
LBB2_34:                                ; %next.14.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #112]                  ; 8-byte Reload
    csel	x0, x24, x8, eq
    bl	_asmx_arm_fp_name
    mov	x23, x0
    cbnz	x0, LBB2_6
    b	LBB2_83
LBB2_35:                                ; %next.23.i
                                        ;   in Loop: Header=BB2_9 Depth=1
    ldr	x0, [sp, #112]                  ; 8-byte Reload
    mov	x1, x20
    bl	_asmx_x86_fp_name
    mov	x23, x0
    cbnz	x0, LBB2_6
    b	LBB2_83
LBB2_36:                                ; %bb.return_type
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    cmp	x8, #10
    ccmp	x28, #0, #0, ne
    b.eq	LBB2_43
; %bb.37:                               ; %bb.prologue
    mov	w8, #2                          ; =0x2
    cmp	x28, #0
    csel	x8, x28, x8, ne
    mov	x20, x0
    mov	x0, x8
    bl	_asmx_type_name
    mov	x3, x0
Lloh30:
    adrp	x1, _native_result@PAGE
Lloh31:
    add	x1, x1, _native_result@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x20
    bl	_asmx_render
    cmp	x22, #16
    ldr	x10, [sp, #16]                  ; 8-byte Reload
    b.ne	LBB2_71
; %bb.38:                               ; %bb.sparc_argument.preheader
    cbz	x21, LBB2_95
; %bb.39:                               ; %next.498.lr.ph
    mov	x20, #0                         ; =0x0
    mov	x22, #0                         ; =0x0
    add	x24, x10, #24
    b	LBB2_41
LBB2_40:                                ; %bb.next_sparc
                                        ;   in Loop: Header=BB2_41 Depth=1
    add	x22, x22, #1
    add	x20, x20, #2
    cmp	x21, x22
    b.eq	LBB2_95
LBB2_41:                                ; %next.498
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x24, x22]
    cmp	w8, #5
    b.ne	LBB2_40
; %bb.42:                               ; %next.507
                                        ;   in Loop: Header=BB2_41 Depth=1
    mov	x23, x0
    mov	x0, x22
    mov	w1, #5                          ; =0x5
    bl	_asmx_sparc_fp_argument
    mov	x4, x0
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x0, x23
    mov	x2, x20
    mov	w3, #64                         ; =0x40
    bl	_asmx_sparc_float_write
    b	LBB2_40
LBB2_43:                                ; %next.291.thread
Lloh32:
    adrp	x1, _native_close@PAGE
Lloh33:
    add	x1, x1, _native_close@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldr	x10, [sp, #16]                  ; 8-byte Reload
    cmp	x10, #0
    cset	w8, ne
LBB2_44:                                ; %next.305
    and	x23, x22, #0xfffffffffffffffe
    cmp	x22, #3
    csel	w8, wzr, w8, ne
    cmp	x23, #4
    csinc	w8, w8, wzr, ne
    cmp	x21, #0
    csel	w8, wzr, w8, eq
    cbz	w8, LBB2_95
; %bb.45:                               ; %next.326.lr.ph
    mov	x25, #0                         ; =0x0
    mov	x26, #0                         ; =0x0
    mov	x24, #0                         ; =0x0
Lloh34:
    adrp	x8, _native_arguments@PAGE
Lloh35:
    add	x8, x8, _native_arguments@PAGEOFF
    add	x8, x8, x22, lsl #5
    sub	x27, x8, #32
    add	x28, x10, #24
    str	x27, [sp, #112]                 ; 8-byte Spill
    b	LBB2_48
LBB2_46:                                ;   in Loop: Header=BB2_48 Depth=1
    and	x23, x22, #0xfffffffffffffffe
LBB2_47:                                ; %bb.next_parameter
                                        ;   in Loop: Header=BB2_48 Depth=1
    add	x25, x25, #1
    add	x27, x27, #4
    cmp	x21, x25
    b.eq	LBB2_95
LBB2_48:                                ; %next.326
                                        ; =>This Inner Loop Header: Depth=1
    cmp	x23, #4
    b.ne	LBB2_52
; %bb.49:                               ; %next.61.i203
                                        ;   in Loop: Header=BB2_48 Depth=1
    cmp	x25, #7
    b.hi	LBB2_57
; %bb.50:                               ; %next.72.i208
                                        ;   in Loop: Header=BB2_48 Depth=1
    ldrb	w8, [x27]
    cbz	w8, LBB2_57
; %bb.51:                               ;   in Loop: Header=BB2_48 Depth=1
    mov	x3, x27
    b	LBB2_58
LBB2_52:                                ; %next.328
                                        ;   in Loop: Header=BB2_48 Depth=1
    ldrb	w20, [x28, x25]
    cmp	w20, #3
    b.ls	LBB2_60
; %bb.53:                               ; %bb.normalize_float
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x23, x0
    cmp	x22, #1
    b.eq	LBB2_65
; %bb.54:                               ; %bb.normalize_float
                                        ;   in Loop: Header=BB2_48 Depth=1
    cmp	x22, #3
    b.eq	LBB2_64
; %bb.55:                               ; %bb.normalize_float
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x0, x24
    cmp	x22, #16
    b.ne	LBB2_67
; %bb.56:                               ; %bb.sparc_fp.i195
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x1, x20
    bl	_asmx_sparc_fp_argument
    b	LBB2_69
LBB2_57:                                ; %bb.missing.i215
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x3, #0                          ; =0x0
LBB2_58:                                ; %bb.expand
                                        ;   in Loop: Header=BB2_48 Depth=1
Lloh36:
    adrp	x1, _native_narrow@PAGE
Lloh37:
    add	x1, x1, _native_narrow@PAGEOFF
LBB2_59:                                ; %bb.expand
                                        ;   in Loop: Header=BB2_48 Depth=1
    add	x2, x19, #2, lsl #12            ; =8192
    bl	_asmx_render
    b	LBB2_47
LBB2_60:                                ; %next.61.i159
                                        ;   in Loop: Header=BB2_48 Depth=1
    cmp	x26, #7
    b.hi	LBB2_62
; %bb.61:                               ; %next.72.i164
                                        ;   in Loop: Header=BB2_48 Depth=1
    ldr	x8, [sp, #112]                  ; 8-byte Reload
    add	x3, x8, x26, lsl #2
    ldrb	w8, [x3]
    cbnz	w8, LBB2_63
LBB2_62:                                ; %bb.missing.i171
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x3, #0                          ; =0x0
LBB2_63:                                ; %asmx_native_parameter.exit184
                                        ;   in Loop: Header=BB2_48 Depth=1
    add	x26, x26, #1
Lloh38:
    adrp	x1, _native_sign_extend@PAGE
Lloh39:
    add	x1, x1, _native_sign_extend@PAGEOFF
    cmp	w20, #2
    b.eq	LBB2_59
    b	LBB2_47
LBB2_64:                                ; %bb.riscv.i185
                                        ;   in Loop: Header=BB2_48 Depth=1
    add	x0, x24, #10
    bl	_asmx_rv_fp_name
    b	LBB2_69
LBB2_65:                                ; %bb.sse.i189
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x0, x24
    cmp	w20, #6
    b.ls	LBB2_68
; %bb.66:                               ; %asmx_native_fp_register.exit199.thread
                                        ;   in Loop: Header=BB2_48 Depth=1
    bl	_asmx_x86_packed_name
    add	x24, x24, #1
    mov	x0, x23
    and	x23, x22, #0xfffffffffffffffe
    b	LBB2_47
LBB2_67:                                ; %next.14.i197
                                        ;   in Loop: Header=BB2_48 Depth=1
    bl	_asmx_arm_fp_name
    b	LBB2_69
LBB2_68:                                ; %next.23.i191
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x1, x20
    bl	_asmx_x86_fp_name
LBB2_69:                                ; %asmx_native_fp_register.exit199
                                        ;   in Loop: Header=BB2_48 Depth=1
    mov	x2, x0
    add	x24, x24, #1
    cmp	w20, #4
    mov	x0, x23
    b.ne	LBB2_46
; %bb.70:                               ; %next.362
                                        ;   in Loop: Header=BB2_48 Depth=1
    add	x1, x19, #2, lsl #12            ; =8192
    bl	_asmx_rv_box_float
    b	LBB2_46
LBB2_71:                                ; %next.284
    cmp	x10, #0
    cset	w8, ne
    ccmp	x22, #11, #0, ne
    b.ne	LBB2_84
; %bb.72:                               ; %bb.rv32_argument.preheader
    cbz	x21, LBB2_95
; %bb.73:                               ; %next.446.lr.ph
    mov	x25, #0                         ; =0x0
    add	x23, x10, #24
Lloh40:
    adrp	x20, _native_rv32_pair_names@PAGE
Lloh41:
    add	x20, x20, _native_rv32_pair_names@PAGEOFF
Lloh42:
    adrp	x8, lCPI2_0@PAGE
Lloh43:
    ldr	q0, [x8, lCPI2_0@PAGEOFF]
    str	q0, [sp, #112]                  ; 16-byte Spill
Lloh44:
    adrp	x8, lCPI2_1@PAGE
Lloh45:
    ldr	q0, [x8, lCPI2_1@PAGEOFF]
    str	q0, [sp, #96]                   ; 16-byte Spill
Lloh46:
    adrp	x24, _native_arguments@PAGE
Lloh47:
    add	x24, x24, _native_arguments@PAGEOFF
Lloh48:
    adrp	x8, lCPI2_2@PAGE
Lloh49:
    ldr	q0, [x8, lCPI2_2@PAGEOFF]
    str	q0, [sp, #80]                   ; 16-byte Spill
Lloh50:
    adrp	x8, lCPI2_3@PAGE
Lloh51:
    ldr	q0, [x8, lCPI2_3@PAGEOFF]
    str	q0, [sp, #64]                   ; 16-byte Spill
Lloh52:
    adrp	x22, _native_rv32_split@PAGE
Lloh53:
    add	x22, x22, _native_rv32_split@PAGEOFF
    b	LBB2_76
LBB2_74:                                ; %next.469
                                        ;   in Loop: Header=BB2_76 Depth=1
    add	x8, x8, #320
    dup.2d	v0, x9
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
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x1, x22
    mov	x3, x20
    bl	_asmx_render
    add	x8, x25, #2
LBB2_75:                                ; %bb.next_rv32
                                        ;   in Loop: Header=BB2_76 Depth=1
    add	x20, x20, #10
    add	x23, x23, #1
    mov	x25, x8
    subs	x21, x21, #1
    b.eq	LBB2_95
LBB2_76:                                ; %next.446
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w9, [x23]
    add	x8, x25, #1
    cmp	w9, #1
    b.ne	LBB2_75
; %bb.77:                               ; %next.61.i232
                                        ;   in Loop: Header=BB2_76 Depth=1
    cmp	x25, #7
    b.hi	LBB2_80
; %bb.78:                               ; %next.72.i237
                                        ;   in Loop: Header=BB2_76 Depth=1
    add	x9, x24, x25, lsl #2
    ldrb	w10, [x9, #320]
    cbz	w10, LBB2_80
; %bb.79:                               ;   in Loop: Header=BB2_76 Depth=1
    add	x9, x9, #320
    b	LBB2_81
LBB2_80:                                ; %asmx_native_parameter.exit257.thread331
                                        ;   in Loop: Header=BB2_76 Depth=1
    mov	x9, #0                          ; =0x0
LBB2_81:                                ; %next.61.i261
                                        ;   in Loop: Header=BB2_76 Depth=1
    cmp	x8, #7
    b.hi	LBB2_83
; %bb.82:                               ; %next.72.i266
                                        ;   in Loop: Header=BB2_76 Depth=1
    add	x8, x24, x8, lsl #2
    ldrb	w10, [x8, #320]
    cbnz	w10, LBB2_74
LBB2_83:
    mov	w8, #1                          ; =0x1
    b	LBB2_96
LBB2_84:                                ; %next.291
    sub	x9, x22, #3
    cmn	x9, #2
    b.lo	LBB2_44
; %bb.85:                               ; %bb.alias_parameter.preheader
    cbz	x21, LBB2_95
; %bb.86:                               ; %next.391.lr.ph
    mov	x20, #0                         ; =0x0
    add	x25, x10, #24
    mov	w26, #3                         ; =0x3
    b	LBB2_89
LBB2_87:                                ; %bb.next_float
                                        ;   in Loop: Header=BB2_89 Depth=1
    add	x20, x20, #1
LBB2_88:                                ; %bb.next_alias
                                        ;   in Loop: Header=BB2_89 Depth=1
    add	x25, x25, #1
    subs	x21, x21, #1
    b.eq	LBB2_95
LBB2_89:                                ; %next.391
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x25]
    cmp	w8, #4
    b.lo	LBB2_88
; %bb.90:                               ; %next.400
                                        ;   in Loop: Header=BB2_89 Depth=1
    cmp	x22, #2
    b.ne	LBB2_93
; %bb.91:                               ; %bb.arm_alias
                                        ;   in Loop: Header=BB2_89 Depth=1
    cmp	w8, #7
    b.lo	LBB2_87
; %bb.92:                               ; %next.426
                                        ;   in Loop: Header=BB2_89 Depth=1
    mov	x23, x0
    mov	x0, x20
    bl	_asmx_arm_fp_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x0, x23
    mov	w3, #1                          ; =0x1
    bl	_asmx_arm_vector_low
    b	LBB2_87
LBB2_93:                                ; %next.402
                                        ;   in Loop: Header=BB2_89 Depth=1
    cmp	w8, #4
    b.eq	LBB2_87
; %bb.94:                               ; %next.406
                                        ;   in Loop: Header=BB2_89 Depth=1
    cmp	w8, #6
    csinc	x23, x26, xzr, hi
    mov	x24, x0
    mov	x0, x20
    bl	_asmx_x86_packed_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            ; =8192
    mov	x0, x24
    mov	x3, x23
    bl	_asmx_x86_sync_low
    b	LBB2_87
LBB2_95:                                ; %bb.emit
    mov	x0, x19
    ldr	x1, [sp]                        ; 8-byte Reload
    bl	_fputs
    cmn	w0, #1
    cset	w8, eq
LBB2_96:                                ; %common.ret
    mov	x0, x8
    ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
    add	sp, sp, #224
    ret
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdrp	Lloh44, Lloh48
    .loh AdrpLdr	Lloh44, Lloh45
    .loh AdrpAdrp	Lloh42, Lloh44
    .loh AdrpLdr	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .cfi_endproc
                                        ; -- End function
    .globl	_native_rv32_pair               ; -- Begin function native_rv32_pair
    .p2align	2
_native_rv32_pair:                      ; @native_rv32_pair
; %bb.0:                                ; %entry
    mov	w8, #10                         ; =0xa
Lloh54:
    adrp	x9, _native_rv32_pair_names@PAGE
Lloh55:
    add	x9, x9, _native_rv32_pair_names@PAGEOFF
    madd	x0, x0, x8, x9
    ret
    .loh AdrpAdd	Lloh54, Lloh55
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_native_arguments               ; @native_arguments
_native_arguments:
    .asciz	"rdi\000rsi\000rdx\000rcx\000r8\000\000r9\000\000\000\000\000\000\000\000\000\000x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000\000\000\000\000\000\000\000\000\000\000\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000ia0\000ia1\000ia2\000ia3\000ia4\000ia5\000ia6\000ia7\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11"

    .globl	_native_open                    ; @native_open
_native_open:
    .asciz	".func #s("

    .globl	_native_o32_parameters          ; @native_o32_parameters
_native_o32_parameters:
    .asciz	"r4\000\000r5\000\000r6\000\000r7\000"

    .globl	_native_out_parameters          ; @native_out_parameters
_native_out_parameters:
    .asciz	"o0\000\000o1\000\000o2\000\000o3\000\000o4\000\000o5\000"

    .globl	_native_rv32_pair_names         ; @native_rv32_pair_names
_native_rv32_pair_names:
    .asciz	"rv_pair_0\000rv_pair_1\000rv_pair_2\000rv_pair_3\000rv_pair_4\000rv_pair_5\000rv_pair_6\000rv_pair_7"

    .globl	_native_rv32_split              ; @native_rv32_split
_native_rv32_split:
    .asciz	"    mov32 #b, #s\n    lshr #c, #s, 32\n"

    .globl	_native_separator               ; @native_separator
_native_separator:
    .asciz	", "

    .globl	_native_parameter               ; @native_parameter
_native_parameter:
    .asciz	"#s"

    .globl	_native_typed_parameter         ; @native_typed_parameter
_native_typed_parameter:
    .asciz	"#b:#s"

    .globl	_native_result                  ; @native_result
_native_result:
    .asciz	") -> #s\n"

    .globl	_native_close                   ; @native_close
_native_close:
    .asciz	")\n"

    .globl	_native_narrow                  ; @native_narrow
_native_narrow:
    .asciz	"    mov32 #s, #s\n"

    .globl	_native_sign_extend             ; @native_sign_extend
_native_sign_extend:
    .asciz	"    mov32s #s, #s\n"

.subsections_via_symbols
