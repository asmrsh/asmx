    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_arm_tls_pointer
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
    .globl	_asmx_lower_arm_tls_pointer
    .p2align	2
_asmx_lower_arm_tls_pointer:            ; @asmx_lower_arm_tls_pointer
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
    mov	x22, x2
    mov	x19, x0
    ldr	x23, [x4, #160]
    ldr	x0, [x2]
    cbz	x23, LBB0_16
; %bb.1:                                ; %bb.add_offset
    cmp	x3, #9
    b.ne	LBB0_24
; %bb.2:                                ; %next.78
    mov	x21, x4
    mov	x20, x1
Lloh0:
    adrp	x1, _arm_tls_add@PAGE
Lloh1:
    add	x1, x1, _arm_tls_add@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB0_24
; %bb.3:                                ; %next.86
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB0_24
; %bb.4:                                ; %next.94
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB0_24
; %bb.5:                                ; %next.102
    ldr	x8, [x22, #40]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB0_24
; %bb.6:                                ; %next.110
    ldr	x8, [x22, #56]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB0_24
; %bb.7:                                ; %next.118
    ldr	x0, [x22, #24]
    mov	w1, #120                        ; =0x78
    mov	x2, x20
    bl	_asmx_arm_register
    cmp	x0, x23
    b.ne	LBB0_24
; %bb.8:                                ; %next.131
    ldr	x0, [x22, #8]
    mov	w1, #120                        ; =0x78
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB0_24
; %bb.9:                                ; %next.141
    ldrb	w8, [x0]
    cmp	w8, #120
    b.ne	LBB0_24
; %bb.10:                               ; %next.147
    mov	x25, x0
    ldr	x24, [x22, #48]
    ldr	x22, [x22, #64]
    mov	x0, x22
    bl	_asmx_is_data_name
    cbz	x0, LBB0_24
; %bb.11:                               ; %next.156
    mov	x0, x21
    mov	x1, x23
    bl	_asmx_address_register
    cbz	x0, LBB0_31
; %bb.12:                               ; %bb.low_half
    mov	x23, x0
Lloh2:
    adrp	x1, _arm_tls_low@PAGE
Lloh3:
    add	x1, x1, _arm_tls_low@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbnz	x0, LBB0_14
; %bb.13:                               ; %next.203
Lloh4:
    adrp	x1, _arm_tls_low_nc@PAGE
Lloh5:
    add	x1, x1, _arm_tls_low_nc@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB0_24
LBB0_14:                                ; %bb.match_symbol
    ldr	x8, [x23]
    ldr	x1, [x8, #16]
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB0_24
; %bb.15:                               ; %next.222
    mov	x0, x23
    bl	_asmx_discard_address
    movi.2d	v0, #0000000000000000
    dup.2d	v1, x25
    str	d0, [x21, #160]
Lloh6:
    adrp	x8, lCPI0_0@PAGE
Lloh7:
    ldr	q0, [x8, lCPI0_0@PAGEOFF]
    ushl.2d	v0, v1, v0
Lloh8:
    adrp	x8, lCPI0_1@PAGE
Lloh9:
    ldr	q2, [x8, lCPI0_1@PAGEOFF]
    ushl.2d	v2, v1, v2
Lloh10:
    adrp	x8, lCPI0_2@PAGE
Lloh11:
    ldr	q3, [x8, lCPI0_2@PAGEOFF]
    ushl.2d	v3, v1, v3
Lloh12:
    adrp	x8, lCPI0_3@PAGE
Lloh13:
    ldr	q4, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v1, v1, v4
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x20, #8]
Lloh14:
    adrp	x1, _arm_tls_address@PAGE
Lloh15:
    add	x1, x1, _arm_tls_address@PAGEOFF
    mov	x0, x19
    mov	x2, x20
    mov	x3, x22
    b	LBB0_30
LBB0_16:                                ; %next.10
    cmp	x3, #4
    b.ne	LBB0_25
; %bb.17:                               ; %next.14
    mov	x21, x4
    mov	x20, x1
Lloh16:
    adrp	x1, _arm_tls_mrs@PAGE
Lloh17:
    add	x1, x1, _arm_tls_mrs@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB0_26
; %bb.18:                               ; %next.22
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB0_24
; %bb.19:                               ; %next.30
    ldr	x8, [x22, #24]
    ldrb	w9, [x8], #1
    mov	w13, #116                       ; =0x74
Lloh18:
    adrp	x10, _arm_tls_tpidr@PAGE+1
Lloh19:
    add	x10, x10, _arm_tls_tpidr@PAGEOFF+1
    mov	w11, #223                       ; =0xdf
    mov	x12, x21
LBB0_20:                                ; %next.39
                                        ; =>This Inner Loop Header: Depth=1
    eor	w9, w13, w9
    tst	w9, w11
    b.ne	LBB0_24
; %bb.21:                               ; %next.48
                                        ;   in Loop: Header=BB0_20 Depth=1
    ldrb	w9, [x8], #1
    ldrb	w13, [x10], #1
    cbnz	w13, LBB0_20
; %bb.22:                               ; %bb.started
    cbnz	w9, LBB0_24
; %bb.23:                               ; %next.54
    ldr	x8, [x12, #64]
    cbz	x8, LBB0_27
LBB0_24:
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB0_26
LBB0_25:
    mov	x0, #0                          ; =0x0
LBB0_26:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB0_27:                                ; %next.58
    ldr	x0, [x22, #8]
    mov	w1, #120                        ; =0x78
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB0_24
; %bb.28:                               ; %next.68
    ldrb	w8, [x0]
    cmp	w8, #120
    b.ne	LBB0_24
LBB0_29:                                ; %bb.defer
    dup.2d	v0, x0
Lloh20:
    adrp	x8, lCPI0_0@PAGE
Lloh21:
    ldr	q1, [x8, lCPI0_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh22:
    adrp	x8, lCPI0_1@PAGE
Lloh23:
    ldr	q2, [x8, lCPI0_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh24:
    adrp	x8, lCPI0_2@PAGE
Lloh25:
    ldr	q3, [x8, lCPI0_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh26:
    adrp	x8, lCPI0_3@PAGE
Lloh27:
    ldr	q4, [x8, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #160]
Lloh28:
    adrp	x1, _arm_tls_kill@PAGE
Lloh29:
    add	x1, x1, _arm_tls_kill@PAGEOFF
    mov	x3, x0
    mov	x0, x19
    mov	x2, x20
LBB0_30:                                ; %common.ret
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB0_26
LBB0_31:                                ; %next.163
Lloh30:
    adrp	x1, _arm_tls_high@PAGE
Lloh31:
    add	x1, x1, _arm_tls_high@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB0_24
; %bb.32:                               ; %next.171
    mov	x0, x21
    mov	x1, x25
    mov	x2, x22
    mov	w3, #4                          ; =0x4
    bl	_asmx_remember_address
    mov	x8, x0
    mov	x0, x25
    cbnz	x8, LBB0_29
    b	LBB0_24
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdd	Lloh30, Lloh31
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_arm_tls_mrs                    ; @arm_tls_mrs
_arm_tls_mrs:
    .asciz	"mrs"

    .globl	_arm_tls_tpidr                  ; @arm_tls_tpidr
_arm_tls_tpidr:
    .asciz	"tpidr_el0"

    .globl	_arm_tls_add                    ; @arm_tls_add
_arm_tls_add:
    .asciz	"add"

    .globl	_arm_tls_high                   ; @arm_tls_high
_arm_tls_high:
    .asciz	"tprel_hi12"

    .globl	_arm_tls_low                    ; @arm_tls_low
_arm_tls_low:
    .asciz	"tprel_lo12"

    .globl	_arm_tls_low_nc                 ; @arm_tls_low_nc
_arm_tls_low_nc:
    .asciz	"tprel_lo12_nc"

    .globl	_arm_tls_kill                   ; @arm_tls_kill
_arm_tls_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_arm_tls_address                ; @arm_tls_address
_arm_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"

.subsections_via_symbols
