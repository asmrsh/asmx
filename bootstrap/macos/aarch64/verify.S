    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_append_host_pointer            ; -- Begin function append_host_pointer
    .p2align	2
_append_host_pointer:                   ; @append_host_pointer
; %bb.0:                                ; %entry
    mov	x8, #0                          ; =0x0
    subs	x9, x2, #1
    csinc	x10, x2, xzr, hi
LBB0_1:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    cmp	x3, #0
    csel	x11, x8, x9, eq
    strb	w1, [x11, x0]
    lsr	x1, x1, #8
    add	x8, x8, #1
    sub	x9, x9, #1
    cmp	x10, x8
    b.ne	LBB0_1
; %bb.2:                                ; %next.25
    add	x0, x2, x0
    ret
                                        ; -- End function
    .globl	_asmx_verify_native             ; -- Begin function asmx_verify_native
    .p2align	2
_asmx_verify_native:                    ; @asmx_verify_native
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #128
    stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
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
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    mov	x19, x6
    mov	x26, x5
    mov	x21, x4
    mov	x28, x3
    mov	x20, x2
    mov	x24, x1
    mov	x23, x0
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbz	w0, LBB1_3
LBB1_1:
    mov	w0, #1                          ; =0x1
LBB1_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
    add	sp, sp, #128
    ret
LBB1_3:                                 ; %next.44
    bl	_tmpfile
    cbz	x0, LBB1_1
; %bb.4:                                ; %next.47
    mov	x22, x0
    str	x19, [sp, #8]                   ; 8-byte Spill
Lloh0:
    adrp	x0, _verify_null@PAGE
Lloh1:
    add	x0, x0, _verify_null@PAGEOFF
Lloh2:
    adrp	x1, _verify_write@PAGE
Lloh3:
    add	x1, x1, _verify_write@PAGEOFF
    bl	_fopen
    cbz	x0, LBB1_43
; %bb.5:                                ; %next.56
    str	x0, [sp, #16]                   ; 8-byte Spill
    mov	w0, #1                          ; =0x1
    bl	_htonl
    mov	x27, x0
    mov	x8, #0                          ; =0x0
    subs	x25, x26, #1
    csinc	x19, x26, xzr, hi
    mov	x9, x25
    mov	x10, x24
LBB1_6:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x11, x9, x8, eq
    strb	w10, [x11, x21]
    lsr	x10, x10, #8
    add	x8, x8, #1
    sub	x9, x9, #1
    cmp	x19, x8
    b.ne	LBB1_6
; %bb.7:                                ; %append_host_pointer.exit
    mov	x9, #0                          ; =0x0
    add	x8, x26, x21
    mov	x10, x25
Lloh4:
    adrp	x11, _verify_no_config@PAGE
Lloh5:
    add	x11, x11, _verify_no_config@PAGEOFF
LBB1_8:                                 ; %bb.next.i72
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_8
; %bb.9:                                ; %append_host_pointer.exit85
    str	x22, [sp, #24]                  ; 8-byte Spill
    mov	x9, #0                          ; =0x0
    add	x8, x8, x26
    mov	x10, x25
Lloh6:
    adrp	x11, _verify_target@PAGE
Lloh7:
    add	x11, x11, _verify_target@PAGEOFF
LBB1_10:                                ; %bb.next.i88
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_10
; %bb.11:                               ; %append_host_pointer.exit101
    add	x22, x8, x26
    mov	x0, x20
    bl	_asmx_native_triple
    mov	x8, #0                          ; =0x0
    mov	x9, x25
LBB1_12:                                ; %bb.next.i104
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x10, x9, x8, eq
    strb	w0, [x10, x22]
    lsr	x0, x0, #8
    add	x8, x8, #1
    sub	x9, x9, #1
    cmp	x19, x8
    b.ne	LBB1_12
; %bb.13:                               ; %append_host_pointer.exit117
    mov	x9, #0                          ; =0x0
    add	x8, x22, x26
    mov	x10, x25
Lloh8:
    adrp	x11, _verify_object@PAGE
Lloh9:
    add	x11, x11, _verify_object@PAGEOFF
LBB1_14:                                ; %bb.next.i120
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_14
; %bb.15:                               ; %append_host_pointer.exit133
    mov	x9, #0                          ; =0x0
    add	x8, x8, x26
    mov	x10, x25
Lloh10:
    adrp	x11, _verify_language@PAGE
Lloh11:
    add	x11, x11, _verify_language@PAGEOFF
    ldr	x22, [sp, #24]                  ; 8-byte Reload
LBB1_16:                                ; %bb.next.i136
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_16
; %bb.17:                               ; %append_host_pointer.exit149
    mov	x9, #0                          ; =0x0
    add	x8, x8, x26
    mov	x10, x25
Lloh12:
    adrp	x11, _verify_assembler@PAGE
Lloh13:
    add	x11, x11, _verify_assembler@PAGEOFF
LBB1_18:                                ; %bb.next.i152
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_18
; %bb.19:                               ; %append_host_pointer.exit165
    mov	x9, #0                          ; =0x0
    add	x8, x8, x26
    mov	x10, x25
Lloh14:
    adrp	x11, _verify_warnings@PAGE
Lloh15:
    add	x11, x11, _verify_warnings@PAGEOFF
LBB1_20:                                ; %bb.next.i168
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_20
; %bb.21:                               ; %append_host_pointer.exit181
    add	x8, x8, x26
    cmp	x20, #5
    b.ne	LBB1_23
; %bb.22:
Lloh16:
    adrp	x9, _verify_thumb@PAGE
Lloh17:
    add	x9, x9, _verify_thumb@PAGEOFF
    b	LBB1_27
LBB1_23:                                ; %next.145
    and	x9, x20, #0xfffffffffffffffe
    cmp	x9, #6
    b.ne	LBB1_25
; %bb.24:
Lloh18:
    adrp	x9, _verify_power@PAGE
Lloh19:
    add	x9, x9, _verify_power@PAGEOFF
    b	LBB1_27
LBB1_25:                                ; %next.151
    and	x9, x20, #0xfffffffffffffffc
    cmp	x9, #12
    b.ne	LBB1_30
; %bb.26:                               ; %bb.mips_abi
Lloh20:
    adrp	x9, _verify_mips_o32@PAGE
Lloh21:
    add	x9, x9, _verify_mips_o32@PAGEOFF
Lloh22:
    adrp	x10, _verify_mips@PAGE
Lloh23:
    add	x10, x10, _verify_mips@PAGEOFF
    cmp	x20, #14
    csel	x9, x10, x9, lo
LBB1_27:                                ; %bb.next.i184.preheader
    mov	x10, #0                         ; =0x0
    mov	x11, x25
LBB1_28:                                ; %bb.next.i184
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x10, eq
    strb	w9, [x12, x8]
    lsr	x9, x9, #8
    add	x10, x10, #1
    sub	x11, x11, #1
    cmp	x19, x10
    b.ne	LBB1_28
; %bb.29:                               ; %append_host_pointer.exit197
    add	x8, x8, x26
LBB1_30:                                ; %bb.cpu
    cbz	x28, LBB1_34
; %bb.31:                               ; %bb.next.i200.preheader
    mov	x9, #0                          ; =0x0
    mov	x10, x25
LBB1_32:                                ; %bb.next.i200
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x11, x10, x9, eq
    strb	w28, [x11, x8]
    lsr	x28, x28, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_32
; %bb.33:                               ; %append_host_pointer.exit213
    add	x8, x8, x26
LBB1_34:                                ; %bb.files
    mov	x9, #0                          ; =0x0
Lloh24:
    adrp	x10, _verify_output@PAGE
Lloh25:
    add	x10, x10, _verify_output@PAGEOFF
    mov	x11, x25
LBB1_35:                                ; %bb.next.i216
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x11, x9, eq
    strb	w10, [x12, x8]
    lsr	x10, x10, #8
    add	x9, x9, #1
    sub	x11, x11, #1
    cmp	x19, x9
    b.ne	LBB1_35
; %bb.36:                               ; %append_host_pointer.exit229
    mov	x9, #0                          ; =0x0
    add	x8, x8, x26
    mov	x10, x25
Lloh26:
    adrp	x11, _verify_stdio@PAGE
Lloh27:
    add	x11, x11, _verify_stdio@PAGEOFF
LBB1_37:                                ; %bb.next.i232
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_37
; %bb.38:                               ; %append_host_pointer.exit245
    mov	x9, #0                          ; =0x0
    add	x8, x8, x26
    mov	x10, x25
Lloh28:
    adrp	x11, _verify_stdio@PAGE
Lloh29:
    add	x11, x11, _verify_stdio@PAGEOFF
LBB1_39:                                ; %bb.next.i248
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x19, x9
    b.ne	LBB1_39
; %bb.40:                               ; %append_host_pointer.exit261
    mov	x9, #0                          ; =0x0
    add	x8, x8, x26
LBB1_41:                                ; %bb.next.i264
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w27, #1
    csel	x10, x25, x9, eq
    strb	wzr, [x8, x10]
    add	x9, x9, #1
    sub	x25, x25, #1
    cmp	x19, x9
    b.ne	LBB1_41
; %bb.42:                               ; %append_host_pointer.exit277
    add	x5, x21, #128
    mov	x0, x24
    mov	x1, x21
    mov	x2, x23
    mov	x3, x22
    ldr	x19, [sp, #16]                  ; 8-byte Reload
    mov	x4, x19
    bl	_asmx_host_process
    mov	x23, x0
    mov	x0, x19
    bl	_fclose
    cbz	x23, LBB1_44
LBB1_43:                                ; %bb.close_failed
    mov	x0, x22
    bl	_fclose
    mov	w0, #1                          ; =0x1
    b	LBB1_2
LBB1_44:                                ; %next.242
    add	x2, x21, #136
    add	x3, x21, #208
    mov	x0, x22
    mov	x1, x20
    ldr	x4, [sp, #8]                    ; 8-byte Reload
    bl	_asmx_host_validate_object
    mov	x19, x0
    mov	x0, x22
    bl	_fclose
    orr	w0, w0, w19
    b	LBB1_2
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_codegen              ; -- Begin function asmx_host_codegen
    .p2align	2
_asmx_host_codegen:                     ; @asmx_host_codegen
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #128
    stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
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
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    mov	x23, x4
    mov	x19, x3
    mov	x24, x2
    mov	x26, x1
    str	x0, [sp, #24]                   ; 8-byte Spill
    ldp	x25, x21, [x1, #8]
    ldp	x8, x27, [x1, #48]
    str	x8, [sp, #8]                    ; 8-byte Spill
    mov	w0, #1                          ; =0x1
    bl	_htonl
    mov	x22, x0
    mov	x8, #0                          ; =0x0
    subs	x28, x23, #1
    csinc	x20, x23, xzr, hi
    mov	x9, x28
    str	x21, [sp, #16]                  ; 8-byte Spill
    mov	x10, x21
LBB2_1:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x9, x8, eq
    strb	w10, [x11, x19]
    lsr	x10, x10, #8
    add	x8, x8, #1
    sub	x9, x9, #1
    cmp	x20, x8
    b.ne	LBB2_1
; %bb.2:                                ; %append_host_pointer.exit
    mov	x9, #0                          ; =0x0
    add	x8, x23, x19
    mov	x10, x28
Lloh30:
    adrp	x11, _verify_no_config@PAGE
Lloh31:
    add	x11, x11, _verify_no_config@PAGEOFF
LBB2_3:                                 ; %bb.next.i119
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_3
; %bb.4:                                ; %append_host_pointer.exit132
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
Lloh32:
    adrp	x11, _verify_target@PAGE
Lloh33:
    add	x11, x11, _verify_target@PAGEOFF
LBB2_5:                                 ; %bb.next.i135
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_5
; %bb.6:                                ; %append_host_pointer.exit148
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
    mov	x11, x25
LBB2_7:                                 ; %bb.next.i151
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_7
; %bb.8:                                ; %append_host_pointer.exit164
    add	x21, x8, x23
Lloh34:
    adrp	x1, _output_object_mode@PAGE
Lloh35:
    add	x1, x1, _output_object_mode@PAGEOFF
    mov	x0, x27
    bl	_asmx_streq
    mov	x8, #0                          ; =0x0
    cbz	x0, LBB2_11
; %bb.9:                                ; %bb.next.i199.preheader
Lloh36:
    adrp	x9, _verify_object@PAGE
Lloh37:
    add	x9, x9, _verify_object@PAGEOFF
    mov	x10, x28
LBB2_10:                                ; %bb.next.i199
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x21]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_10
    b	LBB2_16
LBB2_11:                                ; %bb.next.i167.preheader
Lloh38:
    adrp	x9, _output_assembly@PAGE
Lloh39:
    add	x9, x9, _output_assembly@PAGEOFF
    mov	x10, x28
LBB2_12:                                ; %bb.next.i167
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x21]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_12
; %bb.13:                               ; %append_host_pointer.exit180
    add	x21, x21, x23
Lloh40:
    adrp	x1, _output_ir_mode@PAGE
Lloh41:
    add	x1, x1, _output_ir_mode@PAGEOFF
    mov	x0, x27
    bl	_asmx_streq
    cbz	x0, LBB2_17
; %bb.14:                               ; %bb.next.i183.preheader
    mov	x8, #0                          ; =0x0
Lloh42:
    adrp	x9, _output_llvm@PAGE
Lloh43:
    add	x9, x9, _output_llvm@PAGEOFF
    mov	x10, x28
LBB2_15:                                ; %bb.next.i183
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x21]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_15
LBB2_16:                                ; %append_host_pointer.exit212
    add	x21, x21, x23
LBB2_17:                                ; %bb.flags
    mov	x8, #0                          ; =0x0
Lloh44:
    adrp	x9, _verify_language@PAGE
Lloh45:
    add	x9, x9, _verify_language@PAGEOFF
    mov	x10, x28
LBB2_18:                                ; %bb.next.i215
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x21]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_18
; %bb.19:                               ; %append_host_pointer.exit228
    mov	x9, #0                          ; =0x0
    add	x8, x21, x23
    mov	x10, x28
Lloh46:
    adrp	x11, _output_ir_mode@PAGE
Lloh47:
    add	x11, x11, _output_ir_mode@PAGEOFF
LBB2_20:                                ; %bb.next.i231
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_20
; %bb.21:                               ; %append_host_pointer.exit244
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
Lloh48:
    adrp	x11, _output_optimization@PAGE
Lloh49:
    add	x11, x11, _output_optimization@PAGEOFF
LBB2_22:                                ; %bb.next.i247
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_22
; %bb.23:                               ; %append_host_pointer.exit260
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
Lloh50:
    adrp	x11, _output_warning@PAGE
Lloh51:
    add	x11, x11, _output_warning@PAGEOFF
LBB2_24:                                ; %bb.next.i263
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_24
; %bb.25:                               ; %append_host_pointer.exit276
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
Lloh52:
    adrp	x11, _output_significance@PAGE
Lloh53:
    add	x11, x11, _output_significance@PAGEOFF
LBB2_26:                                ; %bb.next.i279
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_26
; %bb.27:                               ; %append_host_pointer.exit292
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
Lloh54:
    adrp	x11, _output_identification@PAGE
Lloh55:
    add	x11, x11, _output_identification@PAGEOFF
LBB2_28:                                ; %bb.next.i295
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_28
; %bb.29:                               ; %append_host_pointer.exit308
    add	x27, x8, x23
    ldrb	w8, [x26, #105]
    cbz	w8, LBB2_35
; %bb.30:                               ; %next.434
Lloh56:
    adrp	x1, _output_aarch64@PAGE
Lloh57:
    add	x1, x1, _output_aarch64@PAGEOFF
    mov	x0, x25
    mov	w2, #7                          ; =0x7
    bl	_strncmp
    cbz	w0, LBB2_32
; %bb.31:                               ; %next.443
Lloh58:
    adrp	x1, _output_arm64@PAGE
Lloh59:
    add	x1, x1, _output_arm64@PAGEOFF
    mov	x0, x25
    mov	w2, #5                          ; =0x5
    bl	_strncmp
    cbnz	w0, LBB2_35
LBB2_32:                                ; %bb.next.i311.preheader
    mov	x8, #0                          ; =0x0
Lloh60:
    adrp	x9, _output_atomic_inline@PAGE
Lloh61:
    add	x9, x9, _output_atomic_inline@PAGEOFF
    mov	x10, x28
LBB2_33:                                ; %bb.next.i311
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x27]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_33
; %bb.34:                               ; %append_host_pointer.exit324
    add	x27, x27, x23
LBB2_35:                                ; %bb.target_class
    mov	x0, x25
    bl	_asmx_target_class
    cmp	w0, #1
    b.eq	LBB2_49
; %bb.36:                               ; %bb.target_class
    cmp	w0, #2
    b.eq	LBB2_40
; %bb.37:                               ; %bb.target_class
    cmp	w0, #3
    b.ne	LBB2_52
; %bb.38:                               ; %bb.next.i407.preheader
    mov	x8, #0                          ; =0x0
Lloh62:
    adrp	x9, _verify_thumb@PAGE
Lloh63:
    add	x9, x9, _verify_thumb@PAGEOFF
    mov	x10, x28
LBB2_39:                                ; %bb.next.i407
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x27]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_39
    b	LBB2_51
LBB2_40:                                ; %bb.next.i343.preheader
    mov	x8, #0                          ; =0x0
Lloh64:
    adrp	x9, _verify_mips@PAGE
Lloh65:
    add	x9, x9, _verify_mips@PAGEOFF
    mov	x10, x28
LBB2_41:                                ; %bb.next.i343
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x27]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_41
; %bb.42:                               ; %append_host_pointer.exit356
    mov	x9, #0                          ; =0x0
    add	x8, x27, x23
    mov	x10, x28
Lloh66:
    adrp	x11, _output_mips_calls@PAGE
Lloh67:
    add	x11, x11, _output_mips_calls@PAGEOFF
LBB2_43:                                ; %bb.next.i359
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_43
; %bb.44:                               ; %append_host_pointer.exit372
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
Lloh68:
    adrp	x11, _output_mips_pic@PAGE
Lloh69:
    add	x11, x11, _output_mips_pic@PAGEOFF
LBB2_45:                                ; %bb.next.i375
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_45
; %bb.46:                               ; %append_host_pointer.exit388
    mov	x9, #0                          ; =0x0
    add	x8, x8, x23
    mov	x10, x28
Lloh70:
    adrp	x11, _output_mips_data@PAGE
Lloh71:
    add	x11, x11, _output_mips_data@PAGEOFF
LBB2_47:                                ; %bb.next.i391
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x8]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_47
; %bb.48:                               ; %append_host_pointer.exit404
    add	x27, x8, x23
    b	LBB2_52
LBB2_49:                                ; %bb.next.i327.preheader
    mov	x8, #0                          ; =0x0
Lloh72:
    adrp	x9, _verify_power@PAGE
Lloh73:
    add	x9, x9, _verify_power@PAGEOFF
    mov	x10, x28
LBB2_50:                                ; %bb.next.i327
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x11, x10, x8, eq
    strb	w9, [x11, x27]
    lsr	x9, x9, #8
    add	x8, x8, #1
    sub	x10, x10, #1
    cmp	x20, x8
    b.ne	LBB2_50
LBB2_51:                                ; %append_host_pointer.exit420
    add	x27, x27, x23
LBB2_52:                                ; %bb.cpu
    cbz	x24, LBB2_56
; %bb.53:                               ; %bb.next.i423.preheader
    mov	x8, #0                          ; =0x0
    mov	x9, x28
LBB2_54:                                ; %bb.next.i423
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x10, x9, x8, eq
    strb	w24, [x10, x27]
    lsr	x24, x24, #8
    add	x8, x8, #1
    sub	x9, x9, #1
    cmp	x20, x8
    b.ne	LBB2_54
; %bb.55:                               ; %append_host_pointer.exit436
    add	x27, x27, x23
LBB2_56:                                ; %bb.paths
    mov	x9, #0                          ; =0x0
Lloh74:
    adrp	x8, _verify_stdio@PAGE
Lloh75:
    add	x8, x8, _verify_stdio@PAGEOFF
    mov	x10, x28
    mov	x11, x8
LBB2_57:                                ; %bb.next.i439
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x10, x9, eq
    strb	w11, [x12, x27]
    lsr	x11, x11, #8
    add	x9, x9, #1
    sub	x10, x10, #1
    cmp	x20, x9
    b.ne	LBB2_57
; %bb.58:                               ; %append_host_pointer.exit452
    mov	x10, #0                         ; =0x0
    add	x9, x27, x23
    mov	x11, x28
Lloh76:
    adrp	x12, _verify_output@PAGE
Lloh77:
    add	x12, x12, _verify_output@PAGEOFF
LBB2_59:                                ; %bb.next.i455
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x13, x11, x10, eq
    strb	w12, [x13, x9]
    lsr	x12, x12, #8
    add	x10, x10, #1
    sub	x11, x11, #1
    cmp	x20, x10
    b.ne	LBB2_59
; %bb.60:                               ; %append_host_pointer.exit468
    mov	x10, #0                         ; =0x0
    add	x9, x9, x23
    ldr	x11, [sp, #8]                   ; 8-byte Reload
    cmp	x11, #0
    csel	x8, x8, x11, eq
    mov	x11, x28
LBB2_61:                                ; %bb.next.i471
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x12, x11, x10, eq
    strb	w8, [x12, x9]
    lsr	x8, x8, #8
    add	x10, x10, #1
    sub	x11, x11, #1
    cmp	x20, x10
    b.ne	LBB2_61
; %bb.62:                               ; %append_host_pointer.exit484
    mov	x8, #0                          ; =0x0
    add	x9, x9, x23
LBB2_63:                                ; %bb.next.i487
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w22, #1
    csel	x10, x28, x8, eq
    strb	wzr, [x9, x10]
    add	x8, x8, #1
    sub	x28, x28, #1
    cmp	x20, x8
    b.ne	LBB2_63
; %bb.64:                               ; %append_host_pointer.exit500
    add	x3, x19, #256
    ldp	x0, x2, [sp, #16]               ; 16-byte Folded Reload
    mov	x1, x19
    ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
    add	sp, sp, #128
    b	_asmx_host_replace
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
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
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_verify_no_config               ; @verify_no_config
_verify_no_config:
    .asciz	"--no-default-config"

    .globl	_verify_target                  ; @verify_target
_verify_target:
    .asciz	"-target"

    .globl	_verify_object                  ; @verify_object
_verify_object:
    .asciz	"-c"

    .globl	_verify_language                ; @verify_language
_verify_language:
    .asciz	"-x"

    .globl	_verify_assembler               ; @verify_assembler
_verify_assembler:
    .asciz	"assembler"

    .globl	_verify_warnings                ; @verify_warnings
_verify_warnings:
    .asciz	"-Wa,--fatal-warnings,-L"

    .globl	_verify_thumb                   ; @verify_thumb
_verify_thumb:
    .asciz	"-mthumb"

    .globl	_verify_power                   ; @verify_power
_verify_power:
    .asciz	"-mabi=elfv2"

    .globl	_verify_mips                    ; @verify_mips
_verify_mips:
    .asciz	"-mabi=64"

    .globl	_verify_mips_o32                ; @verify_mips_o32
_verify_mips_o32:
    .asciz	"-mabi=32"

    .globl	_verify_output                  ; @verify_output
_verify_output:
    .asciz	"-o"

    .globl	_verify_stdio                   ; @verify_stdio
_verify_stdio:
    .asciz	"-"

    .globl	_verify_null                    ; @verify_null
_verify_null:
    .asciz	"/dev/null"

    .globl	_verify_write                   ; @verify_write
_verify_write:
    .asciz	"wb"

    .globl	_output_assembly                ; @output_assembly
_output_assembly:
    .asciz	"-S"

    .globl	_output_llvm                    ; @output_llvm
_output_llvm:
    .asciz	"-emit-llvm"

    .globl	_output_object_mode             ; @output_object_mode
_output_object_mode:
    .asciz	"obj"

    .globl	_output_ir_mode                 ; @output_ir_mode
_output_ir_mode:
    .asciz	"ir"

    .globl	_output_optimization            ; @output_optimization
_output_optimization:
    .asciz	"-O2"

    .globl	_output_warning                 ; @output_warning
_output_warning:
    .asciz	"-Wno-override-module"

    .globl	_output_significance            ; @output_significance
_output_significance:
    .asciz	"-fno-addrsig"

    .globl	_output_identification          ; @output_identification
_output_identification:
    .asciz	"-fno-ident"

    .globl	_output_mips_calls              ; @output_mips_calls
_output_mips_calls:
    .asciz	"-mno-abicalls"

    .globl	_output_mips_pic                ; @output_mips_pic
_output_mips_pic:
    .asciz	"-fno-pic"

    .globl	_output_mips_data               ; @output_mips_data
_output_mips_data:
    .asciz	"-G0"

    .globl	_output_atomic_inline           ; @output_atomic_inline
_output_atomic_inline:
    .asciz	"-mno-outline-atomics"

    .globl	_output_aarch64                 ; @output_aarch64
_output_aarch64:
    .asciz	"aarch64"

    .globl	_output_arm64                   ; @output_arm64
_output_arm64:
    .asciz	"arm64"

.subsections_via_symbols
