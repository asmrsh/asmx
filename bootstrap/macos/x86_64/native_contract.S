    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_native_indirect_name      ## -- Begin function asmx_native_indirect_name
    .p2align	4
_asmx_native_indirect_name:             ## @asmx_native_indirect_name
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rsi, %rax
    movq	%rdx, (%rsi)
    leaq	_native_indirect_name(%rip), %rsi
    movq	%rax, %rdx
    xorl	%ecx, %ecx
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_register_native_indirect  ## -- Begin function asmx_register_native_indirect
    .p2align	4
_asmx_register_native_indirect:         ## @asmx_register_native_indirect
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
    movq	%rdi, %r14
    .p2align	4
LBB1_1:                                 ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	LBB1_9
## %bb.2:                               ## %bb.scan
                                        ##   in Loop: Header=BB1_1 Depth=1
    cmpl	$61, %eax
    je	LBB1_4
## %bb.3:                               ## %next.28
                                        ##   in Loop: Header=BB1_1 Depth=1
    incq	%r14
    jmp	LBB1_1
LBB1_4:                                 ## %bb.parse
    movq	%rsi, %rbx
    movq	%rdx, %r13
    leaq	4096(%rdx), %r15
    movb	$0, (%r14)
    movq	%r15, %rsi
    callq	_asmx_literal
    movq	%rax, %rcx
    movb	$61, (%r14)
    movl	$1, %eax
    testq	%rcx, %rcx
    je	LBB1_10
## %bb.5:                               ## %next.43
    movq	(%r15), %rbp
    testq	%rbp, %rbp
    jle	LBB1_10
## %bb.6:                               ## %next.49
    incq	%r14
    movq	%r14, %rdi
    callq	_strlen
    movq	%rax, %r12
    movl	$1, %eax
    cmpq	$3999, %r12                     ## imm = 0xF9F
    ja	LBB1_10
## %bb.7:                               ## %next.58
    incq	%r12
    movq	%rbp, 4096(%r13)
    leaq	_native_indirect_name(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movb	$61, (%rax)
    leaq	1(%rax), %rdi
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	_memcpy
    movq	%r13, %rdi
    movl	$1, %esi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	_asmx_register_native_signature
    movl	%eax, %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    jne	LBB1_10
## %bb.8:                               ## %next.88
    movq	16(%rbx), %rax
    movq	$3, 8(%rax)
    xorl	%eax, %eax
    jmp	LBB1_10
LBB1_9:                                 ## %common.ret.loopexit
    movl	$1, %eax
LBB1_10:                                ## %common.ret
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
    .globl	_asmx_find_native_external_data ## -- Begin function asmx_find_native_external_data
    .p2align	4
_asmx_find_native_external_data:        ## @asmx_find_native_external_data
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %r14
    movq	%rdi, %r15
    addq	$56, %r14
    xorl	%ebx, %ebx
    .p2align	4
LBB2_1:                                 ## %bb.next
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r14), %r14
    testq	%r14, %r14
    je	LBB2_4
## %bb.2:                               ## %next.100
                                        ##   in Loop: Header=BB2_1 Depth=1
    movq	8(%r14), %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_1
## %bb.3:                               ## %bb.found
    movq	%r14, %rbx
LBB2_4:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_register_native_external_data ## -- Begin function asmx_register_native_external_data
    .p2align	4
_asmx_register_native_external_data:    ## @asmx_register_native_external_data
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rsi, %rbx
    movq	%rdi, %r14
    callq	_asmx_is_identifier
    movl	$1, %ebp
    testq	%rax, %rax
    je	LBB3_6
## %bb.1:                               ## %next.121
    addq	$56, %rbx
    movq	%rbx, %r15
    .p2align	4
LBB3_2:                                 ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r15), %r15
    testq	%r15, %r15
    je	LBB3_4
## %bb.3:                               ## %next.100.i
                                        ##   in Loop: Header=BB3_2 Depth=1
    movq	8(%r15), %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB3_2
    jmp	LBB3_6
LBB3_4:                                 ## %next.128
    movl	$24, %edi
    callq	_malloc
    testq	%rax, %rax
    je	LBB3_6
## %bb.5:                               ## %next.132
    movq	(%rbx), %rcx
    movq	%rcx, (%rax)
    movq	%r14, 8(%rax)
    movq	$0, 16(%rax)
    movq	%rax, (%rbx)
    xorl	%ebp, %ebp
LBB3_6:                                 ## %common.ret
    movl	%ebp, %eax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_get_native_signature      ## -- Begin function asmx_get_native_signature
    .p2align	4
_asmx_get_native_signature:             ## @asmx_get_native_signature
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB4_1
## %bb.3:                               ## %next.156
    movq	(%rax), %rax
    addq	$-40, %rax
    popq	%rcx
    retq
LBB4_1:
    xorl	%eax, %eax
    popq	%rcx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_register_native_signature ## -- Begin function asmx_register_native_signature
    .p2align	4
_asmx_register_native_signature:        ## @asmx_register_native_signature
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    xorl	%r15d, %r15d
    movl	$1, %ebx
    .p2align	4
LBB5_1:                                 ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi,%r15), %eax
    testl	%eax, %eax
    je	LBB5_24
## %bb.2:                               ## %bb.scan
                                        ##   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	LBB5_8
## %bb.3:                               ## %next.176
                                        ##   in Loop: Header=BB5_1 Depth=1
    movzbl	1(%rdi,%r15), %eax
    testl	%eax, %eax
    je	LBB5_24
## %bb.4:                               ## %next.176
                                        ##   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	LBB5_9
## %bb.5:                               ## %next.176.1
                                        ##   in Loop: Header=BB5_1 Depth=1
    movzbl	2(%rdi,%r15), %eax
    testl	%eax, %eax
    je	LBB5_24
## %bb.6:                               ## %next.176.1
                                        ##   in Loop: Header=BB5_1 Depth=1
    cmpl	$61, %eax
    je	LBB5_10
## %bb.7:                               ## %next.176.2
                                        ##   in Loop: Header=BB5_1 Depth=1
    addq	$3, %r15
    cmpq	$3801, %r15                     ## imm = 0xED9
    jne	LBB5_1
    jmp	LBB5_24
LBB5_8:                                 ## %bb.allocatesplitsplit
    movq	%rdx, %r12
    movq	%rcx, %rbp
    movl	%esi, 4(%rsp)                   ## 4-byte Spill
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    leaq	(%rdi,%r15), %r14
    jmp	LBB5_11
LBB5_9:                                 ## %next.176.bb.allocatesplit_crit_edge
    movq	%rdx, %r12
    movq	%rcx, %rbp
    movl	%esi, 4(%rsp)                   ## 4-byte Spill
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    leaq	1(%rdi,%r15), %r14
    incq	%r15
    jmp	LBB5_11
LBB5_10:                                ## %next.176.1.bb.allocate_crit_edge
    movq	%rdx, %r12
    movq	%rcx, %rbp
    movl	%esi, 4(%rsp)                   ## 4-byte Spill
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    leaq	2(%r15,%rdi), %r14
    addq	$2, %r15
LBB5_11:                                ## %bb.allocate
    leaq	41(%r15), %rsi
    movl	$1, %edi
    callq	_calloc
    testq	%rax, %rax
    je	LBB5_24
## %bb.12:                              ## %next.190
    movq	%rax, %r13
    movq	%r12, 8(%rsp)                   ## 8-byte Spill
    movq	%rax, %r12
    incq	%r14
    movq	%r14, %rdi
    movq	%r13, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_15
## %bb.13:                              ## %next.202
    cmpq	$8, (%r12)
    jbe	LBB5_16
    jmp	LBB5_14
LBB5_15:                                ## %bb.typed
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%rbp, %rdx
    callq	_asmx_parse_native_contract
    testq	%rax, %rax
    je	LBB5_14
LBB5_16:                                ## %bb.name
    addq	$40, %r13
    movq	%r13, %rdi
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	%r15, %rdx
    callq	_memcpy
    movq	%r13, %rdi
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB5_14
## %bb.17:                              ## %next.231
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB5_19
## %bb.18:                              ## %asmx_get_native_signature.exit
    cmpq	$40, (%rax)
    jne	LBB5_14
LBB5_19:                                ## %next.238
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_symbols_insert
    testq	%rax, %rax
    je	LBB5_14
## %bb.20:                              ## %next.245
    cmpl	$0, 4(%rsp)                     ## 4-byte Folded Reload
    je	LBB5_21
## %bb.22:                              ## %bb.declaration
    movq	$2, 8(%r12)
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    movq	16(%rcx), %rax
    movq	%rax, 32(%r12)
    movq	%r12, 16(%rcx)
    jmp	LBB5_23
LBB5_14:                                ## %bb.release
    movq	%r12, %rdi
    callq	_free
LBB5_24:                                ## %common.ret
    movl	%ebx, %eax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_21:                                ## %next.247
    movq	8(%rsp), %rax                   ## 8-byte Reload
    incq	8(%rax)
LBB5_23:                                ## %common.ret
    xorl	%ebx, %ebx
    jmp	LBB5_24
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_call_symbol        ## -- Begin function asmx_native_call_symbol
    .p2align	4
_asmx_native_call_symbol:               ## @asmx_native_call_symbol
## %bb.0:                               ## %entry
    movq	%rdi, %rax
    movq	%rdi, %rcx
    .p2align	4
LBB6_1:                                 ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rcx), %edx
    testl	%edx, %edx
    je	LBB6_13
## %bb.2:                               ## %bb.scan
                                        ##   in Loop: Header=BB6_1 Depth=1
    cmpl	$64, %edx
    je	LBB6_4
## %bb.3:                               ## %next.279
                                        ##   in Loop: Header=BB6_1 Depth=1
    incq	%rcx
    jmp	LBB6_1
LBB6_4:                                 ## %bb.check_p
    movzbl	1(%rcx), %edx
    andb	$-33, %dl
    cmpb	$80, %dl
    jne	LBB6_9
## %bb.5:                               ## %next.289
    movzbl	2(%rcx), %edx
    andb	$-33, %dl
    cmpb	$76, %dl
    jne	LBB6_9
## %bb.6:                               ## %next.297
    movzbl	3(%rcx), %edx
    andb	$-33, %dl
    cmpb	$84, %dl
    jne	LBB6_9
## %bb.7:                               ## %next.305
    cmpb	$0, 4(%rcx)
    je	LBB6_12
LBB6_9:
    xorl	%eax, %eax
    retq
LBB6_12:                                ## %next.309
    movb	$0, (%rcx)
LBB6_13:                                ## %common.ret
    retq
                                        ## -- End function
    .globl	_asmx_get_native_call_signature ## -- Begin function asmx_get_native_call_signature
    .p2align	4
_asmx_get_native_call_signature:        ## @asmx_get_native_call_signature
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    movq	%rdi, %rax
    .p2align	4
LBB7_1:                                 ## %bb.scan.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %ecx
    testl	%ecx, %ecx
    je	LBB7_9
## %bb.2:                               ## %bb.scan.i
                                        ##   in Loop: Header=BB7_1 Depth=1
    cmpl	$64, %ecx
    je	LBB7_4
## %bb.3:                               ## %next.279.i
                                        ##   in Loop: Header=BB7_1 Depth=1
    incq	%rax
    jmp	LBB7_1
LBB7_4:                                 ## %bb.check_p.i
    movzbl	1(%rax), %ecx
    andb	$-33, %cl
    cmpb	$80, %cl
    jne	LBB7_10
## %bb.5:                               ## %next.289.i
    movzbl	2(%rax), %ecx
    andb	$-33, %cl
    cmpb	$76, %cl
    jne	LBB7_10
## %bb.6:                               ## %next.297.i
    movzbl	3(%rax), %ecx
    andb	$-33, %cl
    cmpb	$84, %cl
    jne	LBB7_10
## %bb.7:                               ## %next.305.i
    cmpb	$0, 4(%rax)
    jne	LBB7_10
## %bb.8:                               ## %next.309.i
    movb	$0, (%rax)
LBB7_9:                                 ## %asmx_native_call_symbol.exit
    testq	%rdi, %rdi
    je	LBB7_10
## %bb.12:                              ## %next.321
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB7_10
## %bb.13:                              ## %next.156.i
    movq	(%rax), %rax
    addq	$-40, %rax
    popq	%rcx
    retq
LBB7_10:
    xorl	%eax, %eax
    popq	%rcx
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_native_indirect_name           ## @native_indirect_name
_native_indirect_name:
    .asciz	"__asmx_indirect_#0"

.subsections_via_symbols
