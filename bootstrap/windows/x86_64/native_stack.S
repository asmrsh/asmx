    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_reset_native_stack;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_reset_native_stack         # -- Begin function asmx_reset_native_stack
    .p2align	4
asmx_reset_native_stack:                # @asmx_reset_native_stack
# %bb.0:                                # %entry
    xorps	%xmm0, %xmm0
    movups	%xmm0, 24(%rcx)
    movq	$0, 40(%rcx)
    movw	$0, 48(%rcx)
    movb	$1, 50(%rcx)
    movups	%xmm0, 216(%rcx)
    movups	%xmm0, 232(%rcx)
    movups	%xmm0, 248(%rcx)
    movups	%xmm0, 264(%rcx)
    movups	%xmm0, 280(%rcx)
    movups	%xmm0, 296(%rcx)
    retq
                                        # -- End function
    .def	frame_preserved_slot;
    .scl	2;
    .type	32;
    .endef
    .globl	frame_preserved_slot            # -- Begin function frame_preserved_slot
    .p2align	4
frame_preserved_slot:                   # @frame_preserved_slot
# %bb.0:                                # %entry
    testq	%rdx, %rdx
    je	.LBB1_1
# %bb.2:                                # %bb.next.preheader
    movq	%rcx, %rax
    cmpq	%rdx, 216(%rcx)
    jne	.LBB1_4
# %bb.3:
    addq	$216, %rax
    retq
.LBB1_1:
    xorl	%eax, %eax
    retq
.LBB1_4:                                # %next.33
    cmpq	%rdx, 224(%rax)
    jne	.LBB1_6
# %bb.5:
    addq	$224, %rax
    retq
.LBB1_6:                                # %next.33.1
    cmpq	%rdx, 232(%rax)
    jne	.LBB1_8
# %bb.7:
    addq	$232, %rax
    retq
.LBB1_8:                                # %next.33.2
    cmpq	%rdx, 240(%rax)
    jne	.LBB1_10
# %bb.9:
    addq	$240, %rax
    retq
.LBB1_10:                               # %next.33.3
    cmpq	%rdx, 248(%rax)
    jne	.LBB1_12
# %bb.11:
    addq	$248, %rax
    retq
.LBB1_12:                               # %next.33.4
    cmpq	%rdx, 256(%rax)
    jne	.LBB1_14
# %bb.13:
    addq	$256, %rax                      # imm = 0x100
    retq
.LBB1_14:                               # %next.33.5
    cmpq	%rdx, 264(%rax)
    jne	.LBB1_16
# %bb.15:
    addq	$264, %rax                      # imm = 0x108
    retq
.LBB1_16:                               # %next.33.6
    cmpq	%rdx, 272(%rax)
    jne	.LBB1_18
# %bb.17:
    addq	$272, %rax                      # imm = 0x110
    retq
.LBB1_18:                               # %next.33.7
    cmpq	%rdx, 280(%rax)
    jne	.LBB1_20
# %bb.19:
    addq	$280, %rax                      # imm = 0x118
    retq
.LBB1_20:                               # %next.33.8
    cmpq	%rdx, 288(%rax)
    jne	.LBB1_22
# %bb.21:
    addq	$288, %rax                      # imm = 0x120
    retq
.LBB1_22:                               # %next.33.9
    cmpq	%rdx, 296(%rax)
    jne	.LBB1_24
# %bb.23:
    addq	$296, %rax                      # imm = 0x128
    retq
.LBB1_24:                               # %next.33.10
    xorl	%ecx, %ecx
    cmpq	%rdx, 304(%rax)
    leaq	304(%rax), %rax
    cmoveq	%rax, %rcx
    movq	%rcx, %rax
    retq
                                        # -- End function
    .def	asmx_x86_frame_registers;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_frame_registers        # -- Begin function asmx_x86_frame_registers
    .p2align	4
asmx_x86_frame_registers:               # @asmx_x86_frame_registers
.seh_proc asmx_x86_frame_registers
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	(%rcx), %r15
    movl	$1, %esi
    cmpb	$46, (%r15)
    je	.LBB2_13
# %bb.1:                                # %next.56
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    leaq	frame_push(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_13
# %bb.2:                                # %next.64
    leaq	frame_pop(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    sete	%al
    cmpq	$2, %rbx
    setae	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	.LBB2_13
# %bb.3:                                # %next.77.lr.ph
    addq	$8, %r14
    decq	%rbx
    jmp	.LBB2_4
    .p2align	4
.LBB2_12:                               # %bb.advance
                                        #   in Loop: Header=BB2_4 Depth=1
    addq	$8, %r14
    decq	%rbx
    je	.LBB2_13
.LBB2_4:                                # %next.77
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %r15
    cmpb	$37, (%r15)
    jne	.LBB2_12
# %bb.5:                                # %next.88
                                        #   in Loop: Header=BB2_4 Depth=1
    movl	$56, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB2_9
# %bb.6:                                # %next.94
                                        #   in Loop: Header=BB2_4 Depth=1
    movl	$52, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB2_9
# %bb.7:                                # %next.100
                                        #   in Loop: Header=BB2_4 Depth=1
    movl	$50, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    testq	%rax, %rax
    jne	.LBB2_9
# %bb.8:                                # %next.106
                                        #   in Loop: Header=BB2_4 Depth=1
    movl	$49, %edx
    movq	%r15, %rcx
    callq	asmx_x86_register
    .p2align	4
.LBB2_9:                                # %bb.selected
                                        #   in Loop: Header=BB2_4 Depth=1
    movq	%rax, %rcx
    callq	asmx_x86_preserved_index
    cmpq	$-1, %rax
    je	.LBB2_12
# %bb.10:                               # %next.117
                                        #   in Loop: Header=BB2_4 Depth=1
    cmpq	$0, 216(%rdi,%rax,8)
    jne	.LBB2_12
# %bb.11:
    xorl	%esi, %esi
.LBB2_13:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	frame_character;
    .scl	2;
    .type	32;
    .endef
    .globl	frame_character                 # -- Begin function frame_character
    .p2align	4
frame_character:                        # @frame_character
# %bb.0:                                # %entry
    movq	(%rcx,%rdx,8), %rax
    movzbl	(%rax), %eax
    retq
                                        # -- End function
    .def	frame_write;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function frame_write
.LCPI4_0:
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
    .globl	frame_write
    .p2align	4
frame_write:                            # @frame_write
.seh_proc frame_write
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %r10
    movq	%r8, %rax
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	96(%rsp), %r9
    leaq	8192(%rdx), %r8
    movd	%r10d, %xmm0
    movq	%r10, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%rdx)
    movq	%rdx, %rcx
    movq	%rax, %rdx
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    setne	%cl
    leaq	-1(,%rcx,2), %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_arm_frame_registers;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_frame_registers        # -- Begin function asmx_arm_frame_registers
    .p2align	4
asmx_arm_frame_registers:               # @asmx_arm_frame_registers
.seh_proc asmx_arm_frame_registers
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	(%rcx), %r12
    movl	$1, %esi
    cmpb	$46, (%r12)
    je	.LBB5_15
# %bb.1:                                # %next.183
    movq	%r9, %rdi
    movq	%r8, %rbx
    movq	%rdx, %r14
    movq	%rcx, %r15
    leaq	frame_stp(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movl	$48, %r13d
    movl	$8, %ebp
    testq	%rax, %rax
    jne	.LBB5_5
# %bb.2:                                # %next.191
    leaq	frame_ldp(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_5
# %bb.3:                                # %next.199
    leaq	frame_str(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movl	$32, %r13d
    movl	$6, %ebp
    testq	%rax, %rax
    jne	.LBB5_5
# %bb.4:                                # %next.207
    leaq	frame_ldr(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_7
.LBB5_5:                                # %bb.stack_base
    cmpq	%rbp, %r14
    jae	.LBB5_6
.LBB5_7:                                # %bb.ordinary
    cmpq	$2, %r14
    jb	.LBB5_15
    jmp	.LBB5_8
.LBB5_6:                                # %next.220
    movq	(%r13,%r15), %rcx
    leaq	frame_sp(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_8
.LBB5_15:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$40, %rsp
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
.LBB5_8:                                # %next.236.lr.ph
    addq	$8, %r15
    decq	%r14
    jmp	.LBB5_9
    .p2align	4
.LBB5_14:                               # %bb.advance
                                        #   in Loop: Header=BB5_9 Depth=1
    addq	$8, %r15
    decq	%r14
    je	.LBB5_15
.LBB5_9:                                # %next.236
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r15), %rcx
    movzbl	(%rcx), %eax
    leal	-121(%rax), %edx
    cmpb	$-2, %dl
    jb	.LBB5_14
# %bb.10:                               # %next.252
                                        #   in Loop: Header=BB5_9 Depth=1
    movzbl	%al, %edx
    movq	%rdi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB5_14
# %bb.11:                               # %next.261
                                        #   in Loop: Header=BB5_9 Depth=1
    movq	%rax, %rcx
    callq	asmx_arm_preserved_index
    cmpq	$-1, %rax
    je	.LBB5_14
# %bb.12:                               # %next.268
                                        #   in Loop: Header=BB5_9 Depth=1
    cmpq	$0, 216(%rbx,%rax,8)
    jne	.LBB5_14
# %bb.13:
    xorl	%esi, %esi
    jmp	.LBB5_15
    .seh_endproc
                                        # -- End function
    .def	asmx_rv_frame_registers;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_frame_registers         # -- Begin function asmx_rv_frame_registers
    .p2align	4
asmx_rv_frame_registers:                # @asmx_rv_frame_registers
.seh_proc asmx_rv_frame_registers
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	(%rcx), %r15
    movl	$1, %esi
    cmpb	$46, (%r15)
    je	.LBB6_15
# %bb.1:                                # %next.293
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    cmpq	$7, %rdx
    setne	%al
    testb	$1, %r9b
    sete	%cl
    orb	%al, %cl
    je	.LBB6_2
# %bb.6:                                # %bb.ordinary
    cmpq	$2, %rbx
    jae	.LBB6_7
    jmp	.LBB6_15
.LBB6_2:                                # %next.300
    leaq	frame_sd(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_4
# %bb.3:                                # %next.308
    leaq	frame_ld(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_7
.LBB6_4:                                # %bb.stack_base
    movq	40(%r14), %r15
    leaq	frame_sp(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_15
# %bb.5:                                # %risc_frame_register.exit
    leaq	frame_x2(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_15
.LBB6_7:                                # %next.330.lr.ph
    addq	$8, %r14
    decq	%rbx
    jmp	.LBB6_8
    .p2align	4
.LBB6_14:                               # %bb.advance
                                        #   in Loop: Header=BB6_8 Depth=1
    addq	$8, %r14
    decq	%rbx
    je	.LBB6_15
.LBB6_8:                                # %next.330
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %rcx
    movzbl	(%rcx), %eax
    cmpl	$120, %eax
    je	.LBB6_10
# %bb.9:                                # %next.330
                                        #   in Loop: Header=BB6_8 Depth=1
    cmpl	$115, %eax
    jne	.LBB6_14
.LBB6_10:                               # %next.346
                                        #   in Loop: Header=BB6_8 Depth=1
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_14
# %bb.11:                               # %next.351
                                        #   in Loop: Header=BB6_8 Depth=1
    movq	%rax, %rcx
    callq	asmx_rv_preserved_index
    cmpq	$-1, %rax
    je	.LBB6_14
# %bb.12:                               # %next.358
                                        #   in Loop: Header=BB6_8 Depth=1
    cmpq	$0, 216(%rdi,%rax,8)
    jne	.LBB6_14
# %bb.13:
    xorl	%esi, %esi
.LBB6_15:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	frame_release;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function frame_release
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
    .globl	frame_release
    .p2align	4
frame_release:                          # @frame_release
.seh_proc frame_release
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
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$48, %rsp
    .seh_stackalloc 48
    movapd	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	144(%rsp), %r15
    movq	$-1, %rax
    cmpq	%r15, 216(%rdx)
    ja	.LBB7_21
# %bb.1:                                # %next.384
    cmpq	%r15, 224(%rdx)
    ja	.LBB7_21
# %bb.2:                                # %next.384.1
    cmpq	%r15, 232(%rdx)
    ja	.LBB7_21
# %bb.3:                                # %next.384.2
    cmpq	%r15, 240(%rdx)
    ja	.LBB7_21
# %bb.4:                                # %next.384.3
    cmpq	%r15, 248(%rdx)
    ja	.LBB7_21
# %bb.5:                                # %next.384.4
    cmpq	%r15, 256(%rdx)
    ja	.LBB7_21
# %bb.6:                                # %next.384.5
    cmpq	%r15, 264(%rdx)
    ja	.LBB7_21
# %bb.7:                                # %next.384.6
    cmpq	%r15, 272(%rdx)
    ja	.LBB7_21
# %bb.8:                                # %next.384.7
    cmpq	%r15, 280(%rdx)
    ja	.LBB7_21
# %bb.9:                                # %next.384.8
    cmpq	%r15, 288(%rdx)
    ja	.LBB7_21
# %bb.10:                               # %next.384.9
    cmpq	%r15, 296(%rdx)
    ja	.LBB7_21
# %bb.11:                               # %next.384.10
    cmpq	%r15, 304(%rdx)
    ja	.LBB7_21
# %bb.12:                               # %next.384.11
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI7_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 24(%rdx)
    cmpq	32(%rdx), %r15
    jae	.LBB7_14
# %bb.13:                               # %next.400
    movq	$0, 32(%rdx)
.LBB7_14:                               # %bb.word.preheader
    cmpq	%r15, %r9
    jbe	.LBB7_19
# %bb.15:
    movq	%rcx, %rsi
    leaq	8192(%r8), %rdi
    leaq	frame_ir_kill(%rip), %rbx
.LBB7_16:                               # %next.407
                                        # =>This Inner Loop Header: Depth=1
    movd	%r9d, %xmm0
    movq	%r9, %r12
    movq	%r9, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%r8)
    movq	%r8, %rcx
    movq	%rbx, %rdx
    movq	%r8, %r14
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r14, %r13
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB7_20
# %bb.17:                               # %bb.word
                                        #   in Loop: Header=BB7_16 Depth=1
    movq	%r12, %r9
    addq	$-8, %r9
    cmpq	%r15, %r9
    movq	%r13, %r8
    ja	.LBB7_16
.LBB7_19:
    movl	$1, %eax
    jmp	.LBB7_21
.LBB7_20:
    movq	$-1, %rax
.LBB7_21:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_x86_call_clobbers;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_emit_x86_call_clobbers     # -- Begin function asmx_emit_x86_call_clobbers
    .p2align	4
asmx_emit_x86_call_clobbers:            # @asmx_emit_x86_call_clobbers
.seh_proc asmx_emit_x86_call_clobbers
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
    leaq	frame_x86_clobbers(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rbx
    xorl	%ecx, %ecx
    callq	asmx_x86_packed_name
    leaq	frame_x86_fp_clobbers(%rip), %rdi
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$1, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$2, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$3, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$4, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$5, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$6, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$7, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$8, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$9, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$10, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$11, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$12, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$13, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$14, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movl	$15, %ecx
    callq	asmx_x86_packed_name
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	frame_direct_call;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function frame_direct_call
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
    .text
    .globl	frame_direct_call
    .p2align	4
frame_direct_call:                      # @frame_direct_call
.seh_proc frame_direct_call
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
    subq	$136, %rsp
    .seh_stackalloc 136
    movapd	%xmm6, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 112
    .seh_endprologue
    movq	%r9, %rdi
    movq	256(%rsp), %r15
    cmpq	$2, %r8
    je	.LBB9_2
# %bb.1:                                # %next.470
    cmpq	$3, %rdi
    setne	%al
    testb	$1, %r15b
    sete	%r9b
    orb	%al, %r9b
    movq	$-1, %rbx
    jne	.LBB9_62
.LBB9_2:                                # %bb.alignment
    movq	248(%rsp), %r13
    movq	240(%rsp), %rsi
    movq	24(%rsi), %rax
    movq	$-1, %rbx
    cmpq	$0, 264(%rsp)
    je	.LBB9_3
# %bb.7:                                # %bb.tail_alignment
    testq	%rax, %rax
    jne	.LBB9_62
# %bb.8:                                # %next.508
    cmpb	$0, 50(%rsi)
    je	.LBB9_62
# %bb.9:                                # %next.512
    cmpq	$1, %rdi
    je	.LBB9_33
.LBB9_10:                               # %next.523
    movq	%rsi, %rbp
    movq	%r8, %rsi
    movq	%rcx, %r14
    movq	%rdi, %rcx
    movq	%rdx, %rbx
    xorl	%edx, %edx
    callq	asmx_native_parameter
    movq	%rax, %r12
    movq	8(%rbx), %rax
    testq	%r15, %r15
    je	.LBB9_11
# %bb.15:                               # %next.525
    cmpq	$2, %rdi
    jne	.LBB9_16
# %bb.17:                               # %bb.arm_pointer
    movl	$120, %edx
    movq	%rax, %rcx
    movq	%r13, %r8
    callq	asmx_arm_register
    movq	$-1, %rbx
    testq	%rax, %rax
    je	.LBB9_62
# %bb.18:                               # %next.546
    movq	%rax, %r15
    movq	%rbp, %rsi
    cmpb	$48, (%rax)
    je	.LBB9_62
    jmp	.LBB9_19
.LBB9_3:                                # %next.483
    cmpb	$0, 49(%rsi)
    je	.LBB9_4
.LBB9_62:                               # %common.ret
    movq	%rbx, %rax
    movaps	112(%rsp), %xmm6                # 16-byte Reload
    .seh_startepilogue
    addq	$136, %rsp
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
.LBB9_4:                                # %next.487
    andl	$15, %eax
    cmpq	$1, %rdi
    jne	.LBB9_5
# %bb.32:                               # %bb.x86_alignment
    cmpl	$8, %eax
    jne	.LBB9_62
.LBB9_33:                               # %bb.x86_pointer
    movq	8(%rdx), %rax
    cmpb	$42, (%rax)
    jne	.LBB9_34
# %bb.35:                               # %next.558
    movq	%rcx, %r14
    incq	%rax
    movl	$56, %edx
    movq	%rax, %rcx
    callq	asmx_x86_register
    movq	%rax, %r15
    leaq	frame_rax(%rip), %r12
    testq	%r15, %r15
    je	.LBB9_37
.LBB9_19:                               # %next.566
    movq	%r14, 80(%rsp)                  # 8-byte Spill
    leaq	8000(%r13), %rbx
    movq	144(%rsi), %r8
    movq	%rbx, %rcx
    movq	%r13, %rdx
    callq	asmx_native_indirect_name
    movq	%rbx, 88(%rsp)                  # 8-byte Spill
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_get_native_signature
    movq	$-1, %rbx
    testq	%rax, %rax
    je	.LBB9_62
# %bb.20:                               # %next.584
    movq	%rax, %rbp
    cmpq	$3, 8(%rax)
    jne	.LBB9_62
# %bb.21:                               # %next.590
    movq	$4, 8(%rbp)
    jmp	.LBB9_22
.LBB9_5:                                # %next.491
    testq	%rax, %rax
    jne	.LBB9_62
# %bb.6:                                # %next.493
    cmpq	$0, 32(%rsi)
    jne	.LBB9_10
    jmp	.LBB9_62
.LBB9_34:
    movq	%rcx, %r14
    leaq	frame_rax(%rip), %r12
    jmp	.LBB9_12
.LBB9_11:                               # %next.523.bb.direct_contract_crit_edge
    movq	%rbp, %rsi
.LBB9_12:                               # %bb.direct_contract
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_get_native_call_signature
    movq	$-1, %rbx
    testq	%rax, %rax
    je	.LBB9_62
# %bb.13:                               # %next.599
    movq	%rax, %rbp
    cmpq	$2, 8(%rax)
    ja	.LBB9_62
# %bb.14:
    movq	%r14, 80(%rsp)                  # 8-byte Spill
    xorl	%r15d, %r15d
.LBB9_22:                               # %bb.register_contract
    movq	%rbp, %rcx
    movq	%rdi, %rdx
    callq	asmx_native_word_contract
    movq	$-1, %rbx
    testq	%rax, %rax
    je	.LBB9_62
# %bb.23:                               # %next.612
    movq	%r12, 64(%rsp)                  # 8-byte Spill
    movq	(%rbp), %r12
    movq	16(%rbp), %rdx
    cmpq	$0, 264(%rsp)
    je	.LBB9_25
# %bb.24:                               # %next.618
    movq	152(%rsi), %rax
    cmpq	$1, %rdx
    movq	%rdx, %rcx
    adcq	$0, %rcx
    cmpq	$1, %rax
    adcq	$0, %rax
    cmpq	%rcx, %rax
    jne	.LBB9_62
.LBB9_25:                               # %bb.register_result
    movq	%r15, 96(%rsp)                  # 8-byte Spill
    movq	%rdx, 48(%rsp)                  # 8-byte Spill
    andq	$-2, %rdx
    movq	%rdx, 72(%rsp)                  # 8-byte Spill
    leaq	8192(%r13), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	%r13, %rax
    testq	%r12, %r12
    je	.LBB9_44
# %bb.26:                               # %next.651.lr.ph
    leaq	24(%rbp), %r14
    xorl	%r15d, %r15d
    movapd	.LCPI9_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	%r12, %r13
    movq	248(%rsp), %rax
    movq	%r12, 104(%rsp)                 # 8-byte Spill
    jmp	.LBB9_27
.LBB9_42:                               # %bb.next_float
                                        #   in Loop: Header=BB9_27 Depth=1
    incq	%r15
.LBB9_43:                               # %bb.next_prepared
                                        #   in Loop: Header=BB9_27 Depth=1
    incq	%r14
    decq	%r13
    je	.LBB9_44
.LBB9_27:                               # %next.651
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %ecx
    cmpb	$4, %cl
    jb	.LBB9_43
# %bb.28:                               # %next.660
                                        #   in Loop: Header=BB9_27 Depth=1
    cmpq	$1, %rdi
    jne	.LBB9_29
# %bb.38:                               # %bb.prepare_sse
                                        #   in Loop: Header=BB9_27 Depth=1
    cmpb	$4, %cl
    je	.LBB9_42
# %bb.39:                               # %next.694
                                        #   in Loop: Header=BB9_27 Depth=1
    xorl	%esi, %esi
    cmpb	$7, %cl
    setae	%sil
    addl	%esi, %esi
    movq	%r15, %rcx
    movq	%r15, %r12
    movq	%rax, %r15
    callq	asmx_x86_packed_name
    movq	%r15, %rcx
    movq	%r12, %r15
    movq	104(%rsp), %r12                 # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %r8
    movq	%rsi, %r9
    movq	240(%rsp), %rsi
    callq	asmx_x86_sync_low
    jmp	.LBB9_42
.LBB9_29:                               # %next.662
                                        #   in Loop: Header=BB9_27 Depth=1
    cmpq	$2, %rdi
    jne	.LBB9_30
# %bb.40:                               # %bb.prepare_neon
                                        #   in Loop: Header=BB9_27 Depth=1
    cmpb	$7, %cl
    jb	.LBB9_42
# %bb.41:                               # %next.714
                                        #   in Loop: Header=BB9_27 Depth=1
    movq	%r15, %rcx
    movq	%r15, 56(%rsp)                  # 8-byte Spill
    movq	%rax, %r15
    callq	asmx_arm_fp_name
    movq	%r15, %rcx
    movq	56(%rsp), %r15                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %r8
    xorl	%r9d, %r9d
    callq	asmx_arm_vector_low
    jmp	.LBB9_42
.LBB9_30:                               # %next.664
                                        #   in Loop: Header=BB9_27 Depth=1
    cmpb	$4, %cl
    jne	.LBB9_42
# %bb.31:                               # %next.668
                                        #   in Loop: Header=BB9_27 Depth=1
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movl	$4, %r8d
    movq	%rdi, %rcx
    movq	%r15, %rdx
    callq	asmx_native_fp_register
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%eax, %xmm1
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movq	248(%rsp), %rax
    movdqu	%xmm0, 8192(%rax)
    movq	56(%rsp), %rcx                  # 8-byte Reload
    leaq	frame_ir_rv_unbox(%rip), %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB9_42
.LBB9_16:                               # %next.529
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r13, %r8
    movq	264(%rsp), %r9
    callq	frame_rv_indirect_pointer
    movq	%rax, %r15
    movq	%rbp, %rsi
    testq	%r15, %r15
    jne	.LBB9_19
.LBB9_37:
    movq	$-1, %rbx
    jmp	.LBB9_62
.LBB9_44:                               # %bb.write_call
    cmpq	$4, 72(%rsp)                    # 8-byte Folded Reload
    leaq	frame_ir_fp_temp(%rip), %rdx
    cmovneq	64(%rsp), %rdx                  # 8-byte Folded Reload
    movq	48(%rsp), %rcx                  # 8-byte Reload
    cmpq	$7, %rcx
    leaq	frame_ir_vector_temp(%rip), %r8
    cmovbq	%rdx, %r8
    movd	%r8d, %xmm0
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    movq	%r8, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	248(%rsp), %r8
    movq	%xmm0, 8200(%r8)
    movq	96(%rsp), %rdx                  # 8-byte Reload
    movq	%rsi, %r13
    testq	%rdx, %rdx
    je	.LBB9_45
# %bb.46:                               # %next.746
    movd	%edx, %xmm0
    movq	%rdx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8208(%r8)
    leaq	frame_ir_icall_void(%rip), %r8
    leaq	frame_ir_icall(%rip), %rdx
    jmp	.LBB9_47
.LBB9_45:
    leaq	frame_ir_call_void(%rip), %r8
    leaq	frame_ir_call(%rip), %rdx
.LBB9_47:                               # %bb.call_format
    cmpq	$6, %rcx
    cmoveq	%r8, %rdx
    movq	%rax, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	88(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    movq	%rax, %rsi
    testq	%r12, %r12
    je	.LBB9_58
# %bb.48:                               # %next.769.lr.ph
    addq	$24, %rbp
    xorl	%r14d, %r14d
    xorl	%r15d, %r15d
    jmp	.LBB9_49
.LBB9_54:                               # %next.794
                                        #   in Loop: Header=BB9_49 Depth=1
    movq	%rdi, %rcx
    movq	%r15, %rdx
    callq	asmx_native_fp_register
    testq	%rax, %rax
    je	.LBB9_62
# %bb.55:                               # %next.803
                                        #   in Loop: Header=BB9_49 Depth=1
    incq	%r15
.LBB9_56:                               # %bb.regular_argument
                                        #   in Loop: Header=BB9_49 Depth=1
    movq	%rsi, %rcx
    leaq	frame_ir_parameter(%rip), %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%rax, %r9
.LBB9_57:                               # %bb.next_argument
                                        #   in Loop: Header=BB9_49 Depth=1
    callq	asmx_render
    movq	%rax, %rsi
    incq	%rbp
    decq	%r12
    je	.LBB9_58
.LBB9_49:                               # %next.769
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbp), %r8d
    cmpq	$3, %r8
    jbe	.LBB9_50
# %bb.52:                               # %bb.floating_argument
                                        #   in Loop: Header=BB9_49 Depth=1
    cmpq	$3, %rdi
    jne	.LBB9_54
# %bb.53:                               # %bb.floating_argument
                                        #   in Loop: Header=BB9_49 Depth=1
    cmpb	$4, %r8b
    jne	.LBB9_54
# %bb.84:                               # %bb.unboxed_argument
                                        #   in Loop: Header=BB9_49 Depth=1
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%xmm0, (%r8)
    incq	%r15
    movq	%rsi, %rcx
    leaq	frame_ir_rv_argument(%rip), %rdx
    xorl	%r9d, %r9d
    jmp	.LBB9_57
.LBB9_50:                               # %next.778
                                        #   in Loop: Header=BB9_49 Depth=1
    movq	%rdi, %rcx
    movq	%r14, %rdx
    callq	asmx_native_parameter
    testq	%rax, %rax
    je	.LBB9_62
# %bb.51:                               # %next.785
                                        #   in Loop: Header=BB9_49 Depth=1
    incq	%r14
    jmp	.LBB9_56
.LBB9_58:                               # %bb.call_end
    cmpq	$0, 264(%rsp)
    je	.LBB9_63
# %bb.59:                               # %next.833
    cmpq	$6, 48(%rsp)                    # 8-byte Folded Reload
    leaq	frame_ir_tail_void(%rip), %rax
    leaq	frame_ir_tail_return(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rsi, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	56(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    movl	$2, %r14d
.LBB9_60:                               # %common.ret.sink.split
    movq	248(%rsp), %rcx
.LBB9_61:                               # %common.ret.sink.split
    movq	80(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    movq	$-1, %rbx
    cmovneq	%r14, %rbx
    jmp	.LBB9_62
.LBB9_63:                               # %bb.clobbers
    cmpq	$1, %rdi
    movq	40(%rsp), %r12                  # 8-byte Reload
    jne	.LBB9_64
# %bb.85:                               # %bb.x86_clobbers
    movb	$0, 40(%r13)
    movq	%rsi, %rcx
    movq	%r12, %rdx
    callq	asmx_emit_x86_call_clobbers
    movq	%rax, %rsi
    movq	64(%rsp), %r15                  # 8-byte Reload
    jmp	.LBB9_67
.LBB9_64:                               # %next.872
    cmpq	$2, %rdi
    movb	$0, 50(%r13)
    leaq	frame_arm_clobbers(%rip), %rax
    leaq	frame_rv_clobbers(%rip), %rdx
    cmoveq	%rax, %rdx
    leaq	frame_arm_fp_clobbers(%rip), %rax
    leaq	frame_rv_fp_clobbers(%rip), %rbx
    cmoveq	%rax, %rbx
    movq	%rsi, %rcx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rsi
    cmpq	$2, %rdi
    movq	64(%rsp), %r15                  # 8-byte Reload
    jne	.LBB9_67
# %bb.65:                               # %next.917.preheader
    xorl	%ebx, %ebx
    leaq	frame_arm_fp_upper(%rip), %r14
.LBB9_66:                               # %next.917
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    callq	asmx_arm_fp_name
    movq	%rsi, %rcx
    movq	%r14, %rdx
    movq	%r12, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rsi
    incq	%rbx
    cmpq	$32, %rbx
    jne	.LBB9_66
.LBB9_67:                               # %bb.assign_result
    movq	48(%rsp), %rbx                  # 8-byte Reload
    cmpq	$3, %rbx
    jbe	.LBB9_68
# %bb.71:                               # %bb.result_code
    leaq	frame_ir_kill_result(%rip), %rdx
    movq	%rsi, %rcx
    movq	%r12, %r8
    movq	%r15, %r9
    callq	asmx_render
    cmpq	$6, %rbx
    jbe	.LBB9_72
# %bb.78:                               # %bb.vector_copy
    xorl	%ecx, %ecx
    cmpq	$13, %rbx
    setae	%cl
    movq	%rbx, %r8
    leaq	2(,%rcx,2), %r14
    xorl	%r15d, %r15d
    movq	%rdi, %rcx
    xorl	%edx, %edx
    movq	%rax, %rbx
    callq	asmx_native_fp_register
    movq	%rax, %rsi
    movq	%rbx, %rax
    leaq	frame_ir_vector_copy(%rip), %rbx
.LBB9_79:                               # %next.1017
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%r15b, %ecx
    movq	%rcx, (%r12)
    movq	%rax, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    movq	%rsi, %r9
    callq	asmx_render
    incq	%r15
    cmpq	%r15, %r14
    jne	.LBB9_79
# %bb.80:                               # %bb.finish_vector
    cmpq	$1, %rdi
    jne	.LBB9_82
# %bb.81:                               # %next.1034
    movl	$3, %r9d
    movq	%rax, %rcx
    movq	%r12, %rdx
    movq	%rsi, %r8
    callq	asmx_x86_sync_low
    movl	$1, %r14d
    jmp	.LBB9_60
.LBB9_68:                               # %next.940
    movl	$1, %r14d
    cmpq	$3, %rdi
    jne	.LBB9_60
# %bb.69:                               # %next.940
    cmpq	$2, 48(%rsp)                    # 8-byte Folded Reload
    jne	.LBB9_60
# %bb.70:                               # %next.960.thread
    leaq	frame_ir_signed(%rip), %rdx
    movq	%rsi, %rcx
    movq	%r12, %r8
    movq	%r15, %r9
    callq	asmx_render
    jmp	.LBB9_60
.LBB9_72:                               # %next.960
    movl	$1, %r14d
    cmpq	$4, 72(%rsp)                    # 8-byte Folded Reload
    jne	.LBB9_60
# %bb.73:                               # %next.962
    movq	%rdi, %rcx
    xorl	%edx, %edx
    movq	48(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %r8
    movq	%rax, %rbx
    callq	asmx_native_fp_register
    movq	%rax, %rsi
    leaq	frame_ir_fp_copy(%rip), %rdx
    movq	%rbx, %rcx
    movq	%r12, %r8
    movq	%rax, %r9
    callq	asmx_render
    cmpq	$3, %rdi
    jne	.LBB9_75
# %bb.74:                               # %next.962
    cmpq	$4, %r15
    jne	.LBB9_75
# %bb.83:                               # %bb.box_result
    movq	%rax, %rcx
    movq	%r12, %rdx
    movq	%rsi, %r8
    callq	asmx_rv_box_float
    jmp	.LBB9_60
.LBB9_82:                               # %bb.unpack_neon
    movl	$1, %r14d
    movl	$1, %r9d
    movq	%rax, %rcx
    movq	%r12, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_vector_low
    jmp	.LBB9_60
.LBB9_75:                               # %next.985
    cmpq	$1, %rdi
    jne	.LBB9_60
# %bb.76:                               # %next.985
    cmpq	$5, 48(%rsp)                    # 8-byte Folded Reload
    movq	248(%rsp), %rcx
    jne	.LBB9_61
# %bb.77:                               # %next.992
    movq	%rax, %rsi
    movq	%rcx, %rdi
    xorl	%ecx, %ecx
    callq	asmx_x86_packed_name
    movl	$1, %r14d
    movl	$1, %r9d
    movq	%rsi, %rcx
    movq	%r12, %rdx
    movq	%rax, %r8
    callq	asmx_x86_sync_low
    movq	%rdi, %rcx
    jmp	.LBB9_61
    .seh_endproc
                                        # -- End function
    .def	x86_frame_instruction;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_frame_instruction           # -- Begin function x86_frame_instruction
    .p2align	4
x86_frame_instruction:                  # @x86_frame_instruction
.seh_proc x86_frame_instruction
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
    movq	%r9, %rbx
    movq	%r8, %r15
    movq	%rdx, %r14
    movq	%rcx, %rsi
    movq	176(%rsp), %rdi
    movq	(%rdx), %r12
    leaq	frame_call(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB10_2
# %bb.1:                                # %next.1084
    leaq	frame_callq(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_4
.LBB10_2:                               # %bb.call_form
    pxor	%xmm0, %xmm0
    movdqu	%xmm0, 48(%rsp)
    movq	%rdi, 40(%rsp)
    movq	%rbx, 32(%rsp)
    movl	$1, %r9d
    movq	%rsi, %rcx
    movq	%r14, %rdx
    movq	%r15, %r8
    callq	frame_direct_call
    nop
.LBB10_3:                               # %common.ret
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
.LBB10_4:                               # %next.1092
    leaq	frame_push(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movq	%rax, %r13
    testq	%rax, %rax
    jne	.LBB10_6
# %bb.5:                                # %next.1100
    leaq	frame_pop(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_14
.LBB10_6:                               # %bb.push_pop
    movq	$-1, %rax
    cmpq	$2, %r15
    jne	.LBB10_3
# %bb.7:                                # %next.1152
    cmpb	$0, 49(%rbx)
    jne	.LBB10_3
# %bb.8:                                # %next.1156
    movq	8(%r14), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB10_26
# %bb.9:                                # %next.1164
    movq	%rax, %r15
    movq	%rax, %rcx
    callq	asmx_x86_preserved_index
    movq	%rax, %r12
    leaq	216(,%rax,8), %rbp
    movq	24(%rbx), %r14
    testq	%r13, %r13
    je	.LBB10_27
# %bb.10:                               # %next.1177
    addq	$8, %r14
    cmpq	$4096, %r14                     # imm = 0x1000
    movq	$-1, %rax
    ja	.LBB10_3
# %bb.11:                               # %next.1183
    cmpq	$-1, %r12
    je	.LBB10_40
# %bb.12:                               # %next.1185
    cmpq	$0, (%rbp,%rbx)
    jne	.LBB10_3
# %bb.13:                               # %next.1190
    movzwl	%r14w, %eax
    movd	%eax, %xmm0
    movq	%rax, (%rbp,%rbx)
    jmp	.LBB10_41
.LBB10_14:                              # %next.1108
    leaq	frame_subq(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movq	%rax, %r13
    testq	%rax, %rax
    jne	.LBB10_16
# %bb.15:                               # %next.1116
    leaq	frame_addq(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_29
.LBB10_16:                              # %bb.adjust
    cmpq	$4, %r15
    jne	.LBB10_36
# %bb.17:                               # %next.1269
    movq	24(%r14), %rcx
    leaq	frame_rsp(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_36
# %bb.18:                               # %next.1279
    movq	$-1, %rax
    cmpb	$0, 49(%rbx)
    jne	.LBB10_3
# %bb.19:                               # %next.1283
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB10_3
# %bb.20:                               # %next.1291
    movq	8(%r14), %rcx
    cmpb	$36, (%rcx)
    jne	.LBB10_3
# %bb.21:                               # %next.1299
    incq	%rcx
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB10_26
# %bb.22:                               # %next.1308
    movq	(%rdi), %rcx
    cmpq	$4097, %rcx                     # imm = 0x1001
    setae	%al
    testb	$7, %cl
    setne	%dl
    orb	%al, %dl
    movq	$-1, %rax
    jne	.LBB10_3
# %bb.23:                               # %next.1318
    movq	24(%rbx), %r9
    testq	%r13, %r13
    je	.LBB10_53
# %bb.24:                               # %bb.expand
    addq	%rcx, %r9
    cmpq	$4096, %r9                      # imm = 0x1000
    ja	.LBB10_3
# %bb.25:                               # %next.1350
    movzwl	%r9w, %eax
    movq	%rax, 24(%rbx)
    movl	$1, %eax
    jmp	.LBB10_3
.LBB10_27:                              # %bb.pop_word
    cmpq	$8, %r14
    jb	.LBB10_26
# %bb.37:                               # %next.1215
    movq	%rbx, %rcx
    movq	%r14, %rdx
    callq	frame_preserved_slot
    cmpq	$-1, %r12
    je	.LBB10_42
# %bb.38:                               # %next.1222
    addq	%rbx, %rbp
    cmpq	%rbp, %rax
    jne	.LBB10_26
# %bb.39:                               # %next.1230
    movq	$0, (%rbp)
    jmp	.LBB10_44
.LBB10_29:                              # %next.1124
    leaq	frame_movq(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_36
# %bb.30:                               # %bb.move
    addq	$-6, %r15
    cmpq	$1, %r15
    ja	.LBB10_36
# %bb.31:                               # %next.1360
    movq	8(%r14), %rax
    movzbl	(%rax), %ebp
    xorl	%r13d, %r13d
    cmpb	$37, %bpl
    sete	%r13b
    leaq	(%r15,%r13,2), %r12
    incq	%r12
    movq	8(%r14,%r12,8), %rcx
    leaq	frame_rsp(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_36
# %bb.32:                               # %next.1386
    movq	$-1, %rax
    cmpb	$0, 49(%rbx)
    jne	.LBB10_3
# %bb.33:                               # %next.1390
    testq	%r15, %r15
    je	.LBB10_48
# %bb.34:                               # %next.1392
    leaq	1(,%r13,2), %rax
    movq	(%r14,%rax,8), %rcx
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB10_26
# %bb.35:                               # %bb.address
    movq	(%rdi), %rcx
    testb	$7, %cl
    movq	$-1, %rax
    jne	.LBB10_3
    jmp	.LBB10_49
.LBB10_36:
    xorl	%eax, %eax
    jmp	.LBB10_3
.LBB10_40:                              # %next.1183.bb.push_value_crit_edge
    movzwl	%r14w, %eax
    movd	%eax, %xmm0
.LBB10_41:                              # %bb.push_value
    movq	%xmm0, 24(%rbx)
    movq	%r15, 32(%rsp)
    leaq	frame_ir_push(%rip), %r8
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r9
    callq	frame_write
    jmp	.LBB10_3
.LBB10_42:                              # %bb.pop_ordinary
    testq	%rax, %rax
    je	.LBB10_44
.LBB10_26:
    movq	$-1, %rax
    jmp	.LBB10_3
.LBB10_44:                              # %bb.pop_value
    movq	%r15, 32(%rsp)
    leaq	frame_ir_pop(%rip), %r8
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r9
    callq	frame_write
    cmpq	$-1, %rax
    movq	$-1, %rax
    je	.LBB10_3
# %bb.45:                               # %next.1250
    leaq	-8(%r14), %rax
    movq	%rax, 32(%rsp)
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%r14, %r9
    callq	frame_release
    jmp	.LBB10_3
.LBB10_48:
    xorl	%ecx, %ecx
.LBB10_49:                              # %next.1410
    movq	24(%rbx), %r15
    subq	%rcx, %r15
    jbe	.LBB10_3
# %bb.50:                               # %next.1417
    cmpb	$37, %bpl
    jne	.LBB10_56
# %bb.51:                               # %next.1422
    movq	%rbx, %rcx
    movq	%r15, %rdx
    callq	frame_preserved_slot
    testq	%rax, %rax
    jne	.LBB10_26
.LBB10_56:                              # %bb.brackets
    shlq	$3, %r12
    movq	(%r12,%r14), %rax
    cmpb	$40, (%rax)
    jne	.LBB10_26
# %bb.57:                               # %next.1438
    movq	16(%r14,%r12), %rax
    cmpb	$41, (%rax)
    jne	.LBB10_26
# %bb.58:                               # %next.1449
    leaq	24(%r12), %rax
    cmpb	$37, %bpl
    movl	$16, %ecx
    cmovneq	%rax, %rcx
    movq	(%rcx,%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_26
# %bb.59:                               # %next.1463
    addq	$32, %r12
    cmpb	$37, %bpl
    movl	$8, %eax
    cmovneq	%r12, %rax
    movq	(%rax,%r14), %rcx
    movl	$56, %edx
    callq	asmx_x86_register
    movq	%rax, %rcx
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB10_3
# %bb.60:                               # %next.1479
    cmpb	$37, %bpl
    leaq	frame_ir_store(%rip), %rax
    leaq	frame_ir_load(%rip), %r8
    cmoveq	%rax, %r8
    movq	%rcx, 32(%rsp)
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%r15, %r9
    callq	frame_write
    jmp	.LBB10_3
.LBB10_53:                              # %next.1322
    movq	%r9, %rdx
    subq	%rcx, %rdx
    jb	.LBB10_3
# %bb.54:                               # %next.1327
    movq	%rdx, 32(%rsp)
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    callq	frame_release
    jmp	.LBB10_3
    .seh_endproc
                                        # -- End function
    .def	risc_frame_register;
    .scl	2;
    .type	32;
    .endef
    .globl	risc_frame_register             # -- Begin function risc_frame_register
    .p2align	4
risc_frame_register:                    # @risc_frame_register
.seh_proc risc_frame_register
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
    movq	%r8, %rdi
    movq	%rcx, %rsi
    cmpq	$2, %rdx
    sete	%bl
    leaq	frame_x30(%rip), %rax
    leaq	frame_ra(%rip), %rcx
    cmoveq	%rax, %rcx
    testq	%r8, %r8
    leaq	frame_sp(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%cl
    orb	%bl, %cl
    je	.LBB11_2
# %bb.1:                                # %bb.done
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB11_2:                               # %next.1525
    testq	%rdi, %rdi
    leaq	frame_x1(%rip), %rax
    leaq	frame_x2(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rsi, %rcx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_streq                      # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	frame_rv_indirect_pointer;
    .scl	2;
    .type	32;
    .endef
    .globl	frame_rv_indirect_pointer       # -- Begin function frame_rv_indirect_pointer
    .p2align	4
frame_rv_indirect_pointer:              # @frame_rv_indirect_pointer
.seh_proc frame_rv_indirect_pointer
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
    movq	%rcx, %rdi
    movq	8(%rcx), %rcx
    cmpq	$2, %rdx
    jne	.LBB12_1
.LBB12_18:                              # %bb.register
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB12_20
# %bb.19:                               # %next.1634
    cmpb	$48, (%rax)
    je	.LBB12_20
    jmp	.LBB12_21
.LBB12_1:                               # %next.1540
    movq	%rdx, %r14
    movq	%r8, %rsi
    testq	%r9, %r9
    je	.LBB12_2
# %bb.4:                                # %bb.verifies_tail
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB12_20
# %bb.5:                                # %next.1556
    cmpb	$48, (%rax)
    je	.LBB12_6
    jmp	.LBB12_20
.LBB12_2:                               # %next.1544
    leaq	frame_ra(%rip), %rdx
    movq	%rcx, %rbx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB12_6
# %bb.3:                                # %risc_frame_register.exit
    leaq	frame_x1(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB12_20
.LBB12_6:                               # %bb.link_verified
    movq	16(%rdi), %rax
    cmpb	$44, (%rax)
    jne	.LBB12_20
# %bb.7:                                # %next.1570
    cmpq	$4, %r14
    je	.LBB12_17
# %bb.8:                                # %next.1570
    cmpq	$6, %r14
    je	.LBB12_13
# %bb.9:                                # %next.1570
    cmpq	$7, %r14
    jne	.LBB12_20
# %bb.10:                               # %next.1582
    movq	32(%rdi), %rax
    cmpb	$40, (%rax)
    jne	.LBB12_20
# %bb.11:                               # %next.1590
    movq	48(%rdi), %rax
    cmpb	$41, (%rax)
    jne	.LBB12_20
# %bb.12:
    movl	$40, %eax
    movl	$24, %ecx
    jmp	.LBB12_15
.LBB12_13:                              # %bb.displacement
    movq	32(%rdi), %rax
    cmpb	$44, (%rax)
    jne	.LBB12_20
# %bb.14:
    movl	$24, %eax
    movl	$40, %ecx
.LBB12_15:                              # %bb.zero
    movq	(%rdi,%rax), %rbx
    movq	(%rdi,%rcx), %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB12_20
# %bb.16:                               # %next.1621
    movq	%rbx, %rcx
    cmpq	$0, (%rsi)
    je	.LBB12_18
.LBB12_20:                              # %bb.invalid
    xorl	%eax, %eax
.LBB12_21:                              # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
.LBB12_17:                              # %bb.register_form
    movq	24(%rdi), %rcx
    jmp	.LBB12_18
    .seh_endproc
                                        # -- End function
    .def	asmx_lift_tail;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lift_tail                  # -- Begin function asmx_lift_tail
    .p2align	4
asmx_lift_tail:                         # @asmx_lift_tail
.seh_proc asmx_lift_tail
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
    cmpq	$2, %r8
    jae	.LBB13_1
.LBB13_19:                              # %common.ret
    xorl	%eax, %eax
    jmp	.LBB13_20
.LBB13_1:                               # %next.1653
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	176(%rsp), %r15
    movq	(%rdx), %r13
    movq	8(%rdx), %r12
    cmpq	$3, %r9
    je	.LBB13_11
# %bb.2:                                # %next.1653
    cmpq	$2, %rsi
    je	.LBB13_7
# %bb.3:                                # %next.1653
    cmpq	$1, %rsi
    jne	.LBB13_19
# %bb.4:                                # %bb.x86
    leaq	frame_jmp(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB13_6
# %bb.5:                                # %next.1666
    leaq	frame_jmpq(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB13_19
.LBB13_6:                               # %bb.x86_operand
    movl	$1, %ebp
    cmpb	$42, (%r12)
    jne	.LBB13_9
    jmp	.LBB13_18
.LBB13_7:                               # %bb.arm
    leaq	frame_br(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    movl	$1, %ebp
    testq	%rax, %rax
    jne	.LBB13_18
# %bb.8:                                # %next.1688
    leaq	frame_b(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB13_9
    jmp	.LBB13_19
.LBB13_11:                              # %bb.rv
    leaq	frame_tail(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB13_10
# %bb.12:                               # %next.1704
    leaq	frame_j(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB13_13
.LBB13_9:                               # %bb.named_branch
    movq	%r12, %rcx
    movq	%r15, %rdx
    callq	asmx_get_native_call_signature
    testq	%rax, %rax
    je	.LBB13_19
.LBB13_10:
    xorl	%ebp, %ebp
.LBB13_18:                              # %common.ret.sink.split
    movq	184(%rsp), %rax
    movq	%rbp, 48(%rsp)
    movq	%rax, 40(%rsp)
    movq	%r15, 32(%rsp)
    movq	$1, 56(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	frame_direct_call
    nop
.LBB13_20:                              # %common.ret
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
.LBB13_13:                              # %next.1712
    leaq	frame_jr(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    movl	$1, %ebp
    testq	%rax, %rax
    jne	.LBB13_18
# %bb.14:                               # %next.1720
    leaq	frame_jalr(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    cmpq	$2, %rdi
    je	.LBB13_19
# %bb.15:                               # %next.1720
    testq	%rax, %rax
    je	.LBB13_19
# %bb.16:                               # %next.1732
    movq	%r12, %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB13_19
# %bb.17:                               # %next.1737
    cmpb	$48, (%rax)
    jne	.LBB13_19
    jmp	.LBB13_18
    .seh_endproc
                                        # -- End function
    .def	risc_frame_instruction;
    .scl	2;
    .type	32;
    .endef
    .globl	risc_frame_instruction          # -- Begin function risc_frame_instruction
    .p2align	4
risc_frame_instruction:                 # @risc_frame_instruction
.seh_proc risc_frame_instruction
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
    movq	%r8, %r12
    movq	%rdx, %r15
    movq	%rcx, %rsi
    movq	184(%rsp), %rbx
    movq	176(%rsp), %rdi
    movq	(%rdx), %rbp
    cmpq	$2, %r9
    leaq	frame_bl(%rip), %rax
    leaq	frame_call(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB14_2
# %bb.1:                                # %bb.call_form
    xorps	%xmm0, %xmm0
    movups	%xmm0, 48(%rsp)
    movq	%rbx, 40(%rsp)
    movq	%rdi, 32(%rsp)
    jmp	.LBB14_4
.LBB14_2:                               # %next.1808
    cmpq	$2, %r14
    leaq	frame_blr(%rip), %rax
    leaq	frame_jalr(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB14_6
# %bb.3:                                # %bb.indirect_call
    movq	%rbx, 40(%rsp)
    movq	%rdi, 32(%rsp)
    movq	$0, 56(%rsp)
    movq	$1, 48(%rsp)
.LBB14_4:                               # %bb.call_form
    movq	%rsi, %rcx
    movq	%r15, %rdx
    movq	%r12, %r8
    movq	%r14, %r9
    callq	frame_direct_call
    nop
.LBB14_5:                               # %common.ret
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
.LBB14_6:                               # %next.1821
    cmpq	$2, %r14
    leaq	frame_add(%rip), %rax
    leaq	frame_addi(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB14_19
.LBB14_7:                               # %bb.adjust
    cmpq	$6, %r12
    jne	.LBB14_46
# %bb.8:                                # %next.1897
    movq	%rax, %r13
    cmpq	$2, %r14
    sete	%bpl
    movq	8(%r15), %r12
    leaq	frame_sp(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%cl
    orb	%bpl, %cl
    jne	.LBB14_10
# %bb.9:                                # %next.1525.i
    leaq	frame_x2(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
.LBB14_10:                              # %risc_frame_register.exit
    testq	%rax, %rax
    je	.LBB14_46
# %bb.11:                               # %next.1907
    movq	$-1, %rax
    cmpb	$0, 49(%rdi)
    jne	.LBB14_5
# %bb.12:                               # %next.1911
    movq	24(%r15), %rcx
    movl	$1, %r8d
    movq	%r14, %rdx
    callq	risc_frame_register
    testq	%rax, %rax
    je	.LBB14_47
# %bb.13:                               # %next.1921
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    movq	$-1, %rax
    jne	.LBB14_5
# %bb.14:                               # %next.1929
    movq	32(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB14_5
# %bb.15:                               # %next.1937
    movq	40(%r15), %rax
    xorl	%ecx, %ecx
    cmpb	$35, (%rax)
    sete	%cl
    addq	%rax, %rcx
    movq	%rbx, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB14_47
# %bb.16:                               # %next.1953
    movq	(%rbx), %rcx
    cmpq	$2, %r14
    jne	.LBB14_49
# %bb.17:                               # %next.1957
    testq	%rcx, %rcx
    movq	$-1, %rax
    js	.LBB14_5
# %bb.18:                               # %next.1961
    movq	%rcx, %rdx
    negq	%rdx
    testq	%r13, %r13
    cmoveq	%rdx, %rcx
    jmp	.LBB14_50
.LBB14_19:                              # %next.1834
    cmpq	$2, %r14
    jne	.LBB14_23
# %bb.20:                               # %next.1836
    leaq	frame_sub(%rip), %rdx
    movq	%rbp, %rcx
    movq	%rax, %r13
    callq	asmx_streq
    movq	%rax, %rcx
    movq	%r13, %rax
    testq	%rcx, %rcx
    jne	.LBB14_7
# %bb.21:                               # %next.1844
    movq	%rbx, 32(%rsp)
    movq	%rsi, %rcx
    movq	%r15, %rdx
    movq	%r12, %r8
    movq	%rdi, %r9
    callq	arm_frame_special
    testq	%rax, %rax
    jne	.LBB14_5
# %bb.22:
    leaq	frame_str(%rip), %rdx
    jmp	.LBB14_24
.LBB14_23:
    leaq	frame_sd(%rip), %rdx
.LBB14_24:                              # %bb.memory
    movq	%rbp, %rcx
    callq	asmx_streq
    movq	%rax, %r13
    testq	%rax, %rax
    jne	.LBB14_26
# %bb.25:                               # %next.2006
    cmpq	$2, %r14
    leaq	frame_ldr(%rip), %rax
    leaq	frame_ld(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB14_46
.LBB14_26:                              # %bb.memory_form
    cmpq	$2, %r14
    jne	.LBB14_35
# %bb.27:                               # %next.2021
    cmpq	$8, %r12
    je	.LBB14_29
# %bb.28:                               # %next.2021
    cmpq	$6, %r12
    jne	.LBB14_46
.LBB14_29:                              # %next.2030
    movq	32(%r15), %rcx
    movl	$2, %edx
    movl	$1, %r8d
    callq	risc_frame_register
    testq	%rax, %rax
    je	.LBB14_46
# %bb.30:                               # %next.2040
    movq	$-1, %rax
    testb	$15, 24(%rdi)
    jne	.LBB14_5
# %bb.31:                               # %next.2046
    movq	24(%r15), %rcx
    cmpb	$91, (%rcx)
    jne	.LBB14_5
# %bb.32:                               # %next.2054
    xorl	%ecx, %ecx
    cmpq	$8, %r12
    sete	%cl
    shll	$4, %ecx
    movq	40(%r15,%rcx), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB14_5
# %bb.33:                               # %next.2065
    cmpq	$6, %r12
    jne	.LBB14_54
# %bb.34:
    xorl	%ecx, %ecx
    jmp	.LBB14_42
.LBB14_35:                              # %bb.rv_memory
    cmpq	$7, %r12
    jne	.LBB14_46
# %bb.36:                               # %next.2088
    movq	40(%r15), %rcx
    movl	$1, %r8d
    movq	%r14, %rdx
    callq	risc_frame_register
    testq	%rax, %rax
    je	.LBB14_46
# %bb.37:                               # %next.2098
    movq	32(%r15), %rcx
    movq	$-1, %rax
    cmpb	$40, (%rcx)
    jne	.LBB14_5
# %bb.38:                               # %next.2106
    movq	48(%r15), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB14_5
# %bb.39:                               # %next.2114
    movq	24(%r15), %rcx
.LBB14_40:                              # %bb.displacement_value
    movq	%rbx, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB14_47
# %bb.41:                               # %next.2123
    movq	(%rbx), %rcx
.LBB14_42:                              # %bb.memory_address
    movq	$-1, %rax
    cmpb	$0, 49(%rdi)
    jne	.LBB14_5
# %bb.43:                               # %next.2129
    movq	16(%r15), %rdx
    cmpb	$44, (%rdx)
    sete	%dl
    testb	$7, %cl
    sete	%r8b
    andb	%dl, %r8b
    cmpb	$1, %r8b
    jne	.LBB14_5
# %bb.44:                               # %next.2141
    movq	24(%rdi), %r8
    subq	%rcx, %r8
    jbe	.LBB14_5
# %bb.45:                               # %next.2148
    movq	8(%r15), %rdx
    movq	%r13, 48(%rsp)
    movq	%rbx, 40(%rsp)
    movq	%rdi, 32(%rsp)
    movq	%rsi, %rcx
    movq	%r14, %r9
    callq	risc_frame_slot
    jmp	.LBB14_5
.LBB14_46:
    xorl	%eax, %eax
    jmp	.LBB14_5
.LBB14_47:
    movq	$-1, %rax
    jmp	.LBB14_5
.LBB14_49:
    movq	$-1, %rax
.LBB14_50:                              # %bb.width
    testb	$7, %cl
    jne	.LBB14_5
# %bb.51:                               # %next.1971
    movq	24(%rdi), %r9
    movq	%r9, %rdx
    subq	%rcx, %rdx
    cmpq	$4096, %rdx                     # imm = 0x1000
    ja	.LBB14_5
# %bb.52:                               # %next.1980
    movq	%rdx, 32(%rsp)
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	%rbx, %r8
    callq	frame_release
    jmp	.LBB14_5
.LBB14_54:                              # %next.2067
    movq	40(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB14_5
# %bb.55:                               # %next.2075
    movq	48(%r15), %rax
    xorl	%ecx, %ecx
    cmpb	$35, (%rax)
    sete	%cl
    addq	%rax, %rcx
    jmp	.LBB14_40
    .seh_endproc
                                        # -- End function
    .def	risc_frame_slot;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function risc_frame_slot
.LCPI15_0:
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
    .globl	risc_frame_slot
    .p2align	4
risc_frame_slot:                        # @risc_frame_slot
.seh_proc risc_frame_slot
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
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %rdi
    movq	%rdx, %r14
    movq	%rcx, %rsi
    movq	144(%rsp), %r13
    movq	128(%rsp), %r12
    testq	%r8, %r8
    je	.LBB15_26
# %bb.1:                                # %bb.next.preheader.i
    cmpq	%rdi, 216(%r12)
    jne	.LBB15_3
# %bb.2:
    leaq	216(%r12), %rax
    jmp	.LBB15_24
.LBB15_3:                               # %next.33.i
    cmpq	%rdi, 224(%r12)
    jne	.LBB15_5
# %bb.4:
    leaq	224(%r12), %rax
    jmp	.LBB15_24
.LBB15_5:                               # %next.33.1.i
    cmpq	%rdi, 232(%r12)
    jne	.LBB15_7
# %bb.6:
    leaq	232(%r12), %rax
    jmp	.LBB15_24
.LBB15_7:                               # %next.33.2.i
    cmpq	%rdi, 240(%r12)
    jne	.LBB15_9
# %bb.8:
    leaq	240(%r12), %rax
    jmp	.LBB15_24
.LBB15_9:                               # %next.33.3.i
    cmpq	%rdi, 248(%r12)
    jne	.LBB15_11
# %bb.10:
    leaq	248(%r12), %rax
    jmp	.LBB15_24
.LBB15_11:                              # %next.33.4.i
    cmpq	%rdi, 256(%r12)
    jne	.LBB15_13
# %bb.12:
    leaq	256(%r12), %rax
    jmp	.LBB15_24
.LBB15_13:                              # %next.33.5.i
    cmpq	%rdi, 264(%r12)
    jne	.LBB15_15
# %bb.14:
    leaq	264(%r12), %rax
    jmp	.LBB15_24
.LBB15_15:                              # %next.33.6.i
    cmpq	%rdi, 272(%r12)
    jne	.LBB15_17
# %bb.16:
    leaq	272(%r12), %rax
    jmp	.LBB15_24
.LBB15_17:                              # %next.33.7.i
    cmpq	%rdi, 280(%r12)
    jne	.LBB15_19
# %bb.18:
    leaq	280(%r12), %rax
    jmp	.LBB15_24
.LBB15_19:                              # %next.33.8.i
    cmpq	%rdi, 288(%r12)
    jne	.LBB15_21
# %bb.20:
    leaq	288(%r12), %rax
    jmp	.LBB15_24
.LBB15_21:                              # %next.33.9.i
    cmpq	%rdi, 296(%r12)
    jne	.LBB15_23
# %bb.22:
    leaq	296(%r12), %rax
    jmp	.LBB15_24
.LBB15_23:                              # %next.33.10.i
    leaq	304(%r12), %rcx
    xorl	%eax, %eax
    cmpq	%rdi, 304(%r12)
    cmoveq	%rcx, %rax
.LBB15_24:                              # %frame_preserved_slot.exit
    testq	%rax, %rax
    je	.LBB15_26
# %bb.25:                               # %frame_preserved_slot.exit
    movl	%r13d, %ecx
    movq	$-1, %rax
    andl	$1, %ecx
    jne	.LBB15_59
.LBB15_26:                              # %next.2191
    cmpq	$2, %r15
    sete	%bl
    leaq	frame_x30(%rip), %rax
    leaq	frame_ra(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%cl
    orb	%bl, %cl
    jne	.LBB15_28
# %bb.27:                               # %next.1525.i
    leaq	frame_x1(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
.LBB15_28:                              # %risc_frame_register.exit
    movq	136(%rsp), %rbx
    testq	%rax, %rax
    je	.LBB15_32
# %bb.29:                               # %next.2201
    testq	%r13, %r13
    je	.LBB15_40
# %bb.30:                               # %bb.save_link
    cmpb	$0, 50(%r12)
    je	.LBB15_46
# %bb.31:                               # %next.2217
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
    movapd	.LCPI15_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 32(%r12)
    leaq	8192(%rbx), %r8
    movq	%xmm0, 8192(%rbx)
    leaq	frame_ir_kill(%rip), %rdx
    movq	%rbx, %rcx
    xorl	%r9d, %r9d
    jmp	.LBB15_58
.LBB15_32:                              # %bb.value_register
    cmpq	$2, %r15
    jne	.LBB15_42
# %bb.33:                               # %bb.arm_name
    movl	$120, %edx
    movq	%r14, %rcx
    movq	%rbx, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB15_46
# %bb.34:                               # %next.2251
    movq	%rax, %r14
    movq	%rax, %rcx
    callq	asmx_arm_preserved_index
    cmpq	$-1, %rax
    je	.LBB15_44
.LBB15_35:                              # %next.2258
    movq	216(%r12,%rax,8), %rcx
    testq	%r13, %r13
    je	.LBB15_49
# %bb.36:                               # %bb.save_preserved
    testq	%rcx, %rcx
    je	.LBB15_51
# %bb.37:                               # %next.2287.thread92
    cmpq	%rdi, 32(%r12)
    jne	.LBB15_39
.LBB15_38:
    addq	$32, %r12
    movq	$0, (%r12)
.LBB15_39:                              # %bb.output
    leaq	frame_ir_store(%rip), %rdx
    jmp	.LBB15_57
.LBB15_40:                              # %next.2203
    movq	$-1, %rax
    cmpq	%rdi, 32(%r12)
    jne	.LBB15_59
# %bb.41:                               # %next.2210
    movb	$1, 50(%r12)
    movl	$1, %eax
    jmp	.LBB15_59
.LBB15_42:                              # %next.2235
    movq	%r14, %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB15_46
# %bb.43:                               # %next.2240
    movq	%rax, %r14
    movq	%rax, %rcx
    callq	asmx_rv_preserved_index
    cmpq	$-1, %rax
    jne	.LBB15_35
.LBB15_44:                              # %next.2287
    movq	32(%r12), %rcx
    testq	%r13, %r13
    je	.LBB15_52
# %bb.45:                               # %bb.store
    cmpq	%rdi, %rcx
    je	.LBB15_38
    jmp	.LBB15_39
.LBB15_46:
    movq	$-1, %rax
    jmp	.LBB15_59
.LBB15_49:                              # %next.2267
    cmpq	%rcx, %rdi
    jne	.LBB15_53
# %bb.50:                               # %bb.restore_preserved
    movq	$0, 216(%r12,%rax,8)
    leaq	frame_ir_pop(%rip), %rdx
    jmp	.LBB15_57
.LBB15_51:                              # %next.2276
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
    movapd	.LCPI15_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 216(%r12,%rax,8)
    leaq	frame_ir_push(%rip), %rdx
    jmp	.LBB15_57
.LBB15_52:                              # %next.2294
    movq	$-1, %rax
    cmpq	%rdi, %rcx
    jne	.LBB15_55
    jmp	.LBB15_59
.LBB15_53:                              # %next.2272
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB15_59
# %bb.54:                               # %next.2287.thread
    cmpq	%rdi, 32(%r12)
    je	.LBB15_59
.LBB15_55:                              # %next.2296
    cmpb	$48, (%r14)
    je	.LBB15_59
# %bb.56:
    leaq	frame_ir_load(%rip), %rdx
.LBB15_57:                              # %bb.output
    leaq	8192(%rbx), %r8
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
    movapd	.LCPI15_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%rbx)
    movq	%rbx, %rcx
    movq	%r14, %r9
.LBB15_58:                              # %common.ret
    callq	asmx_render
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    setne	%cl
    leaq	-1(,%rcx,2), %rax
.LBB15_59:                              # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	arm_frame_special;
    .scl	2;
    .type	32;
    .endef
    .globl	arm_frame_special               # -- Begin function arm_frame_special
    .p2align	4
arm_frame_special:                      # @arm_frame_special
.seh_proc arm_frame_special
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
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%r9, %rbx
    movq	%r8, %r13
    movq	%rdx, %r14
    movq	%rcx, %rdi
    movq	160(%rsp), %rsi
    movq	(%rdx), %r12
    leaq	frame_stp(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movq	%rax, %r15
    testq	%rax, %rax
    jne	.LBB16_2
# %bb.1:                                # %next.2337
    leaq	frame_ldp(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB16_19
.LBB16_2:                               # %bb.pair
    cmpq	$8, %r13
    jb	.LBB16_27
# %bb.4:                                # %next.2407
    movq	48(%r14), %rcx
    leaq	frame_sp(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB16_27
# %bb.5:                                # %next.2417
    movq	$-1, %rax
    cmpb	$0, 49(%rbx)
    jne	.LBB16_28
# %bb.6:                                # %next.2421
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB16_28
# %bb.7:                                # %next.2429
    movq	32(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB16_28
# %bb.8:                                # %next.2437
    movq	40(%r14), %rcx
    cmpb	$91, (%rcx)
    jne	.LBB16_28
# %bb.9:                                # %next.2445
    movq	24(%rbx), %r12
    movq	56(%r14), %rcx
    movzbl	(%rcx), %ecx
    cmpl	$93, %ecx
    je	.LBB16_29
# %bb.10:                               # %next.2445
    cmpl	$44, %ecx
    jne	.LBB16_28
# %bb.11:                               # %next.2460
    movq	%r13, %rcx
    andq	$-2, %rcx
    cmpq	$10, %rcx
    jne	.LBB16_28
# %bb.12:                               # %next.2469
    movq	72(%r14), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB16_28
# %bb.13:                               # %next.2477
    movq	64(%r14), %rax
    xorl	%ecx, %ecx
    cmpb	$35, (%rax)
    sete	%cl
    addq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB16_44
# %bb.14:                               # %next.2486
    movq	(%rsi), %rcx
    cmpq	$11, %r13
    jne	.LBB16_45
# %bb.15:                               # %next.2490
    movq	80(%r14), %rax
    cmpb	$33, (%rax)
    setne	%al
    testq	%rcx, %rcx
    setns	%dl
    orb	%al, %dl
    movq	$-1, %rax
    jne	.LBB16_28
# %bb.16:                               # %next.2502
    subq	%rcx, %r12
    cmpq	$4096, %r12                     # imm = 0x1000
    ja	.LBB16_28
# %bb.17:                               # %next.2509
    movzwl	%r12w, %ecx
    movq	%rcx, 24(%rbx)
    jmp	.LBB16_35
.LBB16_19:                              # %next.2345
    leaq	frame_mov(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$4, %r13
    sete	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	.LBB16_27
# %bb.20:                               # %next.2357
    movq	8(%r14), %rcx
    leaq	frame_x29(%rip), %r15
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB16_27
# %bb.21:                               # %next.2367
    movq	24(%r14), %rcx
    leaq	frame_sp(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB16_27
# %bb.22:                               # %next.2377
    movq	16(%r14), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	.LBB16_28
# %bb.23:                               # %next.2385
    cmpq	$0, 296(%rbx)
    je	.LBB16_28
# %bb.24:                               # %next.2389
    movq	%r15, 32(%rsp)
    leaq	frame_ir_kill_result(%rip), %r8
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    xorl	%r9d, %r9d
    callq	frame_write
    jmp	.LBB16_28
.LBB16_27:
    xorl	%eax, %eax
.LBB16_28:                              # %common.ret
    .seh_startepilogue
    addq	$56, %rsp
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
.LBB16_29:                              # %bb.after_bracket
    cmpq	$8, %r13
    je	.LBB16_35
# %bb.30:                               # %bb.after_bracket
    cmpq	$10, %r13
    jne	.LBB16_28
# %bb.31:                               # %next.2521
    movq	64(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB16_28
# %bb.32:                               # %next.2529
    movq	72(%r14), %rax
    xorl	%ecx, %ecx
    cmpb	$35, (%rax)
    sete	%cl
    addq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB16_44
# %bb.33:                               # %next.2538
    movq	%r12, %rbp
    subq	(%rsi), %rbp
    movq	$-1, %rax
    jb	.LBB16_28
# %bb.34:                               # %next.2545
    xorl	%ecx, %ecx
    jmp	.LBB16_36
.LBB16_35:
    xorl	%ecx, %ecx
    movq	%r12, %rbp
.LBB16_36:                              # %bb.access
    movl	%r12d, %edx
    orl	%ebp, %edx
    testb	$15, %dl
    jne	.LBB16_28
# %bb.37:                               # %bb.access
    movl	%ecx, %edx
    andl	$7, %edx
    jne	.LBB16_28
# %bb.38:                               # %bb.access
    movq	%r12, %r13
    subq	%rcx, %r13
    jbe	.LBB16_28
# %bb.39:                               # %next.2566
    cmpq	$16, %r13
    jb	.LBB16_28
# %bb.40:                               # %next.2573
    movq	8(%r14), %rdx
    movq	%r15, 48(%rsp)
    movq	%rsi, 40(%rsp)
    movq	%rbx, 32(%rsp)
    movl	$2, %r9d
    movq	%rdi, %rcx
    movq	%r13, %r8
    callq	risc_frame_slot
    cmpq	$1, %rax
    jne	.LBB16_44
# %bb.41:                               # %next.2593
    addq	$-8, %r13
    movq	24(%r14), %rdx
    movq	%r15, 48(%rsp)
    movq	%rsi, 40(%rsp)
    movq	%rbx, 32(%rsp)
    movl	$2, %r9d
    movq	%rdi, %rcx
    movq	%r13, %r8
    callq	risc_frame_slot
    cmpq	$1, %rax
    movq	$-1, %rax
    jne	.LBB16_28
# %bb.42:                               # %next.2615
    movl	$1, %eax
    cmpq	%rbp, %r12
    je	.LBB16_28
# %bb.43:                               # %next.2620
    movq	%rbp, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%r12, %r9
    callq	frame_release
    jmp	.LBB16_28
.LBB16_44:
    movq	$-1, %rax
    jmp	.LBB16_28
.LBB16_45:
    movq	%r12, %rbp
    movq	$-1, %rax
    jmp	.LBB16_36
    .seh_endproc
                                        # -- End function
    .def	arm_stack_offset;
    .scl	2;
    .type	32;
    .endef
    .globl	arm_stack_offset                # -- Begin function arm_stack_offset
    .p2align	4
arm_stack_offset:                       # @arm_stack_offset
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpb	$35, (%rcx)
    sete	%al
    addq	%rax, %rcx
    jmp	asmx_literal                    # TAILCALL
                                        # -- End function
    .def	asmx_lift_stack;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lift_stack                 # -- Begin function asmx_lift_stack
    .p2align	4
asmx_lift_stack:                        # @asmx_lift_stack
.seh_proc asmx_lift_stack
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$48, %rsp
    .seh_stackalloc 48
    .seh_endprologue
    movq	104(%rsp), %rax
    movq	96(%rsp), %rsi
    cmpq	$1, %r9
    jne	.LBB18_3
# %bb.1:                                # %next.2661
    movq	%rax, 32(%rsp)
    movq	%rsi, %r9
    callq	x86_frame_instruction
    cmpq	$1, %rax
    jne	.LBB18_5
# %bb.2:                                # %next.2676
    movq	$0, 40(%rsi)
    jmp	.LBB18_4
.LBB18_3:                               # %bb.risc
    movq	%rax, 40(%rsp)
    movq	%rsi, 32(%rsp)
    callq	risc_frame_instruction
    cmpq	$1, %rax
    jne	.LBB18_5
.LBB18_4:                               # %bb.used
    movb	$1, 48(%rsi)
    movl	$1, %eax
.LBB18_5:                               # %bb.done
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	frame_call                      # @frame_call
frame_call:
    .asciz	"call"

    .globl	frame_callq                     # @frame_callq
frame_callq:
    .asciz	"callq"

    .globl	frame_bl                        # @frame_bl
frame_bl:
    .asciz	"bl"

    .globl	frame_blr                       # @frame_blr
frame_blr:
    .asciz	"blr"

    .globl	frame_jalr                      # @frame_jalr
frame_jalr:
    .asciz	"jalr"

    .globl	frame_jmp                       # @frame_jmp
frame_jmp:
    .asciz	"jmp"

    .globl	frame_jmpq                      # @frame_jmpq
frame_jmpq:
    .asciz	"jmpq"

    .globl	frame_b                         # @frame_b
frame_b:
    .asciz	"b"

    .globl	frame_br                        # @frame_br
frame_br:
    .asciz	"br"

    .globl	frame_j                         # @frame_j
frame_j:
    .asciz	"j"

    .globl	frame_jr                        # @frame_jr
frame_jr:
    .asciz	"jr"

    .globl	frame_tail                      # @frame_tail
frame_tail:
    .asciz	"tail"

    .globl	frame_push                      # @frame_push
frame_push:
    .asciz	"pushq"

    .globl	frame_pop                       # @frame_pop
frame_pop:
    .asciz	"popq"

    .globl	frame_subq                      # @frame_subq
frame_subq:
    .asciz	"subq"

    .globl	frame_addq                      # @frame_addq
frame_addq:
    .asciz	"addq"

    .globl	frame_movq                      # @frame_movq
frame_movq:
    .asciz	"movq"

    .globl	frame_sub                       # @frame_sub
frame_sub:
    .asciz	"sub"

    .globl	frame_add                       # @frame_add
frame_add:
    .asciz	"add"

    .globl	frame_addi                      # @frame_addi
frame_addi:
    .asciz	"addi"

    .globl	frame_str                       # @frame_str
frame_str:
    .asciz	"str"

    .globl	frame_ldr                       # @frame_ldr
frame_ldr:
    .asciz	"ldr"

    .globl	frame_stp                       # @frame_stp
frame_stp:
    .asciz	"stp"

    .globl	frame_ldp                       # @frame_ldp
frame_ldp:
    .asciz	"ldp"

    .globl	frame_mov                       # @frame_mov
frame_mov:
    .asciz	"mov"

    .globl	frame_x29                       # @frame_x29
frame_x29:
    .asciz	"x29"

    .globl	frame_sd                        # @frame_sd
frame_sd:
    .asciz	"sd"

    .globl	frame_ld                        # @frame_ld
frame_ld:
    .asciz	"ld"

    .globl	frame_rsp                       # @frame_rsp
frame_rsp:
    .asciz	"%rsp"

    .globl	frame_sp                        # @frame_sp
frame_sp:
    .asciz	"sp"

    .globl	frame_x2                        # @frame_x2
frame_x2:
    .asciz	"x2"

    .globl	frame_ra                        # @frame_ra
frame_ra:
    .asciz	"ra"

    .globl	frame_x1                        # @frame_x1
frame_x1:
    .asciz	"x1"

    .globl	frame_x30                       # @frame_x30
frame_x30:
    .asciz	"x30"

    .globl	frame_rax                       # @frame_rax
frame_rax:
    .asciz	"rax"

    .globl	frame_ir_call                   # @frame_ir_call
frame_ir_call:
    .asciz	"    call #b, #s"

    .globl	frame_ir_call_void              # @frame_ir_call_void
frame_ir_call_void:
    .asciz	"    call_void #s"

    .globl	frame_ir_icall                  # @frame_ir_icall
frame_ir_icall:
    .asciz	"    .asmx_icall #b, #s, #c"

    .globl	frame_ir_icall_void             # @frame_ir_icall_void
frame_ir_icall_void:
    .asciz	"    .asmx_icall_void #s, #c"

    .globl	frame_ir_tail_return            # @frame_ir_tail_return
frame_ir_tail_return:
    .asciz	"\n    ret #s\n"

    .globl	frame_ir_tail_void              # @frame_ir_tail_void
frame_ir_tail_void:
    .asciz	"\n    ret\n"

    .globl	frame_ir_parameter              # @frame_ir_parameter
frame_ir_parameter:
    .asciz	", #s"

    .globl	frame_ir_store                  # @frame_ir_store
frame_ir_store:
    .asciz	"    mov __asmx_stack_#0, #s\n"

    .globl	frame_ir_load                   # @frame_ir_load
frame_ir_load:
    .asciz	"    mov #s, __asmx_stack_#0\n"

    .globl	frame_ir_push                   # @frame_ir_push
frame_ir_push:
    .asciz	"    .asmx_stack_copy __asmx_stack_#0, #s\n"

    .globl	frame_ir_pop                    # @frame_ir_pop
frame_ir_pop:
    .asciz	"    .asmx_stack_copy #s, __asmx_stack_#0\n"

    .globl	frame_ir_kill                   # @frame_ir_kill
frame_ir_kill:
    .asciz	"    .asmx_kill __asmx_stack_#0\n"

    .globl	frame_ir_kill_result            # @frame_ir_kill_result
frame_ir_kill_result:
    .asciz	"    .asmx_kill #s\n"

    .globl	frame_ir_signed                 # @frame_ir_signed
frame_ir_signed:
    .asciz	"    mov32s #s, #s\n"

    .globl	frame_ir_fp_copy                # @frame_ir_fp_copy
frame_ir_fp_copy:
    .asciz	"    mov #s, __asmx_call_result\n"

    .globl	frame_ir_fp_temp                # @frame_ir_fp_temp
frame_ir_fp_temp:
    .asciz	"__asmx_call_result"

    .globl	frame_ir_vector_temp            # @frame_ir_vector_temp
frame_ir_vector_temp:
    .asciz	"__asmx_call_vector"

    .globl	frame_ir_vector_copy            # @frame_ir_vector_copy
frame_ir_vector_copy:
    .asciz	"    mov __asmx_v_#s_#0, __asmx_v___asmx_call_vector_#0\n"

    .globl	frame_arm_fp_upper              # @frame_arm_fp_upper
frame_arm_fp_upper:
    .asciz	"    .asmx_kill __asmx_v_#s_1\n"

    .globl	frame_ir_rv_unbox               # @frame_ir_rv_unbox
frame_ir_rv_unbox:
    .asciz	"    lshr __asmx_call_top, #b, 32\n    eq __asmx_call_boxed, __asmx_call_top, 0xffffffff\n    select __asmx_call_fp_#0, __asmx_call_boxed, #b, 0x7fc00000\n"

    .globl	frame_ir_rv_argument            # @frame_ir_rv_argument
frame_ir_rv_argument:
    .asciz	", __asmx_call_fp_#0"

    .globl	frame_x86_fp_clobbers           # @frame_x86_fp_clobbers
frame_x86_fp_clobbers:
    .asciz	"    .asmx_kill #s_f32\n    .asmx_kill #s_mid\n    .asmx_kill #s_lo\n    .asmx_kill __asmx_v_#s_1\n    .asmx_kill __asmx_v_#s_2\n    .asmx_kill __asmx_v_#s_3\n"

    .globl	frame_arm_fp_clobbers           # @frame_arm_fp_clobbers
frame_arm_fp_clobbers:
    .asciz	"    .asmx_kill v0\n    .asmx_kill v1\n    .asmx_kill v2\n    .asmx_kill v3\n    .asmx_kill v4\n    .asmx_kill v5\n    .asmx_kill v6\n    .asmx_kill v7\n    .asmx_kill v16\n    .asmx_kill v17\n    .asmx_kill v18\n    .asmx_kill v19\n    .asmx_kill v20\n    .asmx_kill v21\n    .asmx_kill v22\n    .asmx_kill v23\n    .asmx_kill v24\n    .asmx_kill v25\n    .asmx_kill v26\n    .asmx_kill v27\n    .asmx_kill v28\n    .asmx_kill v29\n    .asmx_kill v30\n    .asmx_kill v31\n"

    .globl	frame_rv_fp_clobbers            # @frame_rv_fp_clobbers
frame_rv_fp_clobbers:
    .asciz	"    .asmx_kill freg0\n    .asmx_kill freg1\n    .asmx_kill freg2\n    .asmx_kill freg3\n    .asmx_kill freg4\n    .asmx_kill freg5\n    .asmx_kill freg6\n    .asmx_kill freg7\n    .asmx_kill freg10\n    .asmx_kill freg11\n    .asmx_kill freg12\n    .asmx_kill freg13\n    .asmx_kill freg14\n    .asmx_kill freg15\n    .asmx_kill freg16\n    .asmx_kill freg17\n    .asmx_kill freg28\n    .asmx_kill freg29\n    .asmx_kill freg30\n    .asmx_kill freg31\n"

    .globl	frame_x86_clobbers              # @frame_x86_clobbers
frame_x86_clobbers:
    .asciz	"\n    .asmx_kill rcx\n    .asmx_kill rdx\n    .asmx_kill rdi\n    .asmx_kill rsi\n    .asmx_kill r8\n    .asmx_kill r9\n    .asmx_kill r10\n    .asmx_kill r11\n"

    .globl	frame_arm_clobbers              # @frame_arm_clobbers
frame_arm_clobbers:
    .asciz	"\n    .asmx_kill x1\n    .asmx_kill x2\n    .asmx_kill x3\n    .asmx_kill x4\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x8\n    .asmx_kill x9\n    .asmx_kill x10\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill __asmx_a64_n\n    .asmx_kill __asmx_a64_z\n    .asmx_kill __asmx_a64_c\n    .asmx_kill __asmx_a64_v\n\n"

    .globl	frame_rv_clobbers               # @frame_rv_clobbers
frame_rv_clobbers:
    .asciz	"\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill x28\n    .asmx_kill x29\n    .asmx_kill x30\n    .asmx_kill x31\n"

