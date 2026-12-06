    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_llvm_type;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_llvm_type                  # -- Begin function asmx_llvm_type
    .p2align	4
asmx_llvm_type:                         # @asmx_llvm_type
# %bb.0:                                # %entry
    leaq	-1(%rcx), %rax
    cmpq	$17, %rax
    ja	.LBB0_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_llvm_type(%rip), %rax
    movq	-8(%rax,%rcx,8), %rax
    retq
.LBB0_1:
    xorl	%eax, %eax
    retq
                                        # -- End function
    .def	asmx_llvm_contract;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_llvm_contract:                     # @asmx_llvm_contract
.seh_proc asmx_llvm_contract
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	128(%rsp), %rsi
    cmpq	$6, %rcx
    jbe	.LBB1_7
# %bb.1:                                # %bb.vector_type
    cmpq	$3, %rdx
    je	.LBB1_10
# %bb.2:                                # %bb.vector_type
    cmpq	$1, %rdx
    jne	.LBB1_4
# %bb.3:                                # %next.119
    cmpq	$13, %rcx
    jb	.LBB1_12
.LBB1_4:                                # %bb.plain_vector
    addq	$-7, %rcx
    cmpq	$11, %rcx
    ja	.LBB1_11
# %bb.5:                                # %bb.plain_vector
    leaq	abi_none(%rip), %rdi
    leaq	.LJTI1_1(%rip), %rax
    movslq	(%rax,%rcx,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB1_6:
    leaq	abi_i8x16(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_7:                                # %next.67
    decq	%rcx
    cmpq	$5, %rcx
    ja	.LBB1_11
# %bb.8:                                # %next.67
    leaq	abi_none(%rip), %rdi
    leaq	.LJTI1_0(%rip), %rax
    movslq	(%rax,%rcx,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB1_9:
    leaq	abi_i64(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_10:
    leaq	abi_inreg_prefix(%rip), %rcx
    leaq	abi_none(%rip), %rdi
    leaq	abi_pair(%rip), %rax
    jmp	.LBB1_39
.LBB1_11:                               # %bb.invalid.i
    leaq	abi_none(%rip), %rdi
    xorl	%eax, %eax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_12:
    leaq	abi_none(%rip), %rdi
    leaq	abi_i128(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_13:                               # %bb.double.i
    leaq	abi_double(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_14:                               # %bb.pointer.i
    leaq	abi_pointer(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_15:                               # %bb.float.i
    leaq	abi_float(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_16:                               # %asmx_llvm_type.exit
    leaq	abi_i32(%rip), %rax
    testq	%r9, %r9
    je	.LBB1_24
# %bb.17:                               # %next.76
    cmpq	$1, %r8
    je	.LBB1_38
# %bb.18:                               # %next.76
    movq	%rax, %rbx
    cmpq	$2, %r8
    je	.LBB1_25
# %bb.19:                               # %next.84
    leaq	abi_riscv64(%rip), %rdx
    movl	$8, %r8d
    movq	%r9, %rcx
    movq	%r9, %r14
    callq	strncmp
    testl	%eax, %eax
    je	.LBB1_25
# %bb.20:                               # %next.93
    movq	%r14, %rcx
    leaq	abi_loongarch64(%rip), %rdx
    movl	$12, %r8d
    callq	strncmp
    testl	%eax, %eax
    je	.LBB1_25
# %bb.21:                               # %next.102
    movq	%r14, %rcx
    leaq	abi_s390x(%rip), %rdx
    movl	$6, %r8d
    callq	strncmp
    testl	%eax, %eax
    je	.LBB1_25
# %bb.22:
    movq	%rdi, %rcx
    jmp	.LBB1_26
.LBB1_23:                               # %bb.void.i
    leaq	abi_void(%rip), %rax
.LBB1_24:
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_25:                               # %bb.signed
    leaq	abi_signed_prefix(%rip), %rcx
    leaq	abi_signed_suffix(%rip), %rdi
.LBB1_26:                               # %bb.done
    movq	%rbx, %rax
    jmp	.LBB1_39
.LBB1_27:                               # %bb.f64x4.i15
    leaq	abi_f64x4(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_28:                               # %bb.f32x4.i23
    leaq	abi_f32x4(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_29:                               # %bb.i64x4.i18
    leaq	abi_i64x4(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_30:                               # %bb.i32x4.i25
    leaq	abi_i32x4(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_31:                               # %bb.i64x2.i24
    leaq	abi_i64x2(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_32:                               # %bb.i16x16.i20
    leaq	abi_i16x16(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_33:                               # %bb.i16x8.i26
    leaq	abi_i16x8(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_34:                               # %bb.f64x2.i22
    leaq	abi_f64x2(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_35:                               # %bb.i8x32.i21
    leaq	abi_i8x32(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_36:                               # %bb.f32x8.i17
    leaq	abi_f32x8(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_37:                               # %bb.i32x8.i19
    leaq	abi_i32x8(%rip), %rax
    movq	%rdi, %rcx
    jmp	.LBB1_39
.LBB1_38:
    leaq	abi_zero_prefix(%rip), %rcx
    leaq	abi_zero_suffix(%rip), %rdi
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
    movd	%edi, %xmm2
    movq	%rdi, %xmm3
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
    movdqu	%xmm0, (%rsi)
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .section	.rdata,"dr"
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
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	abi_i64                         # @abi_i64
abi_i64:
    .asciz	"i64"

    .globl	abi_i32                         # @abi_i32
abi_i32:
    .asciz	"i32"

    .globl	abi_i128                        # @abi_i128
abi_i128:
    .asciz	"i128"

    .globl	abi_pointer                     # @abi_pointer
abi_pointer:
    .asciz	"ptr"

    .globl	abi_float                       # @abi_float
abi_float:
    .asciz	"float"

    .globl	abi_double                      # @abi_double
abi_double:
    .asciz	"double"

    .globl	abi_void                        # @abi_void
abi_void:
    .asciz	"void"

    .globl	abi_i8x16                       # @abi_i8x16
abi_i8x16:
    .asciz	"<16 x i8>"

    .globl	abi_i16x8                       # @abi_i16x8
abi_i16x8:
    .asciz	"<8 x i16>"

    .globl	abi_i32x4                       # @abi_i32x4
abi_i32x4:
    .asciz	"<4 x i32>"

    .globl	abi_i64x2                       # @abi_i64x2
abi_i64x2:
    .asciz	"<2 x i64>"

    .globl	abi_f32x4                       # @abi_f32x4
abi_f32x4:
    .asciz	"<4 x float>"

    .globl	abi_f64x2                       # @abi_f64x2
abi_f64x2:
    .asciz	"<2 x double>"

    .globl	abi_i8x32                       # @abi_i8x32
abi_i8x32:
    .asciz	"<32 x i8>"

    .globl	abi_i16x16                      # @abi_i16x16
abi_i16x16:
    .asciz	"<16 x i16>"

    .globl	abi_i32x8                       # @abi_i32x8
abi_i32x8:
    .asciz	"<8 x i32>"

    .globl	abi_i64x4                       # @abi_i64x4
abi_i64x4:
    .asciz	"<4 x i64>"

    .globl	abi_f32x8                       # @abi_f32x8
abi_f32x8:
    .asciz	"<8 x float>"

    .globl	abi_f64x4                       # @abi_f64x4
abi_f64x4:
    .asciz	"<4 x double>"

    .globl	abi_pair                        # @abi_pair
abi_pair:
    .asciz	"{ i64, i64 }"

    .globl	abi_none                        # @abi_none
abi_none:
    .zero	1

    .globl	abi_inreg_prefix                # @abi_inreg_prefix
abi_inreg_prefix:
    .asciz	"inreg "

    .globl	abi_signed_prefix               # @abi_signed_prefix
abi_signed_prefix:
    .asciz	"signext "

    .globl	abi_signed_suffix               # @abi_signed_suffix
abi_signed_suffix:
    .asciz	" signext"

    .globl	abi_zero_prefix                 # @abi_zero_prefix
abi_zero_prefix:
    .asciz	"zeroext "

    .globl	abi_zero_suffix                 # @abi_zero_suffix
abi_zero_suffix:
    .asciz	" zeroext"

    .globl	abi_riscv64                     # @abi_riscv64
abi_riscv64:
    .asciz	"riscv64-"

    .globl	abi_loongarch64                 # @abi_loongarch64
abi_loongarch64:
    .asciz	"loongarch64-"

    .globl	abi_s390x                       # @abi_s390x
abi_s390x:
    .asciz	"s390x-"

    .p2align	3, 0x0                          # @switch.table.asmx_llvm_type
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

