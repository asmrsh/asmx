    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_emit_data                 ## -- Begin function asmx_emit_data
    .p2align	4
_asmx_emit_data:                        ## @asmx_emit_data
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movl	$1, %ebp
    cmpq	$4, %r8
    jb	LBB0_24
## %bb.1:                               ## %next.9
    movq	16(%rcx), %rax
    cmpb	$44, (%rax)
    jne	LBB0_24
## %bb.2:                               ## %next.17
    movq	%r8, %r12
    leaq	20480(%r9), %r8
    movq	24(%rcx), %rax
    testq	%rdx, %rdx
    je	LBB0_6
## %bb.3:                               ## %bb.zero_count
    cmpq	$4, %r12
    jne	LBB0_24
## %bb.4:                               ## %next.95
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%r9, 8(%rsp)                    ## 8-byte Spill
    movq	%rdi, 40(%rsp)                  ## 8-byte Spill
    movq	%rax, %rdi
    movq	%r8, %rsi
    movq	%r8, %rbx
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_24
## %bb.5:                               ## %next.102
    movq	(%rbx), %r15
    testq	%r15, %r15
    movq	%rbx, %r8
    jns	LBB0_19
    jmp	LBB0_24
LBB0_6:                                 ## %next.23
    cmpb	$34, (%rax)
    jne	LBB0_9
## %bb.7:                               ## %bb.string_value
    cmpq	$4, %r12
    jne	LBB0_24
## %bb.8:                               ## %next.82
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdi, 40(%rsp)                  ## 8-byte Spill
    movq	%rax, %rdi
    movq	%r9, 8(%rsp)                    ## 8-byte Spill
    movq	%r9, %rsi
    movq	%r8, %rbx
    callq	_asmx_decode_string
    movq	%rbx, %r8
    movq	%rax, %r15
    cmpq	$-1, %rax
    jne	LBB0_19
    jmp	LBB0_24
LBB0_9:                                 ## %bb.byte_value.preheader
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdi, 40(%rsp)                  ## 8-byte Spill
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    leaq	24(%rcx), %r13
    movl	$4, %eax
    subq	%r12, %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movl	$5, %ebx
    movq	$-1, %r15
    movq	%r9, 8(%rsp)                    ## 8-byte Spill
    movq	%r9, %r14
    .p2align	4
LBB0_10:                                ## %bb.byte_value
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r13), %rdi
    movq	%r8, %rsi
    movq	%r8, %rbp
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_16
## %bb.11:                              ## %next.41
                                        ##   in Loop: Header=BB0_10 Depth=1
    movq	(%rbp), %rax
    cmpq	$255, %rax
    ja	LBB0_16
## %bb.12:                              ## %next.47
                                        ##   in Loop: Header=BB0_10 Depth=1
    movq	%rbp, %r8
    movb	%al, (%r14)
    movq	48(%rsp), %rax                  ## 8-byte Reload
    addq	%rbx, %rax
    cmpq	$5, %rax
    je	LBB0_18
## %bb.13:                              ## %next.60
                                        ##   in Loop: Header=BB0_10 Depth=1
    cmpq	%r12, %rbx
    jae	LBB0_16
## %bb.14:                              ## %next.60
                                        ##   in Loop: Header=BB0_10 Depth=1
    movq	8(%r13), %rax
    addq	$16, %r13
    addq	$2, %rbx
    decq	%r15
    incq	%r14
    cmpb	$44, (%rax)
    je	LBB0_10
LBB0_16:
    movl	$1, %ebp
    jmp	LBB0_24
LBB0_18:                                ## %bb.header.loopexit
    negq	%r15
LBB0_19:                                ## %bb.header
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    leaq	4096(%rcx), %r12
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	8(%rax), %rax
    movq	%r15, 20480(%rcx)
    movq	%rax, 20488(%rcx)
    movq	%rcx, %rbx
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 20496(%rcx)
    leaq	_data_ir_header(%rip), %rsi
    movq	%r12, %rdi
    movq	%r8, %r14
    movq	%r8, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_data_ir_zero(%rip), %rsi
    cmpq	$0, 32(%rsp)                    ## 8-byte Folded Reload
    jne	LBB0_23
## %bb.20:                              ## %bb.header
    testq	%r15, %r15
    je	LBB0_23
## %bb.21:                              ## %next.134
    leaq	_data_ir_open(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_data_ir_hex(%rip), %rcx
    leaq	_data_ir_close(%rip), %rsi
    .p2align	4
LBB0_22:                                ## %bb.hex_byte
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %edx
    movl	%edx, %edi
    shrl	$4, %edi
    andl	$15, %edx
    movzbl	(%rdi,%rcx), %edi
    movzbl	(%rdx,%rcx), %edx
    movb	$92, (%rax)
    movb	%dil, 1(%rax)
    movb	%dl, 2(%rax)
    addq	$3, %rax
    incq	%rbx
    decq	%r15
    jne	LBB0_22
LBB0_23:
    movq	%r14, %rdx
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r12, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    xorl	%ebp, %ebp
    cmpl	$-1, %eax
    sete	%bpl
LBB0_24:                                ## %common.ret
    movl	%ebp, %eax
    addq	$56, %rsp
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
    .globl	_data_ir_header                 ## @data_ir_header
_data_ir_header:
    .asciz	"@#b = #c [#0 x i8] "

    .globl	_data_ir_zero                   ## @data_ir_zero
_data_ir_zero:
    .asciz	"zeroinitializer, align 1\n"

    .globl	_data_ir_open                   ## @data_ir_open
_data_ir_open:
    .asciz	"c\""

    .globl	_data_ir_close                  ## @data_ir_close
_data_ir_close:
    .asciz	"\", align 1\n"

    .globl	_data_ir_hex                    ## @data_ir_hex
_data_ir_hex:
    .ascii	"0123456789ABCDEF"

.subsections_via_symbols
