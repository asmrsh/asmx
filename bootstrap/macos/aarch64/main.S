    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_host_align                     ; -- Begin function host_align
    .p2align	2
_host_align:                            ; @host_align
; %bb.0:                                ; %entry
    add	x8, x0, #15
    and	x0, x8, #0xfffffffffffffff0
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function main
lCPI1_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI1_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI1_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI1_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_main
    .p2align	2
_main:                                  ; @main
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #160
    stp	d11, d10, [sp, #64]             ; 16-byte Folded Spill
    stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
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
    .cfi_offset b8, -72
    .cfi_offset b9, -80
    .cfi_offset b10, -88
    .cfi_offset b11, -96
    mov	x19, x1
    mov	x20, x0
    bl	_asmx_host_assets
    mov	x22, x0
    mov	w0, #1                          ; =0x1
    bl	_htonl
    cmp	w0, #1
    cset	w21, eq
    mov	w23, #8                         ; =0x8
    mov	x0, x22
    mov	x1, #0                          ; =0x0
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    dup.2d	v0, x0
Lloh0:
    adrp	x8, lCPI1_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    str	q1, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh2:
    adrp	x8, lCPI1_1@PAGE
Lloh3:
    ldr	q2, [x8, lCPI1_1@PAGEOFF]
    str	q2, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh4:
    adrp	x8, lCPI1_2@PAGE
Lloh5:
    ldr	q3, [x8, lCPI1_2@PAGEOFF]
    str	q3, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh6:
    adrp	x8, lCPI1_3@PAGE
Lloh7:
    ldr	q4, [x8, lCPI1_3@PAGEOFF]
    str	q4, [sp]                        ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    mov	x0, x22
    mov	w1, #8                          ; =0x8
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v9, v0
    mov	x0, x22
    mov	w1, #16                         ; =0x10
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v10, v0
    mov	x0, x22
    mov	w1, #24                         ; =0x18
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
Lloh8:
    adrp	x9, _host_os_state@PAGE
Lloh9:
    add	x9, x9, _host_os_state@PAGEOFF
    stp	d8, d9, [x9, #24]
Lloh10:
    adrp	x8, _host_abi_config@PAGE
Lloh11:
    add	x8, x8, _host_abi_config@PAGEOFF
    strb	w21, [x9, #40]
    dup.2d	v0, x0
    ldp	q2, q1, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q6, q5, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    stp	d10, d0, [x8]
    strb	w23, [x8, #16]
    strb	w21, [x8, #17]
    ldr	w10, [x22, #32]
Lloh12:
    adrp	x8, _host_register_state@PAGE
Lloh13:
    add	x8, x8, _host_register_state@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
    ushl.2d	v2, v0, v6
    ushl.2d	v0, v0, v5
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    mov.b	v2[1], w8
    mov.b	v2[2], v0[0]
    mov.s	w8, v0[1]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
Lloh14:
    adrp	x8, _host_compiler_context@PAGE
Lloh15:
    add	x8, x8, _host_compiler_context@PAGEOFF
Lloh16:
    adrp	x11, _host_scanner_state@PAGE+15
Lloh17:
    add	x11, x11, _host_scanner_state@PAGEOFF+15
    and	w12, w11, #0xfffffff0
    lsr	x13, x11, #8
    lsr	x14, x11, #16
    lsr	x15, x11, #24
    dup.2d	v1, x11
    ushl.2d	v2, v1, v6
    ushl.2d	v1, v1, v5
    xtn.2s	v1, v1
    xtn.2s	v2, v2
    mov.s	w11, v2[1]
    mov.s	w16, v1[1]
    fmov	s3, w12
    mov.b	v3[1], w13
    mov.b	v3[2], w14
    mov.b	v3[3], w15
    mov.b	v3[4], v2[0]
    mov.b	v3[5], w11
    mov.b	v3[6], v1[0]
    mov.b	v3[7], w16
    stp	d0, d3, [x8]
Lloh18:
    adrp	x11, _host_signature_header@PAGE
Lloh19:
    add	x11, x11, _host_signature_header@PAGEOFF
    dup.2d	v0, x11
    fmov	d1, x11
    ushl.2d	v2, v0, v6
    ushl.2d	v0, v0, v5
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w11, v2[1]
    mov.b	v2[1], w11
    mov.b	v2[2], v0[0]
    mov.s	w11, v0[1]
    mov.b	v2[3], w11
Lloh20:
    adrp	x11, _host_vector_config@PAGE
Lloh21:
    add	x11, x11, _host_vector_config@PAGEOFF
    zip1.2s	v0, v1, v2
    dup.2d	v1, x11
    fmov	d2, x11
    ushl.2d	v3, v1, v6
    ushl.2d	v1, v1, v5
    xtn.2s	v1, v1
    xtn.2s	v3, v3
    mov.s	w11, v3[1]
    mov.b	v3[1], w11
    mov.b	v3[2], v1[0]
    mov.s	w11, v1[1]
    mov.b	v3[3], w11
    zip1.2s	v1, v2, v3
    stp	d0, d1, [x8, #16]
Lloh22:
    adrp	x5, _host_copy_buffer@PAGE
Lloh23:
    add	x5, x5, _host_copy_buffer@PAGEOFF
    dup.2d	v0, x5
    fmov	d1, x5
    ushl.2d	v2, v0, v6
    ushl.2d	v0, v0, v5
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w11, v2[1]
    mov.b	v2[1], w11
    mov.b	v2[2], v0[0]
    mov.s	w11, v0[1]
    mov.b	v2[3], w11
    zip1.2s	v0, v1, v2
Lloh24:
    adrp	x12, _host_compiler_buffer@PAGE+15
Lloh25:
    add	x12, x12, _host_compiler_buffer@PAGEOFF+15
    and	w13, w12, #0xfffffff0
    lsr	x14, x12, #8
    lsr	x15, x12, #16
    dup.2d	v1, x12
    ushl.2d	v2, v1, v6
    xtn.2s	v3, v2
    mov.s	w11, v3[1]
    lsr	x12, x12, #24
    fmov	s2, w13
    mov.b	v2[1], w14
    mov.b	v2[2], w15
    mov.b	v2[3], w12
    mov.b	v2[4], v3[0]
    dup.2d	v4, x9
    fmov	d3, x9
Lloh26:
    adrp	x9, _host_stat_layout@PAGE
Lloh27:
    add	x9, x9, _host_stat_layout@PAGEOFF
    str	w10, [x9]
    strb	w21, [x9, #4]
    ushl.2d	v1, v1, v5
    xtn.2s	v1, v1
    mov.s	w9, v1[1]
    mov.b	v2[5], w11
    mov.b	v2[6], v1[0]
    mov.b	v2[7], w9
    stp	d0, d2, [x8, #32]
Lloh28:
    adrp	x9, _host_vector_buffer@PAGE
Lloh29:
    add	x9, x9, _host_vector_buffer@PAGEOFF
    dup.2d	v0, x9
    fmov	d1, x9
    ushl.2d	v2, v0, v6
    ushl.2d	v0, v0, v5
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.s	w9, v0[1]
    mov.b	v2[3], w9
    zip1.2s	v0, v1, v2
Lloh30:
    adrp	x9, _host_register_buffer@PAGE
Lloh31:
    add	x9, x9, _host_register_buffer@PAGEOFF
    dup.2d	v1, x9
    ushl.2d	v2, v1, v6
    ushl.2d	v1, v1, v5
    xtn.2s	v1, v1
    xtn.2s	v2, v2
    mov.s	w10, v2[1]
    mov.b	v2[1], w10
    mov.b	v2[2], v1[0]
    mov.s	w10, v1[1]
    fmov	d1, x9
    mov.b	v2[3], w10
    zip1.2s	v1, v1, v2
    stp	d0, d1, [x8, #48]
    ushl.2d	v0, v4, v6
    ushl.2d	v1, v4, v5
    xtn.2s	v1, v1
    xtn.2s	v0, v0
    mov.s	w9, v0[1]
    mov.b	v0[1], w9
    mov.b	v0[2], v1[0]
    mov.s	w9, v1[1]
    mov.b	v0[3], w9
    zip1.2s	v0, v3, v0
Lloh32:
    adrp	x9, _host_float_features@PAGE
Lloh33:
    add	x9, x9, _host_float_features@PAGEOFF
    dup.2d	v1, x9
    fmov	d2, x9
    ushl.2d	v3, v1, v6
    ushl.2d	v1, v1, v5
    xtn.2s	v1, v1
    xtn.2s	v3, v3
    mov.s	w9, v3[1]
    mov.b	v3[1], w9
    mov.b	v3[2], v1[0]
    mov.s	w9, v1[1]
    mov.b	v3[3], w9
    zip1.2s	v1, v2, v3
    stp	d0, d1, [x8, #64]
Lloh34:
    adrp	x9, _host_vector_features@PAGE
Lloh35:
    add	x9, x9, _host_vector_features@PAGEOFF
    dup.2d	v0, x9
    fmov	d1, x9
    ushl.2d	v2, v0, v6
    ushl.2d	v0, v0, v5
    xtn.2s	v0, v0
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.s	w9, v0[1]
    mov.b	v2[3], w9
    zip1.2s	v0, v1, v2
    str	d0, [x8, #88]
Lloh36:
    adrp	x8, _host_cli_state@PAGE+15
Lloh37:
    add	x8, x8, _host_cli_state@PAGEOFF+15
    and	x4, x8, #0xfffffffffffffff0
    mov	x0, x20
    mov	x1, x19
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
    ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    b	_asmx_host_main
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh12, Lloh13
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
    .globl	_asmx_native_signature_cli      ; -- Begin function asmx_native_signature_cli
    .p2align	2
_asmx_native_signature_cli:             ; @asmx_native_signature_cli
    .cfi_startproc
; %bb.0:                                ; %entry
Lloh38:
    adrp	x2, _host_native_state@PAGE
Lloh39:
    add	x2, x2, _host_native_state@PAGEOFF
Lloh40:
    adrp	x3, _host_native_word@PAGE
Lloh41:
    add	x3, x3, _host_native_word@PAGEOFF
    b	_asmx_register_native_signature
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_external_data_cli  ; -- Begin function asmx_native_external_data_cli
    .p2align	2
_asmx_native_external_data_cli:         ; @asmx_native_external_data_cli
    .cfi_startproc
; %bb.0:                                ; %entry
Lloh42:
    adrp	x1, _host_native_state@PAGE
Lloh43:
    add	x1, x1, _host_native_state@PAGEOFF
    b	_asmx_register_native_external_data
    .loh AdrpAdd	Lloh42, Lloh43
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_indirect_cli       ; -- Begin function asmx_native_indirect_cli
    .p2align	2
_asmx_native_indirect_cli:              ; @asmx_native_indirect_cli
    .cfi_startproc
; %bb.0:                                ; %entry
Lloh44:
    adrp	x1, _host_native_state@PAGE
Lloh45:
    add	x1, x1, _host_native_state@PAGEOFF
Lloh46:
    adrp	x2, _host_copy_buffer@PAGE
Lloh47:
    add	x2, x2, _host_copy_buffer@PAGEOFF
    b	_asmx_register_native_indirect
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_option_flags       ; -- Begin function asmx_native_option_flags
    .p2align	2
_asmx_native_option_flags:              ; @asmx_native_option_flags
; %bb.0:                                ; %entry
Lloh48:
    adrp	x8, _host_native_state@PAGE+8
Lloh49:
    add	x8, x8, _host_native_state@PAGEOFF+8
    ldp	x9, x10, [x8]
    cmp	x10, #0
    mov	w10, #2                         ; =0x2
    csel	w10, wzr, w10, eq
    cmp	x9, #0
    cinc	w9, w10, ne
    ldr	x8, [x8, #48]
    cmp	x8, #0
    mov	w8, #4                          ; =0x4
    csel	w8, wzr, w8, eq
    orr	w0, w9, w8
    ret
    .loh AdrpAdd	Lloh48, Lloh49
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_set_system_os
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
    .globl	_asmx_set_system_os
    .p2align	2
_asmx_set_system_os:                    ; @asmx_set_system_os
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
Lloh50:
    adrp	x8, _host_cli_state@PAGE+15
Lloh51:
    add	x8, x8, _host_cli_state@PAGEOFF+15
    and	x8, x8, #0xfffffffffffffff0
Lloh52:
    adrp	x9, _host_abi_config@PAGE
Lloh53:
    add	x9, x9, _host_abi_config@PAGEOFF
    ldr	x0, [x8, #8]
    ldr	x1, [x9]
Lloh54:
    adrp	x19, _host_os_state@PAGE+8
Lloh55:
    add	x19, x19, _host_os_state@PAGEOFF+8
    ldr	x2, [x19, #24]
    ldrb	w3, [x9, #17]
    bl	_asmx_choose_os_pack
    dup.2d	v0, x0
Lloh56:
    adrp	x8, lCPI6_0@PAGE
Lloh57:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh58:
    adrp	x8, lCPI6_1@PAGE
Lloh59:
    ldr	q2, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh60:
    adrp	x8, lCPI6_2@PAGE
Lloh61:
    ldr	q3, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh62:
    adrp	x8, lCPI6_3@PAGE
Lloh63:
    ldr	q4, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdrp	Lloh60, Lloh62
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_path_status          ; -- Begin function asmx_host_path_status
    .p2align	2
_asmx_host_path_status:                 ; @asmx_host_path_status
    .cfi_startproc
; %bb.0:                                ; %entry
Lloh64:
    adrp	x8, _host_stat_buffer@PAGE+15
Lloh65:
    add	x8, x8, _host_stat_buffer@PAGEOFF+15
Lloh66:
    adrp	x3, _host_stat_layout@PAGE
Lloh67:
    add	x3, x3, _host_stat_layout@PAGEOFF
    and	x2, x8, #0xfffffffffffffff0
    b	_asmx_host_stat_paths
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_host_compile_diagnostic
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
    .globl	_asmx_host_compile_diagnostic
    .p2align	2
_asmx_host_compile_diagnostic:          ; @asmx_host_compile_diagnostic
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
Lloh68:
    adrp	x8, _host_os_state@PAGE+112
Lloh69:
    ldr	x1, [x8, _host_os_state@PAGEOFF+112]
    cbz	x1, LBB8_2
; %bb.1:                                ; %next.256
Lloh70:
    adrp	x8, _host_os_state@PAGE+104
Lloh71:
    add	x8, x8, _host_os_state@PAGEOFF+104
    ldr	x3, [x8], #16
Lloh72:
    adrp	x9, _host_compiler_buffer@PAGE+15
Lloh73:
    add	x9, x9, _host_compiler_buffer@PAGEOFF+15
    ld1r.2d	{ v0 }, [x8]
    and	x19, x9, #0xfffffffffffffff0
Lloh74:
    adrp	x8, lCPI8_0@PAGE
Lloh75:
    ldr	q1, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh76:
    adrp	x8, lCPI8_1@PAGE
Lloh77:
    ldr	q2, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh78:
    adrp	x8, lCPI8_2@PAGE
Lloh79:
    ldr	q3, [x8, lCPI8_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh80:
    adrp	x8, lCPI8_3@PAGE
Lloh81:
    ldr	q4, [x8, lCPI8_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8200]
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    bl	_asmx_render
    b	LBB8_3
LBB8_2:                                 ; %bb.absent
Lloh82:
    adrp	x8, _host_register_state@PAGE+152
Lloh83:
    add	x8, x8, _host_register_state@PAGEOFF+152
Lloh84:
    ldr	x19, [x8]
LBB8_3:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdrp	Lloh78, Lloh80
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdrp	Lloh76, Lloh78
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdrp	Lloh74, Lloh76
    .loh AdrpLdr	Lloh74, Lloh75
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAddLdr	Lloh82, Lloh83, Lloh84
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_compile_source       ; -- Begin function asmx_host_compile_source
    .p2align	2
_asmx_host_compile_source:              ; @asmx_host_compile_source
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
Lloh85:
    adrp	x8, _host_cli_state@PAGE+15
Lloh86:
    add	x8, x8, _host_cli_state@PAGEOFF+15
    and	x21, x8, #0xfffffffffffffff0
Lloh87:
    adrp	x8, _host_abi_config@PAGE+16
Lloh88:
    add	x8, x8, _host_abi_config@PAGEOFF+16
    ldrb	w19, [x8]
    ldrb	w20, [x8, #1]
Lloh89:
    adrp	x2, _host_compiler_context@PAGE
Lloh90:
    add	x2, x2, _host_compiler_context@PAGEOFF
Lloh91:
    adrp	x3, _host_native_state@PAGE
Lloh92:
    add	x3, x3, _host_native_state@PAGEOFF
    mov	x1, x21
    mov	x4, x19
    mov	x5, x20
    bl	_asmx_compile_source
    cbz	x0, LBB9_4
; %bb.1:                                ; %next.312
    adrp	x8, _host_register_state@PAGE+160
    ldrb	w8, [x8, _host_register_state@PAGEOFF+160]
    strb	w8, [x21, #105]
Lloh93:
    adrp	x8, _host_os_state@PAGE+8
Lloh94:
    ldr	x8, [x8, _host_os_state@PAGEOFF+8]
    cbz	x8, LBB9_4
; %bb.2:                                ; %next.323
Lloh95:
    adrp	x8, _host_os_state@PAGE
Lloh96:
    ldr	x8, [x8, _host_os_state@PAGEOFF]
    ands	x3, x8, #0x3ffe000
    b.eq	LBB9_4
; %bb.3:                                ; %next.329
Lloh97:
    adrp	x8, _host_compiler_buffer@PAGE+15
Lloh98:
    add	x8, x8, _host_compiler_buffer@PAGEOFF+15
Lloh99:
    adrp	x9, _host_abi_config@PAGE+8
Lloh100:
    ldr	x4, [x9, _host_abi_config@PAGEOFF+8]
Lloh101:
    adrp	x2, _host_register_state@PAGE
Lloh102:
    add	x2, x2, _host_register_state@PAGEOFF
    and	x5, x8, #0xfffffffffffffff0
    mov	x1, x21
    mov	x6, x19
    mov	x7, x20
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_asmx_link_sdk
LBB9_4:                                 ; %bb.done
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh91, Lloh92
    .loh AdrpAdd	Lloh89, Lloh90
    .loh AdrpAdd	Lloh87, Lloh88
    .loh AdrpAdd	Lloh85, Lloh86
    .loh AdrpLdr	Lloh93, Lloh94
    .loh AdrpLdr	Lloh95, Lloh96
    .loh AdrpAdd	Lloh101, Lloh102
    .loh AdrpLdr	Lloh99, Lloh100
    .loh AdrpAdd	Lloh97, Lloh98
    .cfi_endproc
                                        ; -- End function
    .globl	_host_cli_state                 ; @host_cli_state
.zerofill __DATA,__common,_host_cli_state,575,0
    .globl	_host_native_state              ; @host_native_state
.zerofill __DATA,__common,_host_native_state,312,0
    .globl	_host_native_word               ; @host_native_word
.zerofill __DATA,__common,_host_native_word,8,0
    .globl	_host_compiler_context          ; @host_compiler_context
.zerofill __DATA,__common,_host_compiler_context,96,3
    .globl	_host_os_state                  ; @host_os_state
.zerofill __DATA,__common,_host_os_state,128,3
    .globl	_host_register_state            ; @host_register_state
.zerofill __DATA,__common,_host_register_state,176,0
    .globl	_host_scanner_state             ; @host_scanner_state
.zerofill __DATA,__common,_host_scanner_state,9207,0
    .globl	_host_signature_header          ; @host_signature_header
.zerofill __DATA,__common,_host_signature_header,800,0
    .globl	_host_vector_config             ; @host_vector_config
.zerofill __DATA,__common,_host_vector_config,4,0
    .globl	_host_vector_features           ; @host_vector_features
.zerofill __DATA,__common,_host_vector_features,2,0
    .globl	_host_float_features            ; @host_float_features
.zerofill __DATA,__common,_host_float_features,8,0
    .globl	_host_copy_buffer               ; @host_copy_buffer
.zerofill __DATA,__common,_host_copy_buffer,8192,0
    .globl	_host_compiler_buffer           ; @host_compiler_buffer
.zerofill __DATA,__common,_host_compiler_buffer,20527,0
    .globl	_host_vector_buffer             ; @host_vector_buffer
.zerofill __DATA,__common,_host_vector_buffer,65536,0
    .globl	_host_register_buffer           ; @host_register_buffer
.zerofill __DATA,__common,_host_register_buffer,8224,0
    .globl	_host_stat_buffer               ; @host_stat_buffer
.zerofill __DATA,__common,_host_stat_buffer,271,0
    .globl	_host_stat_layout               ; @host_stat_layout
.zerofill __DATA,__common,_host_stat_layout,5,2
    .globl	_host_abi_config                ; @host_abi_config
.zerofill __DATA,__common,_host_abi_config,24,3
.subsections_via_symbols
