    .att_syntax
    .file	"<stdin>"
    .text
    .globl	stream_open                     # -- Begin function stream_open
    .type	stream_open,@function
stream_open:                            # @stream_open
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movl	%edi, %ebx
    movl	$4120, %edi                     # imm = 0x1018
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB0_2
# %bb.1:                                # %next.4
    movl	%ebx, (%rax)
.LBB0_2:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	stream_open, .-stream_open
    .cfi_endproc
                                        # -- End function
    .globl	stream_own                      # -- Begin function stream_own
    .type	stream_own,@function
stream_own:                             # @stream_own
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    subq	$16, %rsp
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    je	.LBB1_1
.LBB1_4:                                # %common.ret
    xorl	%eax, %eax
    jmp	.LBB1_5
.LBB1_1:                                # %next.16
    movl	$4120, %edi                     # imm = 0x1018
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB1_3
# %bb.2:                                # %stream_open.exit
    movl	%ebx, (%rax)
.LBB1_5:                                # %common.ret
    addq	$16, %rsp
    .cfi_def_cfa_offset 16
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB1_3:                                # %next.21
    .cfi_def_cfa_offset 32
    movq	$0, (%rsp)
    movl	$2, %edi
    movq	%rbx, %rsi
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    jmp	.LBB1_4
    .size	stream_own, .-stream_own
    .cfi_endproc
                                        # -- End function
    .globl	fdopen                          # -- Begin function fdopen
    .type	fdopen,@function
fdopen:                                 # @fdopen
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movl	%edi, %ebx
    movl	$4120, %edi                     # imm = 0x1018
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB2_2
# %bb.1:                                # %next.4.i
    movl	%ebx, (%rax)
.LBB2_2:                                # %stream_open.exit
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	fdopen, .-fdopen
    .cfi_endproc
                                        # -- End function
    .globl	fopen                           # -- Begin function fopen
    .type	fopen,@function
fopen:                                  # @fopen
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %rbx
    cmpb	$119, (%rsi)
    movl	$524865, %eax                   # imm = 0x80241
    movl	$524288, %r14d                  # imm = 0x80000
    cmoveq	%rax, %r14
    .p2align	4
.LBB3_1:                                # %bb.again
                                        # =>This Inner Loop Header: Depth=1
    movq	$0, (%rsp)
    movl	$6, %edi
    movl	$438, %r8d                      # imm = 0x1B6
    movq	$-100, %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB3_1
# %bb.2:                                # %next.62
    movq	%rax, %rbx
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    je	.LBB3_3
.LBB3_6:                                # %stream_own.exit
    xorl	%eax, %eax
    jmp	.LBB3_7
.LBB3_3:                                # %next.16.i
    movl	$4120, %edi                     # imm = 0x1018
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB3_5
# %bb.4:                                # %stream_open.exit.i
    movl	%ebx, (%rax)
.LBB3_7:                                # %stream_own.exit
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.LBB3_5:                                # %next.21.i
    .cfi_def_cfa_offset 32
    movq	$0, (%rsp)
    movl	$2, %edi
    movq	%rbx, %rsi
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    jmp	.LBB3_6
    .size	fopen, .-fopen
    .cfi_endproc
                                        # -- End function
    .globl	tmpfile                         # -- Begin function tmpfile
    .type	tmpfile,@function
tmpfile:                                # @tmpfile
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	$0, (%rsp)
    movq	stream_temp_name@GOTPCREL(%rip), %rsi
    xorl	%ebx, %ebx
    movl	$15, %edi
    movl	$1, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    jne	.LBB4_4
# %bb.1:                                # %next.16.i
    movl	$4120, %edi                     # imm = 0x1018
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB4_3
# %bb.2:                                # %stream_open.exit.i
    movq	%rax, %rbx
    movl	%r14d, (%rax)
    jmp	.LBB4_4
.LBB4_3:                                # %next.21.i
    movq	$0, (%rsp)
    xorl	%ebx, %ebx
    movl	$2, %edi
    movq	%r14, %rsi
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
.LBB4_4:                                # %stream_own.exit
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
    .size	tmpfile, .-tmpfile
    .cfi_endproc
                                        # -- End function
    .globl	fileno                          # -- Begin function fileno
    .type	fileno,@function
fileno:                                 # @fileno
# %bb.0:                                # %entry
    movl	(%rdi), %eax
    retq
    .size	fileno, .-fileno
                                        # -- End function
    .globl	ferror                          # -- Begin function ferror
    .type	ferror,@function
ferror:                                 # @ferror
# %bb.0:                                # %entry
    movl	4(%rdi), %eax
    retq
    .size	ferror, .-ferror
                                        # -- End function
    .globl	fclose                          # -- Begin function fclose
    .type	fclose,@function
fclose:                                 # @fclose
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    subq	$16, %rsp
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %rbp, -16
    movq	%rdi, %rbx
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %esi
    movq	$0, (%rsp)
    xorl	%r14d, %r14d
    movl	$2, %edi
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    movl	%eax, %ebp
    movq	%rbx, %rdi
    callq	free@PLT
    negl	%ebp
    sbbl	%r14d, %r14d
    movl	%r14d, %eax
    addq	$16, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
    .size	fclose, .-fclose
    .cfi_endproc
                                        # -- End function
    .globl	fflush                          # -- Begin function fflush
    .type	fflush,@function
fflush:                                 # @fflush
# %bb.0:                                # %entry
    xorl	%eax, %eax
    retq
    .size	fflush, .-fflush
                                        # -- End function
    .globl	fseek                           # -- Begin function fseek
    .type	fseek,@function
fseek:                                  # @fseek
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    subq	$16, %rsp
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -16
    movl	%edx, %eax
    movq	%rsi, %rdx
    movq	%rdi, %rbx
    movl	%eax, %ecx
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %esi
    cmpl	$1, %eax
    jne	.LBB9_2
# %bb.1:                                # %next.124
    addq	8(%rbx), %rdx
    subq	16(%rbx), %rdx
.LBB9_2:                                # %bb.seek
    movq	$0, (%rsp)
    movl	$3, %edi
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    movl	%eax, %ecx
    movl	$-1, %eax
    testl	%ecx, %ecx
    jne	.LBB9_4
# %bb.3:                                # %next.150
    pxor	%xmm0, %xmm0
    movdqu	%xmm0, 8(%rbx)
    xorl	%eax, %eax
.LBB9_4:                                # %common.ret
    addq	$16, %rsp
    .cfi_def_cfa_offset 16
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	fseek, .-fseek
    .cfi_endproc
                                        # -- End function
    .globl	ftell                           # -- Begin function ftell
    .type	ftell,@function
ftell:                                  # @ftell
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %rbx
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %esi
    movq	$0, (%rsp)
    movl	$3, %edi
    movl	$1, %ecx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    movl	%eax, %ecx
    movq	$-1, %rax
    testl	%ecx, %ecx
    jne	.LBB10_2
# %bb.1:                                # %next.173
    addq	8(%rbx), %r14
    subq	16(%rbx), %r14
    movq	%r14, %rax
.LBB10_2:                               # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
    .size	ftell, .-ftell
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function stream_refill
.LCPI11_0:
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
    .globl	stream_refill
    .type	stream_refill,@function
stream_refill:                          # @stream_refill
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    subq	$16, %rsp
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %rbx
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %r14d
    leaq	24(%rdi), %r15
    .p2align	4
.LBB11_1:                               # %bb.retry
                                        # =>This Inner Loop Header: Depth=1
    movq	$0, (%rsp)
    movl	$4096, %ecx                     # imm = 0x1000
    xorl	%edi, %edi
    movq	%r14, %rsi
    movq	%r15, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB11_1
# %bb.2:                                # %next.205
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    je	.LBB11_3
# %bb.4:                                # %bb.failed
    movl	%eax, 4(%rbx)
    xorl	%eax, %eax
    jmp	.LBB11_5
.LBB11_3:                               # %next.210
    movq	%r14, %rax
    movd	%eax, %xmm0
    movq	%r14, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI11_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    pslldq	$8, %xmm0                       # xmm0 = zero,zero,zero,zero,zero,zero,zero,zero,xmm0[0,1,2,3,4,5,6,7]
    movdqu	%xmm0, 8(%rbx)
.LBB11_5:                               # %common.ret
    addq	$16, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
    .size	stream_refill, .-stream_refill
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function stream_next
.LCPI12_0:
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
.LCPI12_1:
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
.LCPI12_2:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI12_3:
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
    .byte	255                             # 0xff
.LCPI12_4:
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
    .globl	stream_next
    .type	stream_next,@function
stream_next:                            # @stream_next
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    subq	$16, %rsp
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %rbx
    movq	8(%rdi), %rcx
    cmpq	16(%rdi), %rcx
    jae	.LBB12_2
# %bb.1:                                # %entry.bb.read_crit_edge
    leaq	24(%rbx), %r14
.LBB12_10:                              # %bb.read
    movzbl	(%r14,%rcx), %eax
    incq	%rcx
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI12_1(%rip), %xmm3          # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI12_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI12_2(%rip), %xmm0          # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI12_3(%rip), %xmm1          # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rcx
    pand	.LCPI12_4(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8(%rbx)
    jmp	.LBB12_8
.LBB12_2:                               # %next.231
    movd	(%rbx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %r15d
    leaq	24(%rbx), %r14
    .p2align	4
.LBB12_3:                               # %bb.retry.i
                                        # =>This Inner Loop Header: Depth=1
    movq	$0, (%rsp)
    movl	$4096, %ecx                     # imm = 0x1000
    xorl	%edi, %edi
    movq	%r15, %rsi
    movq	%r14, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB12_3
# %bb.4:                                # %next.205.i
    movq	%rax, %r15
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    je	.LBB12_6
# %bb.5:                                # %stream_refill.exit.thread
    movl	%eax, 4(%rbx)
.LBB12_7:
    movq	$-1, %rax
.LBB12_8:                               # %common.ret
    addq	$16, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.LBB12_6:                               # %stream_refill.exit
    .cfi_def_cfa_offset 48
    movq	%r15, %rax
    movd	%eax, %xmm0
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
    movapd	.LCPI12_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    pslldq	$8, %xmm0                       # xmm0 = zero,zero,zero,zero,zero,zero,zero,zero,xmm0[0,1,2,3,4,5,6,7]
    movdqu	%xmm0, 8(%rbx)
    testq	%r15, %r15
    je	.LBB12_7
# %bb.9:
    xorl	%ecx, %ecx
    jmp	.LBB12_10
    .size	stream_next, .-stream_next
    .cfi_endproc
                                        # -- End function
    .globl	stream_items                    # -- Begin function stream_items
    .type	stream_items,@function
stream_items:                           # @stream_items
# %bb.0:                                # %entry
    cmpq	$1, %rsi
    jne	.LBB13_2
# %bb.1:
    movq	%rdi, %rax
    retq
.LBB13_2:                               # %next.255
    cmpq	%rsi, %rdi
    jae	.LBB13_4
# %bb.3:
    xorl	%eax, %eax
    retq
.LBB13_4:                               # %bb.grow.preheader
    movq	%rdi, %rax
    shrq	%rax
    movl	$1, %ecx
    cmpq	%rax, %rsi
    ja	.LBB13_7
    .p2align	4
.LBB13_5:                               # %next.268
                                        # =>This Inner Loop Header: Depth=1
    addq	%rsi, %rsi
    addq	%rcx, %rcx
    cmpq	%rax, %rsi
    jbe	.LBB13_5
.LBB13_7:                               # %bb.step.preheader
    xorl	%edx, %edx
    xorl	%eax, %eax
    .p2align	4
.LBB13_8:                               # %bb.step
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%rsi, %rdi
    movq	%rcx, %r8
    cmovbq	%rdx, %r8
    movq	%rsi, %r9
    cmovbq	%rdx, %r9
    orq	%r8, %rax
    subq	%r9, %rdi
    shrq	%rsi
    shrq	%rcx
    jne	.LBB13_8
# %bb.9:                                # %common.ret
    retq
    .size	stream_items, .-stream_items
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function fread
.LCPI14_0:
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
.LCPI14_1:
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
.LCPI14_2:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI14_3:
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
    .byte	255                             # 0xff
.LCPI14_4:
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
    .globl	fread
    .type	fread,@function
fread:                                  # @fread
    .cfi_startproc
# %bb.0:                                # %entry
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r15
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	%rsi, %rdi
    movq	%rdx, %rsi
    callq	asmx_size_product@PLT
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    je	.LBB14_9
# %bb.1:                                # %bb.next.preheader
    movq	%rbx, 16(%rsp)                  # 8-byte Spill
    movq	%r14, 8(%rsp)                   # 8-byte Spill
    leaq	24(%r15), %rbp
    movq	8(%r15), %r14
    xorl	%r13d, %r13d
    movq	24(%rsp), %rbx                  # 8-byte Reload
    jmp	.LBB14_3
    .p2align	4
.LBB14_2:                               # %bb.copy
                                        #   in Loop: Header=BB14_3 Depth=1
    movq	%rbx, %rax
    subq	%r13, %rax
    subq	%r14, %r12
    cmpq	%rax, %r12
    cmovaeq	%rax, %r12
    leaq	(%rbp,%r14), %rsi
    movq	32(%rsp), %rax                  # 8-byte Reload
    leaq	(%rax,%r13), %rdi
    movq	%r12, %rdx
    callq	memcpy@PLT
    addq	%r12, %r14
    movq	%r14, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	.LCPI14_1(%rip), %xmm3          # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI14_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%r14, %rax
    shrq	$40, %rax
    movdqa	.LCPI14_2(%rip), %xmm2          # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm0
    movd	%eax, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%r14, %rax
    shrq	$48, %rax
    movdqa	.LCPI14_3(%rip), %xmm1          # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%eax, %xmm0
    psllq	$48, %xmm0
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    pand	.LCPI14_4(%rip), %xmm1
    shrq	$56, %r14
    movd	%r14d, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8(%r15)
    addq	%r12, %r13
    movq	%xmm0, %r14
    cmpq	%rbx, %r13
    jae	.LBB14_10
.LBB14_3:                               # %bb.next
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB14_5 Depth 2
    movq	16(%r15), %r12
    cmpq	%r12, %r14
    jb	.LBB14_2
# %bb.4:                                # %next.313
                                        #   in Loop: Header=BB14_3 Depth=1
    movd	(%r15), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %r14d
    .p2align	4
.LBB14_5:                               # %bb.retry.i
                                        #   Parent Loop BB14_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$4096, %ecx                     # imm = 0x1000
    xorl	%edi, %edi
    movq	%r14, %rsi
    movq	%rbp, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB14_5
# %bb.6:                                # %next.205.i
                                        #   in Loop: Header=BB14_3 Depth=1
    movq	%rax, %r12
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    jne	.LBB14_11
# %bb.7:                                # %stream_refill.exit
                                        #   in Loop: Header=BB14_3 Depth=1
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI14_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    pslldq	$8, %xmm0                       # xmm0 = zero,zero,zero,zero,zero,zero,zero,zero,xmm0[0,1,2,3,4,5,6,7]
    movdqu	%xmm0, 8(%r15)
    testq	%r12, %r12
    je	.LBB14_12
# %bb.8:                                #   in Loop: Header=BB14_3 Depth=1
    xorl	%r14d, %r14d
    jmp	.LBB14_2
.LBB14_10:
    movq	8(%rsp), %rax                   # 8-byte Reload
    jmp	.LBB14_20
.LBB14_11:                              # %stream_refill.exit.thread
    movl	%eax, 4(%r15)
.LBB14_12:                              # %bb.partial
    movq	16(%rsp), %r8                   # 8-byte Reload
    cmpq	$1, %r8
    je	.LBB14_15
# %bb.13:                               # %next.255.i
    cmpq	%r8, %r13
    jae	.LBB14_16
.LBB14_9:
    xorl	%eax, %eax
.LBB14_20:                              # %common.ret
    addq	$40, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB14_15:
    .cfi_def_cfa_offset 96
    movq	%r13, %rax
    jmp	.LBB14_20
.LBB14_16:                              # %bb.grow.preheader.i
    movq	%r13, %rcx
    shrq	%rcx
    movl	$1, %edi
    cmpq	%r8, %rcx
    jb	.LBB14_18
    .p2align	4
.LBB14_17:                              # %next.268.i
                                        # =>This Inner Loop Header: Depth=1
    addq	%r8, %r8
    addq	%rdi, %rdi
    cmpq	%rcx, %r8
    jbe	.LBB14_17
.LBB14_18:                              # %bb.step.i.preheader
    xorl	%ecx, %ecx
    xorl	%eax, %eax
    .p2align	4
.LBB14_19:                              # %bb.step.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%r8, %r13
    movq	%rdi, %rdx
    cmovbq	%rcx, %rdx
    movq	%r8, %rsi
    cmovbq	%rcx, %rsi
    orq	%rdx, %rax
    subq	%rsi, %r13
    shrq	%r8
    shrq	%rdi
    jne	.LBB14_19
    jmp	.LBB14_20
    .size	fread, .-fread
    .cfi_endproc
                                        # -- End function
    .globl	stream_write                    # -- Begin function stream_write
    .type	stream_write,@function
stream_write:                           # @stream_write
    .cfi_startproc
# %bb.0:                                # %entry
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
    testq	%rdx, %rdx
    je	.LBB15_1
# %bb.4:                                # %bb.next.outer.split.preheader
    movq	%rdx, %r14
    movq	%rsi, %r15
    movl	%edi, %r12d
    xorl	%ebx, %ebx
    movq	%rdx, %r13
    .p2align	4
.LBB15_5:                               # %bb.next.outer.split
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB15_6 Depth 2
    leaq	(%rbx,%r15), %rbp
    .p2align	4
.LBB15_6:                               # %bb.next
                                        #   Parent Loop BB15_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movq	%r12, %rsi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB15_6
# %bb.7:                                # %next.396
                                        #   in Loop: Header=BB15_5 Depth=1
    movq	%rax, %rdi
    movq	%rax, %r13
    callq	asmx_linux_errno@PLT
    testq	%r13, %r13
    je	.LBB15_9
# %bb.8:                                # %next.396
                                        #   in Loop: Header=BB15_5 Depth=1
    testl	%eax, %eax
    jne	.LBB15_9
# %bb.2:                                # %bb.next.outer
                                        #   in Loop: Header=BB15_5 Depth=1
    addq	%r13, %rbx
    movq	%r14, %r13
    subq	%rbx, %r13
    jne	.LBB15_5
# %bb.3:
    movq	%r14, %rbx
    jmp	.LBB15_9
.LBB15_1:
    xorl	%ebx, %ebx
.LBB15_9:                               # %bb.done
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
    .size	stream_write, .-stream_write
    .cfi_endproc
                                        # -- End function
    .globl	fwrite                          # -- Begin function fwrite
    .type	fwrite,@function
fwrite:                                 # @fwrite
    .cfi_startproc
# %bb.0:                                # %entry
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r12
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	%rsi, %rdi
    movq	%rdx, %rsi
    callq	asmx_size_product@PLT
    testq	%rax, %rax
    je	.LBB16_8
# %bb.1:                                # %next.419
    movq	%rax, %r15
    movq	%r14, 8(%rsp)                   # 8-byte Spill
    movq	%rbx, 24(%rsp)                  # 8-byte Spill
    movq	%r12, 16(%rsp)                  # 8-byte Spill
    movl	(%r12), %ebp
    xorl	%r12d, %r12d
    movq	%rax, %r13
    .p2align	4
.LBB16_2:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB16_3 Depth 2
    movq	32(%rsp), %rax                  # 8-byte Reload
    leaq	(%r12,%rax), %rbx
    .p2align	4
.LBB16_3:                               # %bb.next.i
                                        #   Parent Loop BB16_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movq	%rbp, %rsi
    movq	%rbx, %rdx
    movq	%r13, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB16_3
# %bb.4:                                # %next.396.i
                                        #   in Loop: Header=BB16_2 Depth=1
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testq	%r14, %r14
    je	.LBB16_9
# %bb.5:                                # %next.396.i
                                        #   in Loop: Header=BB16_2 Depth=1
    testl	%eax, %eax
    jne	.LBB16_9
# %bb.6:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB16_2 Depth=1
    addq	%r14, %r12
    movq	%r15, %r13
    subq	%r12, %r13
    jne	.LBB16_2
# %bb.7:
    movq	8(%rsp), %rax                   # 8-byte Reload
    jmp	.LBB16_18
.LBB16_9:                               # %stream_write.exit
    cmpq	%r15, %r12
    movq	8(%rsp), %rax                   # 8-byte Reload
    je	.LBB16_18
# %bb.10:                               # %bb.partial
    movq	16(%rsp), %rax                  # 8-byte Reload
    movl	$1, 4(%rax)
    movq	24(%rsp), %rdi                  # 8-byte Reload
    cmpq	$1, %rdi
    je	.LBB16_13
# %bb.11:                               # %next.255.i
    cmpq	%rdi, %r12
    jae	.LBB16_14
.LBB16_8:
    xorl	%eax, %eax
.LBB16_18:                              # %common.ret
    addq	$40, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB16_13:
    .cfi_def_cfa_offset 96
    movq	%r12, %rax
    jmp	.LBB16_18
.LBB16_14:                              # %bb.grow.preheader.i
    movq	%r12, %rcx
    shrq	%rcx
    movl	$1, %r8d
    cmpq	%rdi, %rcx
    jb	.LBB16_16
    .p2align	4
.LBB16_15:                              # %next.268.i
                                        # =>This Inner Loop Header: Depth=1
    addq	%rdi, %rdi
    addq	%r8, %r8
    cmpq	%rcx, %rdi
    jbe	.LBB16_15
.LBB16_16:                              # %bb.step.i.preheader
    xorl	%ecx, %ecx
    xorl	%eax, %eax
    .p2align	4
.LBB16_17:                              # %bb.step.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%rdi, %r12
    movq	%r8, %rdx
    cmovbq	%rcx, %rdx
    movq	%rdi, %rsi
    cmovbq	%rcx, %rsi
    orq	%rdx, %rax
    subq	%rsi, %r12
    shrq	%rdi
    shrq	%r8
    jne	.LBB16_17
    jmp	.LBB16_18
    .size	fwrite, .-fwrite
    .cfi_endproc
                                        # -- End function
    .globl	fputs                           # -- Begin function fputs
    .type	fputs,@function
fputs:                                  # @fputs
    .cfi_startproc
# %bb.0:                                # %entry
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rsi, %r14
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    callq	strlen@PLT
    movq	%rax, %rbx
    movl	$1, %edi
    movq	%rax, %rsi
    callq	asmx_size_product@PLT
    testq	%rax, %rax
    je	.LBB17_1
# %bb.4:                                # %next.419.i
    movq	%rax, %r12
    movq	%rbx, 16(%rsp)                  # 8-byte Spill
    movq	%rbx, 8(%rsp)                   # 8-byte Spill
    movq	%r14, 24(%rsp)                  # 8-byte Spill
    movl	(%r14), %r13d
    xorl	%r15d, %r15d
    movq	%rax, %rbp
    .p2align	4
.LBB17_5:                               # %bb.next.outer.split.i.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB17_6 Depth 2
    movq	32(%rsp), %rax                  # 8-byte Reload
    leaq	(%r15,%rax), %rbx
    .p2align	4
.LBB17_6:                               # %bb.next.i.i
                                        #   Parent Loop BB17_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movq	%r13, %rsi
    movq	%rbx, %rdx
    movq	%rbp, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB17_6
# %bb.7:                                # %next.396.i.i
                                        #   in Loop: Header=BB17_5 Depth=1
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testq	%r14, %r14
    je	.LBB17_9
# %bb.8:                                # %next.396.i.i
                                        #   in Loop: Header=BB17_5 Depth=1
    testl	%eax, %eax
    jne	.LBB17_9
# %bb.2:                                # %bb.next.outer.i.i
                                        #   in Loop: Header=BB17_5 Depth=1
    addq	%r14, %r15
    movq	%r12, %rbp
    subq	%r15, %rbp
    jne	.LBB17_5
# %bb.3:
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
    jmp	.LBB17_11
.LBB17_1:
    xorl	%ecx, %ecx
    jmp	.LBB17_11
.LBB17_9:                               # %stream_write.exit.i
    cmpq	%r12, %r15
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
    je	.LBB17_11
# %bb.10:                               # %bb.partial.i
    movq	24(%rsp), %rax                  # 8-byte Reload
    movl	$1, 4(%rax)
    movq	%r15, %rcx
.LBB17_11:                              # %fwrite.exit
    xorl	%eax, %eax
    cmpq	%rbx, %rcx
    setne	%al
    negl	%eax
    addq	$40, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
    .size	fputs, .-fputs
    .cfi_endproc
                                        # -- End function
    .globl	puts                            # -- Begin function puts
    .type	puts,@function
puts:                                   # @puts
    .cfi_startproc
# %bb.0:                                # %entry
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
    subq	$16, %rsp
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %r14
    callq	strlen@PLT
    movq	%rax, %rbx
    xorl	%r13d, %r13d
    testq	%rax, %rax
    je	.LBB18_7
# %bb.1:                                # %bb.next.outer.split.i.preheader
    movq	%rbx, %r15
    .p2align	4
.LBB18_3:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_4 Depth 2
    leaq	(%r14,%r13), %r12
    .p2align	4
.LBB18_4:                               # %bb.next.i
                                        #   Parent Loop BB18_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movl	$1, %esi
    movq	%r12, %rdx
    movq	%r15, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB18_4
# %bb.5:                                # %next.396.i
                                        #   in Loop: Header=BB18_3 Depth=1
    movq	%rax, %rdi
    movq	%rax, %r15
    callq	asmx_linux_errno@PLT
    testq	%r15, %r15
    je	.LBB18_7
# %bb.6:                                # %next.396.i
                                        #   in Loop: Header=BB18_3 Depth=1
    testl	%eax, %eax
    jne	.LBB18_7
# %bb.2:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB18_3 Depth=1
    addq	%r15, %r13
    movq	%rbx, %r15
    subq	%r13, %r15
    jne	.LBB18_3
    jmp	.LBB18_8
.LBB18_7:                               # %stream_write.exit
    cmpq	%rbx, %r13
    jne	.LBB18_17
.LBB18_8:                               # %bb.next.outer.split.i4.preheader
    movl	$1, %ebx
    xorl	%r15d, %r15d
    movq	stream_newline@GOTPCREL(%rip), %r12
    .p2align	4
.LBB18_10:                              # %bb.next.outer.split.i4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_11 Depth 2
    leaq	(%r15,%r12), %r14
    .p2align	4
.LBB18_11:                              # %bb.next.i8
                                        #   Parent Loop BB18_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movl	$1, %esi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB18_11
# %bb.12:                               # %next.396.i11
                                        #   in Loop: Header=BB18_10 Depth=1
    movq	%rax, %rdi
    movq	%rax, %rbx
    callq	asmx_linux_errno@PLT
    testq	%rbx, %rbx
    je	.LBB18_14
# %bb.13:                               # %next.396.i11
                                        #   in Loop: Header=BB18_10 Depth=1
    testl	%eax, %eax
    jne	.LBB18_14
# %bb.9:                                # %bb.next.outer.i16
                                        #   in Loop: Header=BB18_10 Depth=1
    addq	%rbx, %r15
    leaq	-1(%r15), %rbx
    negq	%rbx
    movq	%r15, %rax
    decq	%rax
    jne	.LBB18_10
    jmp	.LBB18_15
.LBB18_14:                              # %stream_write.exit21
    testq	%r15, %r15
    je	.LBB18_17
.LBB18_15:
    xorl	%eax, %eax
    jmp	.LBB18_16
.LBB18_17:                              # %bb.failed
    movl	$-1, %eax
.LBB18_16:                              # %common.ret
    addq	$16, %rsp
    .cfi_def_cfa_offset 48
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
    .size	puts, .-puts
    .cfi_endproc
                                        # -- End function
    .globl	perror                          # -- Begin function perror
    .type	perror,@function
perror:                                 # @perror
    .cfi_startproc
# %bb.0:                                # %entry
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
    callq	__errno_location@PLT
    movq	%rax, %rbx
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movl	$4, %edx
    movq	%rbx, %rdi
    xorl	%esi, %esi
    callq	asmx_elf_word@PLT
    movq	%rax, %rbx
    testq	%r14, %r14
    jne	.LBB19_2
# %bb.1:                                # %entry
    movq	stream_error_name@GOTPCREL(%rip), %r14
.LBB19_2:                               # %entry
    movq	%r14, %rdi
    callq	strlen@PLT
    testq	%rax, %rax
    je	.LBB19_9
# %bb.3:                                # %bb.next.outer.split.i.preheader
    movq	%rax, %r15
    xorl	%ebp, %ebp
    movq	%rax, %r12
    .p2align	4
.LBB19_5:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_6 Depth 2
    leaq	(%r14,%rbp), %r13
    .p2align	4
.LBB19_6:                               # %bb.next.i
                                        #   Parent Loop BB19_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movl	$2, %esi
    movq	%r13, %rdx
    movq	%r12, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB19_6
# %bb.7:                                # %next.396.i
                                        #   in Loop: Header=BB19_5 Depth=1
    movq	%rax, %rdi
    movq	%rax, %r12
    callq	asmx_linux_errno@PLT
    testq	%r12, %r12
    je	.LBB19_9
# %bb.8:                                # %next.396.i
                                        #   in Loop: Header=BB19_5 Depth=1
    testl	%eax, %eax
    jne	.LBB19_9
# %bb.4:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB19_5 Depth=1
    addq	%r12, %rbp
    movq	%r15, %r12
    subq	%rbp, %r12
    jne	.LBB19_5
.LBB19_9:                               # %bb.next.outer.split.i9.preheader
    movl	$8, %r14d
    xorl	%r12d, %r12d
    movq	stream_error_label@GOTPCREL(%rip), %r13
    .p2align	4
.LBB19_11:                              # %bb.next.outer.split.i9
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_12 Depth 2
    leaq	(%r12,%r13), %r15
    .p2align	4
.LBB19_12:                              # %bb.next.i13
                                        #   Parent Loop BB19_11 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movl	$2, %esi
    movq	%r15, %rdx
    movq	%r14, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB19_12
# %bb.13:                               # %next.396.i16
                                        #   in Loop: Header=BB19_11 Depth=1
    movq	%rax, %rdi
    movq	%rax, %r14
    callq	asmx_linux_errno@PLT
    testq	%r14, %r14
    je	.LBB19_15
# %bb.14:                               # %next.396.i16
                                        #   in Loop: Header=BB19_11 Depth=1
    testl	%eax, %eax
    jne	.LBB19_15
# %bb.10:                               # %bb.next.outer.i21
                                        #   in Loop: Header=BB19_11 Depth=1
    addq	%r14, %r12
    leaq	-8(%r12), %r14
    negq	%r14
    cmpq	$8, %r12
    jne	.LBB19_11
.LBB19_15:                              # %stream_write.exit26
    movq	stream_diagnostic@GOTPCREL(%rip), %r14
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	asmx_append_integer@PLT
    movq	%rax, %rbx
    movb	$10, (%rax)
    subq	%r14, %rbx
    incq	%rbx
    je	.LBB19_22
# %bb.16:                               # %bb.next.outer.split.i28.preheader
    xorl	%r13d, %r13d
    movq	%rbx, %r15
    .p2align	4
.LBB19_18:                              # %bb.next.outer.split.i28
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_19 Depth 2
    leaq	(%r14,%r13), %r12
    .p2align	4
.LBB19_19:                              # %bb.next.i32
                                        #   Parent Loop BB19_18 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$1, %edi
    movl	$2, %esi
    movq	%r12, %rdx
    movq	%r15, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB19_19
# %bb.20:                               # %next.396.i35
                                        #   in Loop: Header=BB19_18 Depth=1
    movq	%rax, %rdi
    movq	%rax, %r15
    callq	asmx_linux_errno@PLT
    testq	%r15, %r15
    je	.LBB19_22
# %bb.21:                               # %next.396.i35
                                        #   in Loop: Header=BB19_18 Depth=1
    testl	%eax, %eax
    jne	.LBB19_22
# %bb.17:                               # %bb.next.outer.i40
                                        #   in Loop: Header=BB19_18 Depth=1
    addq	%r15, %r13
    movq	%rbx, %r15
    subq	%r13, %r15
    jne	.LBB19_18
.LBB19_22:                              # %stream_write.exit45
    addq	$8, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
    .size	perror, .-perror
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function fgets
.LCPI20_0:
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
.LCPI20_1:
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
.LCPI20_2:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI20_3:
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
    .byte	255                             # 0xff
.LCPI20_4:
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
    .globl	fgets
    .type	fgets,@function
fgets:                                  # @fgets
    .cfi_startproc
# %bb.0:                                # %entry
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
    testl	%esi, %esi
    je	.LBB20_16
# %bb.1:                                # %next.546
    movq	%rdi, %rbx
    movl	%esi, %ebp
    decq	%rbp
    je	.LBB20_12
# %bb.2:                                # %next.553.preheader
    movq	%rdx, %r14
    leaq	24(%rdx), %r15
    xorl	%r13d, %r13d
    movapd	.LCPI20_0(%rip), %xmm5          # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI20_1(%rip), %xmm4          # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI20_2(%rip), %xmm6          # xmm6 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI20_3(%rip), %xmm7          # xmm7 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI20_4(%rip), %xmm8          # xmm8 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    .p2align	4
.LBB20_3:                               # %next.553
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB20_5 Depth 2
    movq	8(%r14), %rcx
    cmpq	16(%r14), %rcx
    jb	.LBB20_9
# %bb.4:                                # %next.231.i
                                        #   in Loop: Header=BB20_3 Depth=1
    movd	(%r14), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %r12d
    .p2align	4
.LBB20_5:                               # %bb.retry.i.i
                                        #   Parent Loop BB20_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$4096, %ecx                     # imm = 0x1000
    xorl	%edi, %edi
    movq	%r12, %rsi
    movq	%r15, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB20_5
# %bb.6:                                # %next.205.i.i
                                        #   in Loop: Header=BB20_3 Depth=1
    movq	%rax, %r12
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    jne	.LBB20_13
# %bb.7:                                # %stream_refill.exit.i
                                        #   in Loop: Header=BB20_3 Depth=1
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI20_0(%rip), %xmm5          # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    pslldq	$8, %xmm0                       # xmm0 = zero,zero,zero,zero,zero,zero,zero,zero,xmm0[0,1,2,3,4,5,6,7]
    movdqu	%xmm0, 8(%r14)
    testq	%r12, %r12
    movdqa	.LCPI20_2(%rip), %xmm6          # xmm6 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI20_3(%rip), %xmm7          # xmm7 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI20_4(%rip), %xmm8          # xmm8 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    je	.LBB20_14
# %bb.8:                                #   in Loop: Header=BB20_3 Depth=1
    xorl	%ecx, %ecx
    movdqa	.LCPI20_1(%rip), %xmm4          # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
.LBB20_9:                               # %stream_next.exit
                                        #   in Loop: Header=BB20_3 Depth=1
    movzbl	24(%r14,%rcx), %eax
    incq	%rcx
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	%xmm4, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rcx, %rdx
    shrq	$40, %rdx
    pand	%xmm6, %xmm0
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm6, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rcx, %rdx
    shrq	$48, %rdx
    pand	%xmm7, %xmm2
    movd	%edx, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm7, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    pand	%xmm8, %xmm1
    shrq	$56, %rcx
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8(%r14)
    movb	%al, (%r13,%rbx)
    incq	%r13
    cmpb	$10, %al
    je	.LBB20_15
# %bb.10:                               # %bb.next
                                        #   in Loop: Header=BB20_3 Depth=1
    cmpq	%rbp, %r13
    jne	.LBB20_3
.LBB20_12:
    movq	%rbp, %r13
.LBB20_15:                              # %bb.terminate
    movb	$0, (%r13,%rbx)
    jmp	.LBB20_17
.LBB20_13:                              # %stream_refill.exit.thread.i
    movl	%eax, 4(%r14)
.LBB20_14:                              # %bb.eof
    testq	%r13, %r13
    jne	.LBB20_15
.LBB20_16:
    xorl	%ebx, %ebx
.LBB20_17:                              # %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
    .size	fgets, .-fgets
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function getline
.LCPI21_0:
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
.LCPI21_1:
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
.LCPI21_2:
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
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI21_3:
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
    .byte	255                             # 0xff
.LCPI21_4:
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
    .globl	getline
    .type	getline,@function
getline:                                # @getline
    .cfi_startproc
# %bb.0:                                # %entry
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
    movq	%rdx, %rbp
    movq	%rsi, %r14
    movq	%rdi, %r15
    callq	asmx_host_big_endian@PLT
    movl	%eax, %r12d
    xorl	%ebx, %ebx
    movl	$8, %edx
    movq	%r15, 40(%rsp)                  # 8-byte Spill
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r13
    movl	$8, %edx
    movq	%r14, 48(%rsp)                  # 8-byte Spill
    movq	%r14, %rdi
    xorl	%esi, %esi
    movq	%r12, 32(%rsp)                  # 8-byte Spill
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r15
    testq	%r13, %r13
    cmoveq	%r13, %r15
    leaq	24(%rbp), %r12
    movq	%rbp, 16(%rsp)                  # 8-byte Spill
    jmp	.LBB21_1
    .p2align	4
.LBB21_12:                              #   in Loop: Header=BB21_1 Depth=1
    movq	24(%rsp), %r13                  # 8-byte Reload
.LBB21_16:                              # %bb.append
                                        #   in Loop: Header=BB21_1 Depth=1
    movb	%r14b, (%r13,%rbx)
    incq	%rbx
    cmpb	$10, %r14b
    je	.LBB21_17
.LBB21_1:                               # %bb.next
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB21_3 Depth 2
    movq	%r13, 24(%rsp)                  # 8-byte Spill
    movq	8(%rbp), %rax
    cmpq	16(%rbp), %rax
    jb	.LBB21_10
# %bb.2:                                # %next.231.i
                                        #   in Loop: Header=BB21_1 Depth=1
    movd	(%rbp), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ebp
    .p2align	4
.LBB21_3:                               # %bb.retry.i.i
                                        #   Parent Loop BB21_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	$0, (%rsp)
    movl	$4096, %ecx                     # imm = 0x1000
    xorl	%edi, %edi
    movq	%rbp, %rsi
    movq	%r12, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4, %rax
    je	.LBB21_3
# %bb.4:                                # %next.205.i.i
                                        #   in Loop: Header=BB21_1 Depth=1
    movq	%rax, %r13
    movq	%rax, %rdi
    callq	asmx_linux_errno@PLT
    testl	%eax, %eax
    jne	.LBB21_5
# %bb.8:                                # %stream_refill.exit.i
                                        #   in Loop: Header=BB21_1 Depth=1
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI21_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    pslldq	$8, %xmm0                       # xmm0 = zero,zero,zero,zero,zero,zero,zero,zero,xmm0[0,1,2,3,4,5,6,7]
    movq	16(%rsp), %rbp                  # 8-byte Reload
    movdqu	%xmm0, 8(%rbp)
    testq	%r13, %r13
    je	.LBB21_6
# %bb.9:                                #   in Loop: Header=BB21_1 Depth=1
    xorl	%eax, %eax
.LBB21_10:                              # %stream_next.exit
                                        #   in Loop: Header=BB21_1 Depth=1
    movzbl	24(%rbp,%rax), %r14d
    incq	%rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	.LCPI21_1(%rip), %xmm3          # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI21_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI21_2(%rip), %xmm2          # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm0
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI21_3(%rip), %xmm1          # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%ecx, %xmm0
    psllq	$48, %xmm0
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    pand	.LCPI21_4(%rip), %xmm1
    shrq	$56, %rax
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8(%rbp)
    movq	%rbx, %rax
    movq	$-1, %r13
    subq	$-2, %rax
    je	.LBB21_18
# %bb.11:                               # %next.613
                                        #   in Loop: Header=BB21_1 Depth=1
    cmpq	%r15, %rax
    jbe	.LBB21_12
# %bb.13:                               # %next.618
                                        #   in Loop: Header=BB21_1 Depth=1
    testq	%r15, %r15
    js	.LBB21_18
# %bb.14:                               # %next.625
                                        #   in Loop: Header=BB21_1 Depth=1
    addq	%r15, %r15
    cmpq	%rax, %r15
    cmovbeq	%rax, %r15
    cmpq	$129, %r15
    movl	$128, %eax
    cmovbq	%rax, %r15
    movq	%r15, %rdi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB21_18
# %bb.15:                               # %next.642
                                        #   in Loop: Header=BB21_1 Depth=1
    movq	%rax, %rbp
    movq	%rax, %rdi
    movq	24(%rsp), %r13                  # 8-byte Reload
    movq	%r13, %rsi
    movq	%rbx, %rdx
    callq	memcpy@PLT
    movq	%r13, %rdi
    callq	free@PLT
    movl	$8, %edx
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	%rbp, %rsi
    movq	32(%rsp), %r13                  # 8-byte Reload
    movq	%r13, %rcx
    callq	append_host_pointer@PLT
    movl	$8, %edx
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	%r15, %rsi
    movq	%r13, %rcx
    callq	append_host_pointer@PLT
    movq	%rbp, %r13
    movq	16(%rsp), %rbp                  # 8-byte Reload
    jmp	.LBB21_16
.LBB21_5:                               # %stream_refill.exit.thread.i
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movl	%eax, 4(%rcx)
.LBB21_6:                               # %bb.eof
    testq	%rbx, %rbx
    movq	24(%rsp), %r13                  # 8-byte Reload
    je	.LBB21_7
.LBB21_17:                              # %bb.terminate
    movb	$0, (%r13,%rbx)
    movq	%rbx, %r13
.LBB21_18:                              # %common.ret
    movq	%r13, %rax
    addq	$56, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB21_7:
    .cfi_def_cfa_offset 112
    movq	$-1, %r13
    jmp	.LBB21_18
    .size	getline, .-getline
    .cfi_endproc
                                        # -- End function
    .type	stream_temp_name,@object        # @stream_temp_name
    .section	.rodata,"a",@progbits
    .globl	stream_temp_name
stream_temp_name:
    .asciz	"asmx"
    .size	stream_temp_name, 5

    .type	stream_newline,@object          # @stream_newline
    .globl	stream_newline
stream_newline:
    .asciz	"\n"
    .size	stream_newline, 2

    .type	stream_error_label,@object      # @stream_error_label
    .globl	stream_error_label
stream_error_label:
    .asciz	": errno "
    .size	stream_error_label, 9

    .type	stream_error_name,@object       # @stream_error_name
    .globl	stream_error_name
stream_error_name:
    .asciz	"asmx"
    .size	stream_error_name, 5

    .type	stream_diagnostic,@object       # @stream_diagnostic
    .bss
    .globl	stream_diagnostic
stream_diagnostic:
    .zero	32
    .size	stream_diagnostic, 32

    .section	".note.GNU-stack","",@progbits
