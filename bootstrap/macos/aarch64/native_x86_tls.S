    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_clear_x86_tls             ; -- Begin function asmx_clear_x86_tls
    .p2align	2
_asmx_clear_x86_tls:                    ; @asmx_clear_x86_tls
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #176]
    cbz	x0, LBB0_2
; %bb.1:                                ; %next.4
    bl	_free
LBB0_2:                                 ; %bb.cleared
    movi.2d	v0, #0000000000000000
    movi.2d	v1, #0000000000000000
    stp	q0, q0, [x19, #176]
    str	d1, [x19, #208]
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
                                        ; -- End function
    .globl	_ie_address                     ; -- Begin function ie_address
    .p2align	2
_ie_address:                            ; @ie_address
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
    cmp	x2, #5
    b.lo	LBB1_9
; %bb.1:                                ; %next.25
    mov	x22, x4
    mov	x20, x3
    mov	x23, x2
    mov	x21, x1
    mov	x19, x0
    ldr	x0, [x1, x0]
Lloh0:
    adrp	x1, _ie_fs@PAGE
Lloh1:
    add	x1, x1, _ie_fs@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB1_9
; %bb.2:                                ; %next.36
    add	x24, x19, #8
    ldr	x8, [x24, x21]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB1_9
; %bb.3:                                ; %next.47
    add	x25, x21, #16
    ldr	x0, [x25, x19]
    ldrb	w8, [x0]
    cmp	w8, #40
    b.ne	LBB1_6
LBB1_4:                                 ; %bb.open_paren
    ldr	x0, [x24, x25]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cmp	x0, x20
    b.ne	LBB1_9
; %bb.5:                                ; %next.94
    add	x0, x25, #16
    ldr	x8, [x0, x19]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB1_9
    b	LBB1_10
LBB1_6:                                 ; %next.58
    cmp	x23, #5
    b.eq	LBB1_9
; %bb.7:                                ; %next.62
    mov	x1, x22
    bl	_asmx_literal
    cbz	x0, LBB1_9
; %bb.8:                                ; %next.69
    add	x25, x21, #24
    ldr	x8, [x25, x19]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.eq	LBB1_4
LBB1_9:                                 ; %bb.no
    mov	x0, #0                          ; =0x0
LBB1_10:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .globl	_ie_register                    ; -- Begin function ie_register
    .p2align	2
_ie_register:                           ; @ie_register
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
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbnz	x0, LBB2_3
; %bb.1:                                ; %next.115
    mov	x0, x19
    mov	w1, #52                         ; =0x34
    bl	_asmx_x86_register
    cbnz	x0, LBB2_3
; %bb.2:                                ; %next.121
    mov	x0, x19
    mov	w1, #50                         ; =0x32
    bl	_asmx_x86_register
    cbz	x0, LBB2_4
LBB2_3:                                 ; %bb.done
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB2_4:                                 ; %next.127
    mov	x0, x19
    mov	w1, #49                         ; =0x31
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_x86_register
    .cfi_endproc
                                        ; -- End function
    .globl	_x86_tls_preserves_basis        ; -- Begin function x86_tls_preserves_basis
    .p2align	2
_x86_tls_preserves_basis:               ; @x86_tls_preserves_basis
; %bb.0:                                ; %entry
    ldr	h0, [x0]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    ldrb	w9, [x0, #2]
    mov	w10, #28525                     ; =0x6f6d
    cmp	x8, x10
    mov	w10, #118                       ; =0x76
    ccmp	w9, w10, #0, eq
    cset	w10, eq
    mov	w11, #25697                     ; =0x6461
    cmp	x8, x11
    mov	w11, #100                       ; =0x64
    ccmp	w9, w11, #0, eq
    csinc	w10, w10, wzr, ne
    mov	w11, #25964                     ; =0x656c
    cmp	x8, x11
    mov	w8, #97                         ; =0x61
    ccmp	w9, w8, #0, eq
    csinc	w0, w10, wzr, ne
    ret
                                        ; -- End function
    .globl	_x86_add_thread_pointer         ; -- Begin function x86_add_thread_pointer
    .p2align	2
_x86_add_thread_pointer:                ; @x86_add_thread_pointer
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #6
    b.ne	LBB4_8
; %bb.1:                                ; %next.176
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
    mov	x21, x2
    mov	x20, x0
    mov	x19, x1
    mov	x22, x4
    ldr	x0, [x2]
Lloh2:
    adrp	x1, _ie_add@PAGE
Lloh3:
    add	x1, x1, _ie_add@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_10
; %bb.2:                                ; %next.186
    ldr	x0, [x21, #8]
Lloh4:
    adrp	x1, _ie_fs@PAGE
Lloh5:
    add	x1, x1, _ie_fs@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_10
; %bb.3:                                ; %next.196
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB4_9
; %bb.4:                                ; %next.204
    ldr	x0, [x21, #24]
Lloh6:
    adrp	x1, _ie_zero@PAGE
Lloh7:
    add	x1, x1, _ie_zero@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_10
; %bb.5:                                ; %next.214
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_9
; %bb.6:                                ; %next.222
    ldr	x0, [x21, #40]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cmp	x0, x22
    b.ne	LBB4_9
; %bb.7:                                ; %next.233
    mov	x3, x22
Lloh8:
    adrp	x1, _ie_materialize@PAGE
Lloh9:
    add	x1, x1, _ie_materialize@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB4_10
LBB4_8:
    mov	x0, #0                          ; =0x0
    ret
LBB4_9:
    mov	x0, #0                          ; =0x0
LBB4_10:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_tls_initial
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
    .globl	_asmx_lower_x86_tls_initial
    .p2align	2
_asmx_lower_x86_tls_initial:            ; @asmx_lower_x86_tls_initial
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
    mov	x19, x4
    mov	x23, x3
    mov	x21, x2
    mov	x20, x1
    mov	x25, x0
    ldr	x22, [x2]
    ldr	x24, [x4, #192]
    cmp	x3, #7
    b.ne	LBB5_10
; %bb.1:                                ; %next.258
Lloh10:
    adrp	x1, _ie_mov@PAGE
Lloh11:
    add	x1, x1, _ie_mov@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB5_10
; %bb.2:                                ; %next.266
    ldr	x26, [x21, #8]
    mov	x0, x26
    bl	_asmx_x86_initial_symbol
    cbz	x0, LBB5_10
; %bb.3:                                ; %next.273
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB5_9
; %bb.4:                                ; %next.281
    ldr	x0, [x21, #24]
Lloh12:
    adrp	x1, _gd_rip@PAGE
Lloh13:
    add	x1, x1, _gd_rip@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB5_9
; %bb.5:                                ; %next.291
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB5_9
; %bb.6:                                ; %next.299
    ldr	x8, [x21, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_9
; %bb.7:                                ; %next.307
    ldr	x0, [x21, #48]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbz	x0, LBB5_9
; %bb.8:                                ; %next.315
    mov	x21, x0
Lloh14:
    adrp	x1, _ie_rsp@PAGE
Lloh15:
    add	x1, x1, _ie_rsp@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB5_36
LBB5_9:
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB5_35
LBB5_10:                                ; %bb.boundary
    cbz	x24, LBB5_34
; %bb.11:                               ; %next.351
    mov	x0, x25
    mov	x1, x20
    mov	x2, x21
    mov	x3, x23
    mov	x4, x24
    bl	_x86_add_thread_pointer
    cbz	x0, LBB5_13
; %bb.12:                               ; %bb.release
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #192]
    str	d0, [x19, #40]
    mov	w0, #1                          ; =0x1
    b	LBB5_35
LBB5_13:                                ; %next.364
    ldrb	w8, [x22]
    cmp	w8, #46
    b.eq	LBB5_17
; %bb.14:                               ; %next.364
    cmp	w8, #106
    b.eq	LBB5_17
; %bb.15:                               ; %next.375
Lloh16:
    adrp	x1, _gd_call@PAGE
Lloh17:
    add	x1, x1, _gd_call@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbnz	x0, LBB5_17
; %bb.16:                               ; %next.383
Lloh18:
    adrp	x1, _gd_callq@PAGE
Lloh19:
    add	x1, x1, _gd_callq@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB5_18
LBB5_17:                                ; %bb.clear
    mov	x0, #0                          ; =0x0
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #192]
    b	LBB5_35
LBB5_18:                                ; %next.391
    cmp	x23, #2
    b.ne	LBB5_20
; %bb.19:                               ; %next.395
    ldr	x8, [x21, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.eq	LBB5_17
    b	LBB5_21
LBB5_20:                                ; %bb.scan
    b.lo	LBB5_17
LBB5_21:                                ; %next.408.outer.preheader
    mov	w9, #1                          ; =0x1
    mov	w28, #1                         ; =0x1
LBB5_22:                                ; %next.408.outer
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_24 Depth 2
    str	x9, [sp, #8]                    ; 8-byte Spill
    lsl	x25, x28, #3
    sub	x26, x23, x28
    b	LBB5_24
LBB5_23:                                ; %bb.advance
                                        ;   in Loop: Header=BB5_24 Depth=2
    add	x28, x28, #1
    add	x25, x25, #8
    sub	x26, x26, #1
    cmp	x28, x23
    b.hs	LBB5_32
LBB5_24:                                ; %next.408
                                        ;   Parent Loop BB5_22 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x21
    mov	x1, x25
    mov	x2, x26
    mov	x3, x24
    mov	x4, x20
    bl	_ie_address
    cbnz	x0, LBB5_31
; %bb.25:                               ; %bb.other
                                        ;   in Loop: Header=BB5_24 Depth=2
    ldr	x27, [x21, x25]
    mov	x0, x27
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbnz	x0, LBB5_29
; %bb.26:                               ; %next.115.i
                                        ;   in Loop: Header=BB5_24 Depth=2
    mov	x0, x27
    mov	w1, #52                         ; =0x34
    bl	_asmx_x86_register
    cbnz	x0, LBB5_29
; %bb.27:                               ; %next.121.i
                                        ;   in Loop: Header=BB5_24 Depth=2
    mov	x0, x27
    mov	w1, #50                         ; =0x32
    bl	_asmx_x86_register
    cbnz	x0, LBB5_29
; %bb.28:                               ; %next.127.i
                                        ;   in Loop: Header=BB5_24 Depth=2
    mov	x0, x27
    mov	w1, #49                         ; =0x31
    bl	_asmx_x86_register
LBB5_29:                                ; %ie_register.exit
                                        ;   in Loop: Header=BB5_24 Depth=2
    cmp	x0, x24
    b.ne	LBB5_23
; %bb.30:                               ; %next.443
                                        ;   in Loop: Header=BB5_24 Depth=2
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #192]
    b	LBB5_23
LBB5_31:                                ; %bb.advance.thread
                                        ;   in Loop: Header=BB5_22 Depth=1
    mov	x26, x0
    mov	x0, x21
    mov	x1, x25
    bl	_asmx_x86_mark_initial_tls
    mov	w9, #0                          ; =0x0
    lsr	x8, x26, #3
    add	x28, x8, #1
    cmp	x28, x23
    b.lo	LBB5_22
    b	LBB5_33
LBB5_32:                                ; %bb.continuation
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    tbnz	w8, #0, LBB5_17
LBB5_33:                                ; %next.449
    ldr	h0, [x22]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    ldrb	w9, [x22, #2]
    cmp	w9, #118
    mov	w10, #28525                     ; =0x6f6d
    ccmp	x8, x10, #0, eq
    cset	w10, ne
    cmp	w9, #100
    mov	w11, #25697                     ; =0x6461
    ccmp	x8, x11, #0, eq
    cset	w11, ne
    mov	w12, #25964                     ; =0x656c
    cmp	x8, x12
    mov	w8, #97                         ; =0x61
    ccmp	w9, w8, #0, eq
    ccmp	w10, #0, #4, ne
    ccmp	w11, #0, #4, ne
    b.ne	LBB5_17
LBB5_34:
    mov	x0, #0                          ; =0x0
LBB5_35:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB5_36:                                ; %next.323
Lloh20:
    adrp	x3, _ie_initial@PAGE
Lloh21:
    add	x3, x3, _ie_initial@PAGEOFF
    mov	x0, x25
    mov	x1, x20
    mov	x2, x26
    bl	_asmx_x86_initial_tls
    cbz	x0, LBB5_9
; %bb.37:                               ; %next.335
Lloh22:
    adrp	x1, _ie_kill@PAGE
Lloh23:
    add	x1, x1, _ie_kill@PAGEOFF
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_render
    dup.2d	v0, x21
Lloh24:
    adrp	x8, lCPI5_0@PAGE
Lloh25:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh26:
    adrp	x8, lCPI5_1@PAGE
Lloh27:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh28:
    adrp	x8, lCPI5_2@PAGE
Lloh29:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh30:
    adrp	x8, lCPI5_3@PAGE
Lloh31:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #192]
    mov	w0, #1                          ; =0x1
    b	LBB5_35
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdd	Lloh22, Lloh23
    .cfi_endproc
                                        ; -- End function
    .globl	_x86_tls_local_name             ; -- Begin function x86_tls_local_name
    .p2align	2
_x86_tls_local_name:                    ; @x86_tls_local_name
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
    mov	x20, x1
    mov	x19, x0
    bl	_asmx_is_data_name
    cbz	x0, LBB6_4
; %bb.1:                                ; %next.470
    add	x21, x20, #56
    mov	w20, #1                         ; =0x1
LBB6_2:                                 ; %bb.externs
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x21, [x21]
    cbz	x21, LBB6_5
; %bb.3:                                ; %next.474
                                        ;   in Loop: Header=BB6_2 Depth=1
    ldr	x1, [x21, #8]
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB6_2
LBB6_4:
    mov	x20, #0                         ; =0x0
LBB6_5:                                 ; %common.ret
    mov	x0, x20
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_tls_module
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
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_x86_tls_module
    .p2align	2
_asmx_lower_x86_tls_module:             ; @asmx_lower_x86_tls_module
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
    ldr	x8, [x4, #200]
    cbz	x8, LBB7_23
; %bb.1:                                ; %next.496
    mov	x19, x4
    mov	x21, x3
    mov	x20, x2
    mov	x22, x1
Lloh32:
    adrp	x0, _ld_rax@PAGE
Lloh33:
    add	x0, x0, _ld_rax@PAGEOFF
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cmp	x21, #2
    b.lo	LBB7_24
; %bb.2:                                ; %next.506.lr.ph.lr.ph
    mov	x23, x0
    mov	w27, #0                         ; =0x0
    mov	w25, #1                         ; =0x1
Lloh34:
    adrp	x8, lCPI7_0@PAGE
Lloh35:
    ldr	q0, [x8, lCPI7_0@PAGEOFF]
    str	q0, [sp, #48]                   ; 16-byte Spill
Lloh36:
    adrp	x8, lCPI7_1@PAGE
Lloh37:
    ldr	q0, [x8, lCPI7_1@PAGEOFF]
    str	q0, [sp, #32]                   ; 16-byte Spill
Lloh38:
    adrp	x8, lCPI7_2@PAGE
Lloh39:
    ldr	q0, [x8, lCPI7_2@PAGEOFF]
    str	q0, [sp, #16]                   ; 16-byte Spill
Lloh40:
    adrp	x8, lCPI7_3@PAGE
Lloh41:
    ldr	q0, [x8, lCPI7_3@PAGEOFF]
    str	q0, [sp]                        ; 16-byte Spill
    mov	w28, #1                         ; =0x1
LBB7_3:                                 ; %next.506.lr.ph
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_5 Depth 2
                                        ;     Child Loop BB7_18 Depth 2
    lsl	x26, x25, #3
    b	LBB7_5
LBB7_4:                                 ; %bb.advance
                                        ;   in Loop: Header=BB7_5 Depth=2
    add	x25, x25, #1
    add	x26, x26, #8
    cmp	x25, x21
    b.hs	LBB7_21
LBB7_5:                                 ; %next.506
                                        ;   Parent Loop BB7_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x24, [x20, x26]
    mov	x0, x24
    bl	_asmx_x86_module_symbol
    cbnz	x0, LBB7_12
; %bb.6:                                ; %bb.other
                                        ;   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbnz	x0, LBB7_9
; %bb.7:                                ; %next.115.i
                                        ;   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #52                         ; =0x34
    bl	_asmx_x86_register
    cbnz	x0, LBB7_9
; %bb.8:                                ; %next.121.i
                                        ;   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #50                         ; =0x32
    bl	_asmx_x86_register
    cbz	x0, LBB7_11
LBB7_9:                                 ; %ie_register.exit
                                        ;   in Loop: Header=BB7_5 Depth=2
    cmp	x0, x23
    b.ne	LBB7_4
LBB7_10:                                ; %next.585
                                        ;   in Loop: Header=BB7_5 Depth=2
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #200]
    b	LBB7_4
LBB7_11:                                ; %next.127.i
                                        ;   in Loop: Header=BB7_5 Depth=2
    mov	x0, x24
    mov	w1, #49                         ; =0x31
    bl	_asmx_x86_register
    cmp	x0, x23
    b.eq	LBB7_10
    b	LBB7_4
LBB7_12:                                ; %next.516
                                        ;   in Loop: Header=BB7_3 Depth=1
    sub	x8, x21, x25
    cmp	x8, #4
    cset	w8, lo
    orr	w8, w27, w8
    tbnz	w8, #0, LBB7_27
; %bb.13:                               ; %next.525
                                        ;   in Loop: Header=BB7_3 Depth=1
    add	x8, x20, x26
    ldr	x9, [x8, #8]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	LBB7_27
; %bb.14:                               ; %next.536
                                        ;   in Loop: Header=BB7_3 Depth=1
    mov	x27, x0
    ldr	x0, [x8, #16]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cmp	x0, x23
    b.ne	LBB7_27
; %bb.15:                               ; %next.550
                                        ;   in Loop: Header=BB7_3 Depth=1
    add	x8, x20, x26
    ldr	x8, [x8, #24]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB7_27
; %bb.16:                               ; %next.561
                                        ;   in Loop: Header=BB7_3 Depth=1
    strb	wzr, [x27]
    mov	x0, x24
    bl	_asmx_is_data_name
    cbz	x0, LBB7_26
; %bb.17:                               ; %bb.externs.i.preheader
                                        ;   in Loop: Header=BB7_3 Depth=1
    add	x26, x19, #56
LBB7_18:                                ; %bb.externs.i
                                        ;   Parent Loop BB7_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x26, [x26]
    cbz	x26, LBB7_20
; %bb.19:                               ; %next.474.i
                                        ;   in Loop: Header=BB7_18 Depth=2
    ldr	x1, [x26, #8]
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB7_18
    b	LBB7_26
LBB7_20:                                ; %next.572
                                        ;   in Loop: Header=BB7_3 Depth=1
    mov	w28, #0                         ; =0x0
    mov	w8, #64                         ; =0x40
    strb	w8, [x27]
    dup.2d	v0, x24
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
    str	d0, [x22, #32]
    add	x25, x25, #4
    mov	w27, #1                         ; =0x1
    cmp	x25, x21
    b.lo	LBB7_3
    b	LBB7_22
LBB7_21:                                ; %bb.completed
    tbnz	w28, #0, LBB7_24
LBB7_22:                                ; %next.591
    ldr	x8, [x20]
    ldr	h0, [x8]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    ldrb	w8, [x8, #2]
    cmp	w8, #118
    mov	w10, #28525                     ; =0x6f6d
    ccmp	x9, x10, #0, eq
    cset	w10, ne
    cmp	w8, #100
    mov	w11, #25697                     ; =0x6461
    ccmp	x9, x11, #0, eq
    cset	w11, ne
    mov	w12, #25964                     ; =0x656c
    cmp	x9, x12
    mov	w9, #97                         ; =0x61
    ccmp	w8, w9, #0, eq
    ccmp	w10, #0, #4, ne
    ccmp	w11, #0, #4, ne
    b.ne	LBB7_24
LBB7_23:
    mov	x0, #0                          ; =0x0
    b	LBB7_25
LBB7_24:                                ; %bb.clear
    mov	x0, #0                          ; =0x0
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #200]
LBB7_25:                                ; %common.ret
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
LBB7_26:                                ; %x86_tls_local_name.exit.thread
    mov	w8, #64                         ; =0x40
    strb	w8, [x27]
LBB7_27:
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB7_25
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_resolve_tls_descriptor
lCPI8_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI8_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI8_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI8_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_x86_resolve_tls_descriptor
    .p2align	2
_x86_resolve_tls_descriptor:            ; @x86_resolve_tls_descriptor
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #5
    b.ne	LBB8_8
; %bb.1:                                ; %next.612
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
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB8_13
; %bb.2:                                ; %next.620
    mov	x21, x0
    mov	x20, x1
    mov	x19, x5
    mov	x24, x4
    mov	x22, x2
    ldr	x0, [x2, #24]
Lloh42:
    adrp	x1, _ld_rax@PAGE
Lloh43:
    add	x1, x1, _ld_rax@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB8_13
; %bb.3:                                ; %next.630
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB8_13
; %bb.4:                                ; %next.638
    ldr	x8, [x22, #8]
    ldrb	w9, [x8]
    cmp	w9, #42
    b.ne	LBB8_13
; %bb.5:                                ; %next.646
    add	x23, x8, #1
    mov	x22, x23
    ldrb	w8, [x22]
    cbz	w8, LBB8_13
LBB8_6:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB8_9
; %bb.7:                                ; %next.657
                                        ;   in Loop: Header=BB8_6 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, LBB8_6
    b	LBB8_13
LBB8_8:
    mov	x0, #-1                         ; =0xffffffffffffffff
    ret
LBB8_9:                                 ; %bb.relocation
Lloh44:
    adrp	x1, _descriptor_call@PAGE
Lloh45:
    add	x1, x1, _descriptor_call@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbnz	x0, LBB8_11
; %bb.10:                               ; %next.667
Lloh46:
    adrp	x1, _descriptor_lower_call@PAGE
Lloh47:
    add	x1, x1, _descriptor_lower_call@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB8_13
LBB8_11:                                ; %bb.descriptor
    strb	wzr, [x22]
    mov	x0, x23
    mov	x1, x19
    bl	_asmx_streq
    mov	w8, #64                         ; =0x40
    strb	w8, [x22]
    cbz	x0, LBB8_13
; %bb.12:                               ; %next.686
Lloh48:
    adrp	x1, _descriptor_load@PAGE
Lloh49:
    add	x1, x1, _descriptor_load@PAGEOFF
    mov	x0, x21
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_render
    mov	x0, x24
    bl	_asmx_clear_x86_tls
Lloh50:
    adrp	x0, _ld_rax@PAGE
Lloh51:
    add	x0, x0, _ld_rax@PAGEOFF
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    dup.2d	v0, x0
Lloh52:
    adrp	x8, lCPI8_0@PAGE
Lloh53:
    ldr	q1, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh54:
    adrp	x8, lCPI8_1@PAGE
Lloh55:
    ldr	q2, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh56:
    adrp	x8, lCPI8_2@PAGE
Lloh57:
    ldr	q3, [x8, lCPI8_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh58:
    adrp	x8, lCPI8_3@PAGE
Lloh59:
    ldr	q4, [x8, lCPI8_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x24, #192]
    movi.2d	v0, #0000000000000000
    str	d0, [x24, #40]
    mov	w0, #1                          ; =0x1
    b	LBB8_14
LBB8_13:                                ; %common.ret.loopexit
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB8_14:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_tls_dynamic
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
    .globl	_asmx_lower_x86_tls_dynamic
    .p2align	2
_asmx_lower_x86_tls_dynamic:            ; @asmx_lower_x86_tls_dynamic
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
    mov	x24, x3
    mov	x21, x2
    mov	x23, x1
    mov	x20, x0
    ldp	x22, x26, [x4, #176]
    ldr	x25, [x2]
Lloh60:
    adrp	x1, _gd_data16@PAGE
Lloh61:
    add	x1, x1, _gd_data16@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB9_2
; %bb.1:                                ; %bb.data_prefix
    cmp	x22, #0
    mov	w8, #1                          ; =0x1
    cinc	x8, x8, ne
    cmp	x24, #1
    ccmp	x26, x8, #2, eq
    b.lo	LBB9_4
    b	LBB9_5
LBB9_2:                                 ; %next.729
Lloh62:
    adrp	x1, _gd_rex64@PAGE
Lloh63:
    add	x1, x1, _gd_rex64@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB9_10
; %bb.3:                                ; %bb.rex_prefix
    cmp	x24, #1
    ccmp	x26, #3, #2, eq
    ccmp	x22, #0, #4, lo
    b.eq	LBB9_5
LBB9_4:                                 ; %next.916
    ldr	x8, [x19, #208]
    cmp	x8, #2
    b.ne	LBB9_6
LBB9_5:                                 ; %bb.invalid
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB9_9
LBB9_6:                                 ; %next.922
    add	x8, x26, #1
    dup.2d	v0, x8
Lloh64:
    adrp	x8, lCPI9_0@PAGE
Lloh65:
    ldr	q1, [x8, lCPI9_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh66:
    adrp	x8, lCPI9_1@PAGE
Lloh67:
    ldr	q2, [x8, lCPI9_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh68:
    adrp	x8, lCPI9_2@PAGE
Lloh69:
    ldr	q3, [x8, lCPI9_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh70:
    adrp	x8, lCPI9_3@PAGE
Lloh71:
    ldr	q4, [x8, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #184]
LBB9_7:                                 ; %common.ret
    strb	wzr, [x20]
LBB9_8:                                 ; %common.ret
    mov	w0, #1                          ; =0x1
LBB9_9:                                 ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB9_10:                                ; %next.737
    cbz	x22, LBB9_17
; %bb.11:                               ; %bb.resolver
Lloh72:
    adrp	x1, _gd_callq@PAGE
Lloh73:
    add	x1, x1, _gd_callq@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbnz	x0, LBB9_13
; %bb.12:                               ; %next.938
Lloh74:
    adrp	x1, _gd_call@PAGE
Lloh75:
    add	x1, x1, _gd_call@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB9_5
LBB9_13:                                ; %bb.resolver_target
    ldr	x8, [x19, #24]
    and	x8, x8, #0xf
    cmp	x8, #8
    b.ne	LBB9_5
; %bb.14:                               ; %next.954
    ldrb	w8, [x19, #49]
    cbnz	w8, LBB9_5
; %bb.15:                               ; %next.958
    ldr	x8, [x19, #208]
    cmp	x8, #2
    b.ne	LBB9_33
; %bb.16:                               ; %bb.descriptor_resolver
    mov	x0, x20
    mov	x1, x23
    mov	x2, x21
    mov	x3, x24
    mov	x4, x19
    mov	x5, x22
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_x86_resolve_tls_descriptor
LBB9_17:                                ; %next.739
Lloh76:
    adrp	x1, _gd_lea@PAGE
Lloh77:
    add	x1, x1, _gd_lea@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cmp	x24, #7
    ccmp	x0, #0, #4, eq
    b.eq	LBB9_21
; %bb.18:                               ; %next.751
    ldr	x23, [x21, #8]
    mov	x22, x23
    ldrb	w8, [x22]
    cbz	w8, LBB9_21
LBB9_19:                                ; %bb.relocation
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB9_23
; %bb.20:                               ; %next.762
                                        ;   in Loop: Header=BB9_19 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, LBB9_19
LBB9_21:                                ; %bb.outside
    cbnz	x26, LBB9_5
; %bb.22:
    mov	x0, #0                          ; =0x0
    b	LBB9_9
LBB9_23:                                ; %bb.model
Lloh78:
    adrp	x1, _gd_relocation@PAGE
Lloh79:
    add	x1, x1, _gd_relocation@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbnz	x0, LBB9_25
; %bb.24:                               ; %next.772
Lloh80:
    adrp	x1, _gd_lower_relocation@PAGE
Lloh81:
    add	x1, x1, _gd_lower_relocation@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB9_42
LBB9_25:
    mov	x24, #0                         ; =0x0
LBB9_26:                                ; %bb.validate
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB9_5
; %bb.27:                               ; %next.822
    ldr	x0, [x21, #24]
Lloh82:
    adrp	x1, _gd_rip@PAGE
Lloh83:
    add	x1, x1, _gd_rip@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB9_5
; %bb.28:                               ; %next.832
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB9_5
; %bb.29:                               ; %next.840
    ldr	x8, [x21, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB9_5
; %bb.30:                               ; %next.848
    ldr	x0, [x21, #48]
Lloh84:
    adrp	x8, _gd_rdi@PAGE
Lloh85:
    add	x8, x8, _gd_rdi@PAGEOFF
Lloh86:
    adrp	x9, _ld_rax@PAGE
Lloh87:
    add	x9, x9, _ld_rax@PAGEOFF
    cmp	x24, #2
    csel	x1, x9, x8, eq
    bl	_asmx_streq
    cbz	x0, LBB9_5
; %bb.31:                               ; %next.865
    strb	wzr, [x22]
    mov	x0, x23
    cmp	x24, #1
    b.ne	LBB9_45
; %bb.32:                               ; %bb.local_symbol
    mov	x1, x19
    bl	_x86_tls_local_name
    b	LBB9_46
LBB9_33:                                ; %next.964
    ldr	x0, [x21, #8]
    cmp	x24, #2
    b.eq	LBB9_39
; %bb.34:                               ; %next.964
    cmp	x24, #5
    b.ne	LBB9_5
; %bb.35:                               ; %next.974
Lloh88:
    adrp	x1, _gd_got@PAGE
Lloh89:
    add	x1, x1, _gd_got@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB9_5
; %bb.36:                               ; %next.982
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB9_5
; %bb.37:                               ; %next.990
    ldr	x0, [x21, #24]
Lloh90:
    adrp	x1, _gd_rip@PAGE
Lloh91:
    add	x1, x1, _gd_rip@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB9_5
; %bb.38:                               ; %next.1000
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB9_5
    b	LBB9_41
LBB9_39:                                ; %bb.classic
    bl	_asmx_native_call_symbol
    cbz	x0, LBB9_5
; %bb.40:                               ; %next.1013
Lloh92:
    adrp	x1, _gd_resolver@PAGE
Lloh93:
    add	x1, x1, _gd_resolver@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB9_5
LBB9_41:                                ; %bb.lower
    ldr	x21, [x19, #208]
Lloh94:
    adrp	x8, _ld_module@PAGE
Lloh95:
    add	x8, x8, _ld_module@PAGEOFF
Lloh96:
    adrp	x9, _gd_load@PAGE
Lloh97:
    add	x9, x9, _gd_load@PAGEOFF
    cmp	x21, #0
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x2, x23
    mov	x3, x22
    bl	_asmx_render
    mov	x1, x23
    bl	_asmx_emit_x86_call_clobbers
    mov	x0, x19
    bl	_asmx_clear_x86_tls
    dup.2d	v0, x21
Lloh98:
    adrp	x8, lCPI9_0@PAGE
Lloh99:
    ldr	q1, [x8, lCPI9_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh100:
    adrp	x8, lCPI9_1@PAGE
Lloh101:
    ldr	q2, [x8, lCPI9_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh102:
    adrp	x8, lCPI9_2@PAGE
Lloh103:
    ldr	q3, [x8, lCPI9_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh104:
    adrp	x8, lCPI9_3@PAGE
Lloh105:
    ldr	q4, [x8, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #200]
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #40]
    b	LBB9_8
LBB9_42:                                ; %next.780
Lloh106:
    adrp	x1, _ld_relocation@PAGE
Lloh107:
    add	x1, x1, _ld_relocation@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbnz	x0, LBB9_44
; %bb.43:                               ; %next.788
Lloh108:
    adrp	x1, _ld_lower_relocation@PAGE
Lloh109:
    add	x1, x1, _ld_lower_relocation@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB9_49
LBB9_44:
    mov	w24, #1                         ; =0x1
    cbnz	x26, LBB9_5
    b	LBB9_26
LBB9_45:                                ; %next.871
    bl	_asmx_is_data_name
LBB9_46:                                ; %bb.descriptor
    cbz	x0, LBB9_5
; %bb.47:                               ; %next.881
    mov	x0, x23
    bl	_strdup
    mov	w8, #64                         ; =0x40
    strb	w8, [x22]
    cbz	x0, LBB9_5
; %bb.48:                               ; %next.888
    dup.2d	v0, x0
Lloh110:
    adrp	x8, lCPI9_0@PAGE
Lloh111:
    ldr	q1, [x8, lCPI9_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh112:
    adrp	x8, lCPI9_1@PAGE
Lloh113:
    ldr	q2, [x8, lCPI9_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh114:
    adrp	x8, lCPI9_2@PAGE
Lloh115:
    ldr	q3, [x8, lCPI9_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh116:
    adrp	x8, lCPI9_3@PAGE
Lloh117:
    ldr	q4, [x8, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    movi.2d	v1, #0000000000000000
    stp	d0, d1, [x19, #176]
    mov.b	v1[0], w24
    str	d1, [x19, #208]
    b	LBB9_7
LBB9_49:                                ; %next.796
Lloh118:
    adrp	x1, _descriptor_relocation@PAGE
Lloh119:
    add	x1, x1, _descriptor_relocation@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbnz	x0, LBB9_51
; %bb.50:                               ; %next.804
Lloh120:
    adrp	x1, _descriptor_lower_relocation@PAGE
Lloh121:
    add	x1, x1, _descriptor_lower_relocation@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB9_21
LBB9_51:
    mov	w24, #2                         ; =0x2
    cbnz	x26, LBB9_5
    b	LBB9_26
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdrp	Lloh68, Lloh70
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdrp	Lloh66, Lloh68
    .loh AdrpLdr	Lloh66, Lloh67
    .loh AdrpAdrp	Lloh64, Lloh66
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpLdr	Lloh104, Lloh105
    .loh AdrpAdrp	Lloh102, Lloh104
    .loh AdrpLdr	Lloh102, Lloh103
    .loh AdrpAdrp	Lloh100, Lloh102
    .loh AdrpLdr	Lloh100, Lloh101
    .loh AdrpAdrp	Lloh98, Lloh100
    .loh AdrpLdr	Lloh98, Lloh99
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpLdr	Lloh116, Lloh117
    .loh AdrpAdrp	Lloh114, Lloh116
    .loh AdrpLdr	Lloh114, Lloh115
    .loh AdrpAdrp	Lloh112, Lloh114
    .loh AdrpLdr	Lloh112, Lloh113
    .loh AdrpAdrp	Lloh110, Lloh112
    .loh AdrpLdr	Lloh110, Lloh111
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh120, Lloh121
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_gd_lea                         ; @gd_lea
_gd_lea:
    .asciz	"leaq"

    .globl	_gd_data16                      ; @gd_data16
_gd_data16:
    .asciz	"data16"

    .globl	_gd_rex64                       ; @gd_rex64
_gd_rex64:
    .asciz	"rex64"

    .globl	_gd_relocation                  ; @gd_relocation
_gd_relocation:
    .asciz	"@TLSGD"

    .globl	_gd_lower_relocation            ; @gd_lower_relocation
_gd_lower_relocation:
    .asciz	"@tlsgd"

    .globl	_ld_relocation                  ; @ld_relocation
_ld_relocation:
    .asciz	"@TLSLD"

    .globl	_ld_lower_relocation            ; @ld_lower_relocation
_ld_lower_relocation:
    .asciz	"@tlsld"

    .globl	_ld_rax                         ; @ld_rax
_ld_rax:
    .asciz	"%rax"

    .globl	_ld_module                      ; @ld_module
_ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"

    .globl	_gd_rip                         ; @gd_rip
_gd_rip:
    .asciz	"%rip"

    .globl	_gd_rdi                         ; @gd_rdi
_gd_rdi:
    .asciz	"%rdi"

    .globl	_gd_call                        ; @gd_call
_gd_call:
    .asciz	"call"

    .globl	_gd_callq                       ; @gd_callq
_gd_callq:
    .asciz	"callq"

    .globl	_gd_resolver                    ; @gd_resolver
_gd_resolver:
    .asciz	"__tls_get_addr"

    .globl	_gd_got                         ; @gd_got
_gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"

    .globl	_gd_load                        ; @gd_load
_gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"

    .globl	_descriptor_relocation          ; @descriptor_relocation
_descriptor_relocation:
    .asciz	"@TLSDESC"

    .globl	_descriptor_lower_relocation    ; @descriptor_lower_relocation
_descriptor_lower_relocation:
    .asciz	"@tlsdesc"

    .globl	_descriptor_call                ; @descriptor_call
_descriptor_call:
    .asciz	"@TLSCALL"

    .globl	_descriptor_lower_call          ; @descriptor_lower_call
_descriptor_lower_call:
    .asciz	"@tlscall"

    .globl	_descriptor_load                ; @descriptor_load
_descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"

    .globl	_ie_mov                         ; @ie_mov
_ie_mov:
    .asciz	"movq"

    .globl	_ie_add                         ; @ie_add
_ie_add:
    .asciz	"addq"

    .globl	_ie_zero                        ; @ie_zero
_ie_zero:
    .asciz	"0"

    .globl	_ie_fs                          ; @ie_fs
_ie_fs:
    .asciz	"%fs"

    .globl	_ie_rsp                         ; @ie_rsp
_ie_rsp:
    .asciz	"rsp"

    .globl	_ie_initial                     ; @ie_initial
_ie_initial:
    .asciz	"__asmx_x86_initial_tls"

    .globl	_ie_kill                        ; @ie_kill
_ie_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_ie_materialize                 ; @ie_materialize
_ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"

.subsections_via_symbols
