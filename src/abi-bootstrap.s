    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_llvm_type                  # -- Begin function asmx_llvm_type
    .type	asmx_llvm_type,@function
asmx_llvm_type:                         # @asmx_llvm_type
# %bb.0:                                # %entry
    leaq	-1(%rdi), %rax
    cmpq	$17, %rax
    ja	.LBB0_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_llvm_type(%rip), %rax
    movq	-8(%rax,%rdi,8), %rax
    retq
.LBB0_1:
    xorl	%eax, %eax
    retq
.Lfunc_end0:
    .size	asmx_llvm_type, .Lfunc_end0-asmx_llvm_type
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_llvm_contract
.LCPI1_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .text
    .globl	asmx_llvm_contract
    .type	asmx_llvm_contract,@function
asmx_llvm_contract:                     # @asmx_llvm_contract
    .cfi_startproc
# %bb.0:                                # %entry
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
    jbe	.LBB1_7
# %bb.1:                                # %bb.vector_type
    cmpq	$3, %rsi
    je	.LBB1_10
# %bb.2:                                # %bb.vector_type
    cmpq	$1, %rsi
    jne	.LBB1_4
# %bb.3:                                # %next.119
    cmpq	$13, %rdi
    jb	.LBB1_12
.LBB1_4:                                # %bb.plain_vector
    addq	$-7, %rdi
    cmpq	$11, %rdi
    ja	.LBB1_11
# %bb.5:                                # %bb.plain_vector
    movq	abi_none@GOTPCREL(%rip), %rbx
    leaq	.LJTI1_1(%rip), %rax
    movslq	(%rax,%rdi,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB1_6:
    movq	abi_i8x16@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_7:                                # %next.67
    decq	%rdi
    cmpq	$5, %rdi
    ja	.LBB1_11
# %bb.8:                                # %next.67
    movq	abi_none@GOTPCREL(%rip), %rbx
    leaq	.LJTI1_0(%rip), %rax
    movslq	(%rax,%rdi,4), %rsi
    addq	%rax, %rsi
    jmpq	*%rsi
.LBB1_9:
    movq	abi_i64@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_10:
    movq	abi_inreg_prefix@GOTPCREL(%rip), %rcx
    movq	abi_none@GOTPCREL(%rip), %rbx
    movq	abi_pair@GOTPCREL(%rip), %rax
    jmp	.LBB1_39
.LBB1_11:                               # %bb.invalid.i
    movq	abi_none@GOTPCREL(%rip), %rbx
    xorl	%eax, %eax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_12:
    movq	abi_none@GOTPCREL(%rip), %rbx
    movq	abi_i128@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_13:                               # %bb.double.i
    movq	abi_double@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_14:                               # %bb.pointer.i
    movq	abi_pointer@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_15:                               # %bb.float.i
    movq	abi_float@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_16:                               # %asmx_llvm_type.exit
    movq	abi_i32@GOTPCREL(%rip), %rax
    testq	%rcx, %rcx
    je	.LBB1_24
# %bb.17:                               # %next.76
    cmpq	$1, %rdx
    je	.LBB1_38
# %bb.18:                               # %next.76
    movq	%rax, %r14
    movq	%r8, %r15
    cmpq	$2, %rdx
    je	.LBB1_25
# %bb.19:                               # %next.84
    movq	abi_riscv64@GOTPCREL(%rip), %rsi
    movl	$8, %edx
    movq	%rcx, %rdi
    movq	%rcx, %r12
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB1_25
# %bb.20:                               # %next.93
    movq	%r12, %rdi
    movq	abi_loongarch64@GOTPCREL(%rip), %rsi
    movl	$12, %edx
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB1_25
# %bb.21:                               # %next.102
    movq	%r12, %rdi
    movq	abi_s390x@GOTPCREL(%rip), %rsi
    movl	$6, %edx
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB1_25
# %bb.22:
    movq	%rbx, %rcx
    jmp	.LBB1_26
.LBB1_23:                               # %bb.void.i
    movq	abi_void@GOTPCREL(%rip), %rax
.LBB1_24:
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_25:                               # %bb.signed
    movq	abi_signed_prefix@GOTPCREL(%rip), %rcx
    movq	abi_signed_suffix@GOTPCREL(%rip), %rbx
.LBB1_26:                               # %bb.done
    movq	%r15, %r8
    movq	%r14, %rax
    jmp	.LBB1_39
.LBB1_27:                               # %bb.f64x4.i15
    movq	abi_f64x4@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_28:                               # %bb.f32x4.i23
    movq	abi_f32x4@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_29:                               # %bb.i64x4.i18
    movq	abi_i64x4@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_30:                               # %bb.i32x4.i25
    movq	abi_i32x4@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_31:                               # %bb.i64x2.i24
    movq	abi_i64x2@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_32:                               # %bb.i16x16.i20
    movq	abi_i16x16@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_33:                               # %bb.i16x8.i26
    movq	abi_i16x8@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_34:                               # %bb.f64x2.i22
    movq	abi_f64x2@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_35:                               # %bb.i8x32.i21
    movq	abi_i8x32@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_36:                               # %bb.f32x8.i17
    movq	abi_f32x8@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_37:                               # %bb.i32x8.i19
    movq	abi_i32x8@GOTPCREL(%rip), %rax
    movq	%rbx, %rcx
    jmp	.LBB1_39
.LBB1_38:
    movq	abi_zero_prefix@GOTPCREL(%rip), %rcx
    movq	abi_zero_suffix@GOTPCREL(%rip), %rbx
.LBB1_39:                               # %bb.done
    movd	%ecx, %xmm0
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%ebx, %xmm2
    movq	%rbx, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, (%r8)
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_llvm_contract, .Lfunc_end1-asmx_llvm_contract
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_9-.LJTI1_0
    .long	.LBB1_16-.LJTI1_0
    .long	.LBB1_14-.LJTI1_0
    .long	.LBB1_15-.LJTI1_0
    .long	.LBB1_13-.LJTI1_0
    .long	.LBB1_23-.LJTI1_0
.LJTI1_1:
    .long	.LBB1_6-.LJTI1_1
    .long	.LBB1_33-.LJTI1_1
    .long	.LBB1_30-.LJTI1_1
    .long	.LBB1_31-.LJTI1_1
    .long	.LBB1_28-.LJTI1_1
    .long	.LBB1_34-.LJTI1_1
    .long	.LBB1_35-.LJTI1_1
    .long	.LBB1_32-.LJTI1_1
    .long	.LBB1_37-.LJTI1_1
    .long	.LBB1_29-.LJTI1_1
    .long	.LBB1_36-.LJTI1_1
    .long	.LBB1_27-.LJTI1_1
                                        # -- End function
    .type	abi_i64,@object                 # @abi_i64
    .globl	abi_i64
abi_i64:
    .asciz	"i64"
    .size	abi_i64, 4

    .type	abi_i32,@object                 # @abi_i32
    .globl	abi_i32
abi_i32:
    .asciz	"i32"
    .size	abi_i32, 4

    .type	abi_i128,@object                # @abi_i128
    .globl	abi_i128
abi_i128:
    .asciz	"i128"
    .size	abi_i128, 5

    .type	abi_pointer,@object             # @abi_pointer
    .globl	abi_pointer
abi_pointer:
    .asciz	"ptr"
    .size	abi_pointer, 4

    .type	abi_float,@object               # @abi_float
    .globl	abi_float
abi_float:
    .asciz	"float"
    .size	abi_float, 6

    .type	abi_double,@object              # @abi_double
    .globl	abi_double
abi_double:
    .asciz	"double"
    .size	abi_double, 7

    .type	abi_void,@object                # @abi_void
    .globl	abi_void
abi_void:
    .asciz	"void"
    .size	abi_void, 5

    .type	abi_i8x16,@object               # @abi_i8x16
    .globl	abi_i8x16
abi_i8x16:
    .asciz	"<16 x i8>"
    .size	abi_i8x16, 10

    .type	abi_i16x8,@object               # @abi_i16x8
    .globl	abi_i16x8
abi_i16x8:
    .asciz	"<8 x i16>"
    .size	abi_i16x8, 10

    .type	abi_i32x4,@object               # @abi_i32x4
    .globl	abi_i32x4
abi_i32x4:
    .asciz	"<4 x i32>"
    .size	abi_i32x4, 10

    .type	abi_i64x2,@object               # @abi_i64x2
    .globl	abi_i64x2
abi_i64x2:
    .asciz	"<2 x i64>"
    .size	abi_i64x2, 10

    .type	abi_f32x4,@object               # @abi_f32x4
    .globl	abi_f32x4
abi_f32x4:
    .asciz	"<4 x float>"
    .size	abi_f32x4, 12

    .type	abi_f64x2,@object               # @abi_f64x2
    .globl	abi_f64x2
abi_f64x2:
    .asciz	"<2 x double>"
    .size	abi_f64x2, 13

    .type	abi_i8x32,@object               # @abi_i8x32
    .globl	abi_i8x32
abi_i8x32:
    .asciz	"<32 x i8>"
    .size	abi_i8x32, 10

    .type	abi_i16x16,@object              # @abi_i16x16
    .globl	abi_i16x16
abi_i16x16:
    .asciz	"<16 x i16>"
    .size	abi_i16x16, 11

    .type	abi_i32x8,@object               # @abi_i32x8
    .globl	abi_i32x8
abi_i32x8:
    .asciz	"<8 x i32>"
    .size	abi_i32x8, 10

    .type	abi_i64x4,@object               # @abi_i64x4
    .globl	abi_i64x4
abi_i64x4:
    .asciz	"<4 x i64>"
    .size	abi_i64x4, 10

    .type	abi_f32x8,@object               # @abi_f32x8
    .globl	abi_f32x8
abi_f32x8:
    .asciz	"<8 x float>"
    .size	abi_f32x8, 12

    .type	abi_f64x4,@object               # @abi_f64x4
    .globl	abi_f64x4
abi_f64x4:
    .asciz	"<4 x double>"
    .size	abi_f64x4, 13

    .type	abi_pair,@object                # @abi_pair
    .globl	abi_pair
abi_pair:
    .asciz	"{ i64, i64 }"
    .size	abi_pair, 13

    .type	abi_none,@object                # @abi_none
    .globl	abi_none
abi_none:
    .zero	1
    .size	abi_none, 1

    .type	abi_inreg_prefix,@object        # @abi_inreg_prefix
    .globl	abi_inreg_prefix
abi_inreg_prefix:
    .asciz	"inreg "
    .size	abi_inreg_prefix, 7

    .type	abi_signed_prefix,@object       # @abi_signed_prefix
    .globl	abi_signed_prefix
abi_signed_prefix:
    .asciz	"signext "
    .size	abi_signed_prefix, 9

    .type	abi_signed_suffix,@object       # @abi_signed_suffix
    .globl	abi_signed_suffix
abi_signed_suffix:
    .asciz	" signext"
    .size	abi_signed_suffix, 9

    .type	abi_zero_prefix,@object         # @abi_zero_prefix
    .globl	abi_zero_prefix
abi_zero_prefix:
    .asciz	"zeroext "
    .size	abi_zero_prefix, 9

    .type	abi_zero_suffix,@object         # @abi_zero_suffix
    .globl	abi_zero_suffix
abi_zero_suffix:
    .asciz	" zeroext"
    .size	abi_zero_suffix, 9

    .type	abi_riscv64,@object             # @abi_riscv64
    .globl	abi_riscv64
abi_riscv64:
    .asciz	"riscv64-"
    .size	abi_riscv64, 9

    .type	abi_loongarch64,@object         # @abi_loongarch64
    .globl	abi_loongarch64
abi_loongarch64:
    .asciz	"loongarch64-"
    .size	abi_loongarch64, 13

    .type	abi_s390x,@object               # @abi_s390x
    .globl	abi_s390x
abi_s390x:
    .asciz	"s390x-"
    .size	abi_s390x, 7

    .type	.Lswitch.table.asmx_llvm_type,@object # @switch.table.asmx_llvm_type
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_llvm_type:
    .quad	abi_i64
    .quad	abi_i32
    .quad	abi_pointer
    .quad	abi_float
    .quad	abi_double
    .quad	abi_void
    .quad	abi_i8x16
    .quad	abi_i16x8
    .quad	abi_i32x4
    .quad	abi_i64x2
    .quad	abi_f32x4
    .quad	abi_f64x2
    .quad	abi_i8x32
    .quad	abi_i16x16
    .quad	abi_i32x8
    .quad	abi_i64x4
    .quad	abi_f32x8
    .quad	abi_f64x4
    .size	.Lswitch.table.asmx_llvm_type, 144

    .section	".note.GNU-stack","",@progbits
