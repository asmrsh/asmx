    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_native_byte_swap;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_native_byte_swap           # -- Begin function asmx_native_byte_swap
    .p2align	4
asmx_native_byte_swap:                  # @asmx_native_byte_swap
.seh_proc asmx_native_byte_swap
# %bb.0:                                # %entry
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r8, %rax
    movq	%rdx, %r8
    cmpq	$16, %r9
    je	.LBB0_5
# %bb.1:                                # %entry
    cmpq	$64, %r9
    je	.LBB0_4
# %bb.2:                                # %entry
    cmpq	$32, %r9
    jne	.LBB0_7
# %bb.3:                                # %bb.word
    leaq	native_swap32(%rip), %rdx
    jmp	.LBB0_6
.LBB0_4:                                # %bb.quad
    leaq	native_swap64(%rip), %rdx
    jmp	.LBB0_6
.LBB0_5:
    leaq	native_swap16(%rip), %rdx
.LBB0_6:                                # %bb.emit
    movq	%rax, %r9
    callq	asmx_render
    nop
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
.LBB0_7:
    xorl	%eax, %eax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	native_swap16                   # @native_swap16
native_swap16:
    .asciz	"    shl32 __asmx_endian_value, #s, 8\n    and32 __asmx_endian_value, __asmx_endian_value, 0xff00\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	native_swap32                   # @native_swap32
native_swap32:
    .asciz	"    shl32 __asmx_endian_value, #s, 24\n    lshr32 __asmx_endian_tail, #s, 24\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    shl32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff0000\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff00\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	native_swap64                   # @native_swap64
native_swap64:
    .asciz	"    and __asmx_endian_left, #s, 0x00ff00ff00ff00ff\n    shl __asmx_endian_left, __asmx_endian_left, 8\n    lshr __asmx_endian_right, #s, 8\n    and __asmx_endian_right, __asmx_endian_right, 0x00ff00ff00ff00ff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    and __asmx_endian_left, __asmx_endian_value, 0x0000ffff0000ffff\n    shl __asmx_endian_left, __asmx_endian_left, 16\n    lshr __asmx_endian_right, __asmx_endian_value, 16\n    and __asmx_endian_right, __asmx_endian_right, 0x0000ffff0000ffff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    shl __asmx_endian_left, __asmx_endian_value, 32\n    lshr __asmx_endian_right, __asmx_endian_value, 32\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n"

