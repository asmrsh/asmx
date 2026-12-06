    .file	"<stdin>"
    .text
    .globl	asmx_character_classes          # -- Begin function asmx_character_classes
    .p2align	1
    .type	asmx_character_classes,@function
asmx_character_classes:                 # @asmx_character_classes
# %bb.0:                                # %entry
    lay	%r0, -48(%r2)
    clgfi	%r0, 10
    ipm	%r1
    lgr	%r3, %r2
    oill	%r3, 32
    aghi	%r3, -97
    clgfi	%r3, 26
    lghi	%r0, 2
    lghi	%r3, 2
    jl	.LBB0_2
# %bb.1:                                # %entry
    lghi	%r3, 0
.LBB0_2:                                # %entry
    cgije	%r2, 95, .LBB0_4
# %bb.3:                                # %entry
    lgr	%r0, %r3
.LBB0_4:                                # %entry
    rosbg	%r0, %r1, 63, 63, 36
    lgr	%r2, %r0
    br	%r14
.Lfunc_end0:
    .size	asmx_character_classes, .Lfunc_end0-asmx_character_classes
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
