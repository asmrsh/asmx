    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_native_byte_swap          ## -- Begin function asmx_native_byte_swap
    .p2align	4
_asmx_native_byte_swap:                 ## @asmx_native_byte_swap
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    movq	%rdx, %rax
    movq	%rsi, %rdx
    cmpq	$16, %rcx
    je	LBB0_1
## %bb.2:                               ## %entry
    cmpq	$64, %rcx
    je	LBB0_8
## %bb.3:                               ## %entry
    cmpq	$32, %rcx
    jne	LBB0_4
## %bb.6:                               ## %bb.word
    leaq	_native_swap32(%rip), %rsi
    jmp	LBB0_7
LBB0_8:                                 ## %bb.quad
    leaq	_native_swap64(%rip), %rsi
    jmp	LBB0_7
LBB0_1:
    leaq	_native_swap16(%rip), %rsi
LBB0_7:                                 ## %bb.emit
    movq	%rax, %rcx
    callq	_asmx_render
    popq	%rcx
    retq
LBB0_4:
    xorl	%eax, %eax
    popq	%rcx
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_native_swap16                  ## @native_swap16
_native_swap16:
    .asciz	"    shl32 __asmx_endian_value, #s, 8\n    and32 __asmx_endian_value, __asmx_endian_value, 0xff00\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	_native_swap32                  ## @native_swap32
_native_swap32:
    .asciz	"    shl32 __asmx_endian_value, #s, 24\n    lshr32 __asmx_endian_tail, #s, 24\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    shl32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff0000\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n    lshr32 __asmx_endian_tail, #s, 8\n    and32 __asmx_endian_tail, __asmx_endian_tail, 0xff00\n    or32 __asmx_endian_value, __asmx_endian_value, __asmx_endian_tail\n"

    .globl	_native_swap64                  ## @native_swap64
_native_swap64:
    .asciz	"    and __asmx_endian_left, #s, 0x00ff00ff00ff00ff\n    shl __asmx_endian_left, __asmx_endian_left, 8\n    lshr __asmx_endian_right, #s, 8\n    and __asmx_endian_right, __asmx_endian_right, 0x00ff00ff00ff00ff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    and __asmx_endian_left, __asmx_endian_value, 0x0000ffff0000ffff\n    shl __asmx_endian_left, __asmx_endian_left, 16\n    lshr __asmx_endian_right, __asmx_endian_value, 16\n    and __asmx_endian_right, __asmx_endian_right, 0x0000ffff0000ffff\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n    shl __asmx_endian_left, __asmx_endian_value, 32\n    lshr __asmx_endian_right, __asmx_endian_value, 32\n    or __asmx_endian_value, __asmx_endian_left, __asmx_endian_right\n"

.subsections_via_symbols
