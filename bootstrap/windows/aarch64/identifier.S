    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_character_classes;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_character_classes          // -- Begin function asmx_character_classes
    .p2align	2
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
                                        // -- End function
