    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_emit_trap_if              ## -- Begin function asmx_emit_trap_if
    .p2align	4
_asmx_emit_trap_if:                     ## @asmx_emit_trap_if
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
    movl	$1, %ebp
    cmpq	$2, %rsi
    jne	LBB0_3
## %bb.1:                               ## %next.8
    movq	%rcx, %rbx
    movq	%rdx, %r14
    leaq	8224(%rcx), %r15
    movq	8(%rdi), %rdi
    movq	%r15, %rsi
    movq	%r8, %rcx
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB0_3
## %bb.2:                               ## %next.25
    leaq	8192(%rbx), %rdx
    movq	16(%r14), %rax
    leaq	1(%rax), %rcx
    movq	%rcx, 16(%r14)
    movq	$1, 168(%r14)
    movq	%rax, 8192(%rbx)
    movq	%r15, 8200(%rbx)
    leaq	_ir_trap_branch(%rip), %rsi
    movq	%rbx, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	8(%r14), %rsi
    movq	%rbx, %rdi
    callq	_fputs
    xorl	%ebp, %ebp
    cmpl	$-1, %eax
    sete	%bpl
LBB0_3:                                 ## %common.ret
    movl	%ebp, %eax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_control_target                 ## -- Begin function control_target
    .p2align	4
_control_target:                        ## @control_target
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    leaq	48(%rsi), %rbx
    leaq	88(%rsi), %rdx
    leaq	96(%rsi), %rcx
    xorl	%r14d, %r14d
    xorl	%esi, %esi
    movq	%rbx, %r8
    callq	_asmx_reference_label
    testq	%rax, %rax
    je	LBB1_2
## %bb.1:                               ## %next.81
    movl	$16, %esi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	_asmx_host_graph_item
    movq	%rax, %r14
LBB1_2:                                 ## %common.ret
    movq	%r14, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_control              ## -- Begin function asmx_emit_control
    .p2align	4
_asmx_emit_control:                     ## @asmx_emit_control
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
    movq	%r9, 24(%rsp)                   ## 8-byte Spill
    movq	%r8, %rbx
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %rbp
    movq	(%rdi), %r13
    movq	8(%rdx), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movq	%rcx, (%rsp)                    ## 8-byte Spill
    leaq	8192(%rcx), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    leaq	48(%rdx), %r14
    cmpq	$2, %rsi
    jne	LBB2_7
## %bb.1:                               ## %next.110
    movq	8(%rbp), %rax
    cmpb	$58, (%rax)
    jne	LBB2_8
## %bb.2:                               ## %bb.label
    leaq	88(%r15), %rdx
    leaq	96(%r15), %rcx
    movq	%r13, %rdi
    movl	$1, %esi
    movq	%r14, %r8
    callq	_asmx_reference_label
    testq	%rax, %rax
    je	LBB2_21
## %bb.3:                               ## %next.166
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    cmpb	$0, (%rbx)
    movq	(%rsp), %r12                    ## 8-byte Reload
    movq	%r12, %rdi
    jne	LBB2_6
## %bb.4:                               ## %next.171
    movl	$16, %esi
    movq	%rax, %rbx
    movq	%rax, %rdi
    movq	%r14, %rdx
    callq	_asmx_host_graph_item
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB2_22
## %bb.5:                               ## %next.179
    leaq	_ir_jump(%rip), %rsi
    movq	(%rsp), %r12                    ## 8-byte Reload
    movq	%r12, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r13, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    movq	%rbx, %rax
    movq	24(%rsp), %rbx                  ## 8-byte Reload
LBB2_6:                                 ## %bb.bind_label
    movq	%rax, 80(%r15)
    leaq	_ir_label(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r13, %rcx
    callq	_asmx_render
    movb	$0, (%rbx)
    movq	%r15, %rdi
    callq	_asmx_clear_defined
    jmp	LBB2_12
LBB2_7:                                 ## %bb.classify.thread
    leaq	_control_jump(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB2_22
    jmp	LBB2_13
LBB2_8:                                 ## %bb.classify
    leaq	_control_jump(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_13
## %bb.9:                               ## %next.210
    movq	8(%rbp), %rbx
    leaq	88(%r15), %rdx
    addq	$96, %r15
    movq	%rbx, %rdi
    xorl	%esi, %esi
    movq	%r15, %rcx
    movq	%r14, %r8
    callq	_asmx_reference_label
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%rdi, %rdi
    je	LBB2_22
## %bb.10:                              ## %control_target.exit
    movl	$16, %esi
    movq	%r14, %rdx
    callq	_asmx_host_graph_item
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	LBB2_22
## %bb.11:                              ## %next.219
    leaq	_ir_jump(%rip), %rsi
    movq	(%rsp), %r12                    ## 8-byte Reload
    movq	%r12, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rbx, %rcx
    callq	_asmx_render
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movb	$1, (%rax)
LBB2_12:                                ## %bb.write
    movq	%r12, %rdi
    movq	48(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	LBB2_22
LBB2_13:                                ## %next.126
    movq	(%rsp), %rax                    ## 8-byte Reload
    addq	$8224, %rax                     ## imm = 0x2020
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    leaq	_control_branch(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_15
## %bb.14:                              ## %next.134
    leaq	_control_branch_zero(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_23
LBB2_15:                                ## %bb.branch
    movl	$1, %eax
    cmpq	$4, %r12
    jne	LBB2_22
## %bb.16:                              ## %next.235
    movq	16(%rbp), %rcx
    cmpb	$44, (%rcx)
    jne	LBB2_22
## %bb.17:                              ## %next.243
    movq	24(%rbp), %r12
    leaq	88(%r15), %rdx
    leaq	96(%r15), %rcx
    movq	%r12, %rdi
    xorl	%esi, %esi
    movq	%r14, %r8
    callq	_asmx_reference_label
    testq	%rax, %rax
    je	LBB2_21
## %bb.18:                              ## %control_target.exit172
    movl	$16, %esi
    movq	%rax, %rdi
    movq	%r14, %rdx
    callq	_asmx_host_graph_item
    testq	%rax, %rax
    je	LBB2_21
## %bb.19:                              ## %next.252
    movq	8(%rbp), %rdi
    movq	16(%rsp), %rbp                  ## 8-byte Reload
    movq	%rbp, %rsi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB2_21
## %bb.32:                              ## %next.265
    movq	16(%r15), %rbx
    leaq	1(%rbx), %rax
    movq	%rax, 16(%r15)
    leaq	_control_branch_zero(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    leaq	_ir_branch_nonzero(%rip), %rax
    leaq	_ir_branch_zero(%rip), %rcx
    cmoveq	%rax, %rcx
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rbx, 8192(%rdi)
    movq	%rcx, 8200(%rdi)
    movq	%rbp, 8208(%rdi)
    movq	%r12, 8216(%rdi)
    leaq	_ir_branch(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r14, %rdi
    callq	_asmx_host_graph_block
    testq	%rax, %rax
    je	LBB2_21
## %bb.33:                              ## %next.310
    movq	%rax, %rbx
    movl	$16, %esi
    movq	%rax, %rdi
    movq	%r14, %rdx
    callq	_asmx_host_graph_item
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB2_22
## %bb.34:                              ## %next.318
    movq	%rbx, 80(%r15)
    movq	%r15, %rdi
    callq	_asmx_clear_defined
    jmp	LBB2_49
LBB2_23:                                ## %next.142
    leaq	_control_switch(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testb	$3, %r12b
    jne	LBB2_22
## %bb.24:                              ## %next.142
    cmpq	$4, %r12
    jb	LBB2_22
## %bb.25:                              ## %next.142
    testq	%rcx, %rcx
    je	LBB2_22
## %bb.26:                              ## %next.331
    movq	16(%rbp), %rcx
    cmpb	$44, (%rcx)
    jne	LBB2_22
## %bb.27:                              ## %next.339
    movq	24(%rbp), %r14
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_control_target
    testq	%rax, %rax
    je	LBB2_21
## %bb.28:                              ## %next.348
    movq	8(%rbp), %rdi
    movq	16(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rsi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	_asmx_read_operand
    testl	%eax, %eax
    je	LBB2_37
LBB2_21:
    movl	$1, %eax
LBB2_22:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB2_37:                                ## %next.361
    movq	(%rsp), %rbx                    ## 8-byte Reload
    movq	%r13, 8200(%rbx)
    leaq	_ir_switch_header(%rip), %rsi
    movq	%rbx, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    cmpq	$5, %r12
    jb	LBB2_48
## %bb.38:                              ## %next.381.lr.ph
    leaq	8256(%rbx), %r14
    movl	$4, %ebx
    xorl	%r13d, %r13d
    jmp	LBB2_40
LBB2_39:                                ## %bb.new_case
                                        ##   in Loop: Header=BB2_40 Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rcx, (%rdx)
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    leaq	_ir_switch_case(%rip), %rsi
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%rax, %rdi
    addq	$8, %r13
    addq	$4, %rbx
    cmpq	%r12, %rbx
    jae	LBB2_48
LBB2_40:                                ## %next.381
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB2_46 Depth 2
    movq	(%rbp,%rbx,8), %rax
    cmpb	$44, (%rax)
    jne	LBB2_21
## %bb.41:                              ## %next.394
                                        ##   in Loop: Header=BB2_40 Depth=1
    movq	%rdi, 40(%rsp)                  ## 8-byte Spill
    movq	16(%rbp,%rbx,8), %rax
    cmpb	$44, (%rax)
    jne	LBB2_21
## %bb.42:                              ## %next.402
                                        ##   in Loop: Header=BB2_40 Depth=1
    movq	24(%rbp,%rbx,8), %rdi
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    movq	%r15, %rsi
    callq	_control_target
    testq	%rax, %rax
    je	LBB2_21
## %bb.43:                              ## %next.411
                                        ##   in Loop: Header=BB2_40 Depth=1
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    movq	8(%rbp,%rbx,8), %rdi
    movq	%r14, %rbx
    addq	%r13, %r14
    movq	%r14, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB2_21
## %bb.44:                              ## %next.423
                                        ##   in Loop: Header=BB2_40 Depth=1
    movq	(%r14), %rcx
    testq	%r13, %r13
    movl	$1, %eax
    movq	%rbx, %r14
    movq	16(%rsp), %rbx                  ## 8-byte Reload
    je	LBB2_39
## %bb.45:                              ## %next.430.preheader
                                        ##   in Loop: Header=BB2_40 Depth=1
    xorl	%edx, %edx
LBB2_46:                                ## %next.430
                                        ##   Parent Loop BB2_40 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    cmpq	%rcx, (%r14,%rdx)
    je	LBB2_22
## %bb.47:                              ## %bb.duplicate
                                        ##   in Loop: Header=BB2_46 Depth=2
    addq	$8, %rdx
    cmpq	%r13, %rdx
    jb	LBB2_46
    jmp	LBB2_39
LBB2_48:                                ## %bb.close_switch
    leaq	_ir_switch_end(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movb	$1, (%rax)
LBB2_49:                                ## %bb.write
    movq	(%rsp), %r12                    ## 8-byte Reload
    jmp	LBB2_12
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_control_jump                   ## @control_jump
_control_jump:
    .asciz	"jmp"

    .globl	_control_branch                 ## @control_branch
_control_branch:
    .asciz	"br"

    .globl	_control_branch_zero            ## @control_branch_zero
_control_branch_zero:
    .asciz	"brz"

    .globl	_control_switch                 ## @control_switch
_control_switch:
    .asciz	"switch"

    .globl	_ir_jump                        ## @ir_jump
_ir_jump:
    .asciz	"  br label %bb.#s\n"

    .globl	_ir_label                       ## @ir_label
_ir_label:
    .asciz	"bb.#s:\n"

    .globl	_ir_branch                      ## @ir_branch
_ir_branch:
    .asciz	"  %cond.#0 = icmp #b i64 #c, 0\n  br i1 %cond.#0, label %bb.#d, label %next.#0\nnext.#0:\n"

    .globl	_ir_branch_zero                 ## @ir_branch_zero
_ir_branch_zero:
    .asciz	"eq"

    .globl	_ir_branch_nonzero              ## @ir_branch_nonzero
_ir_branch_nonzero:
    .asciz	"ne"

    .globl	_ir_switch_header               ## @ir_switch_header
_ir_switch_header:
    .asciz	"  switch i64 #b, label %bb.#s [\n"

    .globl	_ir_switch_case                 ## @ir_switch_case
_ir_switch_case:
    .asciz	"    i64 #0, label %bb.#s\n"

    .globl	_ir_switch_end                  ## @ir_switch_end
_ir_switch_end:
    .asciz	"  ]\n"

    .globl	_ir_trap_branch                 ## @ir_trap_branch
_ir_trap_branch:
    .asciz	"  %trap_cond.#0 = icmp ne i64 #b, 0\n  br i1 %trap_cond.#0, label %trap.#0, label %trap_next.#0\ntrap.#0:\n  call void @llvm.trap()\n  unreachable\ntrap_next.#0:\n"

.subsections_via_symbols
