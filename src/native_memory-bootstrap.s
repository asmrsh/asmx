    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_native_byte_swap           # -- Begin function asmx_native_byte_swap
    .type	asmx_native_byte_swap,@function
asmx_native_byte_swap:                  # @asmx_native_byte_swap
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rdx, %rax
    movq	%rsi, %rdx
    cmpq	$16, %rcx
    je	.LBB0_1
# %bb.2:                                # %entry
    cmpq	$64, %rcx
    je	.LBB0_8
# %bb.3:                                # %entry
    cmpq	$32, %rcx
    jne	.LBB0_4
# %bb.6:                                # %bb.word
    movq	native_swap32@GOTPCREL(%rip), %rsi
    jmp	.LBB0_7
.LBB0_8:                                # %bb.quad
    movq	native_swap64@GOTPCREL(%rip), %rsi
    jmp	.LBB0_7
.LBB0_1:
    movq	native_swap16@GOTPCREL(%rip), %rsi
.LBB0_7:                                # %bb.emit
    pushq	%rax
    .cfi_def_cfa_offset 16
    movq	%rax, %rcx
    callq	asmx_render@PLT
    addq	$8, %rsp
    .cfi_def_cfa_offset 8
    retq
.LBB0_4:
    xorl	%eax, %eax
    retq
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
