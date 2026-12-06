    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_lower_arm_tls_pointer     ## -- Begin function asmx_lower_arm_tls_pointer
    .p2align	4
_asmx_lower_arm_tls_pointer:            ## @asmx_lower_arm_tls_pointer
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %r12
    movq	%rdi, %rbx
    movq	160(%r8), %rbp
    movq	(%rdx), %rdi
    testq	%rbp, %rbp
    je	LBB0_16
## %bb.1:                               ## %bb.add_offset
    movq	$-1, %rax
    cmpq	$9, %rcx
    jne	LBB0_31
## %bb.2:                               ## %next.78
    movq	%r8, %r15
    movq	%rsi, %r14
    leaq	_arm_tls_add(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_35
## %bb.3:                               ## %next.86
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    movq	$-1, %rax
    jne	LBB0_31
## %bb.4:                               ## %next.94
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB0_31
## %bb.5:                               ## %next.102
    movq	40(%r12), %rcx
    cmpb	$58, (%rcx)
    jne	LBB0_31
## %bb.6:                               ## %next.110
    movq	56(%r12), %rcx
    cmpb	$58, (%rcx)
    jne	LBB0_31
## %bb.7:                               ## %next.118
    movq	24(%r12), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    cmpq	%rbp, %rax
    jne	LBB0_35
## %bb.8:                               ## %next.131
    movq	8(%r12), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB0_35
## %bb.9:                               ## %next.141
    cmpb	$120, (%rax)
    jne	LBB0_35
## %bb.10:                              ## %next.147
    movq	%rax, (%rsp)                    ## 8-byte Spill
    movq	48(%r12), %r13
    movq	64(%r12), %r12
    movq	%r12, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB0_35
## %bb.11:                              ## %next.156
    movq	%r15, %rdi
    movq	%rbp, %rsi
    callq	_asmx_address_register
    testq	%rax, %rax
    je	LBB0_37
## %bb.12:                              ## %bb.low_half
    movq	%rax, %rbp
    leaq	_arm_tls_low(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_14
## %bb.13:                              ## %next.203
    leaq	_arm_tls_low_nc(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_35
LBB0_14:                                ## %bb.match_symbol
    movq	(%rbp), %rax
    movq	16(%rax), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	$-1, %rax
    je	LBB0_31
## %bb.15:                              ## %next.222
    movq	%rbp, %rdi
    callq	_asmx_discard_address
    movq	$0, 160(%r15)
    movq	(%rsp), %rax                    ## 8-byte Reload
    movq	%rax, 8(%r14)
    leaq	_arm_tls_address(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r14, %rdx
    movq	%r12, %rcx
    jmp	LBB0_27
LBB0_16:                                ## %next.10
    cmpq	$4, %rcx
    jne	LBB0_30
## %bb.17:                              ## %next.14
    movq	%r8, %r15
    movq	%rsi, %r14
    leaq	_arm_tls_mrs(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_30
## %bb.18:                              ## %next.22
    movq	16(%r12), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	LBB0_31
## %bb.19:                              ## %next.30
    movq	24(%r12), %rcx
    movzbl	(%rcx), %edx
    incq	%rcx
    movb	$116, %r8b
    leaq	_arm_tls_tpidr+1(%rip), %rsi
    movq	%r15, %rdi
    .p2align	4
LBB0_20:                                ## %next.39
                                        ## =>This Inner Loop Header: Depth=1
    xorb	%dl, %r8b
    testb	$-33, %r8b
    jne	LBB0_31
## %bb.21:                              ## %next.48
                                        ##   in Loop: Header=BB0_20 Depth=1
    movzbl	(%rcx), %edx
    movzbl	(%rsi), %r8d
    incq	%rsi
    incq	%rcx
    testb	%r8b, %r8b
    jne	LBB0_20
## %bb.22:                              ## %bb.started
    testb	%dl, %dl
    jne	LBB0_31
## %bb.23:                              ## %next.54
    cmpq	$0, 64(%rdi)
    jne	LBB0_31
## %bb.24:                              ## %next.58
    movq	8(%r12), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB0_35
## %bb.25:                              ## %next.68
    movq	%rax, (%rsp)                    ## 8-byte Spill
    cmpb	$120, (%rax)
    movq	$-1, %rax
    jne	LBB0_31
LBB0_26:                                ## %bb.defer
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	%rcx, 160(%r15)
    leaq	_arm_tls_kill(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r14, %rdx
LBB0_27:                                ## %common.ret
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB0_31
LBB0_30:
    xorl	%eax, %eax
    jmp	LBB0_31
LBB0_37:                                ## %next.163
    leaq	_arm_tls_high(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_35
## %bb.38:                              ## %next.171
    movl	$4, %ecx
    movq	%r15, %rdi
    movq	(%rsp), %rsi                    ## 8-byte Reload
    movq	%r12, %rdx
    callq	_asmx_remember_address
    testq	%rax, %rax
    movq	$-1, %rax
    jne	LBB0_26
    jmp	LBB0_31
LBB0_35:
    movq	$-1, %rax
LBB0_31:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_arm_tls_mrs                    ## @arm_tls_mrs
_arm_tls_mrs:
    .asciz	"mrs"

    .globl	_arm_tls_tpidr                  ## @arm_tls_tpidr
_arm_tls_tpidr:
    .asciz	"tpidr_el0"

    .globl	_arm_tls_add                    ## @arm_tls_add
_arm_tls_add:
    .asciz	"add"

    .globl	_arm_tls_high                   ## @arm_tls_high
_arm_tls_high:
    .asciz	"tprel_hi12"

    .globl	_arm_tls_low                    ## @arm_tls_low
_arm_tls_low:
    .asciz	"tprel_lo12"

    .globl	_arm_tls_low_nc                 ## @arm_tls_low_nc
_arm_tls_low_nc:
    .asciz	"tprel_lo12_nc"

    .globl	_arm_tls_kill                   ## @arm_tls_kill
_arm_tls_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_arm_tls_address                ## @arm_tls_address
_arm_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"

.subsections_via_symbols
