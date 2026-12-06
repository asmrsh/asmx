    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_symbol_hash                    ## -- Begin function symbol_hash
    .p2align	4
_symbol_hash:                           ## @symbol_hash
## %bb.0:                               ## %entry
    movabsq	$-3750763034362895579, %rax     ## imm = 0xCBF29CE484222325
    movzbl	(%rdi), %edx
    testb	%dl, %dl
    je	LBB0_3
## %bb.1:                               ## %next.4.preheader
    incq	%rdi
    movabsq	$1099511628211, %rcx            ## imm = 0x100000001B3
    .p2align	4
LBB0_2:                                 ## %next.4
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %rax
    imulq	%rcx, %rax
    movzbl	(%rdi), %edx
    incq	%rdi
    testb	%dl, %dl
    jne	LBB0_2
LBB0_3:                                 ## %bb.done
    retq
                                        ## -- End function
    .globl	_symbol_bucket                  ## -- Begin function symbol_bucket
    .p2align	4
_symbol_bucket:                         ## @symbol_bucket
## %bb.0:                               ## %entry
    andq	8(%rdi), %rsi
    leaq	(,%rsi,8), %rax
    addq	(%rdi), %rax
    retq
                                        ## -- End function
    .globl	_symbol_link                    ## -- Begin function symbol_link
    .p2align	4
_symbol_link:                           ## @symbol_link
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
    movq	(%rsi), %rax
    movq	8(%rsi), %rcx
    andq	%rdx, %rcx
    leaq	(%rax,%rcx,8), %r15
    movq	(%rax,%rcx,8), %r12
    testq	%r12, %r12
    je	LBB2_5
## %bb.1:                               ## %next.41.preheader
    movq	%rdx, %rbx
    movq	%rdi, %r14
    jmp	LBB2_2
    .p2align	4
LBB2_4:                                 ## %bb.advance
                                        ##   in Loop: Header=BB2_2 Depth=1
    movq	%r12, %r15
    movq	8(%r12), %r12
    addq	$8, %r15
    testq	%r12, %r12
    je	LBB2_5
LBB2_2:                                 ## %next.41
                                        ## =>This Inner Loop Header: Depth=1
    cmpq	%rbx, 16(%r12)
    jne	LBB2_4
## %bb.3:                               ## %next.48
                                        ##   in Loop: Header=BB2_2 Depth=1
    movq	(%r12), %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_4
LBB2_5:                                 ## %bb.found
    movq	%r15, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_symbols_find              ## -- Begin function asmx_symbols_find
    .p2align	4
_asmx_symbols_find:                     ## @asmx_symbols_find
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	(%rsi), %rax
    testq	%rax, %rax
    je	LBB3_1
## %bb.3:                               ## %next.67
    movq	%rdi, %rbx
    movabsq	$-3750763034362895579, %r15     ## imm = 0xCBF29CE484222325
    movzbl	(%rdi), %esi
    testb	%sil, %sil
    je	LBB3_6
## %bb.4:                               ## %next.4.i.preheader
    leaq	1(%rbx), %rcx
    movabsq	$1099511628211, %rdx            ## imm = 0x100000001B3
    .p2align	4
LBB3_5:                                 ## %next.4.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	%sil, %esi
    xorq	%rsi, %r15
    imulq	%rdx, %r15
    movzbl	(%rcx), %esi
    incq	%rcx
    testb	%sil, %sil
    jne	LBB3_5
LBB3_6:                                 ## %symbol_hash.exit
    movq	(%rax), %rcx
    movq	8(%rax), %rax
    andq	%r15, %rax
    movq	(%rcx,%rax,8), %r12
    testq	%r12, %r12
    je	LBB3_1
## %bb.7:                               ## %next.41.i.preheader
    leaq	(%rcx,%rax,8), %r13
    xorl	%r14d, %r14d
    jmp	LBB3_8
    .p2align	4
LBB3_11:                                ## %bb.advance.i
                                        ##   in Loop: Header=BB3_8 Depth=1
    movq	%r12, %r13
    movq	8(%r12), %r12
    addq	$8, %r13
    testq	%r12, %r12
    je	LBB3_2
LBB3_8:                                 ## %next.41.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpq	%r15, 16(%r12)
    jne	LBB3_11
## %bb.9:                               ## %next.48.i
                                        ##   in Loop: Header=BB3_8 Depth=1
    movq	(%r12), %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB3_11
## %bb.10:                              ## %next.48.i.symbol_link.exit.loopexit_crit_edge
    movq	(%r13), %r14
    jmp	LBB3_2
LBB3_1:
    xorl	%r14d, %r14d
LBB3_2:                                 ## %common.ret
    movq	%r14, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_symbol_table                   ## -- Begin function symbol_table
    .p2align	4
_symbol_table:                          ## @symbol_table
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
    movq	%rdi, %rbx
    movl	$1, %edi
    movl	$24, %esi
    callq	_calloc
    testq	%rax, %rax
    je	LBB4_1
## %bb.3:                               ## %next.88
    movq	%rax, %r14
    movl	$8, %edi
    movl	$8, %esi
    callq	_calloc
    testq	%rax, %rax
    je	LBB4_5
## %bb.4:                               ## %next.93
    movq	%rax, %rcx
    movq	%r14, %rax
    movq	%rcx, (%r14)
    movq	$7, 8(%r14)
    movq	%r14, (%rbx)
    jmp	LBB4_2
LBB4_5:                                 ## %bb.release
    movq	%r14, %rdi
    callq	_free
LBB4_1:
    xorl	%eax, %eax
LBB4_2:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_symbol_grow                    ## -- Begin function symbol_grow
    .p2align	4
_symbol_grow:                           ## @symbol_grow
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
    cmpq	$536870910, %rsi                ## imm = 0x1FFFFFFE
    ja	LBB5_7
## %bb.1:                               ## %next.112
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	2(%rsi,%rsi), %rdi
    movl	$8, %esi
    callq	_calloc
    testq	%rax, %rax
    je	LBB5_7
## %bb.2:                               ## %next.122
    leaq	(%rbx,%rbx), %rcx
    movq	(%r14), %rdi
    movq	%rax, (%r14)
    incb	%cl
    movl	%ebx, %eax
    shrl	$7, %eax
    movl	%ebx, %edx
    shrl	$15, %edx
    movl	%ebx, %esi
    shrl	$23, %esi
    movzbl	%cl, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %esi, %xmm0
    movq	%xmm0, 8(%r14)
    xorl	%eax, %eax
    jmp	LBB5_3
    .p2align	4
LBB5_5:                                 ## %bb.advance
                                        ##   in Loop: Header=BB5_3 Depth=1
    cmpq	%rbx, %rax
    leaq	1(%rax), %rax
    je	LBB5_6
LBB5_3:                                 ## %next.137
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB5_4 Depth 2
    movq	(%rdi,%rax,8), %rcx
    testq	%rcx, %rcx
    je	LBB5_5
    .p2align	4
LBB5_4:                                 ## %next.144
                                        ##   Parent Loop BB5_3 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	8(%rcx), %rdx
    movq	(%r14), %rsi
    movq	8(%r14), %r8
    andq	16(%rcx), %r8
    movq	(%rsi,%r8,8), %r9
    movq	%r9, 8(%rcx)
    movq	%rcx, (%rsi,%r8,8)
    movq	%rdx, %rcx
    testq	%rdx, %rdx
    jne	LBB5_4
    jmp	LBB5_5
LBB5_7:                                 ## %bb.done
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
LBB5_6:                                 ## %bb.release
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	_free                           ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_symbols_insert            ## -- Begin function asmx_symbols_insert
    .p2align	4
_asmx_symbols_insert:                   ## @asmx_symbols_insert
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %r14
    movq	(%rsi), %rbx
    testq	%rbx, %rbx
    je	LBB6_14
LBB6_1:                                 ## %bb.search
    movabsq	$-3750763034362895579, %r15     ## imm = 0xCBF29CE484222325
    movzbl	(%r14), %edx
    testb	%dl, %dl
    je	LBB6_4
## %bb.2:                               ## %next.4.i.preheader
    leaq	1(%r14), %rax
    movabsq	$1099511628211, %rcx            ## imm = 0x100000001B3
    .p2align	4
LBB6_3:                                 ## %next.4.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %r15
    imulq	%rcx, %r15
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	LBB6_3
LBB6_4:                                 ## %symbol_hash.exit
    movq	(%rbx), %rax
    movq	8(%rbx), %rcx
    andq	%r15, %rcx
    movq	(%rax,%rcx,8), %r12
    testq	%r12, %r12
    je	LBB6_10
## %bb.5:                               ## %next.41.i.preheader
    leaq	(%rax,%rcx,8), %r13
    jmp	LBB6_7
    .p2align	4
LBB6_6:                                 ## %bb.advance.i
                                        ##   in Loop: Header=BB6_7 Depth=1
    movq	%r12, %r13
    movq	8(%r12), %r12
    addq	$8, %r13
    testq	%r12, %r12
    je	LBB6_10
LBB6_7:                                 ## %next.41.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpq	%r15, 16(%r12)
    jne	LBB6_6
## %bb.8:                               ## %next.48.i
                                        ##   in Loop: Header=BB6_7 Depth=1
    movq	(%r12), %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_6
## %bb.9:                               ## %symbol_link.exit
    movq	(%r13), %rax
    testq	%rax, %rax
    jne	LBB6_21
LBB6_10:                                ## %next.191
    movl	$24, %edi
    callq	_malloc
    testq	%rax, %rax
    je	LBB6_20
## %bb.11:                              ## %next.195
    movq	8(%rbx), %rsi
    movq	16(%rbx), %r12
    cmpq	%rsi, %r12
    jbe	LBB6_13
## %bb.12:                              ## %next.204
    movq	%rbx, %rdi
    movq	%rax, %r13
    callq	_symbol_grow
    movq	%r13, %rax
    movq	8(%rbx), %rsi
LBB6_13:                                ## %bb.place
    movq	(%rbx), %rcx
    andq	%r15, %rsi
    movq	(%rcx,%rsi,8), %rdx
    movq	%r14, (%rax)
    movq	%rdx, 8(%rax)
    movq	%r15, 16(%rax)
    movq	%rax, (%rcx,%rsi,8)
    incq	%r12
    movq	%r12, 16(%rbx)
    jmp	LBB6_21
LBB6_14:                                ## %next.172
    movq	%rsi, %r15
    movl	$1, %edi
    movl	$24, %esi
    callq	_calloc
    testq	%rax, %rax
    je	LBB6_20
## %bb.15:                              ## %next.88.i
    movq	%rax, %rbx
    movl	$8, %edi
    movl	$8, %esi
    callq	_calloc
    testq	%rax, %rax
    je	LBB6_19
## %bb.16:                              ## %symbol_table.exit
    movq	%rax, (%rbx)
    movq	$7, 8(%rbx)
    movq	%rbx, (%r15)
    jmp	LBB6_1
LBB6_19:                                ## %bb.release.i
    movq	%rbx, %rdi
    callq	_free
LBB6_20:                                ## %common.ret
    xorl	%eax, %eax
LBB6_21:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_symbols_remove            ## -- Begin function asmx_symbols_remove
    .p2align	4
_asmx_symbols_remove:                   ## @asmx_symbols_remove
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	(%rsi), %r14
    testq	%r14, %r14
    je	LBB7_10
## %bb.1:                               ## %next.241
    movq	%rdi, %rbx
    movabsq	$-3750763034362895579, %r15     ## imm = 0xCBF29CE484222325
    movzbl	(%rdi), %edx
    testb	%dl, %dl
    je	LBB7_4
## %bb.2:                               ## %next.4.i.preheader
    leaq	1(%rbx), %rax
    movabsq	$1099511628211, %rcx            ## imm = 0x100000001B3
    .p2align	4
LBB7_3:                                 ## %next.4.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %r15
    imulq	%rcx, %r15
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	LBB7_3
LBB7_4:                                 ## %symbol_hash.exit
    movq	(%r14), %rax
    movq	8(%r14), %rcx
    andq	%r15, %rcx
    movq	(%rax,%rcx,8), %r13
    testq	%r13, %r13
    je	LBB7_10
## %bb.5:                               ## %next.41.i.preheader
    leaq	(%rax,%rcx,8), %r12
    jmp	LBB7_6
    .p2align	4
LBB7_8:                                 ## %bb.advance.i
                                        ##   in Loop: Header=BB7_6 Depth=1
    movq	%r13, %r12
    movq	8(%r13), %r13
    addq	$8, %r12
    testq	%r13, %r13
    je	LBB7_10
LBB7_6:                                 ## %next.41.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpq	%r15, 16(%r13)
    jne	LBB7_8
## %bb.7:                               ## %next.48.i
                                        ##   in Loop: Header=BB7_6 Depth=1
    movq	(%r13), %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_8
## %bb.9:                               ## %symbol_link.exit
    movq	(%r12), %rdi
    testq	%rdi, %rdi
    je	LBB7_10
## %bb.11:                              ## %next.255
    movq	8(%rdi), %rax
    movq	%rax, (%r12)
    decq	16(%r14)
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_free                           ## TAILCALL
LBB7_10:                                ## %bb.done
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_symbols_discard           ## -- Begin function asmx_symbols_discard
    .p2align	4
_asmx_symbols_discard:                  ## @asmx_symbols_discard
## %bb.0:                               ## %entry
    movq	(%rdi), %rax
    testq	%rax, %rax
    je	LBB8_8
## %bb.1:                               ## %next.275
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    pushq	%rax
    movq	%rsi, %r14
    movq	$0, (%rdi)
    movq	(%rax), %r15
    movq	%rax, (%rsp)                    ## 8-byte Spill
    movq	8(%rax), %r13
    xorl	%ebp, %ebp
    jmp	LBB8_2
    .p2align	4
LBB8_6:                                 ## %bb.advance
                                        ##   in Loop: Header=BB8_2 Depth=1
    incq	%rbp
    cmpq	%r13, %rbp
    ja	LBB8_7
LBB8_2:                                 ## %next.288
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB8_3 Depth 2
    movq	(%r15,%rbp,8), %r12
    testq	%r12, %r12
    jne	LBB8_3
    jmp	LBB8_6
    .p2align	4
LBB8_5:                                 ## %bb.release_entry
                                        ##   in Loop: Header=BB8_3 Depth=2
    movq	%r12, %rdi
    callq	_free
    movq	%rbx, %r12
    testq	%rbx, %rbx
    je	LBB8_6
LBB8_3:                                 ## %next.295
                                        ##   Parent Loop BB8_2 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	8(%r12), %rbx
    cmpq	$-1, %r14
    je	LBB8_5
## %bb.4:                               ## %next.299
                                        ##   in Loop: Header=BB8_3 Depth=2
    movq	(%r12), %rdi
    subq	%r14, %rdi
    callq	_free
    jmp	LBB8_5
LBB8_7:                                 ## %bb.release
    movq	%r15, %rdi
    callq	_free
    movq	(%rsp), %rdi                    ## 8-byte Reload
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_free                           ## TAILCALL
LBB8_8:                                 ## %bb.done
    retq
                                        ## -- End function
.subsections_via_symbols
