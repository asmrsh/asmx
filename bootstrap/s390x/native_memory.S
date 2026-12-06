    .file	"<stdin>"
    .text
    .globl	asmx_native_byte_swap           # -- Begin function asmx_native_byte_swap
    .p2align	1
    .type	asmx_native_byte_swap,@function
asmx_native_byte_swap:                  # @asmx_native_byte_swap
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r0, %r4
    lgr	%r4, %r3
    cgije	%r5, 16, .LBB0_5
# %bb.1:                                # %entry
    cgije	%r5, 64, .LBB0_4
# %bb.2:                                # %entry
    lghi	%r1, 0
    cgijlh	%r5, 32, .LBB0_7
# %bb.3:                                # %bb.word
    lgrl	%r3, native_swap32@GOT
    j	.LBB0_6
.LBB0_4:                                # %bb.quad
    lgrl	%r3, native_swap64@GOT
    j	.LBB0_6
.LBB0_5:
    lgrl	%r3, native_swap16@GOT
.LBB0_6:                                # %bb.emit
    lgr	%r5, %r0
    brasl	%r14, asmx_render@PLT
    lgr	%r1, %r2
.LBB0_7:                                # %common.ret
    lgr	%r2, %r1
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_native_byte_swap, .Lfunc_end0-asmx_native_byte_swap
    .cfi_endproc
                                        # -- End function
    .type	native_swap16,@object           # @native_swap16
    .section	.rodata,"a",@progbits
    .globl	native_swap16
native_swap16:
    .asciz	"    shl32 __asmx_endian_value, #s, 8\n    and32 __asmx_endian_value, __asmx_endian_value, 0xff00\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"
    .size	native_swap16, 259

    .type	native_swap32,@object           # @native_swap32
    .globl	native_swap32
native_swap32:
    .asciz	"    shl32 __asmx_endian_value, #s, 24\n    lshr32 __asmx_endian_tail, #s, 24\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    shl32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff0000\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff00\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"
    .size	native_swap32, 476

    .type	native_swap64,@object           # @native_swap64
    .globl	native_swap64
native_swap64:
    .asciz	"    and __asmx_endian_left, #s, 0x00ff00ff00ff00ff\n    shl __asmx_endian_left, __asmx_endian_left, 8\n    lshr __asmx_endian_right, #s, 8\n    and __asmx_endian_right, __asmx_endian_right, 0x00ff00ff00ff00ff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    and __asmx_endian_left, __asmx_endian_value, 0x0000ffff0000ffff\n    shl __asmx_endian_left, __asmx_endian_left, 16\n    lshr __asmx_endian_right, __asmx_endian_value, 16\n    and __asmx_endian_right, __asmx_endian_right, 0x0000ffff0000ffff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    shl __asmx_endian_left, __asmx_endian_value, 32\n    lshr __asmx_endian_right, __asmx_endian_value, 32\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n"
    .size	native_swap64, 759

    .section	".note.GNU-stack","",@progbits
