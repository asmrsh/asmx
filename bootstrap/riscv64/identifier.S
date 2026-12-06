    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_character_classes          # -- Begin function asmx_character_classes
    .p2align	1
    .type	asmx_character_classes,@function
asmx_character_classes:                 # @asmx_character_classes
# %bb.0:                                # %entry
    ori	a1, a0, 32
    addi	a1, a1, -97
    addi	a2, a0, -95
    sltiu	a1, a1, 26
    seqz	a2, a2
    addi	a0, a0, -48
    or	a1, a1, a2
    sltiu	a0, a0, 10
    slli	a1, a1, 1
    or	a0, a0, a1
    ret
.Lfunc_end0:
    .size	asmx_character_classes, .Lfunc_end0-asmx_character_classes
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
