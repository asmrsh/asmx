    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_clear_x86_tls;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_clear_x86_tls              # -- Begin function asmx_clear_x86_tls
    .p2align	4
asmx_clear_x86_tls:                     # @asmx_clear_x86_tls
# %bb.0:                                # %entry
    pushq	%rsi
    subq	$32, %rsp
    movq	%rcx, %rsi
    movq	176(%rcx), %rcx
    testq	%rcx, %rcx
    je	.LBB0_2
# %bb.1:                                # %next.4
    callq	free
.LBB0_2:                                # %bb.cleared
    xorps	%xmm0, %xmm0
    movups	%xmm0, 176(%rsi)
    movups	%xmm0, 192(%rsi)
    movq	$0, 208(%rsi)
    addq	$32, %rsp
    popq	%rsi
    retq
                                        # -- End function
    .def	ie_address;
    .scl	2;
    .type	32;
    .endef
    .globl	ie_address                      # -- Begin function ie_address
    .p2align	4
ie_address:                             # @ie_address
.seh_proc ie_address
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpq	$5, %r8
    jb	.LBB1_13
# %bb.1:                                # %next.25
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%rdx,%rcx), %rcx
    leaq	ie_fs(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_13
# %bb.2:                                # %next.36
    movq	8(%rdi,%rsi), %rax
    cmpb	$58, (%rax)
    jne	.LBB1_13
# %bb.3:                                # %next.47
    movq	16(%rsi,%rdi), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB1_5
# %bb.4:
    addq	$16, %rsi
.LBB1_9:                                # %bb.open_paren
    movq	8(%rdi,%rsi), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    cmpq	%rbx, %rax
    jne	.LBB1_13
# %bb.10:                               # %next.94
    movq	16(%rsi,%rdi), %rax
    cmpb	$41, (%rax)
    jne	.LBB1_13
# %bb.11:
    addq	$16, %rsi
    jmp	.LBB1_12
.LBB1_5:                                # %next.58
    cmpq	$5, %r14
    je	.LBB1_13
# %bb.6:                                # %next.62
    movq	112(%rsp), %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB1_13
# %bb.7:                                # %next.69
    movq	24(%rsi,%rdi), %rax
    cmpb	$40, (%rax)
    jne	.LBB1_13
# %bb.8:
    addq	$24, %rsi
    jmp	.LBB1_9
.LBB1_13:                               # %bb.no
    xorl	%esi, %esi
.LBB1_12:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	ie_register;
    .scl	2;
    .type	32;
    .endef
    .globl	ie_register                     # -- Begin function ie_register
    .p2align	4
ie_register:                            # @ie_register
.seh_proc ie_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    movl	$56, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB2_3
# %bb.1:                                # %next.115
    movl	$52, %edx
    movq	%rsi, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB2_3
# %bb.2:                                # %next.121
    movl	$50, %edx
    movq	%rsi, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB2_4
.LBB2_3:                                # %bb.done
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
.LBB2_4:                                # %next.127
    movl	$49, %edx
    movq	%rsi, %rcx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_x86_register               # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	x86_tls_preserves_basis;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_tls_preserves_basis         # -- Begin function x86_tls_preserves_basis
    .p2align	4
x86_tls_preserves_basis:                # @x86_tls_preserves_basis
# %bb.0:                                # %entry
    movzwl	(%rcx), %eax
    movzbl	2(%rcx), %ecx
    cmpq	$28525, %rax                    # imm = 0x6F6D
    sete	%dl
    cmpb	$118, %cl
    sete	%r8b
    andb	%dl, %r8b
    cmpq	$25697, %rax                    # imm = 0x6461
    sete	%dl
    cmpb	$100, %cl
    sete	%r9b
    andb	%dl, %r9b
    cmpq	$25964, %rax                    # imm = 0x656C
    sete	%al
    cmpb	$97, %cl
    sete	%cl
    andb	%al, %cl
    orb	%r8b, %r9b
    orb	%cl, %r9b
    movzbl	%r9b, %eax
    retq
                                        # -- End function
    .def	x86_add_thread_pointer;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_add_thread_pointer          # -- Begin function x86_add_thread_pointer
    .p2align	4
x86_add_thread_pointer:                 # @x86_add_thread_pointer
.seh_proc x86_add_thread_pointer
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpq	$6, %r9
    jne	.LBB4_7
# %bb.1:                                # %next.176
    movq	%r8, %rbx
    movq	%rcx, %rdi
    movq	%rdx, %rsi
    movq	(%r8), %rcx
    leaq	ie_add(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_7
# %bb.2:                                # %next.186
    movq	8(%rbx), %rcx
    leaq	ie_fs(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_7
# %bb.3:                                # %next.196
    movq	16(%rbx), %rax
    cmpb	$58, (%rax)
    jne	.LBB4_7
# %bb.4:                                # %next.204
    movq	24(%rbx), %rcx
    leaq	ie_zero(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_7
# %bb.5:                                # %next.214
    movq	32(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_7
# %bb.6:                                # %next.222
    movq	112(%rsp), %r14
    movq	40(%rbx), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    cmpq	%r14, %rax
    jne	.LBB4_7
# %bb.9:                                # %next.233
    leaq	ie_materialize(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB4_8
.LBB4_7:
    xorl	%eax, %eax
.LBB4_8:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_tls_initial;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_initial
.LCPI5_0:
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
    .globl	asmx_lower_x86_tls_initial
    .p2align	4
asmx_lower_x86_tls_initial:             # @asmx_lower_x86_tls_initial
.seh_proc asmx_lower_x86_tls_initial
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$72, %rsp
    .seh_stackalloc 72
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rdi
    movq	%rdx, %r13
    movq	%rcx, %r15
    movq	176(%rsp), %rsi
    movq	(%r8), %rbx
    movq	192(%rsi), %rbp
    cmpq	$7, %r9
    jne	.LBB5_10
# %bb.1:                                # %next.258
    leaq	ie_mov(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_10
# %bb.2:                                # %next.266
    movq	8(%rdi), %r12
    movq	%r12, %rcx
    callq	asmx_x86_initial_symbol
    testq	%rax, %rax
    je	.LBB5_10
# %bb.3:                                # %next.273
    movq	16(%rdi), %rcx
    movq	$-1, %rax
    cmpb	$40, (%rcx)
    jne	.LBB5_21
# %bb.4:                                # %next.281
    movq	24(%rdi), %rcx
    leaq	gd_rip(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_22
# %bb.5:                                # %next.291
    movq	32(%rdi), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	.LBB5_21
# %bb.6:                                # %next.299
    movq	40(%rdi), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_21
# %bb.7:                                # %next.307
    movq	48(%rdi), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB5_22
# %bb.8:                                # %next.315
    movq	%rax, %rdi
    leaq	ie_rsp(%rip), %rdx
    movq	%rax, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_52
.LBB5_22:
    movq	$-1, %rax
    jmp	.LBB5_21
.LBB5_10:                               # %bb.boundary
    testq	%rbp, %rbp
    je	.LBB5_20
# %bb.11:                               # %next.351
    movq	%rbp, 32(%rsp)
    movq	%r15, %rcx
    movq	%r13, %rdx
    movq	%rdi, %r8
    movq	%r14, %r9
    callq	x86_add_thread_pointer
    testq	%rax, %rax
    je	.LBB5_15
# %bb.12:                               # %bb.release
    movq	$0, 192(%rsi)
    movq	$0, 40(%rsi)
.LBB5_13:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB5_21
.LBB5_15:                               # %next.364
    movzbl	(%rbx), %eax
    cmpl	$46, %eax
    je	.LBB5_19
# %bb.16:                               # %next.364
    cmpl	$106, %eax
    je	.LBB5_19
# %bb.17:                               # %next.375
    leaq	gd_call(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_19
# %bb.18:                               # %next.383
    leaq	gd_callq(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_23
.LBB5_19:                               # %bb.clear
    movq	$0, 192(%rsi)
.LBB5_20:                               # %common.ret
    xorl	%eax, %eax
.LBB5_21:                               # %common.ret
    .seh_startepilogue
    addq	$72, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB5_23:                               # %next.391
    cmpq	$2, %r14
    jne	.LBB5_26
# %bb.24:                               # %next.395
    movq	8(%rdi), %rax
    cmpb	$58, (%rax)
    je	.LBB5_19
    jmp	.LBB5_27
.LBB5_26:                               # %bb.scan
    jb	.LBB5_19
.LBB5_27:                               # %next.408.lr.ph
    movl	$5, %eax
    subq	%r14, %rax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movl	$1, %r15d
    movb	$1, %al
    movl	%eax, 52(%rsp)                  # 4-byte Spill
    movq	%r13, 56(%rsp)                  # 8-byte Spill
.LBB5_28:                               # %next.408.outer
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_30 Depth 2
    leaq	(,%r15,8), %r12
    movq	%r14, %rsi
    subq	%r15, %rsi
    jmp	.LBB5_30
.LBB5_29:                               # %bb.advance
                                        #   in Loop: Header=BB5_30 Depth=2
    incq	%r15
    addq	$8, %r12
    decq	%rsi
    cmpq	%r14, %r15
    jae	.LBB5_49
.LBB5_30:                               # %next.408
                                        #   Parent Loop BB5_28 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    cmpq	$5, %rsi
    jb	.LBB5_42
# %bb.31:                               # %next.25.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	(%rdi,%r12), %rcx
    leaq	ie_fs(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_42
# %bb.32:                               # %next.36.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	8(%rdi,%r12), %rax
    cmpb	$58, (%rax)
    jne	.LBB5_42
# %bb.33:                               # %next.47.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	16(%rdi,%r12), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB5_38
# %bb.34:                               #   in Loop: Header=BB5_30 Depth=2
    leaq	(,%r15,8), %r13
    addq	$16, %r13
.LBB5_35:                               # %bb.open_paren.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	8(%r13,%rdi), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    cmpq	%rbp, %rax
    jne	.LBB5_42
# %bb.36:                               # %next.94.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	%r13, %rcx
    addq	$16, %rcx
    je	.LBB5_42
# %bb.37:                               # %next.94.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	16(%r13,%rdi), %rax
    cmpb	$41, (%rax)
    jne	.LBB5_42
    jmp	.LBB5_48
.LBB5_38:                               # %next.58.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	64(%rsp), %rax                  # 8-byte Reload
    addq	%r15, %rax
    je	.LBB5_42
# %bb.39:                               # %next.62.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	56(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_42
# %bb.40:                               # %next.69.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	24(%rdi,%r12), %rax
    cmpb	$40, (%rax)
    jne	.LBB5_42
# %bb.41:                               #   in Loop: Header=BB5_30 Depth=2
    leaq	24(%r12), %r13
    jmp	.LBB5_35
.LBB5_42:                               # %bb.other
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	(%rdi,%r12), %r13
    movl	$56, %edx
    movq	%r13, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB5_46
# %bb.43:                               # %next.115.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movl	$52, %edx
    movq	%r13, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB5_46
# %bb.44:                               # %next.121.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movl	$50, %edx
    movq	%r13, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB5_46
# %bb.45:                               # %next.127.i
                                        #   in Loop: Header=BB5_30 Depth=2
    movl	$49, %edx
    movq	%r13, %rcx
    callq	asmx_x86_register
.LBB5_46:                               # %ie_register.exit
                                        #   in Loop: Header=BB5_30 Depth=2
    cmpq	%rbp, %rax
    jne	.LBB5_29
# %bb.47:                               # %next.443
                                        #   in Loop: Header=BB5_30 Depth=2
    movq	176(%rsp), %rax
    movq	$0, 192(%rax)
    jmp	.LBB5_29
.LBB5_48:                               # %bb.advance.thread
                                        #   in Loop: Header=BB5_28 Depth=1
    movq	%rcx, %rsi
    movq	%rdi, %rcx
    movq	%r12, %rdx
    callq	asmx_x86_mark_initial_tls
    shrq	$3, %rsi
    incq	%rsi
    movl	$0, 52(%rsp)                    # 4-byte Folded Spill
    movq	%rsi, %r15
    cmpq	%r14, %rsi
    movq	176(%rsp), %rsi
    jb	.LBB5_28
    jmp	.LBB5_50
.LBB5_49:                               # %bb.continuation
    testb	$1, 52(%rsp)                    # 1-byte Folded Reload
    movq	176(%rsp), %rsi
    jne	.LBB5_19
.LBB5_50:                               # %next.449
    movq	%rbx, %rcx
    callq	x86_tls_preserves_basis
    testq	%rax, %rax
    jne	.LBB5_20
    jmp	.LBB5_19
.LBB5_52:                               # %next.323
    leaq	ie_initial(%rip), %r9
    movq	%r15, %rcx
    movq	%r13, %rdx
    movq	%r12, %r8
    callq	asmx_x86_initial_tls
    movq	%rax, %rcx
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB5_21
# %bb.53:                               # %next.335
    leaq	ie_kill(%rip), %rdx
    movq	%r13, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movd	%edi, %xmm0
    movq	%rdi, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 192(%rsi)
    jmp	.LBB5_13
    .seh_endproc
                                        # -- End function
    .def	x86_tls_local_name;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_tls_local_name              # -- Begin function x86_tls_local_name
    .p2align	4
x86_tls_local_name:                     # @x86_tls_local_name
.seh_proc x86_tls_local_name
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%rcx, %rbx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB6_1
# %bb.2:                                # %next.470
    addq	$56, %rsi
    xorl	%edi, %edi
    .p2align	4
.LBB6_3:                                # %bb.externs
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsi), %rsi
    testq	%rsi, %rsi
    je	.LBB6_4
# %bb.5:                                # %next.474
                                        #   in Loop: Header=BB6_3 Depth=1
    movq	8(%rsi), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_3
    jmp	.LBB6_6
.LBB6_1:
    xorl	%edi, %edi
    jmp	.LBB6_6
.LBB6_4:
    movl	$1, %edi
.LBB6_6:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_tls_module;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_module
.LCPI7_0:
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
    .globl	asmx_lower_x86_tls_module
    .p2align	4
asmx_lower_x86_tls_module:              # @asmx_lower_x86_tls_module
.seh_proc asmx_lower_x86_tls_module
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$104, %rsp
    .seh_stackalloc 104
    movapd	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	208(%rsp), %rax
    cmpq	$0, 200(%rax)
    je	.LBB7_26
# %bb.1:                                # %next.496
    movq	%r9, %rdi
    movq	%r8, %rsi
    movq	%rdx, %rbx
    leaq	ld_rax(%rip), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    cmpq	$2, %rdi
    jb	.LBB7_25
# %bb.2:                                # %next.506.lr.ph.lr.ph
    movq	208(%rsp), %rax
    addq	$56, %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movb	$1, %cl
    movl	$1, %ebp
    xorl	%eax, %eax
    movapd	.LCPI7_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	%rbx, 48(%rsp)                  # 8-byte Spill
.LBB7_3:                                # %next.506.lr.ph
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB7_5 Depth 2
                                        #     Child Loop BB7_18 Depth 2
    movl	%ecx, 32(%rsp)                  # 4-byte Spill
    movl	%eax, 36(%rsp)                  # 4-byte Spill
    leaq	(,%rbp,8), %r12
    movq	$-24, %rbx
    subq	%r12, %rbx
    movq	$-16, %r13
    subq	%r12, %r13
    movq	%r12, %r14
    xorq	$-8, %r14
    jmp	.LBB7_5
    .p2align	4
.LBB7_4:                                # %bb.advance
                                        #   in Loop: Header=BB7_5 Depth=2
    incq	%rbp
    addq	$-8, %rbx
    addq	$-8, %r13
    addq	$-8, %r14
    addq	$8, %r12
    cmpq	%rdi, %rbp
    jae	.LBB7_21
.LBB7_5:                                # %next.506
                                        #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%rsi,%r12), %r15
    movq	%r15, %rcx
    callq	asmx_x86_module_symbol
    testq	%rax, %rax
    jne	.LBB7_12
# %bb.6:                                # %bb.other
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$56, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB7_9
# %bb.7:                                # %next.115.i
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$52, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB7_9
# %bb.8:                                # %next.121.i
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$50, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB7_11
    .p2align	4
.LBB7_9:                                # %ie_register.exit
                                        #   in Loop: Header=BB7_5 Depth=2
    cmpq	40(%rsp), %rax                  # 8-byte Folded Reload
    jne	.LBB7_4
.LBB7_10:                               # %next.585
                                        #   in Loop: Header=BB7_5 Depth=2
    movq	208(%rsp), %rax
    movq	$0, 200(%rax)
    jmp	.LBB7_4
.LBB7_11:                               # %next.127.i
                                        #   in Loop: Header=BB7_5 Depth=2
    movl	$49, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    cmpq	40(%rsp), %rax                  # 8-byte Folded Reload
    je	.LBB7_10
    jmp	.LBB7_4
    .p2align	4
.LBB7_12:                               # %next.516
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	%rax, %rcx
    movq	%rdi, %rax
    subq	%rbp, %rax
    cmpq	$4, %rax
    setb	%al
    movl	36(%rsp), %edx                  # 4-byte Reload
    orb	%al, %dl
    movq	$-1, %rax
    testb	$1, %dl
    jne	.LBB7_27
# %bb.13:                               # %next.525
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	%rsi, %rdx
    subq	%r14, %rdx
    movq	(%rdx), %rdx
    cmpb	$40, (%rdx)
    jne	.LBB7_27
# %bb.14:                               # %next.536
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	%rcx, %r14
    movq	%rsi, %rax
    subq	%r13, %rax
    movq	(%rax), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    cmpq	40(%rsp), %rax                  # 8-byte Folded Reload
    jne	.LBB7_30
# %bb.15:                               # %next.550
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	%rsi, %rax
    subq	%rbx, %rax
    movq	(%rax), %rax
    cmpb	$41, (%rax)
    jne	.LBB7_30
# %bb.16:                               # %next.561
                                        #   in Loop: Header=BB7_3 Depth=1
    movb	$0, (%r14)
    movq	%r15, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB7_28
# %bb.17:                               # %bb.externs.i.preheader
                                        #   in Loop: Header=BB7_3 Depth=1
    movq	56(%rsp), %rbx                  # 8-byte Reload
    .p2align	4
.LBB7_18:                               # %bb.externs.i
                                        #   Parent Loop BB7_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	.LBB7_20
# %bb.19:                               # %next.474.i
                                        #   in Loop: Header=BB7_18 Depth=2
    movq	8(%rbx), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_18
    jmp	.LBB7_28
.LBB7_20:                               # %next.572
                                        #   in Loop: Header=BB7_3 Depth=1
    movb	$64, (%r14)
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 64(%rsp)
    movzwl	%r15w, %eax
    movzbl	64(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	72(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	48(%rsp), %rbx                  # 8-byte Reload
    movq	%xmm2, 32(%rbx)
    addq	$4, %rbp
    movb	$1, %al
    xorl	%ecx, %ecx
    cmpq	%rdi, %rbp
    jb	.LBB7_3
    jmp	.LBB7_22
.LBB7_21:                               # %bb.completed
    testb	$1, 32(%rsp)                    # 1-byte Folded Reload
    jne	.LBB7_25
.LBB7_22:                               # %next.591
    movq	(%rsi), %rax
    movzwl	(%rax), %r10d
    movzbl	2(%rax), %eax
    cmpq	$28525, %r10                    # imm = 0x6F6D
    setne	%cl
    cmpb	$118, %al
    setne	%r8b
    cmpq	$25697, %r10                    # imm = 0x6461
    setne	%dl
    cmpb	$100, %al
    setne	%r9b
    cmpq	$25964, %r10                    # imm = 0x656C
    sete	%r10b
    cmpb	$97, %al
    sete	%r11b
    xorl	%eax, %eax
    testb	%r11b, %r10b
    jne	.LBB7_27
# %bb.23:                               # %next.591
    orb	%r8b, %cl
    je	.LBB7_27
# %bb.24:                               # %next.591
    orb	%r9b, %dl
    je	.LBB7_27
.LBB7_25:                               # %bb.clear
    movq	208(%rsp), %rax
    movq	$0, 200(%rax)
.LBB7_26:                               # %common.ret
    xorl	%eax, %eax
.LBB7_27:                               # %common.ret
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$104, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB7_28:                               # %x86_tls_local_name.exit.thread
    movb	$64, (%r14)
.LBB7_30:
    movq	$-1, %rax
    jmp	.LBB7_27
    .seh_endproc
                                        # -- End function
    .def	x86_resolve_tls_descriptor;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function x86_resolve_tls_descriptor
.LCPI8_0:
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
    .globl	x86_resolve_tls_descriptor
    .p2align	4
x86_resolve_tls_descriptor:             # @x86_resolve_tls_descriptor
.seh_proc x86_resolve_tls_descriptor
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	$-1, %rax
    cmpq	$5, %r9
    jne	.LBB8_12
# %bb.1:                                # %next.612
    movq	16(%r8), %r9
    cmpb	$40, (%r9)
    jne	.LBB8_12
# %bb.2:                                # %next.620
    movq	%rcx, %rbx
    movq	%rdx, %rdi
    movq	%r8, %rsi
    movq	24(%r8), %rcx
    leaq	ld_rax(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_11
# %bb.3:                                # %next.630
    movq	32(%rsi), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	.LBB8_12
# %bb.4:                                # %next.638
    movq	8(%rsi), %r15
    cmpb	$42, (%r15)
    jne	.LBB8_12
# %bb.5:                                # %next.646
    movq	136(%rsp), %r14
    movq	128(%rsp), %rsi
    incq	%r15
    movq	%r15, %r12
    .p2align	4
.LBB8_6:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %ecx
    testl	%ecx, %ecx
    je	.LBB8_12
# %bb.7:                                # %bb.scan
                                        #   in Loop: Header=BB8_6 Depth=1
    cmpl	$64, %ecx
    je	.LBB8_9
# %bb.8:                                # %next.657
                                        #   in Loop: Header=BB8_6 Depth=1
    incq	%r12
    jmp	.LBB8_6
.LBB8_9:                                # %bb.relocation
    leaq	descriptor_call(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB8_13
# %bb.10:                               # %next.667
    leaq	descriptor_lower_call(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_11
.LBB8_13:                               # %bb.descriptor
    movb	$0, (%r12)
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    movb	$64, (%r12)
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB8_12
# %bb.14:                               # %next.686
    leaq	descriptor_load(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movq	%rsi, %rcx
    callq	asmx_clear_x86_tls
    leaq	ld_rax(%rip), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    movd	%eax, %xmm0
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI8_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 192(%rsi)
    movq	$0, 40(%rsi)
    movl	$1, %eax
    jmp	.LBB8_12
.LBB8_11:
    movq	$-1, %rax
.LBB8_12:                               # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_tls_dynamic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_dynamic
.LCPI9_0:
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
.LCPI9_1:
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI9_2:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI9_3:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .text
    .globl	asmx_lower_x86_tls_dynamic
    .p2align	4
asmx_lower_x86_tls_dynamic:             # @asmx_lower_x86_tls_dynamic
.seh_proc asmx_lower_x86_tls_dynamic
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$72, %rsp
    .seh_stackalloc 72
    movapd	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %r12
    movq	%r8, %rbx
    movq	%rdx, %r14
    movq	%rcx, %rdi
    movq	176(%rsp), %rsi
    movq	176(%rsi), %r15
    movq	184(%rsi), %rbp
    movq	(%r8), %r13
    leaq	gd_data16(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_2
# %bb.1:                                # %bb.data_prefix
    cmpq	$1, %r15
    movl	$2, %eax
    sbbq	$0, %rax
    cmpq	%rax, %rbp
    setb	%al
    cmpq	$1, %r12
    sete	%cl
    testb	%cl, %al
    jne	.LBB9_4
    jmp	.LBB9_5
.LBB9_2:                                # %next.729
    leaq	gd_rex64(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_10
# %bb.3:                                # %bb.rex_prefix
    testq	%r15, %r15
    setne	%al
    cmpq	$3, %rbp
    setb	%cl
    andb	%al, %cl
    cmpq	$1, %r12
    sete	%al
    andb	%cl, %al
    cmpb	$1, %al
    jne	.LBB9_5
.LBB9_4:                                # %next.916
    cmpq	$2, 208(%rsi)
    jne	.LBB9_6
.LBB9_5:                                # %bb.invalid
    movq	$-1, %rax
    jmp	.LBB9_9
.LBB9_6:                                # %next.922
    incq	%rbp
    movd	%ebp, %xmm0
    movq	%rbp, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 184(%rsi)
.LBB9_7:                                # %common.ret
    movb	$0, (%rdi)
.LBB9_8:                                # %common.ret
    movl	$1, %eax
.LBB9_9:                                # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB9_10:                               # %next.737
    testq	%r15, %r15
    je	.LBB9_17
# %bb.11:                               # %bb.resolver
    leaq	gd_callq(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_13
# %bb.12:                               # %next.938
    leaq	gd_call(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_5
.LBB9_13:                               # %bb.resolver_target
    movl	24(%rsi), %eax
    andl	$15, %eax
    cmpl	$8, %eax
    jne	.LBB9_5
# %bb.14:                               # %next.954
    cmpb	$0, 49(%rsi)
    jne	.LBB9_5
# %bb.15:                               # %next.958
    cmpq	$2, 208(%rsi)
    jne	.LBB9_24
# %bb.16:                               # %bb.descriptor_resolver
    movq	%r15, 40(%rsp)
    movq	%rsi, 32(%rsp)
    movq	%rdi, %rcx
    movq	%r14, %rdx
    movq	%rbx, %r8
    movq	%r12, %r9
    callq	x86_resolve_tls_descriptor
    jmp	.LBB9_9
.LBB9_17:                               # %next.739
    leaq	gd_lea(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$7, %r12
    sete	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	.LBB9_47
# %bb.18:                               # %next.751
    movq	8(%rbx), %r15
    movq	%r15, %r14
    .p2align	4
.LBB9_19:                               # %bb.relocation
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	.LBB9_47
# %bb.20:                               # %bb.relocation
                                        #   in Loop: Header=BB9_19 Depth=1
    cmpl	$64, %eax
    je	.LBB9_22
# %bb.21:                               # %next.762
                                        #   in Loop: Header=BB9_19 Depth=1
    incq	%r14
    jmp	.LBB9_19
.LBB9_22:                               # %bb.model
    leaq	gd_relocation(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_31
# %bb.30:                               # %next.772
    leaq	gd_lower_relocation(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_42
.LBB9_31:
    xorl	%r12d, %r12d
.LBB9_32:                               # %bb.validate
    movq	16(%rbx), %rax
    cmpb	$40, (%rax)
    jne	.LBB9_5
# %bb.33:                               # %next.822
    movq	24(%rbx), %rcx
    leaq	gd_rip(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_5
# %bb.34:                               # %next.832
    movq	32(%rbx), %rax
    cmpb	$41, (%rax)
    jne	.LBB9_5
# %bb.35:                               # %next.840
    movq	40(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_5
# %bb.36:                               # %next.848
    movq	48(%rbx), %rcx
    cmpl	$2, %r12d
    leaq	ld_rax(%rip), %rax
    leaq	gd_rdi(%rip), %rdx
    cmoveq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_5
# %bb.37:                               # %next.865
    movb	$0, (%r14)
    movq	%r15, %rcx
    cmpl	$1, %r12d
    jne	.LBB9_49
# %bb.38:                               # %bb.local_symbol
    movq	%rsi, %rdx
    callq	x86_tls_local_name
    jmp	.LBB9_50
.LBB9_24:                               # %next.964
    movq	8(%rbx), %rcx
    cmpq	$2, %r12
    je	.LBB9_39
# %bb.25:                               # %next.964
    cmpq	$5, %r12
    jne	.LBB9_5
# %bb.26:                               # %next.974
    leaq	gd_got(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_5
# %bb.27:                               # %next.982
    movq	16(%rbx), %rax
    cmpb	$40, (%rax)
    jne	.LBB9_5
# %bb.28:                               # %next.990
    movq	24(%rbx), %rcx
    leaq	gd_rip(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_5
# %bb.29:                               # %next.1000
    movq	32(%rbx), %rax
    cmpb	$41, (%rax)
    jne	.LBB9_5
    jmp	.LBB9_41
.LBB9_39:                               # %bb.classic
    callq	asmx_native_call_symbol
    testq	%rax, %rax
    je	.LBB9_5
# %bb.40:                               # %next.1013
    leaq	gd_resolver(%rip), %rdx
    movq	%rax, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_5
.LBB9_41:                               # %bb.lower
    movq	208(%rsi), %rbx
    movq	%rbx, %xmm6
    testq	%rbx, %rbx
    leaq	gd_load(%rip), %rax
    leaq	ld_module(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %rcx
    movq	%r14, %r8
    movq	%r15, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movq	%r14, %rdx
    callq	asmx_emit_x86_call_clobbers
    movq	%rsi, %rcx
    callq	asmx_clear_x86_tls
    movdqa	%xmm6, %xmm1
    psrlq	$8, %xmm1
    pshufd	$68, %xmm6, %xmm0               # xmm0 = xmm6[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$16, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movdqa	%xmm6, %xmm1
    psrlq	$24, %xmm1
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm3
    andpd	%xmm1, %xmm2
    packuswb	%xmm3, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    psllq	$8, %xmm2
    movdqa	.LCPI9_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm6, %xmm1
    por	%xmm2, %xmm1
    psrlq	$40, %xmm6
    psrlq	$48, %xmm0
    movsd	%xmm6, %xmm0                    # xmm0 = xmm6[0],xmm0[1]
    movdqa	.LCPI9_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rbx
    pand	.LCPI9_3(%rip), %xmm2
    movd	%ebx, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 200(%rsi)
    movq	$0, 40(%rsi)
    jmp	.LBB9_8
.LBB9_42:                               # %next.780
    leaq	ld_relocation(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$1, %r12d
    testq	%rax, %rax
    jne	.LBB9_46
# %bb.43:                               # %next.788
    leaq	ld_lower_relocation(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_46
# %bb.44:                               # %next.796
    leaq	descriptor_relocation(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$2, %r12d
    testq	%rax, %rax
    jne	.LBB9_46
# %bb.45:                               # %next.804
    leaq	descriptor_lower_relocation(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_47
.LBB9_46:                               # %bb.unprefixed
    testq	%rbp, %rbp
    jne	.LBB9_5
    jmp	.LBB9_32
.LBB9_47:                               # %bb.outside
    testq	%rbp, %rbp
    jne	.LBB9_5
# %bb.48:
    xorl	%eax, %eax
    jmp	.LBB9_9
.LBB9_49:                               # %next.871
    callq	asmx_is_data_name
.LBB9_50:                               # %bb.descriptor
    testq	%rax, %rax
    je	.LBB9_5
# %bb.51:                               # %next.881
    movq	%r15, %rcx
    callq	strdup
    movb	$64, (%r14)
    testq	%rax, %rax
    je	.LBB9_5
# %bb.52:                               # %next.888
    movd	%eax, %xmm0
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, %xmm0                    # xmm0 = xmm0[0],zero
    movdqu	%xmm0, 176(%rsi)
    movq	%r12, 208(%rsi)
    jmp	.LBB9_7
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	gd_lea                          # @gd_lea
gd_lea:
    .asciz	"leaq"

    .globl	gd_data16                       # @gd_data16
gd_data16:
    .asciz	"data16"

    .globl	gd_rex64                        # @gd_rex64
gd_rex64:
    .asciz	"rex64"

    .globl	gd_relocation                   # @gd_relocation
gd_relocation:
    .asciz	"@TLSGD"

    .globl	gd_lower_relocation             # @gd_lower_relocation
gd_lower_relocation:
    .asciz	"@tlsgd"

    .globl	ld_relocation                   # @ld_relocation
ld_relocation:
    .asciz	"@TLSLD"

    .globl	ld_lower_relocation             # @ld_lower_relocation
ld_lower_relocation:
    .asciz	"@tlsld"

    .globl	ld_rax                          # @ld_rax
ld_rax:
    .asciz	"%rax"

    .globl	ld_module                       # @ld_module
ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"

    .globl	gd_rip                          # @gd_rip
gd_rip:
    .asciz	"%rip"

    .globl	gd_rdi                          # @gd_rdi
gd_rdi:
    .asciz	"%rdi"

    .globl	gd_call                         # @gd_call
gd_call:
    .asciz	"call"

    .globl	gd_callq                        # @gd_callq
gd_callq:
    .asciz	"callq"

    .globl	gd_resolver                     # @gd_resolver
gd_resolver:
    .asciz	"__tls_get_addr"

    .globl	gd_got                          # @gd_got
gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"

    .globl	gd_load                         # @gd_load
gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"

    .globl	descriptor_relocation           # @descriptor_relocation
descriptor_relocation:
    .asciz	"@TLSDESC"

    .globl	descriptor_lower_relocation     # @descriptor_lower_relocation
descriptor_lower_relocation:
    .asciz	"@tlsdesc"

    .globl	descriptor_call                 # @descriptor_call
descriptor_call:
    .asciz	"@TLSCALL"

    .globl	descriptor_lower_call           # @descriptor_lower_call
descriptor_lower_call:
    .asciz	"@tlscall"

    .globl	descriptor_load                 # @descriptor_load
descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"

    .globl	ie_mov                          # @ie_mov
ie_mov:
    .asciz	"movq"

    .globl	ie_add                          # @ie_add
ie_add:
    .asciz	"addq"

    .globl	ie_zero                         # @ie_zero
ie_zero:
    .asciz	"0"

    .globl	ie_fs                           # @ie_fs
ie_fs:
    .asciz	"%fs"

    .globl	ie_rsp                          # @ie_rsp
ie_rsp:
    .asciz	"rsp"

    .globl	ie_initial                      # @ie_initial
ie_initial:
    .asciz	"__asmx_x86_initial_tls"

    .globl	ie_kill                         # @ie_kill
ie_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	ie_materialize                  # @ie_materialize
ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"

