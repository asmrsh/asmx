    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_function_write                 ## -- Begin function function_write
    .p2align	4
_function_write:                        ## @function_write
## %bb.0:                               ## %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    popq	%rcx
    retq
                                        ## -- End function
    .globl	_asmx_begin_function            ## -- Begin function asmx_begin_function
    .p2align	4
_asmx_begin_function:                   ## @asmx_begin_function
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
    subq	$136, %rsp
    .cfi_def_cfa_offset 192
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %r15
    movq	%r8, %r13
    movq	%rcx, %r14
    movq	%rdx, %rbx
    movq	%rsi, 88(%rsp)                  ## 8-byte Spill
    movq	(%rdi), %rsi
    movq	8(%rdi), %rbp
    movq	%rdi, 80(%rsp)                  ## 8-byte Spill
    movq	16(%rdi), %r12
    leaq	104(%rdx), %rcx
    leaq	120(%rdx), %r8
    movq	%r12, %rdi
    movq	%rsi, 48(%rsp)                  ## 8-byte Spill
                                        ## kill: def $esi killed $esi killed $rsi
    movl	$1, %edx
    callq	_asmx_reference_function
    testl	%eax, %eax
    je	LBB1_42
## %bb.1:                               ## %next.40
    movq	%rbx, 72(%rsp)                  ## 8-byte Spill
    movq	(%rbx), %rax
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    movzbl	(%r14), %eax
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    movzbl	3(%r14), %eax
    movb	%al, 31(%rsp)                   ## 1-byte Spill
    testq	%r13, %r13
    je	LBB1_4
## %bb.2:                               ## %next.48
    movq	%r13, %rdi
    callq	_asmx_target_class
    movl	%eax, %eax
    movq	%rax, 56(%rsp)                  ## 8-byte Spill
    jmp	LBB1_5
LBB1_4:
    movq	$0, 56(%rsp)                    ## 8-byte Folded Spill
LBB1_5:                                 ## %bb.output
    leaq	8192(%r15), %rdx
    leaq	8224(%r15), %rbx
    cmpq	$13, %rbp
    setae	%al
    cmpb	$0, 31(%rsp)                    ## 1-byte Folded Reload
    setne	%cl
    andb	%al, %cl
    movzbl	%cl, %eax
    movq	%rax, 96(%rsp)                  ## 8-byte Spill
    testb	%al, %al
    je	LBB1_7
## %bb.6:
    leaq	_function_void(%rip), %rax
    leaq	_function_empty(%rip), %rcx
    jmp	LBB1_8
LBB1_7:                                 ## %next.66
    movq	%rbp, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    movq	56(%rsp), %rdx                  ## 8-byte Reload
    movq	%r13, %rcx
    movq	%rbx, %r8
    callq	_asmx_llvm_contract
    leaq	8192(%r15), %rdx
    movq	(%rbx), %rcx
LBB1_8:                                 ## %bb.function_header_text
    cmpq	$0, 88(%rsp)                    ## 8-byte Folded Reload
    leaq	_function_define(%rip), %rdi
    leaq	_function_declare(%rip), %rsi
    cmoveq	%rdi, %rsi
    movq	%rsi, 8200(%r15)
    movq	%rcx, 8208(%r15)
    movq	%rax, 8216(%r15)
    leaq	_function_header(%rip), %rsi
    movq	%r15, %rdi
    movq	%r12, %rcx
    callq	_asmx_render
    cmpq	$0, 96(%rsp)                    ## 8-byte Folded Reload
    je	LBB1_10
## %bb.9:                               ## %next.108
    movq	%rax, %rbx
    movq	%rbp, %rdi
    callq	_asmx_llvm_type
    movzbl	31(%rsp), %ecx                  ## 1-byte Folded Reload
    movq	%rcx, 8192(%r15)
    movq	%rax, 8200(%r15)
    leaq	_function_wide_result(%rip), %rsi
    movq	%rbx, %rdi
    leaq	8192(%r15), %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB1_10:                                ## %bb.finish_header
    movq	%r15, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB1_42
## %bb.11:                              ## %next.133
    movq	%r13, 104(%rsp)                 ## 8-byte Spill
    movq	%r14, 64(%rsp)                  ## 8-byte Spill
    movb	$0, 2(%r14)
    cmpq	$0, 48(%rsp)                    ## 8-byte Folded Reload
    leaq	8192(%r15), %rbx
    je	LBB1_25
## %bb.12:                              ## %next.142.lr.ph
    movzbl	31(%rsp), %eax                  ## 1-byte Folded Reload
    movd	%eax, %xmm0
    movdqa	%xmm0, 112(%rsp)                ## 16-byte Spill
    movq	80(%rsp), %rax                  ## 8-byte Reload
    leaq	24(%rax), %r14
    xorl	%ebp, %ebp
    jmp	LBB1_16
    .p2align	4
LBB1_13:                                ## %bb.direct
                                        ##   in Loop: Header=BB1_16 Depth=1
    movq	%r13, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    movq	56(%rsp), %rdx                  ## 8-byte Reload
    movq	104(%rsp), %rcx                 ## 8-byte Reload
    leaq	8224(%r15), %r8
    callq	_asmx_llvm_contract
    movq	8232(%r15), %rcx
    movq	%rax, 8200(%r15)
    movq	%rcx, 8208(%r15)
    leaq	_function_parameter(%rip), %rsi
    leaq	8192(%r15), %r13
LBB1_14:                                ## %bb.parameter_text
                                        ##   in Loop: Header=BB1_16 Depth=1
    movq	%rbx, %rdi
    movq	%r13, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%r15, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    movq	%r13, %rbx
    je	LBB1_42
LBB1_15:                                ## %bb.advance
                                        ##   in Loop: Header=BB1_16 Depth=1
    incq	%rbp
    addq	$16, %r14
    cmpq	%rbp, 48(%rsp)                  ## 8-byte Folded Reload
    je	LBB1_25
LBB1_16:                                ## %next.142
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r14), %r12
    movq	8(%r14), %r13
    cmpb	$3, 40(%rsp)                    ## 1-byte Folded Reload
    jne	LBB1_20
## %bb.17:                              ## %next.155
                                        ##   in Loop: Header=BB1_16 Depth=1
    cmpq	$6, %r13
    jbe	LBB1_19
## %bb.18:                              ## %bb.n64_parameter
                                        ##   in Loop: Header=BB1_16 Depth=1
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%r12, %rsi
    movq	%rbp, %rdx
    movq	64(%rsp), %rcx                  ## 8-byte Reload
    movq	192(%rsp), %r8
    callq	_asmx_n64_parameter
    testl	%eax, %eax
    je	LBB1_15
    jmp	LBB1_42
    .p2align	4
LBB1_19:                                ## %next.159
                                        ##   in Loop: Header=BB1_16 Depth=1
    movq	64(%rsp), %rax                  ## 8-byte Reload
    incb	2(%rax)
LBB1_20:                                ## %bb.ordinary
                                        ##   in Loop: Header=BB1_16 Depth=1
    movq	%rbp, %rax
    orq	96(%rsp), %rax                  ## 8-byte Folded Reload
    je	LBB1_22
## %bb.21:                              ## %next.172
                                        ##   in Loop: Header=BB1_16 Depth=1
    movq	%r15, %rdi
    leaq	_function_comma(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rbx
    cmpq	$13, %r13
    jae	LBB1_23
    jmp	LBB1_13
    .p2align	4
LBB1_22:                                ##   in Loop: Header=BB1_16 Depth=1
    movq	%r15, %rbx
    cmpq	$13, %r13
    jb	LBB1_13
LBB1_23:                                ## %bb.parameter_type
                                        ##   in Loop: Header=BB1_16 Depth=1
    cmpb	$0, 31(%rsp)                    ## 1-byte Folded Reload
    je	LBB1_13
## %bb.24:                              ## %next.187
                                        ##   in Loop: Header=BB1_16 Depth=1
    leaq	8192(%r15), %r13
    movdqa	112(%rsp), %xmm0                ## 16-byte Reload
    movq	%xmm0, (%r13)
    leaq	_function_wide_parameter(%rip), %rsi
    jmp	LBB1_14
LBB1_25:                                ## %bb.finish_parameters
    cmpq	$0, 88(%rsp)                    ## 8-byte Folded Reload
    je	LBB1_28
## %bb.26:                              ## %bb.finish_declaration
    leaq	_function_declaration_end(%rip), %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    sete	%al
    jmp	LBB1_43
LBB1_28:                                ## %next.244
    callq	_tmpfile
    testq	%rax, %rax
    je	LBB1_42
## %bb.29:                              ## %next.247
    movq	%rax, %r14
    movq	72(%rsp), %rbx                  ## 8-byte Reload
    movq	%rax, 8(%rbx)
    leaq	48(%rbx), %rdi
    callq	_asmx_host_graph_block
    testq	%rax, %rax
    je	LBB1_42
## %bb.30:                              ## %next.257
    movq	%rax, 72(%rbx)
    movq	%rax, 80(%rbx)
    leaq	_function_entry(%rip), %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    sete	%al
    je	LBB1_43
## %bb.31:                              ## %next.257
    movq	%r14, 40(%rsp)                  ## 8-byte Spill
    cmpq	$0, 48(%rsp)                    ## 8-byte Folded Reload
    movq	80(%rsp), %rbp                  ## 8-byte Reload
    leaq	8192(%r15), %rbx
    je	LBB1_43
## %bb.32:                              ## %next.276.lr.ph
    leaq	8240(%r15), %r14
    addq	$24, %rbp
    jmp	LBB1_35
LBB1_33:                                ## %bb.save_vector
                                        ##   in Loop: Header=BB1_35 Depth=1
    movq	200(%rsp), %rax
    movq	%rax, 16(%rsp)
    movq	192(%rsp), %rax
    movq	%rax, 8(%rsp)
    movq	64(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movl	$1, %r8d
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_receive_vector
    testl	%eax, %eax
    leaq	8192(%r15), %rbx
    jne	LBB1_42
LBB1_34:                                ## %bb.advance_save
                                        ##   in Loop: Header=BB1_35 Depth=1
    addq	$16, %rbp
    xorl	%eax, %eax
    decq	48(%rsp)                        ## 8-byte Folded Spill
    leaq	8240(%r15), %r14
    je	LBB1_43
LBB1_35:                                ## %next.276
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rbp), %r12
    movq	8(%rbp), %r13
    movq	%r14, %rdi
    leaq	_function_argument(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	72(%rsp), %r9                   ## 8-byte Reload
    movq	16(%r9), %rbx
    leaq	1(%rbx), %rax
    movq	%rax, 16(%r9)
    cmpq	$6, %r13
    ja	LBB1_33
## %bb.36:                              ## %next.308
                                        ##   in Loop: Header=BB1_35 Depth=1
    movq	%r12, %rdi
    movq	%r9, %rsi
    movq	200(%rsp), %rdx
    callq	_asmx_write_register
    testq	%rax, %rax
    je	LBB1_42
## %bb.37:                              ## %next.317
                                        ##   in Loop: Header=BB1_35 Depth=1
    movq	%r15, %rdi
    leaq	8192(%r15), %rsi
    movq	%r13, %rdx
    leaq	8240(%r15), %rcx
    movq	%rbx, %r8
    movq	%rsi, %rbx
    xorl	%r9d, %r9d
    callq	_asmx_render_cast
    movq	%rax, %rdi
    leaq	_function_argument_store(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%r15, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    jne	LBB1_34
LBB1_42:
    movb	$1, %al
LBB1_43:                                ## %common.ret
    movzbl	%al, %eax
    addq	$136, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_vector_return        ## -- Begin function asmx_emit_vector_return
    .p2align	4
_asmx_emit_vector_return:               ## @asmx_emit_vector_return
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
    movq	%r9, %rbx
    movq	%r8, %r12
    movq	%rcx, %rbp
    movq	%rdx, %r15
    movq	%rsi, %r14
    movq	%rdi, %rsi
    movq	80(%rsp), %r9
    movq	88(%rsp), %rax
    movq	16(%rdx), %r13
    leaq	1(%r13), %rcx
    movq	%rcx, 16(%rdx)
    movq	%rax, (%rsp)
    movq	%r14, %rdi
    movq	%r13, %rdx
    movq	%r15, %rcx
    movq	%rbp, %r8
    callq	_asmx_send_vector
    movl	%eax, %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    jne	LBB2_5
## %bb.1:                               ## %next.410
    movq	8(%r15), %rax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movzbl	(%rbp), %r15d
    movzbl	3(%rbp), %ebp
    testq	%r12, %r12
    je	LBB2_2
## %bb.3:                               ## %next.418
    movq	%r12, %rdi
    callq	_asmx_target_class
    movl	%eax, %edx
    jmp	LBB2_4
LBB2_2:
    xorl	%edx, %edx
LBB2_4:                                 ## %bb.render
    leaq	8224(%rbx), %r8
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%r12, %rcx
    callq	_asmx_llvm_contract
    movq	%r13, 8192(%rbx)
    movq	%rax, 8200(%rbx)
    movzbl	%bpl, %eax
    testb	%al, %al
    leaq	_function_vector_indirect(%rip), %rsi
    leaq	_function_vector_return(%rip), %rcx
    cmoveq	%rcx, %rsi
    movq	%rax, 8208(%rbx)
    cmpq	$13, %r14
    cmovbq	%rcx, %rsi
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
LBB2_5:                                 ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_finish_function           ## -- Begin function asmx_finish_function
    .p2align	4
_asmx_finish_function:                  ## @asmx_finish_function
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
    movl	$1, %eax
    testq	%rsi, %rsi
    je	LBB3_10
## %bb.1:                               ## %next.479
    cmpq	$0, 96(%rdi)
    jne	LBB3_10
## %bb.2:                               ## %next.483
    movq	%rdx, %r14
    movq	%rdi, %r12
    leaq	48(%rdi), %rbx
    movq	%rbx, %rdi
    callq	_asmx_host_graph_validate
    cmpq	$1, %rax
    jne	LBB3_8
## %bb.3:                               ## %next.492
    movq	8(%r12), %r15
    leaq	_function_end(%rip), %rdi
    movq	%r15, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB3_9
## %bb.4:                               ## %next.502
    movq	%r15, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    jne	LBB3_9
## %bb.5:                               ## %next.509
    movq	(%r12), %rsi
    movl	$8192, %ecx                     ## imm = 0x2000
    movq	%r15, %rdi
    movq	%r14, %rdx
    callq	_asmx_host_copy_stream
    testl	%eax, %eax
    jne	LBB3_9
## %bb.6:                               ## %next.521
    movq	%r15, %rdi
    callq	_fclose
    testl	%eax, %eax
    movl	$1, %eax
    jne	LBB3_10
## %bb.7:                               ## %next.526
    movq	%r12, %r14
    movq	$0, 8(%r12)
    movq	%r12, %rdi
    callq	_asmx_clear_defined
    leaq	24(%r12), %rdi
    movl	$8, %esi
    callq	_asmx_symbols_discard
    addq	$88, %r14
    movl	$16, %esi
    movq	%r14, %rdi
    callq	_asmx_symbols_discard
    movq	%rbx, %rdi
    callq	_asmx_host_graph_discard
    xorl	%eax, %eax
    jmp	LBB3_10
LBB3_8:                                 ## %bb.graph_error
    movq	%rax, 128(%r12)
LBB3_9:                                 ## %common.ret
    movl	$1, %eax
LBB3_10:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_function_define                ## @function_define
_function_define:
    .asciz	"define"

    .globl	_function_declare               ## @function_declare
_function_declare:
    .asciz	"declare"

    .globl	_function_void                  ## @function_void
_function_void:
    .asciz	"void"

    .globl	_function_empty                 ## @function_empty
_function_empty:
    .space	1

    .globl	_function_header                ## @function_header
_function_header:
    .asciz	"#b #c#d @#s("

    .globl	_function_parameter             ## @function_parameter
_function_parameter:
    .asciz	"#b#c %a.#s"

    .globl	_function_wide_parameter        ## @function_wide_parameter
_function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"

    .globl	_function_wide_result           ## @function_wide_result
_function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"

    .globl	_function_comma                 ## @function_comma
_function_comma:
    .asciz	", "

    .globl	_function_declaration_end       ## @function_declaration_end
_function_declaration_end:
    .asciz	")\n"

    .globl	_function_entry                 ## @function_entry
_function_entry:
    .asciz	") {\nentry:\n"

    .globl	_function_end                   ## @function_end
_function_end:
    .asciz	"}\n"

    .globl	_function_argument              ## @function_argument
_function_argument:
    .asciz	"%a.#s"

    .globl	_function_argument_store        ## @function_argument_store
_function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	_function_vector_return         ## @function_vector_return
_function_vector_return:
    .asciz	"  ret #b %out.#0\n"

    .globl	_function_vector_indirect       ## @function_vector_indirect
_function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"

.subsections_via_symbols
