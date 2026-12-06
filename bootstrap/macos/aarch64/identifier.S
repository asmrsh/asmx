    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_character_classes         ; -- Begin function asmx_character_classes
    .p2align	2
_asmx_character_classes:                ; @asmx_character_classes
; %bb.0:                                ; %entry
    sub	x8, x0, #48
    orr	x9, x0, #0x20
    sub	x9, x9, #97
    cmp	x9, #26
    mov	w9, #95                         ; =0x5f
    ccmp	x0, x9, #4, hs
    mov	w9, #2                          ; =0x2
    csel	x9, x9, xzr, eq
    cmp	x8, #10
    cinc	x0, x9, lo
    ret
                                        ; -- End function
.subsections_via_symbols
