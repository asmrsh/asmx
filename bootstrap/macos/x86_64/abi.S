    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_llvm_type                 ## -- Begin function asmx_llvm_type
    .p2align	4
_asmx_llvm_type:                        ## @asmx_llvm_type
## %bb.0:                               ## %entry
    leaq	-1(%rdi), %rax
    cmpq	$17, %rax
    ja	LBB0_1
## %bb.2:                               ## %switch.lookup
    leaq	l_switch.table.asmx_llvm_type(%rip), %rax
    movq	-8(%rax,%rdi,8), %rax
    retq
LBB0_1:
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_llvm_contract             ## -- Begin function asmx_llvm_contract
    .p2align	4
_asmx_llvm_contract:                    ## @asmx_llvm_contract
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpq	$6, %rdi
    jbe	LBB1_7
## %bb.1:                               ## %bb.vector_type
    cmpq	$3, %rsi
    je	LBB1_10
## %bb.2:                               ## %bb.vector_type
    cmpq	$1, %rsi
    jne	LBB1_4
## %bb.3:                               ## %next.119
    cmpq	$13, %rdi
    jb	LBB1_12
LBB1_4:                                 ## %bb.plain_vector
    addq	$-7, %rdi
    cmpq	$11, %rdi
    ja	LBB1_11
## %bb.5:                               ## %bb.plain_vector
    leaq	_abi_none(%rip), %rbx
    leaq	LJTI1_1(%rip), %rax
    movslq	(%rax,%rdi,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
LBB1_6:
    leaq	_abi_i8x16(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_7:                                 ## %next.67
    decq	%rdi
    cmpq	$5, %rdi
    ja	LBB1_11
## %bb.8:                               ## %next.67
    leaq	_abi_none(%rip), %rbx
    leaq	LJTI1_0(%rip), %rax
    movslq	(%rax,%rdi,4), %rsi
    addq	%rax, %rsi
    jmpq	*%rsi
LBB1_9:
    leaq	_abi_i64(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_10:
    leaq	_abi_inreg_prefix(%rip), %rcx
    leaq	_abi_none(%rip), %rbx
    leaq	_abi_pair(%rip), %rax
    jmp	LBB1_39
LBB1_11:                                ## %bb.invalid.i
    leaq	_abi_none(%rip), %rbx
    xorl	%eax, %eax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_12:
    leaq	_abi_none(%rip), %rbx
    leaq	_abi_i128(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_13:                                ## %bb.double.i
    leaq	_abi_double(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_14:                                ## %bb.pointer.i
    leaq	_abi_pointer(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_15:                                ## %bb.float.i
    leaq	_abi_float(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_16:                                ## %asmx_llvm_type.exit
    leaq	_abi_i32(%rip), %rax
    testq	%rcx, %rcx
    je	LBB1_24
## %bb.17:                              ## %next.76
    cmpq	$1, %rdx
    je	LBB1_38
## %bb.18:                              ## %next.76
    movq	%rax, %r14
    movq	%r8, %r15
    cmpq	$2, %rdx
    je	LBB1_25
## %bb.19:                              ## %next.84
    leaq	_abi_riscv64(%rip), %rsi
    movl	$8, %edx
    movq	%rcx, %rdi
    movq	%rcx, %r12
    callq	_strncmp
    testl	%eax, %eax
    je	LBB1_25
## %bb.20:                              ## %next.93
    movq	%r12, %rdi
    leaq	_abi_loongarch64(%rip), %rsi
    movl	$12, %edx
    callq	_strncmp
    testl	%eax, %eax
    je	LBB1_25
## %bb.21:                              ## %next.102
    movq	%r12, %rdi
    leaq	_abi_s390x(%rip), %rsi
    movl	$6, %edx
    callq	_strncmp
    testl	%eax, %eax
    je	LBB1_25
## %bb.22:
    movq	%rbx, %rcx
    jmp	LBB1_26
LBB1_23:                                ## %bb.void.i
    leaq	_abi_void(%rip), %rax
LBB1_24:
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_25:                                ## %bb.signed
    leaq	_abi_signed_prefix(%rip), %rcx
    leaq	_abi_signed_suffix(%rip), %rbx
LBB1_26:                                ## %bb.done
    movq	%r15, %r8
    movq	%r14, %rax
    jmp	LBB1_39
LBB1_27:                                ## %bb.f64x4.i15
    leaq	_abi_f64x4(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_28:                                ## %bb.f32x4.i23
    leaq	_abi_f32x4(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_29:                                ## %bb.i64x4.i18
    leaq	_abi_i64x4(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_30:                                ## %bb.i32x4.i25
    leaq	_abi_i32x4(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_31:                                ## %bb.i64x2.i24
    leaq	_abi_i64x2(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_32:                                ## %bb.i16x16.i20
    leaq	_abi_i16x16(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_33:                                ## %bb.i16x8.i26
    leaq	_abi_i16x8(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_34:                                ## %bb.f64x2.i22
    leaq	_abi_f64x2(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_35:                                ## %bb.i8x32.i21
    leaq	_abi_i8x32(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_36:                                ## %bb.f32x8.i17
    leaq	_abi_f32x8(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_37:                                ## %bb.i32x8.i19
    leaq	_abi_i32x8(%rip), %rax
    movq	%rbx, %rcx
    jmp	LBB1_39
LBB1_38:
    leaq	_abi_zero_prefix(%rip), %rcx
    leaq	_abi_zero_suffix(%rip), %rbx
LBB1_39:                                ## %bb.done
    movq	%rcx, (%r8)
    movq	%rbx, 8(%r8)
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
    .p2align	2
    .data_region jt32
L1_0_set_9 = LBB1_9-LJTI1_0
L1_0_set_16 = LBB1_16-LJTI1_0
L1_0_set_14 = LBB1_14-LJTI1_0
L1_0_set_15 = LBB1_15-LJTI1_0
L1_0_set_13 = LBB1_13-LJTI1_0
L1_0_set_23 = LBB1_23-LJTI1_0
LJTI1_0:
    .long	L1_0_set_9
    .long	L1_0_set_16
    .long	L1_0_set_14
    .long	L1_0_set_15
    .long	L1_0_set_13
    .long	L1_0_set_23
L1_1_set_6 = LBB1_6-LJTI1_1
L1_1_set_33 = LBB1_33-LJTI1_1
L1_1_set_30 = LBB1_30-LJTI1_1
L1_1_set_31 = LBB1_31-LJTI1_1
L1_1_set_28 = LBB1_28-LJTI1_1
L1_1_set_34 = LBB1_34-LJTI1_1
L1_1_set_35 = LBB1_35-LJTI1_1
L1_1_set_32 = LBB1_32-LJTI1_1
L1_1_set_37 = LBB1_37-LJTI1_1
L1_1_set_29 = LBB1_29-LJTI1_1
L1_1_set_36 = LBB1_36-LJTI1_1
L1_1_set_27 = LBB1_27-LJTI1_1
LJTI1_1:
    .long	L1_1_set_6
    .long	L1_1_set_33
    .long	L1_1_set_30
    .long	L1_1_set_31
    .long	L1_1_set_28
    .long	L1_1_set_34
    .long	L1_1_set_35
    .long	L1_1_set_32
    .long	L1_1_set_37
    .long	L1_1_set_29
    .long	L1_1_set_36
    .long	L1_1_set_27
    .end_data_region
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_abi_i64                        ## @abi_i64
_abi_i64:
    .asciz	"i64"

    .globl	_abi_i32                        ## @abi_i32
_abi_i32:
    .asciz	"i32"

    .globl	_abi_i128                       ## @abi_i128
_abi_i128:
    .asciz	"i128"

    .globl	_abi_pointer                    ## @abi_pointer
_abi_pointer:
    .asciz	"ptr"

    .globl	_abi_float                      ## @abi_float
_abi_float:
    .asciz	"float"

    .globl	_abi_double                     ## @abi_double
_abi_double:
    .asciz	"double"

    .globl	_abi_void                       ## @abi_void
_abi_void:
    .asciz	"void"

    .globl	_abi_i8x16                      ## @abi_i8x16
_abi_i8x16:
    .asciz	"<16 x i8>"

    .globl	_abi_i16x8                      ## @abi_i16x8
_abi_i16x8:
    .asciz	"<8 x i16>"

    .globl	_abi_i32x4                      ## @abi_i32x4
_abi_i32x4:
    .asciz	"<4 x i32>"

    .globl	_abi_i64x2                      ## @abi_i64x2
_abi_i64x2:
    .asciz	"<2 x i64>"

    .globl	_abi_f32x4                      ## @abi_f32x4
_abi_f32x4:
    .asciz	"<4 x float>"

    .globl	_abi_f64x2                      ## @abi_f64x2
_abi_f64x2:
    .asciz	"<2 x double>"

    .globl	_abi_i8x32                      ## @abi_i8x32
_abi_i8x32:
    .asciz	"<32 x i8>"

    .globl	_abi_i16x16                     ## @abi_i16x16
_abi_i16x16:
    .asciz	"<16 x i16>"

    .globl	_abi_i32x8                      ## @abi_i32x8
_abi_i32x8:
    .asciz	"<8 x i32>"

    .globl	_abi_i64x4                      ## @abi_i64x4
_abi_i64x4:
    .asciz	"<4 x i64>"

    .globl	_abi_f32x8                      ## @abi_f32x8
_abi_f32x8:
    .asciz	"<8 x float>"

    .globl	_abi_f64x4                      ## @abi_f64x4
_abi_f64x4:
    .asciz	"<4 x double>"

    .globl	_abi_pair                       ## @abi_pair
_abi_pair:
    .asciz	"{ i64, i64 }"

    .globl	_abi_none                       ## @abi_none
_abi_none:
    .space	1

    .globl	_abi_inreg_prefix               ## @abi_inreg_prefix
_abi_inreg_prefix:
    .asciz	"inreg "

    .globl	_abi_signed_prefix              ## @abi_signed_prefix
_abi_signed_prefix:
    .asciz	"signext "

    .globl	_abi_signed_suffix              ## @abi_signed_suffix
_abi_signed_suffix:
    .asciz	" signext"

    .globl	_abi_zero_prefix                ## @abi_zero_prefix
_abi_zero_prefix:
    .asciz	"zeroext "

    .globl	_abi_zero_suffix                ## @abi_zero_suffix
_abi_zero_suffix:
    .asciz	" zeroext"

    .globl	_abi_riscv64                    ## @abi_riscv64
_abi_riscv64:
    .asciz	"riscv64-"

    .globl	_abi_loongarch64                ## @abi_loongarch64
_abi_loongarch64:
    .asciz	"loongarch64-"

    .globl	_abi_s390x                      ## @abi_s390x
_abi_s390x:
    .asciz	"s390x-"

    .section	__DATA,__const
    .p2align	3, 0x0                          ## @switch.table.asmx_llvm_type
l_switch.table.asmx_llvm_type:
    .quad	_abi_i64
    .quad	_abi_i32
    .quad	_abi_pointer
    .quad	_abi_float
    .quad	_abi_double
    .quad	_abi_void
    .quad	_abi_i8x16
    .quad	_abi_i16x8
    .quad	_abi_i32x4
    .quad	_abi_i64x2
    .quad	_abi_f32x4
    .quad	_abi_f64x2
    .quad	_abi_i8x32
    .quad	_abi_i16x16
    .quad	_abi_i32x8
    .quad	_abi_i64x4
    .quad	_abi_f32x8
    .quad	_abi_f64x4

.subsections_via_symbols
