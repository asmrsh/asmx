    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_statement_kind            ; -- Begin function asmx_statement_kind
    .p2align	2
_asmx_statement_kind:                   ; @asmx_statement_kind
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
    ldrb	w8, [x0]
    cmp	w8, #46
    b.eq	LBB0_5
; %bb.1:                                ; %entry
    cmp	w8, #111
    b.ne	LBB0_19
; %bb.2:                                ; %next.10
    ldrb	w8, [x19, #1]
    cmp	w8, #115
    b.ne	LBB0_19
; %bb.3:                                ; %next.16
    ldrb	w8, [x19, #2]
    cmp	w8, #95
    b.ne	LBB0_19
; %bb.4:
    mov	w0, #3                          ; =0x3
    b	LBB0_24
LBB0_5:                                 ; %bb.internal
Lloh0:
    adrp	x1, _syntax_atomic@PAGE
Lloh1:
    add	x1, x1, _syntax_atomic@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_7
; %bb.6:
    mov	w0, #8                          ; =0x8
    b	LBB0_24
LBB0_7:                                 ; %next.49
Lloh2:
    adrp	x1, _syntax_fence@PAGE
Lloh3:
    add	x1, x1, _syntax_fence@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_9
; %bb.8:
    mov	w0, #9                          ; =0x9
    b	LBB0_24
LBB0_9:                                 ; %next.57
Lloh4:
    adrp	x1, _syntax_icall@PAGE
Lloh5:
    add	x1, x1, _syntax_icall@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_11
; %bb.10:
    mov	w0, #10                         ; =0xa
    b	LBB0_24
LBB0_11:                                ; %next.65
Lloh6:
    adrp	x1, _syntax_icall_void@PAGE
Lloh7:
    add	x1, x1, _syntax_icall_void@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_13
; %bb.12:
    mov	w0, #11                         ; =0xb
    b	LBB0_24
LBB0_13:                                ; %next.73
Lloh8:
    adrp	x1, _syntax_tls_address@PAGE
Lloh9:
    add	x1, x1, _syntax_tls_address@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_15
; %bb.14:
    mov	w0, #12                         ; =0xc
    b	LBB0_24
LBB0_15:                                ; %next.81
Lloh10:
    adrp	x1, _syntax_trap_if@PAGE
Lloh11:
    add	x1, x1, _syntax_trap_if@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_17
; %bb.16:
    mov	w0, #13                         ; =0xd
    b	LBB0_24
LBB0_17:                                ; %next.89
Lloh12:
    adrp	x1, _syntax_stack_copy@PAGE
Lloh13:
    add	x1, x1, _syntax_stack_copy@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB0_19
; %bb.18:
    mov	w0, #14                         ; =0xe
    b	LBB0_24
LBB0_19:                                ; %next.27.preheader
Lloh14:
    adrp	x20, _syntax_statements@PAGE
Lloh15:
    add	x20, x20, _syntax_statements@PAGEOFF
LBB0_20:                                ; %next.27
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_23
; %bb.21:                               ; %next.34
                                        ;   in Loop: Header=BB0_20 Depth=1
    ldrb	w8, [x20, #12]!
    cbnz	w8, LBB0_20
; %bb.22:
    mov	x0, #0                          ; =0x0
    b	LBB0_24
LBB0_23:                                ; %bb.found
    ldrb	w0, [x20, #11]
LBB0_24:                                ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_directive_kind            ; -- Begin function asmx_directive_kind
    .p2align	2
_asmx_directive_kind:                   ; @asmx_directive_kind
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
Lloh16:
    adrp	x21, _syntax_directives@PAGE
Lloh17:
    add	x21, x21, _syntax_directives@PAGEOFF
    mov	w19, #1                         ; =0x1
LBB1_1:                                 ; %next.111
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB1_4
; %bb.2:                                ; %next.118
                                        ;   in Loop: Header=BB1_1 Depth=1
    ldrb	w8, [x21, #8]!
    add	x19, x19, #1
    cbnz	w8, LBB1_1
; %bb.3:
    mov	x19, #0                         ; =0x0
LBB1_4:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh16, Lloh17
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_metadata           ; -- Begin function asmx_native_metadata
    .p2align	2
_asmx_native_metadata:                  ; @asmx_native_metadata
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
Lloh18:
    adrp	x1, _syntax_addrsig_symbol@PAGE
Lloh19:
    add	x1, x1, _syntax_addrsig_symbol@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB2_3
; %bb.1:
    mov	w20, #1                         ; =0x1
LBB2_2:                                 ; %common.ret
    mov	x0, x20
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB2_3:                                 ; %next.139.preheader
Lloh20:
    adrp	x21, _syntax_metadata@PAGE
Lloh21:
    add	x21, x21, _syntax_metadata@PAGEOFF
    mov	w20, #1                         ; =0x1
LBB2_4:                                 ; %next.139
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB2_2
; %bb.5:                                ; %bb.next
                                        ;   in Loop: Header=BB2_4 Depth=1
    ldrb	w8, [x21, #16]!
    cbnz	w8, LBB2_4
; %bb.6:                                ; %next.153.preheader
Lloh22:
    adrp	x21, _syntax_cfi@PAGE
Lloh23:
    add	x21, x21, _syntax_cfi@PAGEOFF
    mov	w20, #1                         ; =0x1
LBB2_7:                                 ; %next.153
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB2_2
; %bb.8:                                ; %bb.cfi_next
                                        ;   in Loop: Header=BB2_7 Depth=1
    ldrb	w8, [x21, #24]!
    cbnz	w8, LBB2_7
; %bb.9:
    mov	x20, #0                         ; =0x0
    b	LBB2_2
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_syntax_statements              ; @syntax_statements
_syntax_statements:
    .asciz	"ret\000\000\000\000\000\000\000\000\001jmp\000\000\000\000\000\000\000\000\002br\000\000\000\000\000\000\000\000\000\002brz\000\000\000\000\000\000\000\000\002switch\000\000\000\000\000\002call\000\000\000\000\000\000\000\004call_void\000\000\005addr\000\000\000\000\000\000\000\006.asmx_kill\000\007"

    .globl	_syntax_directives              ; @syntax_directives
_syntax_directives:
    .asciz	".func\000\000\000.extern\000.const\000\000.data\000\000\000.zero\000\000\000"

    .globl	_syntax_metadata                ; @syntax_metadata
_syntax_metadata:
    .asciz	".text\000\000\000\000\000\000\000\000\000\000\000.file\000\000\000\000\000\000\000\000\000\000\000.type\000\000\000\000\000\000\000\000\000\000\000.size\000\000\000\000\000\000\000\000\000\000\000.p2align\000\000\000\000\000\000\000\000.prefalign\000\000\000\000\000\000.align\000\000\000\000\000\000\000\000\000\000.att_syntax\000\000\000\000\000.cfi_startproc\000\000.cfi_endproc\000\000\000\000.ident\000\000\000\000\000\000\000\000\000\000.addrsig\000\000\000\000\000\000\000\000.attribute\000\000\000\000\000\000.option\000\000\000\000\000\000\000\000\000.arch\000\000\000\000\000\000\000\000\000\000\000.arch_extension\000.syntax\000\000\000\000\000\000\000\000\000.arm\000\000\000\000\000\000\000\000\000\000\000\000.thumb\000\000\000\000\000\000\000\000\000\000.thumb_func\000\000\000\000\000.eabi_attribute\000.fpu\000\000\000\000\000\000\000\000\000\000\000\000.code\000\000\000\000\000\000\000\000\000\000\000.cpu\000\000\000\000\000\000\000\000\000\000\000\000.abiversion\000\000\000\000\000.localentry\000\000\000\000\000.machine\000\000\000\000\000\000\000\000.gnu_attribute\000\000.abicalls\000\000\000\000\000\000\000.ent\000\000\000\000\000\000\000\000\000\000\000\000.end\000\000\000\000\000\000\000\000\000\000\000\000.frame\000\000\000\000\000\000\000\000\000\000.mask\000\000\000\000\000\000\000\000\000\000\000.fmask\000\000\000\000\000\000\000\000\000\000.set\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_syntax_addrsig_symbol          ; @syntax_addrsig_symbol
_syntax_addrsig_symbol:
    .asciz	".addrsig_sym"

    .globl	_syntax_cfi                     ; @syntax_cfi
_syntax_cfi:
    .asciz	".cfi_def_cfa\000\000\000\000\000\000\000\000\000\000\000\000.cfi_def_cfa_offset\000\000\000\000\000.cfi_def_cfa_register\000\000\000.cfi_offset\000\000\000\000\000\000\000\000\000\000\000\000\000.cfi_rel_offset\000\000\000\000\000\000\000\000\000.cfi_adjust_cfa_offset\000\000.cfi_restore\000\000\000\000\000\000\000\000\000\000\000\000.cfi_remember_state\000\000\000\000\000.cfi_restore_state\000\000\000\000\000\000"

    .globl	_syntax_atomic                  ; @syntax_atomic
_syntax_atomic:
    .asciz	".asmx_atom"

    .globl	_syntax_fence                   ; @syntax_fence
_syntax_fence:
    .asciz	".asmx_fence"

    .globl	_syntax_icall                   ; @syntax_icall
_syntax_icall:
    .asciz	".asmx_icall"

    .globl	_syntax_icall_void              ; @syntax_icall_void
_syntax_icall_void:
    .asciz	".asmx_icall_void"

    .globl	_syntax_tls_address             ; @syntax_tls_address
_syntax_tls_address:
    .asciz	".asmx_tls_addr"

    .globl	_syntax_trap_if                 ; @syntax_trap_if
_syntax_trap_if:
    .asciz	".asmx_trap_if"

    .globl	_syntax_stack_copy              ; @syntax_stack_copy
_syntax_stack_copy:
    .asciz	".asmx_stack_copy"

.subsections_via_symbols
