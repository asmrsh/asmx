    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_native_byte_swap          ; -- Begin function asmx_native_byte_swap
    .p2align	2
_asmx_native_byte_swap:                 ; @asmx_native_byte_swap
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x2
    mov	x2, x1
    cmp	x3, #16
    b.eq	LBB0_5
; %bb.1:                                ; %entry
    cmp	x3, #64
    b.eq	LBB0_4
; %bb.2:                                ; %entry
    cmp	x3, #32
    b.ne	LBB0_7
; %bb.3:                                ; %bb.word
Lloh0:
    adrp	x1, _native_swap32@PAGE
Lloh1:
    add	x1, x1, _native_swap32@PAGEOFF
    b	LBB0_6
LBB0_4:                                 ; %bb.quad
Lloh2:
    adrp	x1, _native_swap64@PAGE
Lloh3:
    add	x1, x1, _native_swap64@PAGEOFF
    b	LBB0_6
LBB0_5:
Lloh4:
    adrp	x1, _native_swap16@PAGE
Lloh5:
    add	x1, x1, _native_swap16@PAGEOFF
LBB0_6:                                 ; %bb.emit
    stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    mov	x3, x8
    bl	_asmx_render
    ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
    ret
LBB0_7:
    mov	x0, #0                          ; =0x0
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_native_swap16                  ; @native_swap16
_native_swap16:
    .asciz	"    shl32 __asmx_endian_value, #s, 8\n    and32 __asmx_endian_value, __asmx_endian_value, 0xff00\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	_native_swap32                  ; @native_swap32
_native_swap32:
    .asciz	"    shl32 __asmx_endian_value, #s, 24\n    lshr32 __asmx_endian_tail, #s, 24\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    shl32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff0000\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff00\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	_native_swap64                  ; @native_swap64
_native_swap64:
    .asciz	"    and __asmx_endian_left, #s, 0x00ff00ff00ff00ff\n    shl __asmx_endian_left, __asmx_endian_left, 8\n    lshr __asmx_endian_right, #s, 8\n    and __asmx_endian_right, __asmx_endian_right, 0x00ff00ff00ff00ff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    and __asmx_endian_left, __asmx_endian_value, 0x0000ffff0000ffff\n    shl __asmx_endian_left, __asmx_endian_left, 16\n    lshr __asmx_endian_right, __asmx_endian_value, 16\n    and __asmx_endian_right, __asmx_endian_right, 0x0000ffff0000ffff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    shl __asmx_endian_left, __asmx_endian_value, 32\n    lshr __asmx_endian_right, __asmx_endian_value, 32\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n"

.subsections_via_symbols
