    .file	"<stdin>"
    .text
    .globl	asmx_character_classes          // -- Begin function asmx_character_classes
    .p2align	2
    .type	asmx_character_classes,@function
asmx_character_classes:                 // @asmx_character_classes
// %bb.0:                               // %entry
    orr	x9, x0, #0x20
    mov	w8, #95                         // =0x5f
    sub	x9, x9, #97
    cmp	x9, #26
    sub	x9, x0, #48
    ccmp	x0, x8, #4, hs
    mov	w8, #2                          // =0x2
    csel	x8, x8, xzr, eq
    cmp	x9, #10
    cinc	x0, x8, lo
    ret
.Lfunc_end0:
    .size	asmx_character_classes, .Lfunc_end0-asmx_character_classes
                                        // -- End function
    .section	".note.GNU-stack","",@progbits
