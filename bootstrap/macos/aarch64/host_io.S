    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_prefix_option             ; -- Begin function asmx_prefix_option
    .p2align	2
_asmx_prefix_option:                    ; @asmx_prefix_option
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
    mov	x20, x1
    mov	x19, x0
    mov	x0, x1
    bl	_strlen
    mov	x21, x0
    mov	x0, x19
    bl	_strlen
    add	x22, x0, #1
    adds	x0, x22, x21
    b.lo	LBB0_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    b	LBB0_4
LBB0_2:                                 ; %next.17
    bl	_malloc
    cbz	x0, LBB0_4
; %bb.3:                                ; %next.22
    mov	x23, x0
    mov	x1, x20
    mov	x2, x21
    bl	_memcpy
    add	x0, x23, x21
    mov	x1, x19
    mov	x2, x22
    bl	_memcpy
    mov	x0, x23
LBB0_4:                                 ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_arch_flag            ; -- Begin function asmx_host_arch_flag
    .p2align	2
_asmx_host_arch_flag:                   ; @asmx_host_arch_flag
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
    mov	x19, x0
Lloh0:
    adrp	x8, _host_mcpu_prefix@PAGE
Lloh1:
    add	x8, x8, _host_mcpu_prefix@PAGEOFF
Lloh2:
    adrp	x9, _host_march_prefix@PAGE
Lloh3:
    add	x9, x9, _host_march_prefix@PAGEOFF
    cmp	w1, #0
    csel	x20, x9, x8, eq
    mov	x0, x20
    bl	_strlen
    mov	x21, x0
    mov	x0, x19
    bl	_strlen
    add	x22, x0, #1
    adds	x0, x22, x21
    b.lo	LBB1_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    b	LBB1_4
LBB1_2:                                 ; %next.17.i
    bl	_malloc
    cbz	x0, LBB1_4
; %bb.3:                                ; %next.22.i
    mov	x23, x0
    mov	x1, x20
    mov	x2, x21
    bl	_memcpy
    add	x0, x23, x21
    mov	x1, x19
    mov	x2, x22
    bl	_memcpy
    mov	x0, x23
LBB1_4:                                 ; %asmx_prefix_option.exit
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_stat_paths           ; -- Begin function asmx_host_stat_paths
    .p2align	2
_asmx_host_stat_paths:                  ; @asmx_host_stat_paths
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
    mov	x22, x3
    mov	x19, x2
    mov	x23, x1
    mov	x1, x2
    bl	_stat
    cbz	w0, LBB2_2
; %bb.1:
    mov	w0, #-1                         ; =0xffffffff
    b	LBB2_6
LBB2_2:                                 ; %next.68
    ldrb	w24, [x22]
    ldrb	w25, [x22, #1]
    ldrb	w20, [x22, #2]
    ldrb	w21, [x22, #3]
    ldrb	w22, [x22, #4]
    mov	x0, x19
    mov	x1, x24
    mov	x2, x25
    mov	x3, x22
    bl	_asmx_elf_word
    mov	x27, x0
    mov	x0, x19
    mov	x1, x20
    mov	x2, x21
    mov	x3, x22
    bl	_asmx_elf_word
    mov	x26, x0
    mov	x0, x23
    mov	x1, x19
    bl	_stat
    cbnz	w0, LBB2_5
; %bb.3:                                ; %next.103
    mov	x0, x19
    mov	x1, x24
    mov	x2, x25
    mov	x3, x22
    bl	_asmx_elf_word
    cmp	x0, x27
    b.ne	LBB2_5
; %bb.4:                                ; %next.117
    mov	x0, x19
    mov	x1, x20
    mov	x2, x21
    mov	x3, x22
    bl	_asmx_elf_word
    cmp	x26, x0
    cset	w0, eq
    b	LBB2_6
LBB2_5:
    mov	w0, #0                          ; =0x0
LBB2_6:                                 ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_copy_stream          ; -- Begin function asmx_host_copy_stream
    .p2align	2
_asmx_host_copy_stream:                 ; @asmx_host_copy_stream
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
    mov	x20, x2
    mov	x22, x1
    mov	x21, x0
LBB3_1:                                 ; %bb.read
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	w1, #1                          ; =0x1
    mov	x2, x19
    mov	x3, x21
    bl	_fread
    cbz	x0, LBB3_4
; %bb.2:                                ; %next.147
                                        ;   in Loop: Header=BB3_1 Depth=1
    mov	x23, x0
    mov	x0, x20
    mov	w1, #1                          ; =0x1
    mov	x2, x23
    mov	x3, x22
    bl	_fwrite
    cmp	x0, x23
    b.eq	LBB3_1
; %bb.3:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB3_4:                                 ; %bb.finished
    mov	x0, x21
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_ferror
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_snapshot             ; -- Begin function asmx_host_snapshot
    .p2align	2
_asmx_host_snapshot:                    ; @asmx_host_snapshot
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
    mov	x21, x2
    mov	x22, x1
    mov	x20, x0
    bl	_tmpfile
    mov	x19, x0
    cbz	x0, LBB4_6
LBB4_1:                                 ; %bb.read.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	w1, #1                          ; =0x1
    mov	x2, x21
    mov	x3, x20
    bl	_fread
    cbz	x0, LBB4_3
; %bb.2:                                ; %next.147.i
                                        ;   in Loop: Header=BB4_1 Depth=1
    mov	x23, x0
    mov	x0, x22
    mov	w1, #1                          ; =0x1
    mov	x2, x23
    mov	x3, x19
    bl	_fwrite
    cmp	x0, x23
    b.eq	LBB4_1
    b	LBB4_5
LBB4_3:                                 ; %asmx_host_copy_stream.exit
    mov	x0, x20
    bl	_ferror
    cbnz	w0, LBB4_5
; %bb.4:                                ; %next.183
    mov	x0, x19
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbz	w0, LBB4_6
LBB4_5:                                 ; %bb.close_output
    mov	x0, x19
    bl	_fclose
    mov	x19, #0                         ; =0x0
LBB4_6:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_validate_object      ; -- Begin function asmx_host_validate_object
    .p2align	2
_asmx_host_validate_object:             ; @asmx_host_validate_object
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
    mov	x20, x4
    mov	x19, x3
    mov	x21, x2
    mov	x22, x1
    mov	x25, x0
    mov	x1, #0                          ; =0x0
    mov	w2, #2                          ; =0x2
    bl	_fseek
    cbnz	w0, LBB5_3
; %bb.1:                                ; %next.208
    mov	x0, x25
    bl	_ftell
    cmp	x0, #64
    b.lt	LBB5_3
; %bb.2:                                ; %next.215
    mov	x23, x0
    mov	x0, x25
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbz	w0, LBB5_5
LBB5_3:
    mov	w0, #1                          ; =0x1
LBB5_4:                                 ; %common.ret
                                        ; kill: def $w0 killed $w0 killed $x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB5_5:                                 ; %next.222
    mov	x0, x23
    bl	_malloc
    cbz	x0, LBB5_3
; %bb.6:                                ; %next.227
    mov	x24, x0
    mov	w26, #1                         ; =0x1
    mov	w1, #1                          ; =0x1
    mov	x2, x23
    mov	x3, x25
    bl	_fread
    cmp	x0, x23
    b.ne	LBB5_10
; %bb.7:                                ; %next.240
    mov	x0, x24
    mov	x1, x23
    mov	x2, x22
    mov	x3, x21
    mov	x4, x19
    bl	_asmx_validate_native_elf
    cbz	x0, LBB5_9
; %bb.8:                                ; %next.253
    mov	x0, x24
    mov	x1, x23
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    bl	_asmx_emit_native_elf_data
    mov	x26, x0
    b	LBB5_10
LBB5_9:
    mov	w26, #1                         ; =0x1
LBB5_10:                                ; %bb.release
    mov	x0, x24
    bl	_free
    mov	x0, x26
    b	LBB5_4
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_host_tokenize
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
lCPI6_4:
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
    .globl	_asmx_host_tokenize
    .p2align	2
_asmx_host_tokenize:                    ; @asmx_host_tokenize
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
    mov	x20, x4
    mov	x21, x3
    mov	x23, x2
    mov	x19, x1
    mov	x22, x0
    add	x25, x1, #800
    add	x26, x1, #992
Lloh4:
    adrp	x8, lCPI6_0@PAGE
Lloh5:
    ldr	q0, [x8, lCPI6_0@PAGEOFF]
    str	q0, [sp, #48]                   ; 16-byte Spill
    cmp	x3, #4
    mov	w8, #-1                         ; =0xffffffff
Lloh6:
    adrp	x9, lCPI6_1@PAGE
Lloh7:
    ldr	q0, [x9, lCPI6_1@PAGEOFF]
    str	q0, [sp, #32]                   ; 16-byte Spill
Lloh8:
    adrp	x9, lCPI6_2@PAGE
Lloh9:
    ldr	q0, [x9, lCPI6_2@PAGEOFF]
    str	q0, [sp, #16]                   ; 16-byte Spill
Lloh10:
    adrp	x9, lCPI6_3@PAGE
Lloh11:
    ldr	q0, [x9, lCPI6_3@PAGEOFF]
    str	q0, [sp]                        ; 16-byte Spill
    csinv	x27, x8, xzr, eq
LBB6_1:                                 ; %bb.read
                                        ; =>This Inner Loop Header: Depth=1
    add	x1, x19, #8
    mov	x0, x19
    mov	x2, x22
    bl	_getline
    cmp	x27, x0
    b.eq	LBB6_7
; %bb.2:                                ; %next.296
                                        ;   in Loop: Header=BB6_1 Depth=1
    mov	x24, x0
    ldr	x8, [x19, #9184]
    add	x8, x8, #1
    dup.2d	v0, x8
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
    str	d0, [x19, #9184]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    mov	x0, x19
    mov	x1, #0                          ; =0x0
    mov	x2, x21
    mov	x3, x20
    bl	_asmx_elf_word
    add	x2, x19, #992
    add	x3, x19, #800
    mov	x1, x24
    mov	x4, x23
    bl	_asmx_scan_mode
    cbz	x0, LBB6_1
; %bb.3:                                ; %next.296
    cmn	x0, #1
    b.eq	LBB6_8
; %bb.4:                                ; %next.331
    dup.2d	v0, x0
    ldp	q16, q7, [sp, #32]              ; 32-byte Folded Reload
    ushl.2d	v1, v0, v7
    ushl.2d	v2, v0, v16
    ldp	q18, q17, [sp]                  ; 32-byte Folded Reload
    ushl.2d	v3, v0, v17
    ushl.2d	v0, v0, v18
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #792]
    add	x8, x19, #24
    movi	d0, #0x0000000000ffff
Lloh12:
    adrp	x9, lCPI6_4@PAGE
Lloh13:
    ldr	q1, [x9, lCPI6_4@PAGEOFF]
LBB6_5:                                 ; %bb.resolve
                                        ; =>This Inner Loop Header: Depth=1
    ldr	h2, [x25], #2
    and.8b	v2, v2, v0
    fmov	x9, d2
    add	x9, x26, x9
    dup.2d	v2, x9
    ushl.2d	v6, v2, v17
    ushl.2d	v5, v2, v18
    ushl.2d	v4, v2, v7
    ushl.2d	v3, v2, v16
    tbl.16b	v2, { v3, v4, v5, v6 }, v1
    str	d2, [x8], #8
    subs	x0, x0, #1
    b.ne	LBB6_5
; %bb.6:
    mov	w0, #1                          ; =0x1
    b	LBB6_9
LBB6_7:                                 ; %bb.eof
    mov	x0, x22
    bl	_ferror
    cbz	w0, LBB6_10
LBB6_8:                                 ; %bb.error
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB6_9:                                 ; %common.ret
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
LBB6_10:
    mov	x0, #0                          ; =0x0
    b	LBB6_9
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpLdr	Lloh12, Lloh13
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_host_vector_source        ; -- Begin function asmx_host_vector_source
    .p2align	2
_asmx_host_vector_source:               ; @asmx_host_vector_source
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
    mov	x20, x5
    mov	x21, x4
    mov	x22, x3
    mov	x23, x2
    mov	x24, x1
    mov	x25, x0
    bl	_tmpfile
    mov	x19, x0
    cbz	x0, LBB7_13
; %bb.1:                                ; %next.374
    str	x22, [sp, #8]                   ; 8-byte Spill
Lloh14:
    adrp	x26, _reserved_vector_name@PAGE
Lloh15:
    add	x26, x26, _reserved_vector_name@PAGEOFF
LBB7_2:                                 ; %bb.next_line
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_5 Depth 2
    mov	x0, x25
    mov	x1, x24
    mov	x2, #0                          ; =0x0
    mov	x3, x21
    mov	x4, x20
    bl	_asmx_host_tokenize
    cmn	x0, #1
    b.eq	LBB7_12
; %bb.3:                                ; %bb.next_line
                                        ;   in Loop: Header=BB7_2 Depth=1
    cbz	x0, LBB7_11
; %bb.4:                                ; %next.393
                                        ;   in Loop: Header=BB7_2 Depth=1
    ldr	x27, [x24, #792]
    cmp	x27, #1
    csinc	x28, x27, xzr, hi
    add	x22, x24, #24
LBB7_5:                                 ; %bb.scan_names
                                        ;   Parent Loop BB7_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x0, [x22], #8
    mov	x1, x26
    mov	w2, #7                          ; =0x7
    bl	_strncmp
    cbz	w0, LBB7_12
; %bb.6:                                ; %next.408
                                        ;   in Loop: Header=BB7_5 Depth=2
    subs	x28, x28, #1
    b.ne	LBB7_5
; %bb.7:                                ; %next.415
                                        ;   in Loop: Header=BB7_2 Depth=1
    add	x8, x24, #24
    ldr	x8, [x8]
    ldrb	w8, [x8]
    cmp	w8, #118
    b.ne	LBB7_10
; %bb.8:                                ; %next.423
                                        ;   in Loop: Header=BB7_2 Depth=1
    add	x2, x24, #24
    mov	x0, x23
    ldr	x1, [sp, #8]                    ; 8-byte Reload
    mov	x3, x27
    bl	_asmx_vector_expand
    cbz	x0, LBB7_10
; %bb.9:                                ; %next.434
                                        ;   in Loop: Header=BB7_2 Depth=1
    mov	x0, x23
    mov	x1, x19
    bl	_fputs
    cmn	w0, #1
    b.ne	LBB7_2
    b	LBB7_12
LBB7_10:                                ; %bb.copy
                                        ;   in Loop: Header=BB7_2 Depth=1
    mov	x0, x24
    mov	x1, #0                          ; =0x0
    mov	x2, x21
    mov	x3, x20
    bl	_asmx_elf_word
    ldr	x27, [x24, #16]
    mov	w1, #1                          ; =0x1
    mov	x2, x27
    mov	x3, x19
    bl	_fwrite
    cmp	x27, x0
    b.eq	LBB7_2
    b	LBB7_12
LBB7_11:                                ; %bb.finish
    mov	x0, x19
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbz	w0, LBB7_13
LBB7_12:                                ; %bb.close_output
    mov	x0, x19
    bl	_fclose
    mov	x19, #0                         ; =0x0
LBB7_13:                                ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
    .loh AdrpAdd	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_reserved_vector_name           ; @reserved_vector_name
_reserved_vector_name:
    .asciz	"__asmx_"

    .globl	_host_march_prefix              ; @host_march_prefix
_host_march_prefix:
    .asciz	"-march="

    .globl	_host_mcpu_prefix               ; @host_mcpu_prefix
_host_mcpu_prefix:
    .asciz	"-mcpu="

.subsections_via_symbols
