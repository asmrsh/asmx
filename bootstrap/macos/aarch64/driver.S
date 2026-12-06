    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_driver_diagnostic              ; -- Begin function driver_diagnostic
    .p2align	2
_driver_diagnostic:                     ; @driver_diagnostic
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    mov	x19, x0
Lloh0:
    adrp	x1, _driver_write_mode@PAGE
Lloh1:
    add	x1, x1, _driver_write_mode@PAGEOFF
    mov	w0, #2                          ; =0x2
    bl	_fdopen
    cbz	x0, LBB0_2
; %bb.1:                                ; %next.7
    mov	x20, x0
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    mov	x0, x20
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_fflush
LBB0_2:                                 ; %bb.done
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_host_main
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
    .globl	_asmx_host_main
    .p2align	2
_asmx_host_main:                        ; @asmx_host_main
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #144
    stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 144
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
    mov	x19, x5
    mov	x20, x4
    mov	x4, x3
    mov	x21, x2
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_cli
    cbz	x0, LBB1_42
; %bb.1:                                ; %entry
    cmp	x0, #2
    b.eq	LBB1_4
; %bb.2:                                ; %entry
    cmp	x0, #3
    b.ne	LBB1_6
; %bb.3:                                ; %bb.print_version
Lloh2:
    adrp	x0, _driver_version@PAGE
Lloh3:
    add	x0, x0, _driver_version@PAGEOFF
    b	LBB1_5
LBB1_4:                                 ; %bb.print_help
Lloh4:
    adrp	x0, _driver_usage@PAGE
Lloh5:
    add	x0, x0, _driver_usage@PAGEOFF
LBB1_5:                                 ; %common.ret
    bl	_puts
    mov	w0, #0                          ; =0x0
    b	LBB1_46
LBB1_6:                                 ; %next.42
    ldrb	w22, [x20, #72]
    ldrb	w23, [x20, #73]
    bl	_asmx_native_option_flags
    mov	w8, w0
    tbnz	w8, #0, LBB1_10
; %bb.7:                                ; %bb.positional_arity
    cmp	w22, #0
    cset	w9, ne
    cmp	w23, w9
    b.ne	LBB1_42
; %bb.8:                                ; %next.62
    cmp	w22, #1
    b.ne	LBB1_25
; %bb.9:                                ; %next.66
    ldr	x9, [x20, #64]
    cmp	x9, #6
    b.ls	LBB1_12
    b	LBB1_42
LBB1_10:                                ; %next.51
    cbnz	w23, LBB1_42
; %bb.11:                               ; %next.51
    cbz	w22, LBB1_42
LBB1_12:
    mov	w9, #1                          ; =0x1
LBB1_13:                                ; %next.81
    tbz	w8, #1, LBB1_16
; %bb.14:                               ; %next.85
    cmp	w22, #16
    b.hi	LBB1_42
; %bb.15:                               ; %next.85
    mov	w8, #14                         ; =0xe
    movk	w8, #1, lsl #16
    lsr	w8, w8, w22
    tbz	w8, #0, LBB1_42
LBB1_16:                                ; %bb.source_arch
    ldr	x0, [x20, #32]
    cbz	x0, LBB1_20
; %bb.17:                               ; %next.100
    cbz	w9, LBB1_42
; %bb.18:                               ; %next.102
    and	w8, w22, #0xfe
    cmp	w22, #16
    ccmp	w8, #6, #4, ne
    cset	w1, eq
    bl	_asmx_host_arch_flag
    cbz	x0, LBB1_42
; %bb.19:                               ; %next.118
    dup.2d	v0, x0
Lloh6:
    adrp	x8, lCPI1_0@PAGE
Lloh7:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh8:
    adrp	x8, lCPI1_1@PAGE
Lloh9:
    ldr	q2, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh10:
    adrp	x8, lCPI1_2@PAGE
Lloh11:
    ldr	q3, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh12:
    adrp	x8, lCPI1_3@PAGE
Lloh13:
    ldr	q4, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #96]
LBB1_20:                                ; %bb.paths
    ldr	x22, [x20]
    cbz	x22, LBB1_42
; %bb.21:                               ; %next.125
    ldr	x23, [x20, #8]
    ldr	x24, [x20, #56]
Lloh14:
    adrp	x1, _driver_ir@PAGE
Lloh15:
    add	x1, x1, _driver_ir@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB1_27
; %bb.22:                               ; %bb.target_flags
    ldr	x24, [x20, #24]
    cbnz	x23, LBB1_31
; %bb.23:                               ; %next.159
    cbnz	x24, LBB1_42
; %bb.24:
    mov	x23, #0                         ; =0x0
    b	LBB1_36
LBB1_25:                                ; %bb.external_signatures
    cbnz	w22, LBB1_13
; %bb.26:                               ; %bb.external_signatures
    tbnz	w8, #2, LBB1_42
    b	LBB1_13
LBB1_27:                                ; %next.137
    cbz	x23, LBB1_42
; %bb.28:                               ; %next.139
Lloh16:
    adrp	x1, _driver_obj@PAGE
Lloh17:
    add	x1, x1, _driver_obj@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbnz	x0, LBB1_30
; %bb.29:                               ; %next.147
Lloh18:
    adrp	x1, _driver_asm@PAGE
Lloh19:
    add	x1, x1, _driver_asm@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB1_42
LBB1_30:                                ; %bb.target_flags.thread
    ldr	x24, [x20, #24]
LBB1_31:                                ; %bb.normalize
    mov	x0, x23
    bl	_asmx_target_triple
    mov	x23, x0
    dup.2d	v0, x0
Lloh20:
    adrp	x8, lCPI1_0@PAGE
Lloh21:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    str	q1, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh22:
    adrp	x8, lCPI1_1@PAGE
Lloh23:
    ldr	q2, [x8, lCPI1_1@PAGEOFF]
    str	q2, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh24:
    adrp	x8, lCPI1_2@PAGE
Lloh25:
    ldr	q3, [x8, lCPI1_2@PAGEOFF]
    str	q3, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh26:
    adrp	x8, lCPI1_3@PAGE
Lloh27:
    ldr	q4, [x8, lCPI1_3@PAGEOFF]
    str	q4, [sp]                        ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #8]
    ldrb	w8, [x20, #74]
    cbnz	w8, LBB1_33
; %bb.32:                               ; %next.171
    bl	_asmx_set_system_os
LBB1_33:                                ; %bb.classify
    mov	x0, x23
    bl	_asmx_target_class
    strb	w0, [x20, #104]
    cbz	x24, LBB1_36
; %bb.34:                               ; %next.179
    cmp	w0, #1
    ccmp	w0, #4, #4, ne
    cset	w1, eq
    mov	x0, x24
    bl	_asmx_host_arch_flag
    cbz	x0, LBB1_42
; %bb.35:                               ; %next.193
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
    xtn.8b	v0, v0
    str	d0, [x20, #88]
LBB1_36:                                ; %bb.open_input
    ldr	x24, [x20, #48]
    cbz	x24, LBB1_39
; %bb.37:                               ; %next.200
    mov	x0, x22
    mov	x1, x24
    bl	_asmx_host_path_status
    cmn	w0, #1
    b.eq	LBB1_42
; %bb.38:                               ; %next.200
    cbnz	w0, LBB1_47
LBB1_39:                                ; %bb.read_source
Lloh28:
    adrp	x1, _driver_read_mode@PAGE
Lloh29:
    add	x1, x1, _driver_read_mode@PAGEOFF
    mov	x0, x22
    bl	_fopen
    cbz	x0, LBB1_42
; %bb.40:                               ; %next.219
    mov	x25, x0
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbz	w0, LBB1_49
; %bb.41:                               ; %bb.close_input
    mov	x0, x25
    bl	_fclose
LBB1_42:                                ; %bb.unsupported
Lloh30:
    adrp	x0, _driver_quiet@PAGE
Lloh31:
    add	x0, x0, _driver_quiet@PAGEOFF
    bl	_getenv
    cbnz	x0, LBB1_45
; %bb.43:                               ; %next.326
Lloh32:
    adrp	x1, _driver_write_mode@PAGE
Lloh33:
    add	x1, x1, _driver_write_mode@PAGEOFF
    mov	w0, #2                          ; =0x2
    bl	_fdopen
    cbz	x0, LBB1_45
; %bb.44:                               ; %next.7.i
    mov	x19, x0
Lloh34:
    adrp	x0, _driver_unsupported@PAGE
Lloh35:
    add	x0, x0, _driver_unsupported@PAGEOFF
    mov	w1, #76                         ; =0x4c
    mov	w2, #1                          ; =0x1
    mov	x3, x19
    bl	_fwrite
    mov	x0, x19
    bl	_fflush
LBB1_45:
    mov	w0, #125                        ; =0x7d
LBB1_46:                                ; %common.ret
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
LBB1_47:                                ; %bb.same_file
Lloh36:
    adrp	x0, _driver_same_file@PAGE
Lloh37:
    add	x0, x0, _driver_same_file@PAGEOFF
LBB1_48:                                ; %next.314
    bl	_driver_diagnostic
    mov	w0, #1                          ; =0x1
    b	LBB1_46
LBB1_49:                                ; %next.226
    mov	x0, x25
    mov	x1, x19
    mov	w2, #8192                       ; =0x2000
    bl	_asmx_host_snapshot
    mov	x26, x0
    mov	x0, x25
    bl	_fclose
    cbz	x26, LBB1_42
; %bb.50:                               ; %next.237
    mov	x0, x26
    bl	_asmx_host_compile_source
    cbz	x0, LBB1_55
; %bb.51:                               ; %next.242
    mov	x25, x0
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    bl	_fseek
    cbnz	w0, LBB1_62
; %bb.52:                               ; %next.249
    cbnz	x23, LBB1_61
; %bb.53:                               ; %bb.copy_ir
Lloh38:
    adrp	x1, _driver_write_mode@PAGE
Lloh39:
    add	x1, x1, _driver_write_mode@PAGEOFF
    cbz	x24, LBB1_57
; %bb.54:                               ; %next.271
    mov	x0, x24
    bl	_fopen
    b	LBB1_58
LBB1_55:                                ; %bb.invalid_source
Lloh40:
    adrp	x0, _driver_quiet@PAGE
Lloh41:
    add	x0, x0, _driver_quiet@PAGEOFF
    bl	_getenv
    cbnz	x0, LBB1_45
; %bb.56:                               ; %next.311
    bl	_asmx_host_compile_diagnostic
    cbnz	x0, LBB1_48
    b	LBB1_42
LBB1_57:                                ; %bb.stdout
    mov	w0, #1                          ; =0x1
    bl	_fdopen
LBB1_58:                                ; %bb.copy
    mov	x20, x0
    cbz	x0, LBB1_62
; %bb.59:                               ; %next.282
    mov	x0, x25
    mov	x1, x20
    mov	x2, x19
    mov	w3, #8192                       ; =0x2000
    bl	_asmx_host_copy_stream
    cbnz	w0, LBB1_62
; %bb.60:                               ; %next.292
    mov	x0, x20
    bl	_fflush
    cbz	w0, LBB1_46
    b	LBB1_62
LBB1_61:                                ; %next.251
    ldr	x2, [x20, #88]
    add	x3, x20, #112
    mov	x0, x25
    mov	x1, x20
    mov	x4, x21
    bl	_asmx_host_codegen
    ldr	x22, [x20, #16]
LBB1_62:                                ; %bb.io_error
    mov	x0, x22
    bl	_perror
    mov	w0, #1                          ; =0x1
    b	LBB1_46
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_driver_usage                   ; @driver_usage
_driver_usage:
    .asciz	"usage: asmx INPUT [OPTIONS]\nCompile portable assembly or translate supported native assembly.\n\n  --target TRIPLE      target CPU or Clang target triple\n  --emit asm|obj|ir    output optimized assembly, object code, or LLVM IR\n  -o PATH              write output to a file\n  --from ARCH          source instruction set for native input\n  --args COUNT         positional integer signature for one native function\n  --signature DECL     declare NAME=COUNT, or NAME=TYPE(TYPES) for a typed function\n  --extern DECL        declare a separately linked function, using the same syntax\n  --extern-data NAME   declare an external data symbol\n  --indirect DECL      declare LINE=TYPE(TYPES) for a native indirect call\n  --source-march ISA   source architecture features for the input assembler\n  --march ISA          target architecture features for Clang\n  --clang PATH         select the Clang executable\n  --os-runtime MODE    select system or external OS bindings\n  --os-sysroot PATH    select a target sysroot for OS SDK bindings\n  --version            print the compiler version\n  -h, --help           show this help"

    .globl	_driver_version                 ; @driver_version
_driver_version:
    .asciz	"asmx 0.1.0"

    .globl	_driver_quiet                   ; @driver_quiet
_driver_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"

    .globl	_driver_unsupported             ; @driver_unsupported
_driver_unsupported:
    .asciz	"asmx: input or options are outside the assembly compiler's supported subset\n"

    .globl	_driver_same_file               ; @driver_same_file
_driver_same_file:
    .asciz	"asmx: output would overwrite the input\n"

    .globl	_driver_read_mode               ; @driver_read_mode
_driver_read_mode:
    .asciz	"r"

    .globl	_driver_write_mode              ; @driver_write_mode
_driver_write_mode:
    .asciz	"wb"

    .globl	_driver_ir                      ; @driver_ir
_driver_ir:
    .asciz	"ir"

    .globl	_driver_asm                     ; @driver_asm
_driver_asm:
    .asciz	"asm"

    .globl	_driver_obj                     ; @driver_obj
_driver_obj:
    .asciz	"obj"

.subsections_via_symbols
