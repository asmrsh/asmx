    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_sdk_append_flags               ; -- Begin function sdk_append_flags
    .p2align	2
_sdk_append_flags:                      ; @sdk_append_flags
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
    mov	x22, x0
    ldrb	w8, [x1]
    cbz	w8, LBB0_3
; %bb.1:                                ; %next.7.preheader
    mov	x19, x3
    mov	x20, x2
    mov	x21, x1
LBB0_2:                                 ; %next.7
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    bl	_append_host_pointer
    mov	x22, x0
    mov	x0, x21
    bl	_strlen
    add	x21, x21, x0
    ldrb	w8, [x21, #1]!
    cbnz	w8, LBB0_2
LBB0_3:                                 ; %bb.done
    mov	x0, x22
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_sdk_run                        ; -- Begin function sdk_run
    .p2align	2
_sdk_run:                               ; @sdk_run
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
    mov	x19, x4
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
    mov	x23, x0
Lloh0:
    adrp	x0, _sdk_quiet@PAGE
Lloh1:
    add	x0, x0, _sdk_quiet@PAGEOFF
    bl	_getenv
    cbz	x0, LBB1_3
; %bb.1:                                ; %next.37
Lloh2:
    adrp	x0, _sdk_null@PAGE
Lloh3:
    add	x0, x0, _sdk_null@PAGEOFF
Lloh4:
    adrp	x1, _sdk_write@PAGE
Lloh5:
    add	x1, x1, _sdk_write@PAGEOFF
    bl	_fopen
    cbz	x0, LBB1_4
; %bb.2:                                ; %bb.run
    mov	x24, x0
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x24
    mov	x5, x19
    bl	_asmx_host_process
    mov	x19, x0
    mov	x0, x24
    bl	_fclose
    mov	x0, x19
    b	LBB1_5
LBB1_3:                                 ; %bb.run.thread
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, #0                          ; =0x0
    mov	x5, x19
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_asmx_host_process
LBB1_4:                                 ; %common.ret
    mov	w0, #1                          ; =0x1
LBB1_5:                                 ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sdk_emit_files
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
    .globl	_sdk_emit_files
    .p2align	2
_sdk_emit_files:                        ; @sdk_emit_files
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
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
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    mov	x21, x4
    mov	x22, x3
    mov	x19, x2
    mov	x20, x1
Lloh6:
    adrp	x8, lCPI2_0@PAGE
Lloh7:
    ldr	q0, [x8, lCPI2_0@PAGEOFF]
    dup.2d	v1, x0
    ushl.2d	v0, v1, v0
Lloh8:
    adrp	x8, lCPI2_1@PAGE
Lloh9:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v1, v2
Lloh10:
    adrp	x8, lCPI2_2@PAGE
Lloh11:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v1, v3
Lloh12:
    adrp	x8, lCPI2_3@PAGE
Lloh13:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v1, v1, v4
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v8, v0
    str	d8, [x2, #8]
Lloh14:
    adrp	x1, _sdk_path@PAGE
Lloh15:
    add	x1, x1, _sdk_path@PAGEOFF
Lloh16:
    adrp	x23, _sdk_names@PAGE
Lloh17:
    add	x23, x23, _sdk_names@PAGEOFF
    mov	x0, x20
    mov	x3, x23
    bl	_asmx_render
Lloh18:
    adrp	x1, _sdk_write@PAGE
Lloh19:
    add	x1, x1, _sdk_write@PAGEOFF
    mov	x0, x20
    bl	_fopen
    cbz	x0, LBB2_10
; %bb.1:                                ; %next.103
    mov	x25, x0
    mov	x0, x22
    mov	x1, #0                          ; =0x0
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    mov	x27, x0
    mov	x0, x22
    mov	w1, #8                          ; =0x8
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    mov	x26, x0
    mov	w24, #1                         ; =0x1
    mov	x0, x27
    mov	w1, #1                          ; =0x1
    mov	x2, x26
    mov	x3, x25
    bl	_fwrite
    mov	x27, x0
    mov	x0, x25
    bl	_fclose
    cbnz	w0, LBB2_11
; %bb.2:                                ; %next.103
    cmp	x26, x27
    b.ne	LBB2_11
; %bb.3:                                ; %next.140
    mov	x0, x23
    bl	_strlen
    mov	x25, x0
    add	x8, x23, x0
    str	d8, [x19, #8]
Lloh20:
    adrp	x1, _sdk_path@PAGE
Lloh21:
    add	x1, x1, _sdk_path@PAGEOFF
    add	x0, x20, #1024
    add	x3, x8, #1
    mov	x2, x19
    bl	_asmx_render
Lloh22:
    adrp	x1, _sdk_write@PAGE
Lloh23:
    add	x1, x1, _sdk_write@PAGEOFF
    add	x0, x20, #1024
    bl	_fopen
    cbz	x0, LBB2_10
; %bb.4:                                ; %next.103.1
    mov	x26, x0
    add	x0, x22, #16
    mov	x1, #0                          ; =0x0
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    mov	x28, x0
    add	x0, x22, #16
    mov	w1, #8                          ; =0x8
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    mov	x27, x0
    mov	w24, #1                         ; =0x1
    mov	x0, x28
    mov	w1, #1                          ; =0x1
    mov	x2, x27
    mov	x3, x26
    bl	_fwrite
    mov	x28, x0
    mov	x0, x26
    bl	_fclose
    cbnz	w0, LBB2_11
; %bb.5:                                ; %next.103.1
    cmp	x27, x28
    b.ne	LBB2_11
; %bb.6:                                ; %next.140.1
    add	x8, x23, x25
    add	x0, x8, #1
    bl	_strlen
    add	x8, x23, x25
    add	x8, x8, x0
    add	x23, x8, #2
    str	d8, [x19, #8]
Lloh24:
    adrp	x1, _sdk_path@PAGE
Lloh25:
    add	x1, x1, _sdk_path@PAGEOFF
    add	x0, x20, #2048
    mov	x2, x19
    mov	x3, x23
    bl	_asmx_render
Lloh26:
    adrp	x1, _sdk_write@PAGE
Lloh27:
    add	x1, x1, _sdk_write@PAGEOFF
    add	x0, x20, #2048
    bl	_fopen
    cbz	x0, LBB2_10
; %bb.7:                                ; %next.103.2
    mov	x25, x0
    add	x0, x22, #32
    mov	x1, #0                          ; =0x0
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    mov	x26, x0
    add	x0, x22, #32
    mov	w1, #8                          ; =0x8
    mov	w2, #8                          ; =0x8
    mov	x3, x21
    bl	_asmx_elf_word
    mov	x21, x0
    mov	w24, #1                         ; =0x1
    mov	x0, x26
    mov	w1, #1                          ; =0x1
    mov	x2, x21
    mov	x3, x25
    bl	_fwrite
    mov	x22, x0
    mov	x0, x25
    bl	_fclose
    cbnz	w0, LBB2_11
; %bb.8:                                ; %next.103.2
    cmp	x21, x22
    b.ne	LBB2_11
; %bb.9:                                ; %next.140.2
    mov	x0, x23
    bl	_strlen
    add	x8, x23, x0
    str	d8, [x19, #8]
Lloh28:
    adrp	x1, _sdk_path@PAGE
Lloh29:
    add	x1, x1, _sdk_path@PAGEOFF
    add	x0, x20, #3072
    add	x3, x8, #1
    mov	x2, x19
    bl	_asmx_render
    mov	x24, #0                         ; =0x0
    b	LBB2_11
LBB2_10:
    mov	w24, #1                         ; =0x1
LBB2_11:                                ; %common.ret
    mov	x0, x24
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh28, Lloh29
    .cfi_endproc
                                        ; -- End function
    .globl	_sdk_compile                    ; -- Begin function sdk_compile
    .p2align	2
_sdk_compile:                           ; @sdk_compile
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
    mov	x21, x5
    mov	x22, x4
    mov	x19, x3
    mov	x25, x2
    mov	x23, x1
    mov	x27, x0
    ldp	x24, x20, [x0, #8]
    mov	x0, x3
    mov	x1, x20
    mov	x2, x4
    mov	x3, x5
    bl	_append_host_pointer
Lloh30:
    adrp	x1, _sdk_no_config@PAGE
Lloh31:
    add	x1, x1, _sdk_no_config@PAGEOFF
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
Lloh32:
    adrp	x1, _sdk_target@PAGE
Lloh33:
    add	x1, x1, _sdk_target@PAGEOFF
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x1, x24
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x26, x0
Lloh34:
    adrp	x24, _sdk_base_flags@PAGE
Lloh35:
    add	x24, x24, _sdk_base_flags@PAGEOFF
LBB3_1:                                 ; %next.7.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x26
    mov	x1, x24
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x26, x0
    mov	x0, x24
    bl	_strlen
    add	x24, x24, x0
    ldrb	w8, [x24, #1]!
    cbnz	w8, LBB3_1
; %bb.2:                                ; %sdk_append_flags.exit
    ldr	x0, [x27, #40]
    cbz	x0, LBB3_5
; %bb.3:                                ; %next.216
Lloh36:
    adrp	x1, _sdk_sysroot@PAGE
Lloh37:
    add	x1, x1, _sdk_sysroot@PAGEOFF
    bl	_asmx_prefix_option
    cbz	x0, LBB3_10
; %bb.4:                                ; %next.224
    mov	x24, x0
    mov	x0, x26
    mov	x1, x24
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x26, x0
    b	LBB3_6
LBB3_5:
    mov	x24, #0                         ; =0x0
LBB3_6:                                 ; %bb.abi
    ldrb	w8, [x27, #104]
    cmp	w8, #1
    b.eq	LBB3_12
; %bb.7:                                ; %bb.abi
    cmp	w8, #3
    b.eq	LBB3_11
; %bb.8:                                ; %bb.abi
    cmp	w8, #2
    b.ne	LBB3_14
; %bb.9:                                ; %bb.mips
Lloh38:
    adrp	x1, _sdk_mips@PAGE
Lloh39:
    add	x1, x1, _sdk_mips@PAGEOFF
    b	LBB3_13
LBB3_10:
    mov	w19, #1                         ; =0x1
    b	LBB3_24
LBB3_11:                                ; %bb.thumb
Lloh40:
    adrp	x1, _sdk_thumb@PAGE
Lloh41:
    add	x1, x1, _sdk_thumb@PAGEOFF
    b	LBB3_13
LBB3_12:
Lloh42:
    adrp	x1, _sdk_power@PAGE
Lloh43:
    add	x1, x1, _sdk_power@PAGEOFF
LBB3_13:                                ; %bb.append_abi
    mov	x0, x26
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x26, x0
LBB3_14:                                ; %bb.defines
    lsr	x27, x25, #13
Lloh44:
    adrp	x25, _sdk_defines@PAGE
Lloh45:
    add	x25, x25, _sdk_defines@PAGEOFF
    mov	w28, #13                        ; =0xd
    b	LBB3_16
LBB3_15:                                ; %bb.advance
                                        ;   in Loop: Header=BB3_16 Depth=1
    mov	x0, x25
    bl	_strlen
    add	x8, x25, x0
    add	x25, x8, #1
    lsr	x27, x27, #1
    subs	x28, x28, #1
    b.eq	LBB3_18
LBB3_16:                                ; %next.255
                                        ; =>This Inner Loop Header: Depth=1
    tbz	w27, #0, LBB3_15
; %bb.17:                               ; %next.259
                                        ;   in Loop: Header=BB3_16 Depth=1
    mov	x0, x26
    mov	x1, x25
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x26, x0
    b	LBB3_15
LBB3_18:                                ; %bb.compile
Lloh46:
    adrp	x1, _sdk_output@PAGE
Lloh47:
    add	x1, x1, _sdk_output@PAGEOFF
    mov	x0, x26
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    add	x1, x23, #3072
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x1, x23
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
    mov	x1, #0                          ; =0x0
    mov	x2, x22
    mov	x3, x21
    bl	_append_host_pointer
Lloh48:
    adrp	x0, _sdk_quiet@PAGE
Lloh49:
    add	x0, x0, _sdk_quiet@PAGEOFF
    bl	_getenv
    cbz	x0, LBB3_21
; %bb.19:                               ; %next.37.i
Lloh50:
    adrp	x0, _sdk_null@PAGE
Lloh51:
    add	x0, x0, _sdk_null@PAGEOFF
Lloh52:
    adrp	x1, _sdk_write@PAGE
Lloh53:
    add	x1, x1, _sdk_write@PAGEOFF
    bl	_fopen
    cbz	x0, LBB3_22
; %bb.20:                               ; %bb.run.i
    mov	x21, x0
    add	x5, x19, #448
    mov	x0, x20
    mov	x1, x19
    mov	x2, #0                          ; =0x0
    mov	x3, #0                          ; =0x0
    mov	x4, x21
    bl	_asmx_host_process
    mov	x19, x0
    mov	x0, x21
    bl	_fclose
    b	LBB3_23
LBB3_21:                                ; %bb.run.thread.i
    add	x5, x19, #448
    mov	x0, x20
    mov	x1, x19
    mov	x2, #0                          ; =0x0
    mov	x3, #0                          ; =0x0
    mov	x4, #0                          ; =0x0
    bl	_asmx_host_process
    mov	x19, x0
    b	LBB3_23
LBB3_22:
    mov	w19, #1                         ; =0x1
LBB3_23:                                ; %sdk_run.exit
    mov	x0, x24
    bl	_free
LBB3_24:                                ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .cfi_endproc
                                        ; -- End function
    .globl	_sdk_validate_imports           ; -- Begin function sdk_validate_imports
    .p2align	2
_sdk_validate_imports:                  ; @sdk_validate_imports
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
    mov	x20, x2
    mov	x21, x1
Lloh54:
    adrp	x1, _sdk_read@PAGE
Lloh55:
    add	x1, x1, _sdk_read@PAGEOFF
    bl	_fopen
    cbz	x0, LBB4_11
; %bb.1:                                ; %bb.next.preheader
    mov	x19, x0
    mov	x0, x20
    mov	w1, #8192                       ; =0x2000
    mov	x2, x19
    bl	_fgets
    cbz	x0, LBB4_9
; %bb.2:                                ; %next.351.preheader
    mov	x25, x0
Lloh56:
    adrp	x22, _sdk_external@PAGE
Lloh57:
    add	x22, x22, _sdk_external@PAGEOFF
Lloh58:
    adrp	x23, _sdk_symbol_end@PAGE
Lloh59:
    add	x23, x23, _sdk_symbol_end@PAGEOFF
    mov	w26, #1                         ; =0x1
Lloh60:
    adrp	x24, _sdk_declare@PAGE
Lloh61:
    add	x24, x24, _sdk_declare@PAGEOFF
    b	LBB4_5
LBB4_3:                                 ; %bb.declaration
                                        ;   in Loop: Header=BB4_5 Depth=1
    mov	x1, x24
    mov	w2, #8                          ; =0x8
    bl	_strncmp
    cbz	w0, LBB4_7
LBB4_4:                                 ; %bb.next.backedge
                                        ;   in Loop: Header=BB4_5 Depth=1
    mov	x0, x20
    mov	w1, #8192                       ; =0x2000
    mov	x2, x19
    bl	_fgets
    mov	x25, x0
    cbz	x0, LBB4_9
LBB4_5:                                 ; %next.351
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x25]
    mov	x0, x25
    cmp	w8, #64
    b.ne	LBB4_3
; %bb.6:                                ; %next.357
                                        ;   in Loop: Header=BB4_5 Depth=1
    mov	x1, x22
    bl	_strstr
    cbz	x0, LBB4_4
LBB4_7:                                 ; %bb.name
                                        ;   in Loop: Header=BB4_5 Depth=1
    mov	x0, x25
    mov	w1, #64                         ; =0x40
    bl	_strchr
    cbz	x0, LBB4_4
; %bb.8:                                ; %next.380
                                        ;   in Loop: Header=BB4_5 Depth=1
    add	x25, x0, #1
    mov	x0, x25
    mov	x1, x23
    bl	_strcspn
    strb	wzr, [x25, x0]
    mov	x0, x25
    mov	x1, x21
    bl	_asmx_symbols_find
    cbz	x0, LBB4_4
    b	LBB4_10
LBB4_9:                                 ; %bb.eof
    mov	x0, x19
    bl	_ferror
    mov	w26, w0
LBB4_10:                                ; %bb.close
    mov	x0, x19
    bl	_fclose
    mov	w8, w0
    orr	x0, x26, x8
    b	LBB4_12
LBB4_11:
    mov	w0, #1                          ; =0x1
LBB4_12:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_link_sdk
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
    .globl	_asmx_link_sdk
    .p2align	2
_asmx_link_sdk:                         ; @asmx_link_sdk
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
    mov	x24, x7
    mov	x25, x6
    mov	x19, x5
    mov	x27, x4
    mov	x22, x3
    mov	x21, x2
    mov	x26, x1
    mov	x23, x0
    mov	w28, #4128                      ; =0x1020
Lloh62:
    adrp	x1, _sdk_folder_template@PAGE
Lloh63:
    add	x1, x1, _sdk_folder_template@PAGEOFF
    add	x2, x5, x28
    mov	x0, x5
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    bl	_mkdtemp
    cbz	x0, LBB5_15
; %bb.1:                                ; %next.440
    mov	x20, x0
    strb	wzr, [x19, #32]
    strb	wzr, [x19, #1056]
    strb	wzr, [x19, #2080]
    strb	wzr, [x19, #3104]
    add	x1, x19, #32
    add	x2, x19, x28
    mov	x3, x27
    mov	x4, x24
    bl	_sdk_emit_files
    cbnz	x0, LBB5_5
; %bb.2:                                ; %next.461
    add	x1, x19, #32
    add	x3, x19, x28
    mov	x0, x26
    mov	x2, x22
    mov	x4, x25
    mov	x5, x24
    bl	_sdk_compile
    cbnz	x0, LBB5_5
; %bb.3:                                ; %next.476
    mov	w8, #4584                       ; =0x11e8
    add	x0, x19, #3104
    add	x1, x21, #104
    add	x2, x19, x8
    bl	_sdk_validate_imports
    cbnz	x0, LBB5_5
; %bb.4:                                ; %next.489
    mov	x0, x23
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbz	w0, LBB5_17
LBB5_5:                                 ; %bb.cleanup
    mov	x22, #0                         ; =0x0
LBB5_6:                                 ; %bb.cleanup
    ldurb	w8, [x19, #32]
    cbz	w8, LBB5_8
; %bb.7:                                ; %next.590
    add	x0, x19, #32
    bl	_unlink
LBB5_8:                                 ; %bb.next_path
    ldrb	w8, [x19, #1056]
    cbz	w8, LBB5_10
; %bb.9:                                ; %next.590.1
    add	x0, x19, #1056
    bl	_unlink
LBB5_10:                                ; %bb.next_path.1
    ldrb	w8, [x19, #2080]
    cbz	w8, LBB5_12
; %bb.11:                               ; %next.590.2
    add	x0, x19, #2080
    bl	_unlink
LBB5_12:                                ; %bb.next_path.2
    ldrb	w8, [x19, #3104]
    cbz	w8, LBB5_14
; %bb.13:                               ; %next.590.3
    add	x0, x19, #3104
    bl	_unlink
LBB5_14:                                ; %bb.next_path.3
    mov	x0, x20
    bl	_rmdir
    b	LBB5_16
LBB5_15:
    mov	x22, #0                         ; =0x0
LBB5_16:                                ; %common.ret
    mov	x0, x22
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB5_17:                                ; %next.496
    bl	_tmpfile
    mov	x22, x0
    cbz	x0, LBB5_6
; %bb.18:                               ; %next.499
    mov	w27, #4576                      ; =0x11e0
Lloh64:
    adrp	x26, _sdk_link_command@PAGE
Lloh65:
    add	x26, x26, _sdk_link_command@PAGEOFF
    add	x0, x19, x28
    mov	x1, x26
    mov	x2, x25
    mov	x3, x24
    bl	_append_host_pointer
Lloh66:
    adrp	x1, _sdk_link_flags@PAGE
Lloh67:
    add	x1, x1, _sdk_link_flags@PAGEOFF
    mov	x2, x25
    mov	x3, x24
    bl	_sdk_append_flags
    add	x1, x19, #3104
    mov	x2, x25
    mov	x3, x24
    bl	_append_host_pointer
Lloh68:
    adrp	x1, _sdk_output@PAGE
Lloh69:
    add	x1, x1, _sdk_output@PAGEOFF
    mov	x2, x25
    mov	x3, x24
    bl	_append_host_pointer
Lloh70:
    adrp	x1, _sdk_stdio@PAGE
Lloh71:
    add	x1, x1, _sdk_stdio@PAGEOFF
    mov	x2, x25
    mov	x3, x24
    bl	_append_host_pointer
    mov	x1, #0                          ; =0x0
    mov	x2, x25
    mov	x3, x24
    bl	_append_host_pointer
    add	x1, x19, x28
    add	x4, x19, x27
    mov	x0, x26
    mov	x2, x23
    mov	x3, x22
    bl	_sdk_run
    cbz	x0, LBB5_20
; %bb.19:                               ; %bb.close_output
    mov	x0, x22
    bl	_fclose
    b	LBB5_5
LBB5_20:                                ; %next.569
    mov	x0, x23
    bl	_fclose
    dup.2d	v0, x22
Lloh72:
    adrp	x8, lCPI5_0@PAGE
Lloh73:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh74:
    adrp	x8, lCPI5_1@PAGE
Lloh75:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh76:
    adrp	x8, lCPI5_2@PAGE
Lloh77:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh78:
    adrp	x8, lCPI5_3@PAGE
Lloh79:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21]
    b	LBB5_6
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdrp	Lloh76, Lloh78
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdrp	Lloh74, Lloh76
    .loh AdrpLdr	Lloh74, Lloh75
    .loh AdrpAdrp	Lloh72, Lloh74
    .loh AdrpLdr	Lloh72, Lloh73
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_sdk_folder_template            ; @sdk_folder_template
_sdk_folder_template:
    .asciz	"/tmp/asmx-sdk.XXXXXX"

    .globl	_sdk_path                       ; @sdk_path
_sdk_path:
    .asciz	"#b/#s"

    .globl	_sdk_names                      ; @sdk_names
_sdk_names:
    .asciz	"os_sdk.c\000os_sdk_posix.h\000os_sdk_windows.h\000sdk.ll"

    .globl	_sdk_base_flags                 ; @sdk_base_flags
_sdk_base_flags:
    .asciz	"-std=c11\000-S\000-emit-llvm\000-O2\000-ffreestanding\000-fno-stack-protector\000-fno-ident\000"

    .globl	_sdk_defines                    ; @sdk_defines
_sdk_defines:
    .asciz	"-DASMX_OS_SPAWN=1\000-DASMX_OS_WAIT=1\000-DASMX_OS_PROCESS_TERMINATE=1\000-DASMX_OS_SEEK=1\000-DASMX_OS_STAT=1\000-DASMX_OS_FSTAT=1\000-DASMX_OS_MKDIR=1\000-DASMX_OS_RMDIR=1\000-DASMX_OS_UNLINK=1\000-DASMX_OS_RENAME=1\000-DASMX_OS_DIR_OPEN=1\000-DASMX_OS_DIR_NEXT=1\000-DASMX_OS_DIR_CLOSE=1"

    .globl	_sdk_no_config                  ; @sdk_no_config
_sdk_no_config:
    .asciz	"--no-default-config"

    .globl	_sdk_target                     ; @sdk_target
_sdk_target:
    .asciz	"-target"

    .globl	_sdk_output                     ; @sdk_output
_sdk_output:
    .asciz	"-o"

    .globl	_sdk_mips                       ; @sdk_mips
_sdk_mips:
    .asciz	"-mabi=64"

    .globl	_sdk_power                      ; @sdk_power
_sdk_power:
    .asciz	"-mabi=elfv2"

    .globl	_sdk_thumb                      ; @sdk_thumb
_sdk_thumb:
    .asciz	"-mthumb"

    .globl	_sdk_sysroot                    ; @sdk_sysroot
_sdk_sysroot:
    .asciz	"--sysroot="

    .globl	_sdk_link_command               ; @sdk_link_command
_sdk_link_command:
    .asciz	"llvm-link"

    .globl	_sdk_link_flags                 ; @sdk_link_flags
_sdk_link_flags:
    .asciz	"-S\000--internalize\000-\000"

    .globl	_sdk_stdio                      ; @sdk_stdio
_sdk_stdio:
    .asciz	"-"

    .globl	_sdk_read                       ; @sdk_read
_sdk_read:
    .asciz	"r"

    .globl	_sdk_write                      ; @sdk_write
_sdk_write:
    .asciz	"wb"

    .globl	_sdk_quiet                      ; @sdk_quiet
_sdk_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"

    .globl	_sdk_null                       ; @sdk_null
_sdk_null:
    .asciz	"/dev/null"

    .globl	_sdk_external                   ; @sdk_external
_sdk_external:
    .asciz	" external "

    .globl	_sdk_declare                    ; @sdk_declare
_sdk_declare:
    .asciz	"declare "

    .globl	_sdk_symbol_end                 ; @sdk_symbol_end
_sdk_symbol_end:
    .asciz	" ()=,"

.subsections_via_symbols
