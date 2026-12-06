    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_lift_emit                      ; -- Begin function lift_emit
    .p2align	2
_lift_emit:                             ; @lift_emit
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
    .globl	_lift_gcc_marker                ; -- Begin function lift_gcc_marker
    .p2align	2
_lift_gcc_marker:                       ; @lift_gcc_marker
; %bb.0:                                ; %entry
    ldr	s0, [x0]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    cmp	x1, #1
    mov	w9, #19502                      ; =0x4c2e
    movk	w9, #16966, lsl #16
    ccmp	x8, x9, #0, eq
    cset	w9, ne
    cmp	x1, #2
    mov	w10, #19502                     ; =0x4c2e
    movk	w10, #17734, lsl #16
    ccmp	x8, x10, #0, eq
    csel	w8, wzr, w9, eq
    tbnz	w8, #0, LBB1_5
; %bb.1:                                ; %next.33
    ldrb	w8, [x0, #4]
    sub	w8, w8, #58
    cmn	w8, #10
    b.lo	LBB1_5
; %bb.2:                                ; %bb.digits.preheader
    add	x8, x0, #5
    mov	w0, #1                          ; =0x1
LBB1_3:                                 ; %bb.digits
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w9, [x8], #1
    cbz	w9, LBB1_6
; %bb.4:                                ; %next.49
                                        ;   in Loop: Header=BB1_3 Depth=1
    sub	w9, w9, #48
    cmp	w9, #10
    b.lo	LBB1_3
LBB1_5:
    mov	x0, #0                          ; =0x0
LBB1_6:                                 ; %common.ret
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lift_native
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
    .globl	_asmx_lift_native
    .p2align	2
_asmx_lift_native:                      ; @asmx_lift_native
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #352
    stp	d9, d8, [sp, #240]              ; 16-byte Folded Spill
    stp	x28, x27, [sp, #256]            ; 16-byte Folded Spill
    stp	x26, x25, [sp, #272]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #288]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #304]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #320]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #336]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 352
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
    mov	x28, x5
    stp	x0, x4, [sp, #224]              ; 16-byte Folded Spill
    mov	x21, x3
    mov	x20, x2
    mov	x25, x1
    bl	_tmpfile
    mov	x19, x0
    cbz	x0, LBB2_223
; %bb.1:                                ; %next.66
    ldr	x24, [x21, #8]
    movi.2d	v0, #0000000000000000
    str	d0, [x24, #9184]
    ldp	x22, x27, [x21, #40]
    ldr	x8, [x21, #32]
    str	x8, [sp, #112]                  ; 8-byte Spill
    ldrb	w26, [x25, #72]
    subs	w8, w26, #14
    str	w8, [sp, #52]                   ; 4-byte Spill
    cset	w8, eq
    str	x8, [sp, #88]                   ; 8-byte Spill
    cmp	w26, #3
    cset	w8, eq
    cmp	w26, #11
    and	x9, x26, #0xfe
    str	x8, [sp, #72]                   ; 8-byte Spill
    csinc	w8, w8, wzr, ne
    str	w8, [sp, #100]                  ; 4-byte Spill
    mov	w8, #2                          ; =0x2
    cmp	x9, #4
    csel	x8, x8, xzr, eq
    cmp	w26, #2
    cset	w10, eq
    ldrb	w9, [x25, #73]
    stp	w9, w10, [sp, #80]              ; 8-byte Folded Spill
    ldr	x9, [x25, #64]
    str	x9, [sp, #56]                   ; 8-byte Spill
    cinc	x8, x8, eq
    cmp	w26, #16
    mov	w9, #3                          ; =0x3
    csel	x8, x9, x8, eq
    str	x8, [sp, #216]                  ; 8-byte Spill
    str	q0, [x20, #160]
    ldr	x23, [x21]
    ldr	x21, [x20, #16]
    cbz	x21, LBB2_5
LBB2_2:                                 ; %next.127
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x26
    bl	_asmx_native_word_contract
    cbz	x0, LBB2_205
; %bb.3:                                ; %next.134
                                        ;   in Loop: Header=BB2_2 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    mov	x0, x22
    mov	x2, x21
    bl	_asmx_native_extern_line
    mov	x0, x22
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB2_205
; %bb.4:                                ; %next.148
                                        ;   in Loop: Header=BB2_2 Depth=1
    ldr	x21, [x21, #32]
    cbnz	x21, LBB2_2
LBB2_5:                                 ; %bb.next_line.preheader
    stp	x23, x27, [sp, #24]             ; 16-byte Folded Spill
    stp	xzr, xzr, [sp, #120]            ; 16-byte Folded Spill
    str	xzr, [sp, #64]                  ; 8-byte Spill
    str	xzr, [sp, #40]                  ; 8-byte Spill
    mov	x23, #0                         ; =0x0
    mov	x27, #0                         ; =0x0
    str	xzr, [sp, #104]                 ; 8-byte Spill
    cmp	w26, #11
    cset	w8, hi
    stp	x25, x8, [sp, #8]               ; 16-byte Folded Spill
    mov	w8, #9184                       ; =0x23e0
    add	x8, x24, x8
    str	x8, [sp, #136]                  ; 8-byte Spill
Lloh0:
    adrp	x8, lCPI2_0@PAGE
Lloh1:
    ldr	q0, [x8, lCPI2_0@PAGEOFF]
    str	q0, [sp, #192]                  ; 16-byte Spill
Lloh2:
    adrp	x8, lCPI2_1@PAGE
Lloh3:
    ldr	q0, [x8, lCPI2_1@PAGEOFF]
    str	q0, [sp, #144]                  ; 16-byte Spill
Lloh4:
    adrp	x8, lCPI2_2@PAGE
Lloh5:
    ldr	q0, [x8, lCPI2_2@PAGEOFF]
    str	q0, [sp, #176]                  ; 16-byte Spill
Lloh6:
    adrp	x8, lCPI2_3@PAGE
Lloh7:
    ldr	q0, [x8, lCPI2_3@PAGEOFF]
    str	q0, [sp, #160]                  ; 16-byte Spill
LBB2_6:                                 ; %bb.next_line
                                        ; =>This Inner Loop Header: Depth=1
    ldp	x2, x0, [sp, #216]              ; 16-byte Folded Reload
    mov	x1, x24
    ldr	x3, [sp, #232]                  ; 8-byte Reload
    mov	x4, x28
    bl	_asmx_host_tokenize
    cmn	x0, #1
    b.eq	LBB2_221
; %bb.7:                                ; %bb.next_line
                                        ;   in Loop: Header=BB2_6 Depth=1
    cbz	x0, LBB2_206
; %bb.8:                                ; %next.167
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [x24, #24]
    ldr	x25, [x24, #792]
    ldr	x8, [sp, #136]                  ; 8-byte Reload
    ld1r.2d	{ v0 }, [x8]
    ldp	q3, q1, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ldp	q2, q4, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    str	d8, [x20, #144]
    movi.2d	v0, #0000000000000000
    str	d0, [x22, #8224]
    cbz	x23, LBB2_12
; %bb.9:                                ; %bb.delay_slot
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
Lloh8:
    adrp	x1, _lift_nop@PAGE
Lloh9:
    add	x1, x1, _lift_nop@PAGEOFF
    bl	_asmx_streq
    and	x8, x0, #0x1
    cmp	x25, #1
    csel	x8, x8, xzr, eq
    cmp	x23, #3
    b.ls	LBB2_15
; %bb.10:                               ; %bb.sparc_slot
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x23, #5
    b.ne	LBB2_28
; %bb.11:                               ; %bb.sparc_restore
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_sparc_restore
    cmp	x0, #1
    b.eq	LBB2_30
    b	LBB2_221
LBB2_12:                                ; %next.180
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x0, x24, #24
    mov	x1, x25
    ldr	x2, [sp, #120]                  ; 8-byte Reload
    bl	_asmx_native_data_line
    cbz	x0, LBB2_23
; %bb.13:                               ; %next.180
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmn	x0, #1
    b.eq	LBB2_221
; %bb.14:                               ; %next.193
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    cmp	x0, #1
    cset	w8, eq
    str	x8, [sp, #120]                  ; 8-byte Spill
    b	LBB2_6
LBB2_15:                                ; %next.536
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x23, #1
    b.eq	LBB2_35
; %bb.16:                               ; %bb.mips_slot
                                        ;   in Loop: Header=BB2_6 Depth=1
    cbnz	x8, LBB2_20
; %bb.17:                               ; %next.544
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    cbz	x8, LBB2_221
; %bb.18:                               ; %next.546
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    ldr	x4, [sp, #112]                  ; 8-byte Reload
    mov	w5, #1                          ; =0x1
    ldr	x6, [sp, #64]                   ; 8-byte Reload
    ldr	x7, [sp, #88]                   ; 8-byte Reload
    bl	_asmx_lower_mips_o32
    cmp	x0, #1
    b.ne	LBB2_221
; %bb.19:                               ; %next.566
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x22
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB2_221
LBB2_20:                                ; %bb.delayed_transfer
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x23, #2
    mov	x23, #0                         ; =0x0
    mov	w8, #1                          ; =0x1
    cinc	x21, x8, eq
    b.ne	LBB2_36
; %bb.21:                               ; %bb.delayed_transfer
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #104]                  ; 8-byte Reload
    cbz	x8, LBB2_36
; %bb.22:                               ; %next.582
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    ldr	x8, [x8, #16]
    cmp	x8, #6
    ldr	x8, [sp, #112]                  ; 8-byte Reload
Lloh10:
    adrp	x9, _lift_void_return@PAGE
Lloh11:
    add	x9, x9, _lift_void_return@PAGEOFF
    csel	x0, x9, x8, eq
    b	LBB2_65
LBB2_23:                                ; %bb.text_line
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #1
    b.ne	LBB2_39
; %bb.24:                               ; %bb.text_line
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	LBB2_39
; %bb.25:                               ; %next.204
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x0, x24, #24
    mov	x1, x25
    mov	x2, x20
    bl	_asmx_x86_frame_registers
    cbz	x0, LBB2_220
; %bb.26:                               ; %next.213
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x20, #168]
    cbz	x8, LBB2_58
LBB2_27:                                ; %bb.x86_setcc
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    add	x4, x20, #40
    mov	x0, x22
    mov	x3, x25
    mov	x5, x20
    bl	_asmx_lower_x86_setcc
    ldr	w23, [sp, #84]                  ; 4-byte Reload
    cbnz	x0, LBB2_70
    b	LBB2_54
LBB2_28:                                ; %next.592
                                        ;   in Loop: Header=BB2_6 Depth=1
    cbnz	x8, LBB2_31
; %bb.29:                               ; %next.594
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    mov	w5, #1                          ; =0x1
    ldr	x6, [sp, #112]                  ; 8-byte Reload
    bl	_asmx_lower_sparc
    cmp	x0, #1
    b.ne	LBB2_221
LBB2_30:                                ; %next.623
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x22
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB2_221
LBB2_31:                                ; %bb.sparc_transfer
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x23, #5
    b.hi	LBB2_37
; %bb.32:                               ; %bb.sparc_return
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #104]                  ; 8-byte Reload
    cbz	x8, LBB2_46
; %bb.33:                               ; %next.637
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x2, [x8, #16]
    cmp	x2, #6
    b.ne	LBB2_44
; %bb.34:                               ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
Lloh12:
    adrp	x0, _lift_void_return@PAGE
Lloh13:
    add	x0, x0, _lift_void_return@PAGEOFF
    b	LBB2_47
LBB2_35:                                ; %next.540
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    ldr	x21, [sp, #128]                 ; 8-byte Reload
    cbnz	x8, LBB2_6
    b	LBB2_222
LBB2_36:                                ;   in Loop: Header=BB2_6 Depth=1
    ldr	x0, [sp, #112]                  ; 8-byte Reload
    b	LBB2_65
LBB2_37:                                ; %bb.sparc_branch
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x23, #7
    b.eq	LBB2_62
; %bb.38:                               ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    b	LBB2_63
LBB2_39:                                ; %bb.try_arm_tls
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #2
    b.ne	LBB2_48
; %bb.40:                               ; %bb.try_arm_tls
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	LBB2_48
; %bb.41:                               ; %next.289
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x0, x24, #24
    add	x3, x22, #2, lsl #12            ; =8192
    mov	x1, x25
    mov	x2, x20
    bl	_asmx_arm_frame_registers
    cbz	x0, LBB2_220
; %bb.42:                               ; %next.300
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_arm_tls_pointer
    cbnz	x0, LBB2_70
; %bb.43:                               ; %bb.arm_reservation
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_arm_reservation
    cbnz	x0, LBB2_70
    b	LBB2_57
LBB2_44:                                ; %next.643
                                        ;   in Loop: Header=BB2_6 Depth=1
    and	x8, x2, #0xfffffffffffffffe
    cmp	x8, #4
    b.ne	LBB2_46
; %bb.45:                               ; %next.649
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    mov	x0, x22
    bl	_asmx_sparc_float_return
    mov	x23, #0                         ; =0x0
    mov	x0, x22
    b	LBB2_47
LBB2_46:                                ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
Lloh14:
    adrp	x0, _lift_sparc_return@PAGE
Lloh15:
    add	x0, x0, _lift_sparc_return@PAGEOFF
LBB2_47:                                ; %bb.emit
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w21, #2                         ; =0x2
    b	LBB2_65
LBB2_48:                                ; %bb.try_rv32_pointer
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    ldr	w8, [sp, #100]                  ; 4-byte Reload
    eor	w8, w8, #0x1
    csinc	w8, w8, wzr, eq
    tbnz	w8, #0, LBB2_50
; %bb.49:                               ; %next.318
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x0, x24, #24
    mov	x1, x25
    mov	x2, x20
    ldr	x3, [sp, #72]                   ; 8-byte Reload
    bl	_asmx_rv_frame_registers
    cbz	x0, LBB2_220
LBB2_50:                                ; %bb.rv32_pointer
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w23, #0                         ; =0x0
    cmp	w26, #11
    b.ne	LBB2_54
; %bb.51:                               ; %bb.rv32_pointer
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	LBB2_54
; %bb.52:                               ; %next.334
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    ldr	x4, [sp, #64]                   ; 8-byte Reload
    mov	x5, x20
    bl	_asmx_lower_rv32_pointer
    cbnz	x0, LBB2_70
; %bb.53:                               ;   in Loop: Header=BB2_6 Depth=1
    mov	w23, #0                         ; =0x0
LBB2_54:                                ; %next.354
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    ldr	w8, [sp, #100]                  ; 4-byte Reload
    eor	w8, w8, #0x1
    csinc	w8, w8, wzr, eq
    tbnz	w8, #0, LBB2_56
; %bb.55:                               ; %next.359
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    mov	x5, x26
    bl	_asmx_lower_rv_reservation
    cbnz	x0, LBB2_70
LBB2_56:                                ; %bb.pointers
                                        ;   in Loop: Header=BB2_6 Depth=1
    tbz	w23, #0, LBB2_67
LBB2_57:                                ; %bb.arm_symbol
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_arm_address
    b	LBB2_70
LBB2_58:                                ; %next.217
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_x86_tls_dynamic
    cbnz	x0, LBB2_70
; %bb.59:                               ; %next.230
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_x86_tls_module
    cbnz	x0, LBB2_70
; %bb.60:                               ; %next.243
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_x86_tls_initial
    cbnz	x0, LBB2_70
; %bb.61:                               ; %next.256
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_x86_tls_pointer
    cbnz	x0, LBB2_70
    b	LBB2_27
LBB2_62:                                ; %next.661
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    movi.2d	v0, #0000000000000000
    stur	d0, [x20, #40]
LBB2_63:                                ; %bb.emit
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x0, [sp, #112]                  ; 8-byte Reload
LBB2_64:                                ; %bb.emit
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w21, #1                         ; =0x1
LBB2_65:                                ; %bb.emit
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x1, x19
    bl	_fputs
    mov	x27, x21
LBB2_66:                                ; %next.425
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [sp, #128]                 ; 8-byte Reload
    cmn	w0, #1
    b.ne	LBB2_6
    b	LBB2_222
LBB2_67:                                ; %next.392
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #3
    b.ne	LBB2_74
; %bb.68:                               ; %next.392
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	LBB2_74
; %bb.69:                               ; %next.397
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_rv_address
LBB2_70:                                ; %bb.symbol_status
                                        ;   in Loop: Header=BB2_6 Depth=1
    cbz	x0, LBB2_74
; %bb.71:                               ; %bb.symbol_status
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmn	x0, #1
    b.eq	LBB2_221
; %bb.72:                               ; %next.425
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x22
LBB2_73:                                ; %next.425
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x1, x19
    bl	_fputs
    mov	x23, #0                         ; =0x0
    b	LBB2_66
LBB2_74:                                ; %bb.labels
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
Lloh16:
    adrp	x1, _lift_globl@PAGE
Lloh17:
    add	x1, x1, _lift_globl@PAGEOFF
    bl	_asmx_streq
    cbnz	x0, LBB2_76
; %bb.75:                               ; %next.440
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
Lloh18:
    adrp	x1, _lift_global@PAGE
Lloh19:
    add	x1, x1, _lift_global@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB2_83
LBB2_76:                                ; %bb.global_label
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x25, #2
    b.ne	LBB2_221
; %bb.77:                               ; %next.668
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x0, [sp, #128]                  ; 8-byte Reload
    cbz	x0, LBB2_81
; %bb.78:                               ; %next.670
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #80]                   ; 4-byte Reload
    cbnz	w8, LBB2_224
; %bb.79:                               ; %next.670
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #2
    b.ne	LBB2_224
; %bb.80:                               ; %next.676
                                        ;   in Loop: Header=BB2_6 Depth=1
    bl	_free
    mov	x27, #0                         ; =0x0
LBB2_81:                                ; %bb.copy_name
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [x24, #32]
    mov	x0, x21
    bl	_asmx_is_identifier
    cbz	x0, LBB2_205
; %bb.82:                               ; %next.685
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	_strdup
    mov	x23, #0                         ; =0x0
    mov	x21, #0                         ; =0x0
    str	x0, [sp, #128]                  ; 8-byte Spill
    cbnz	x0, LBB2_6
    b	LBB2_222
LBB2_83:                                ; %next.448
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x25, #2
    b.ne	LBB2_94
; %bb.84:                               ; %next.452
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x24, #32]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB2_94
; %bb.85:                               ; %bb.label
                                        ;   in Loop: Header=BB2_6 Depth=1
    cbz	x27, LBB2_124
; %bb.86:                               ; %next.692
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    mov	x1, x27
    bl	_lift_gcc_marker
    mov	x23, #0                         ; =0x0
    cbnz	x0, LBB2_6
; %bb.87:                               ; %next.699
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
Lloh20:
    adrp	x1, _lift_end@PAGE
Lloh21:
    add	x1, x1, _lift_end@PAGEOFF
    mov	w2, #10                         ; =0xa
    bl	_strncmp
    cbz	w0, LBB2_161
; %bb.88:                               ; %bb.block
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #48]
    cbnz	w8, LBB2_221
; %bb.89:                               ; %next.716
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w8, #1                          ; =0x1
    strb	w8, [x20, #49]
    movi.2d	v0, #0000000000000000
    str	d0, [x20, #40]
    mov	x0, x21
    bl	_asmx_native_label
    cbz	x0, LBB2_221
; %bb.90:                               ; %next.725
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x25, x0
    cmp	w26, #11
    b.hi	LBB2_93
; %bb.91:                               ; %next.725
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w8, #2060                       ; =0x80c
    lsr	w8, w8, w26
    tbz	w8, #0, LBB2_93
; %bb.92:                               ; %next.730
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_reservation_label
    cbz	x0, LBB2_221
LBB2_93:                                ; %bb.emit_block
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x2, x22, #2, lsl #12            ; =8192
    mov	x0, x22
Lloh22:
    adrp	x1, _lift_block@PAGE
Lloh23:
    add	x1, x1, _lift_block@PAGEOFF
    mov	x3, x25
    bl	_asmx_render
    mov	x0, x22
    mov	x1, x19
    bl	_fputs
    mov	x23, #0                         ; =0x0
    mov	w27, #1                         ; =0x1
    b	LBB2_66
LBB2_94:                                ; %bb.metadata
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x21]
    cmp	w8, #46
    b.ne	LBB2_105
; %bb.95:                               ; %next.466
                                        ;   in Loop: Header=BB2_6 Depth=1
    and	x8, x26, #0xfe
    cmp	x8, #14
    b.ne	LBB2_97
; %bb.96:                               ; %next.468
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x0, x24, #24
    mov	x1, x25
    ldr	x2, [sp, #40]                   ; 8-byte Reload
    bl	_asmx_mips_o32_reorder
    str	x0, [sp, #40]                   ; 8-byte Spill
LBB2_97:                                ; %bb.known_metadata
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #16
    b.ne	LBB2_99
; %bb.98:                               ; %next.477
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	_asmx_sparc_metadata
    mov	x23, #0                         ; =0x0
    cbnz	x0, LBB2_6
LBB2_99:                                ; %bb.general_metadata
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	_asmx_native_metadata
    mov	x23, #0                         ; =0x0
    cbnz	x0, LBB2_6
; %bb.100:                              ; %next.487
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
Lloh24:
    adrp	x1, _lift_section@PAGE
Lloh25:
    add	x1, x1, _lift_section@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB2_221
; %bb.101:                              ; %next.487
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #2
    b.ne	LBB2_221
; %bb.102:                              ; %next.487
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x25, #2
    b.lo	LBB2_221
; %bb.103:                              ; %next.503
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [x24, #32]
    mov	x0, x21
Lloh26:
    adrp	x1, _lift_gnu_stack@PAGE
Lloh27:
    add	x1, x1, _lift_gnu_stack@PAGEOFF
    bl	_asmx_streq
    mov	x23, #0                         ; =0x0
    mov	w27, #2                         ; =0x2
    cbnz	x0, LBB2_6
; %bb.104:                              ; %next.513
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
Lloh28:
    adrp	x1, _lift_quoted_stack@PAGE
Lloh29:
    add	x1, x1, _lift_quoted_stack@PAGEOFF
    bl	_asmx_streq
    mov	x23, #0                         ; =0x0
    mov	w27, #2                         ; =0x2
    ldr	x21, [sp, #128]                 ; 8-byte Reload
    cbnz	x0, LBB2_6
    b	LBB2_222
LBB2_105:                               ; %bb.opcode
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x27, #1
    b.ne	LBB2_221
; %bb.106:                              ; %next.849
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #3
    ldr	x23, [sp, #32]                  ; 8-byte Reload
    b.ls	LBB2_112
LBB2_107:                               ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #9
    b.gt	LBB2_120
; %bb.108:                              ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #3
    b.gt	LBB2_134
; %bb.109:                              ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #1
    b.eq	LBB2_153
; %bb.110:                              ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #2
    b.eq	LBB2_168
; %bb.111:                              ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #3
    b.eq	LBB2_138
    b	LBB2_163
LBB2_112:                               ; %next.853
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x24, #24
    mov	x0, x19
    mov	x2, x25
    mov	x3, x26
    mov	x4, x20
    mov	x5, x22
    bl	_asmx_lift_tail
    tbnz	x0, #63, LBB2_221
; %bb.113:                              ; %next.870
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    mov	w27, #2                         ; =0x2
    cbnz	x0, LBB2_6
; %bb.114:                              ; %next.872
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #1
    b.ne	LBB2_118
; %bb.115:                              ; %next.876
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x21]
    cmp	w8, #106
    b.ne	LBB2_118
; %bb.116:                              ; %next.882
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #48]
    cbnz	w8, LBB2_221
; %bb.117:                              ; %next.886
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w8, #1                          ; =0x1
    strb	w8, [x20, #49]
LBB2_118:                               ; %bb.stack
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x24, #24
    mov	x0, x19
    mov	x2, x25
    mov	x3, x26
    mov	x4, x20
    mov	x5, x22
    bl	_asmx_lift_stack
    cbz	x0, LBB2_152
; %bb.119:                              ; %bb.stack
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    mov	w27, #1                         ; =0x1
    ldr	x21, [sp, #128]                 ; 8-byte Reload
    cmn	x0, #1
    b.ne	LBB2_6
    b	LBB2_222
LBB2_120:                               ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #13
    b.le	LBB2_136
; %bb.121:                              ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #52]                   ; 4-byte Reload
    cmp	w8, #2
    b.hs	LBB2_158
; %bb.122:                              ; %bb.mips_o32
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    ldr	x4, [sp, #112]                  ; 8-byte Reload
    mov	x5, #0                          ; =0x0
    ldr	x6, [sp, #64]                   ; 8-byte Reload
    ldr	x7, [sp, #88]                   ; 8-byte Reload
    bl	_asmx_lower_mips_o32
    mov	x21, x0
    cmp	x0, #3
    b.eq	LBB2_170
; %bb.123:                              ; %bb.mips_o32
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w23, #2                         ; =0x2
    mov	w27, #1                         ; =0x1
    cmp	x21, #4
    b.eq	LBB2_6
    b	LBB2_179
LBB2_124:                               ; %bb.function_entry
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x25, [sp, #128]                 ; 8-byte Reload
    cbnz	x25, LBB2_129
; %bb.125:                              ; %next.756
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #80]                   ; 4-byte Reload
    cbnz	w8, LBB2_127
; %bb.126:                              ; %next.758
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_get_native_signature
    cbz	x0, LBB2_205
LBB2_127:                               ; %bb.implicit_entry
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	_asmx_is_identifier
    cbz	x0, LBB2_205
; %bb.128:                              ; %next.770
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    bl	_strdup
    mov	x25, x0
    cbz	x0, LBB2_205
LBB2_129:                               ; %bb.match_entry
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x21
    mov	x1, x25
    bl	_asmx_streq
    cbz	x0, LBB2_225
; %bb.130:                              ; %next.782
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x25
    mov	x1, x20
    bl	_asmx_get_native_signature
    str	x0, [sp, #104]                  ; 8-byte Spill
    cbz	x0, LBB2_144
; %bb.131:                              ; %next.789
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x0, #8]
    cbnz	x8, LBB2_225
; %bb.132:                              ; %next.793
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x21, x0
    mov	x1, x26
    bl	_asmx_native_word_contract
    cbz	x0, LBB2_225
; %bb.133:                              ; %next.800
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w8, #1                          ; =0x1
    str	x8, [x21, #8]
    ldr	x8, [x20, #8]
    sub	x8, x8, #1
    dup.2d	v0, x8
    ldp	q5, q4, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ldp	q7, q6, [sp, #144]              ; 32-byte Folded Reload
    ushl.2d	v2, v0, v7
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #8]
    ldr	x8, [x21]
    str	x8, [sp, #56]                   ; 8-byte Spill
    ldr	x8, [x21, #16]
    b	LBB2_146
LBB2_134:                               ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    sub	w8, w26, #4
    cmp	w8, #2
    b.hs	LBB2_163
; %bb.135:                              ; %bb.arm
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x26
    bl	_asmx_lower_arm32
    b	LBB2_178
LBB2_136:                               ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #10
    b.eq	LBB2_162
; %bb.137:                              ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #11
    b.ne	LBB2_163
LBB2_138:                               ; %bb.maybe_rv_float
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x26
    bl	_asmx_lower_rv_atomic
    cbnz	x0, LBB2_178
; %bb.139:                              ; %next.1075
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #3
    b.ne	LBB2_141
; %bb.140:                              ; %next.1079
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_lower_rv_float
    cbnz	x0, LBB2_178
LBB2_141:                               ; %bb.integer_risc
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x26
    bl	_asmx_lower_data_address
    cbnz	x0, LBB2_178
; %bb.142:                              ; %next.1103
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x26
    bl	_asmx_lower_risc_integer
    cbnz	x0, LBB2_178
; %bb.143:                              ; %next.1116
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x26
    bl	_asmx_lower_risc_full
    b	LBB2_178
LBB2_144:                               ; %bb.positional_arity
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	w8, [sp, #80]                   ; 4-byte Reload
    cbz	w8, LBB2_225
; %bb.145:                              ;   in Loop: Header=BB2_6 Depth=1
    mov	x8, #0                          ; =0x0
    ldp	q5, q4, [sp, #176]              ; 32-byte Folded Reload
    ldp	q7, q6, [sp, #144]              ; 32-byte Folded Reload
LBB2_146:                               ; %bb.function_header
                                        ;   in Loop: Header=BB2_6 Depth=1
    dup.2d	v0, x8
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v7
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #152]
    mov	x0, x20
    bl	_asmx_reset_native_stack
    and	x8, x26, #0xfe
    cmp	x8, #14
    b.ne	LBB2_148
; %bb.147:                              ; %next.822
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x21, [sp, #104]                 ; 8-byte Reload
    mov	x0, x21
    bl	_asmx_mips_o32_pointer_mask
    mov	x4, x21
    b	LBB2_150
LBB2_148:                               ; %bb.rv32_header
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #11
    ldr	x4, [sp, #104]                  ; 8-byte Reload
    b.ne	LBB2_151
; %bb.149:                              ; %next.827
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x4
    bl	_asmx_rv32_pointer_mask
    ldr	x4, [sp, #104]                  ; 8-byte Reload
LBB2_150:                               ; %bb.write_header
                                        ;   in Loop: Header=BB2_6 Depth=1
    str	x0, [sp, #64]                   ; 8-byte Spill
LBB2_151:                               ; %bb.write_header
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x19
    mov	x1, x25
    mov	x2, x26
    ldr	x3, [sp, #56]                   ; 8-byte Reload
    mov	x5, x22
    bl	_asmx_native_header
    mov	x23, #0                         ; =0x0
    mov	w27, #1                         ; =0x1
    str	x25, [sp, #128]                 ; 8-byte Spill
    mov	x21, x25
    cbz	w0, LBB2_6
    b	LBB2_222
LBB2_152:                               ; %next.907
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #1
    ldr	x23, [sp, #32]                  ; 8-byte Reload
    b.ne	LBB2_164
LBB2_153:                               ; %bb.x86_registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    bl	_asmx_lower_x86_division
    cbnz	x0, LBB2_178
; %bb.154:                              ; %next.959
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    add	x4, x20, #40
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_lower_x86_atomic
    cbnz	x0, LBB2_178
; %bb.155:                              ; %next.972
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x23
    mov	x3, x25
    bl	_asmx_lower_x86_packed
    cbnz	x0, LBB2_169
; %bb.156:                              ; %next.983
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    add	x4, x20, #40
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_lower_x86_float
    cbnz	x0, LBB2_178
; %bb.157:                              ; %next.996
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    add	x4, x20, #40
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_lower_x86_full
    b	LBB2_178
LBB2_158:                               ; %bb.registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #16
    b.ne	LBB2_163
; %bb.159:                              ; %bb.sparc_registers
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x20
    mov	x5, #0                          ; =0x0
    ldr	x6, [sp, #112]                  ; 8-byte Reload
    bl	_asmx_lower_sparc
    mov	x21, x0
    cmp	x0, #3
    b.lo	LBB2_179
; %bb.160:                              ; %next.1204
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x23, x21, #1
    mov	w27, #1                         ; =0x1
    mov	x0, x22
    cmp	x21, #4
    mov	w21, #1                         ; =0x1
    b.ls	LBB2_6
    b	LBB2_65
LBB2_161:                               ; %next.708
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    ldr	x21, [sp, #128]                 ; 8-byte Reload
    cmp	x27, #2
    mov	w27, #2                         ; =0x2
    b.eq	LBB2_6
    b	LBB2_222
LBB2_162:                               ; %bb.i386
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    add	x5, x20, #40
    mov	x0, x22
    mov	x3, x25
    ldr	x4, [sp, #56]                   ; 8-byte Reload
    bl	_asmx_lower_i386
    b	LBB2_178
LBB2_163:                               ; %bb.other
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    mov	x4, x26
    bl	_asmx_lower_other
    b	LBB2_178
LBB2_164:                               ; %next.909
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x21]
    and	w8, w8, #0xff
    cmp	w26, #2
    b.ne	LBB2_171
; %bb.165:                              ; %bb.arm_control
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w8, #98
    b.eq	LBB2_173
; %bb.166:                              ; %switch.early.test
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrh	w8, [x21]
    mov	w9, #25187                      ; =0x6263
    cmp	w8, w9
    b.eq	LBB2_173
; %bb.167:                              ; %switch.early.test
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w9, #25204                      ; =0x6274
    cmp	w8, w9
    b.eq	LBB2_173
LBB2_168:                               ; %next.1018
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x23
    mov	x3, x25
    bl	_asmx_lower_arm_packed
    cbz	x0, LBB2_175
LBB2_169:                               ;   in Loop: Header=BB2_6 Depth=1
    mov	x27, x0
    ldr	x0, [sp, #32]                   ; 8-byte Reload
    b	LBB2_73
LBB2_170:                               ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x22
    mov	x23, x21
    b	LBB2_64
LBB2_171:                               ; %bb.control_check
                                        ;   in Loop: Header=BB2_6 Depth=1
    sub	w8, w8, #98
    cmp	w8, #8
    b.hi	LBB2_107
; %bb.172:                              ; %bb.control_check
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w9, #259                        ; =0x103
    lsr	w8, w9, w8
    tbz	w8, #0, LBB2_107
LBB2_173:                               ; %next.939
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #48]
    cbnz	w8, LBB2_221
; %bb.174:                              ; %next.943
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	w8, #1                          ; =0x1
    strb	w8, [x20, #49]
    b	LBB2_107
LBB2_175:                               ; %next.1029
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_lower_arm_atomic
    cbnz	x0, LBB2_178
; %bb.176:                              ; %next.1040
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_lower_arm_flags
    cbnz	x0, LBB2_178
; %bb.177:                              ; %next.1051
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    add	x2, x24, #24
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_lower_arm_float
    cbz	x0, LBB2_141
LBB2_178:                               ; %bb.status
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x21, x0
LBB2_179:                               ; %bb.status
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x21, #2
    b.eq	LBB2_182
; %bb.180:                              ; %bb.status
                                        ;   in Loop: Header=BB2_6 Depth=1
    cbz	x21, LBB2_221
; %bb.181:                              ;   in Loop: Header=BB2_6 Depth=1
    mov	x23, #0                         ; =0x0
    mov	x0, x22
    b	LBB2_65
LBB2_182:                               ; %next.1217
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [x20, #24]
    cbnz	x8, LBB2_221
; %bb.183:                              ; %next.1221
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #50]
    cbz	w8, LBB2_221
; %bb.184:                              ; %next.1225
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x8, [sp, #104]                  ; 8-byte Reload
    cbz	x8, LBB2_199
; %bb.185:                              ; %next.1229
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x25, [x8, #16]
    cmp	x25, #6
    b.ne	LBB2_187
; %bb.186:                              ;   in Loop: Header=BB2_6 Depth=1
Lloh30:
    adrp	x0, _lift_void_return@PAGE
Lloh31:
    add	x0, x0, _lift_void_return@PAGEOFF
    b	LBB2_200
LBB2_187:                               ; %next.1235
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #11
    b.ne	LBB2_190
; %bb.188:                              ; %next.1235
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x25, #1
    b.ne	LBB2_190
; %bb.189:                              ;   in Loop: Header=BB2_6 Depth=1
Lloh32:
    adrp	x0, _lift_rv32_return@PAGE
Lloh33:
    add	x0, x0, _lift_rv32_return@PAGEOFF
    b	LBB2_200
LBB2_190:                               ; %next.1242
                                        ;   in Loop: Header=BB2_6 Depth=1
    and	x8, x25, #0x6
    cmp	x8, #4
    ccmp	x25, #7, #2, ne
    b.lo	LBB2_199
; %bb.191:                              ; %bb.typed_result
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x26
    mov	x1, #0                          ; =0x0
    mov	x2, x25
    bl	_asmx_native_fp_register
    mov	x21, x0
    cmp	w26, #1
    b.ne	LBB2_194
; %bb.192:                              ; %bb.x86_result
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x22
    cmp	x25, #4
    b.eq	LBB2_197
; %bb.193:                              ; %next.1299
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x25, #6
    mov	w8, #2                          ; =0x2
    csel	x25, x8, xzr, hi
    mov	x0, #0                          ; =0x0
    bl	_asmx_x86_packed_name
    mov	x2, x0
    add	x1, x22, #2, lsl #12            ; =8192
    mov	x0, x22
    mov	x3, x25
    bl	_asmx_x86_sync_low
    b	LBB2_197
LBB2_194:                               ; %next.1262
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #2
    b.ne	LBB2_201
; %bb.195:                              ; %next.1262
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x25, #6
    b.ls	LBB2_201
; %bb.196:                              ; %bb.arm_result
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    mov	x0, x22
    mov	x2, x21
    mov	x3, #0                          ; =0x0
    bl	_asmx_arm_vector_low
LBB2_197:                               ; %bb.x86_return
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x2, x22, #2, lsl #12            ; =8192
LBB2_198:                               ; %bb.emit
                                        ;   in Loop: Header=BB2_6 Depth=1
Lloh34:
    adrp	x1, _lift_typed_return@PAGE
Lloh35:
    add	x1, x1, _lift_typed_return@PAGEOFF
    mov	x3, x21
    bl	_asmx_render
LBB2_199:                               ; %bb.emit
                                        ;   in Loop: Header=BB2_6 Depth=1
    mov	x0, x22
LBB2_200:                               ; %bb.emit
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldr	x23, [sp, #16]                  ; 8-byte Reload
    b	LBB2_47
LBB2_201:                               ; %next.1267
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	w26, #3
    b.ne	LBB2_204
; %bb.202:                              ; %next.1267
                                        ;   in Loop: Header=BB2_6 Depth=1
    cmp	x25, #4
    b.ne	LBB2_204
; %bb.203:                              ; %bb.boxed_return
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x1, x22, #2, lsl #12            ; =8192
    mov	x0, x22
    mov	x2, x21
    bl	_asmx_rv_return_float
    b	LBB2_199
LBB2_204:                               ; %next.1276
                                        ;   in Loop: Header=BB2_6 Depth=1
    add	x2, x22, #2, lsl #12            ; =8192
    mov	x0, x22
    b	LBB2_198
LBB2_205:
    mov	x21, #0                         ; =0x0
    b	LBB2_222
LBB2_206:                               ; %bb.done
    ldp	x8, x9, [x20, #176]
    orr	x8, x9, x8
    cbnz	x8, LBB2_221
; %bb.207:                              ; %next.1349
    ldr	x8, [x20, #160]
    ldr	x21, [sp, #128]                 ; 8-byte Reload
    cbnz	x8, LBB2_222
; %bb.208:                              ; %next.1353
    ldr	x8, [x20, #168]
    cbnz	x8, LBB2_222
; %bb.209:                              ; %next.1357
    ldr	x8, [x20, #88]
    cbnz	x8, LBB2_222
; %bb.210:                              ; %next.1361
    ldp	x8, x9, [x20, #64]
    orr	x8, x9, x8
    cbnz	x8, LBB2_222
; %bb.211:                              ; %next.1361
    cbnz	x23, LBB2_222
; %bb.212:                              ; %next.1361
    cmp	x27, #2
    b.ne	LBB2_222
; %bb.213:                              ; %next.1376
    ldr	x8, [x20, #8]
    cbnz	x8, LBB2_222
; %bb.214:                              ; %bb.seen_externals.preheader
    ldr	x8, [x20, #16]
    ldr	x6, [sp, #24]                   ; 8-byte Reload
    ldr	x10, [sp, #8]                   ; 8-byte Reload
    cbz	x8, LBB2_217
LBB2_215:                               ; %next.1384
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x9, [x8, #8]
    cmp	x9, #3
    b.eq	LBB2_222
; %bb.216:                              ; %next.1390
                                        ;   in Loop: Header=BB2_215 Depth=1
    ldr	x8, [x8, #32]
    cbnz	x8, LBB2_215
LBB2_217:                               ; %bb.verify
    ldr	x1, [x10, #16]
    ldr	x3, [x10, #96]
    mov	w8, #8256                       ; =0x2040
    add	x4, x22, x8
    ldp	x0, x5, [sp, #224]              ; 16-byte Folded Reload
    mov	x2, x26
    bl	_asmx_verify_native
    cbnz	w0, LBB2_222
; %bb.218:                              ; %next.1415
    mov	x0, x19
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbnz	w0, LBB2_222
; %bb.219:                              ; %next.1422
    mov	x0, x21
    bl	_free
    b	LBB2_223
LBB2_220:                               ; %bb.unsaved_register
    str	d8, [x22, #8192]
Lloh36:
    adrp	x1, _lift_unsaved@PAGE
Lloh37:
    add	x1, x1, _lift_unsaved@PAGEOFF
    add	x2, x22, #2, lsl #12            ; =8192
    mov	x0, x22
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    dup.2d	v0, x22
    ldp	q3, q1, [sp, #176]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ldr	q2, [sp, #160]                  ; 16-byte Reload
    ushl.2d	v2, v0, v2
    ushl.2d	v0, v0, v3
    fmov	s3, w22
    lsr	w8, w22, #8
    mov.s	v3[1], w8
    uzp1.4s	v0, v2, v0
    xtn2.4s	v3, v1
    uzp1.8h	v0, v3, v0
    xtn.8b	v0, v0
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    str	d0, [x8, #152]
LBB2_221:                               ; %bb.release
    ldr	x21, [sp, #128]                 ; 8-byte Reload
LBB2_222:                               ; %bb.release
    mov	x0, x20
    bl	_asmx_clear_x86_tls
    mov	x0, x20
    bl	_asmx_clear_reservation
    mov	x0, x20
    bl	_asmx_clear_addresses
    mov	x0, x21
    bl	_free
    mov	x0, x19
    bl	_fclose
    mov	x19, #0                         ; =0x0
LBB2_223:                               ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #240]              ; 16-byte Folded Reload
    add	sp, sp, #352
    ret
LBB2_224:
    mov	x21, x0
    b	LBB2_222
LBB2_225:
    mov	x21, x25
    b	LBB2_222
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh36, Lloh37
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_lift_globl                     ; @lift_globl
_lift_globl:
    .asciz	".globl"

    .globl	_lift_global                    ; @lift_global
_lift_global:
    .asciz	".global"

    .globl	_lift_end                       ; @lift_end
_lift_end:
    .asciz	".Lfunc_end"

    .globl	_lift_section                   ; @lift_section
_lift_section:
    .asciz	".section"

    .globl	_lift_gnu_stack                 ; @lift_gnu_stack
_lift_gnu_stack:
    .asciz	".note.GNU-stack"

    .globl	_lift_quoted_stack              ; @lift_quoted_stack
_lift_quoted_stack:
    .asciz	"\".note.GNU-stack\""

    .globl	_lift_nop                       ; @lift_nop
_lift_nop:
    .asciz	"nop"

    .globl	_lift_block                     ; @lift_block
_lift_block:
    .asciz	"asmx_bb_#s:\n"

    .globl	_lift_void_return               ; @lift_void_return
_lift_void_return:
    .asciz	"    ret\n"

    .globl	_lift_typed_return              ; @lift_typed_return
_lift_typed_return:
    .asciz	"    ret #s\n"

    .globl	_lift_rv32_return               ; @lift_rv32_return
_lift_rv32_return:
    .asciz	"    mov32 __asmx_rv32_low, x10\n    shl __asmx_rv32_high, x11, 32\n    or __asmx_rv32_low, __asmx_rv32_low, __asmx_rv32_high\n    ret __asmx_rv32_low\n"

    .globl	_lift_sparc_return              ; @lift_sparc_return
_lift_sparc_return:
    .asciz	"    ret o0\n"

    .globl	_lift_unsaved                   ; @lift_unsaved
_lift_unsaved:
    .asciz	"asmx: line #0 modified callee-saved registers without saving them\n"

.subsections_via_symbols
