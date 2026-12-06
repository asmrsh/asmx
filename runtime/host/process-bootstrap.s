    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_posix_start
.LCPI0_0:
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
    .globl	asmx_posix_start
    .type	asmx_posix_start,@function
asmx_posix_start:                       # @asmx_posix_start
    .cfi_startproc
# %bb.0:                                # %entry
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	linux_environment@GOTPCREL(%rip), %rax
    movq	%xmm0, (%rax)
    jmp	main@PLT                        # TAILCALL
    .size	asmx_posix_start, .-asmx_posix_start
    .cfi_endproc
                                        # -- End function
    .globl	__errno_location                # -- Begin function __errno_location
    .type	__errno_location,@function
__errno_location:                       # @__errno_location
# %bb.0:                                # %entry
    movq	linux_errno@GOTPCREL(%rip), %rax
    retq
    .size	__errno_location, .-__errno_location
                                        # -- End function
    .globl	linux_set_errno                 # -- Begin function linux_set_errno
    .type	linux_set_errno,@function
linux_set_errno:                        # @linux_set_errno
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%rbx, %rsi
    callq	append_host_pointer@PLT
    xorl	%eax, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	linux_set_errno, .-linux_set_errno
    .cfi_endproc
                                        # -- End function
    .globl	asmx_linux_errno                # -- Begin function asmx_linux_errno
    .type	asmx_linux_errno,@function
asmx_linux_errno:                       # @asmx_linux_errno
    .cfi_startproc
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$-4096, %rdi                    # imm = 0xF000
    jbe	.LBB3_2
# %bb.1:                                # %next.33
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    negq	%rdi
    movq	%rdi, %rbx
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%rbx, %rsi
    callq	append_host_pointer@PLT
    movl	%ebx, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
.LBB3_2:                                # %common.ret
    retq
    .size	asmx_linux_errno, .-asmx_linux_errno
    .cfi_endproc
                                        # -- End function
    .globl	fork                            # -- Begin function fork
    .type	fork,@function
fork:                                   # @fork
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    subq	$16, %rsp
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -16
    movq	$0, (%rsp)
    movl	$7, %edi
    movl	$17, %esi
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4096, %rax                    # imm = 0xF000
    jbe	.LBB4_2
# %bb.1:                                # %asmx_linux_errno.exit
    negq	%rax
    movq	%rax, %rbx
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%rbx, %rsi
    callq	append_host_pointer@PLT
    movl	$-1, %eax
.LBB4_2:
                                        # kill: def $eax killed $eax killed $rax
    addq	$16, %rsp
    .cfi_def_cfa_offset 16
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	fork, .-fork
    .cfi_endproc
                                        # -- End function
    .globl	waitpid                         # -- Begin function waitpid
    .type	waitpid,@function
waitpid:                                # @waitpid
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    subq	$16, %rsp
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -16
    movq	%rsi, %rax
    movl	%edi, %esi
    movl	%edx, %ecx
    movq	$0, (%rsp)
    movl	$8, %edi
    movq	%rax, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4096, %rax                    # imm = 0xF000
    jbe	.LBB5_2
# %bb.1:                                # %asmx_linux_errno.exit
    negq	%rax
    movq	%rax, %rbx
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%rbx, %rsi
    callq	append_host_pointer@PLT
    movl	$-1, %eax
.LBB5_2:
                                        # kill: def $eax killed $eax killed $rax
    addq	$16, %rsp
    .cfi_def_cfa_offset 16
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
    .size	waitpid, .-waitpid
    .cfi_endproc
                                        # -- End function
    .globl	dup2                            # -- Begin function dup2
    .type	dup2,@function
dup2:                                   # @dup2
    .cfi_startproc
# %bb.0:                                # %entry
    movl	%edi, %eax
    cmpl	%esi, %edi
    je	.LBB6_4
# %bb.1:                                # %next.86
    pushq	%rbx
    .cfi_def_cfa_offset 16
    subq	$16, %rsp
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -16
    movl	%esi, %edx
    movl	%eax, %esi
    movq	$0, (%rsp)
    movl	$9, %edi
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4096, %rax                    # imm = 0xF000
    jbe	.LBB6_3
# %bb.2:                                # %asmx_linux_errno.exit
    negq	%rax
    movq	%rax, %rbx
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%rbx, %rsi
    callq	append_host_pointer@PLT
    movl	$-1, %eax
.LBB6_3:
    addq	$16, %rsp
    .cfi_def_cfa_offset 16
    popq	%rbx
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
.LBB6_4:                                # %common.ret
                                        # kill: def $eax killed $eax killed $rax
    retq
    .size	dup2, .-dup2
    .cfi_endproc
                                        # -- End function
    .globl	_exit                           # -- Begin function _exit
    .type	_exit,@function
_exit:                                  # @_exit
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    movl	%edi, %esi
    movq	$0, (%rsp)
    movl	$11, %edi
    xorl	%edx, %edx
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    popq	%rax
    .cfi_def_cfa_offset 8
    retq
    .size	_exit, .-_exit
    .cfi_endproc
                                        # -- End function
    .globl	getenv                          # -- Begin function getenv
    .type	getenv,@function
getenv:                                 # @getenv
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
    movq	%rdi, %rbx
    callq	strlen@PLT
    movq	%rax, %r14
    movq	linux_environment@GOTPCREL(%rip), %rax
    movq	(%rax), %r15
    callq	asmx_host_big_endian@PLT
    movl	%eax, %r12d
    xorl	%r13d, %r13d
    movl	$8, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB8_4
# %bb.1:                                # %next.133.preheader
    movq	%rax, %rbp
    addq	$8, %r15
    xorl	%r13d, %r13d
    jmp	.LBB8_2
    .p2align	4
.LBB8_3:                                # %bb.next.backedge
                                        #   in Loop: Header=BB8_2 Depth=1
    movl	$8, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %rbp
    addq	$8, %r15
    testq	%rax, %rax
    je	.LBB8_4
.LBB8_2:                                # %next.133
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB8_3
# %bb.5:                                # %next.144
                                        #   in Loop: Header=BB8_2 Depth=1
    cmpb	$61, (%rbp,%r14)
    jne	.LBB8_3
# %bb.6:                                # %next.151
    addq	%r14, %rbp
    incq	%rbp
    movq	%rbp, %r13
.LBB8_4:                                # %common.ret
    movq	%r13, %rax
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
    .size	getenv, .-getenv
    .cfi_endproc
                                        # -- End function
    .globl	execvp                          # -- Begin function execvp
    .type	execvp,@function
execvp:                                 # @execvp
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
    movq	%rsi, %r14
    movq	%rdi, %rbp
    movq	linux_environment@GOTPCREL(%rip), %rax
    movq	(%rax), %r15
    movl	$47, %esi
    callq	strchr@PLT
    testq	%rax, %rax
    je	.LBB9_1
# %bb.17:                               # %bb.direct
    movq	$0, (%rsp)
    movl	$10, %edi
    movq	%rbp, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$-4095, %rax                    # imm = 0xF001
    jb	.LBB9_20
# %bb.18:                               # %next.33.i42
    movq	%rax, %rbx
    negq	%rbx
    jmp	.LBB9_19
.LBB9_1:                                # %next.170
    movq	linux_path_name@GOTPCREL(%rip), %rdi
    callq	getenv@PLT
    movq	%rax, %r12
    testq	%rax, %rax
    jne	.LBB9_3
# %bb.2:                                # %next.170
    movq	linux_default_path@GOTPCREL(%rip), %r12
.LBB9_3:                                # %next.170
    movq	%r12, %rdi
    callq	strlen@PLT
    movq	%rax, %rbx
    movq	%rbp, %rdi
    callq	strlen@PLT
    movq	%rax, %r13
    leaq	(%rbx,%rax), %rdi
    addq	$2, %rdi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB9_20
# %bb.4:                                # %bb.entry.preheader
    movq	%rax, %rbx
    movq	%r15, 40(%rsp)                  # 8-byte Spill
    incq	%r13
    movq	%r13, 32(%rsp)                  # 8-byte Spill
    incq	%rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    xorl	%eax, %eax
    movq	%rbp, 24(%rsp)                  # 8-byte Spill
    movq	%rbx, 8(%rsp)                   # 8-byte Spill
    .p2align	4
.LBB9_5:                                # %bb.entry
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB9_6 Depth 2
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	%r12, %rax
    xorl	%r15d, %r15d
    .p2align	4
.LBB9_6:                                # %bb.scan
                                        #   Parent Loop BB9_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movzbl	(%rax), %r13d
    testl	%r13d, %r13d
    je	.LBB9_9
# %bb.7:                                # %bb.scan
                                        #   in Loop: Header=BB9_6 Depth=2
    cmpl	$58, %r13d
    je	.LBB9_9
# %bb.8:                                # %next.206
                                        #   in Loop: Header=BB9_6 Depth=2
    decq	%r15
    incq	%rax
    jmp	.LBB9_6
    .p2align	4
.LBB9_9:                                # %bb.candidate
                                        #   in Loop: Header=BB9_5 Depth=1
    movq	%rbx, %rdi
    testq	%r15, %r15
    je	.LBB9_11
# %bb.10:                               # %next.211
                                        #   in Loop: Header=BB9_5 Depth=1
    movq	%r15, %rdx
    negq	%rdx
    movq	%rbx, %rdi
    movq	%r12, %rsi
    callq	memcpy@PLT
    movq	%rbx, %rax
    subq	%r15, %rax
    movb	$47, (%rax)
    movq	16(%rsp), %rdi                  # 8-byte Reload
    subq	%r15, %rdi
.LBB9_11:                               # %bb.append
                                        #   in Loop: Header=BB9_5 Depth=1
    movq	%rbp, %rsi
    movq	32(%rsp), %rdx                  # 8-byte Reload
    callq	memcpy@PLT
    movq	$0, (%rsp)
    movl	$10, %edi
    movq	%rbx, %rsi
    movq	%r14, %rbp
    movq	%r14, %rdx
    movq	40(%rsp), %rcx                  # 8-byte Reload
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    xorl  %ebx, %ebx
    cmpq	$-4095, %rax                    # imm = 0xF001
    jb	.LBB9_16
# %bb.12:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB9_5 Depth=1
    movq	%rax, %r14
    movq	%rax, %rbx
    negq	%rbx
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movl	$4, %edx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movq	%rbx, %rsi
    callq	append_host_pointer@PLT
    cmpq	$20, %rbx
    ja	.LBB9_16
# %bb.13:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB9_5 Depth=1
    movl	$1056772, %eax                  # imm = 0x102004
    btl	%ebx, %eax
    jae	.LBB9_16
# %bb.14:                               # %bb.next
                                        #   in Loop: Header=BB9_5 Depth=1
    xorl	%eax, %eax
    cmpq	$-13, %r14
    sete	%al
    movq	48(%rsp), %rcx                  # 8-byte Reload
    orq	%rax, %rcx
    movq	%rcx, %rax
    subq	%r15, %r12
    incq	%r12
    testb	%r13b, %r13b
    movq	%rbp, %r14
    movq	24(%rsp), %rbp                  # 8-byte Reload
    movq	8(%rsp), %rbx                   # 8-byte Reload
    jne	.LBB9_5
# %bb.15:                               # %bb.exhausted
    testq	%rax, %rax
    movl	$2, %eax
    movl	$13, %ebx
    cmoveq	%rax, %rbx
.LBB9_16:                               # %bb.release
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	free@PLT
.LBB9_19:                               # %bb.failed.sink.split
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%rbx, %rsi
    callq	append_host_pointer@PLT
.LBB9_20:                               # %bb.failed
    movl	$-1, %eax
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
    .size	execvp, .-execvp
    .cfi_endproc
                                        # -- End function
    .globl	stat                            # -- Begin function stat
    .type	stat,@function
stat:                                   # @stat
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
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    movq	$0, (%rsp)
    xorl	%ebx, %ebx
    movl	$12, %edi
    movq	$-100, %rsi
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    movq	%rax, %r14
    cmpq	$-4095, %rax                    # imm = 0xF001
    jb	.LBB10_2
# %bb.1:                                # %next.33.i
    movq	%r14, %r15
    negq	%r15
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%r15, %rsi
    callq	append_host_pointer@PLT
.LBB10_2:                               # %asmx_linux_errno.exit
    cmpq	$-4095, %r14                    # imm = 0xF001
    adcl	$-1, %ebx
    movl	%ebx, %eax
    addq	$16, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
    .size	stat, .-stat
    .cfi_endproc
                                        # -- End function
    .globl	unlink                          # -- Begin function unlink
    .type	unlink,@function
unlink:                                 # @unlink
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
    movq	%rdi, %rdx
    movq	$0, (%rsp)
    xorl	%ebx, %ebx
    movl	$13, %edi
    movq	$-100, %rsi
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    movq	%rax, %r14
    cmpq	$-4095, %rax                    # imm = 0xF001
    jb	.LBB11_2
# %bb.1:                                # %next.33.i
    movq	%r14, %r15
    negq	%r15
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%r15, %rsi
    callq	append_host_pointer@PLT
.LBB11_2:                               # %asmx_linux_errno.exit
    cmpq	$-4095, %r14                    # imm = 0xF001
    adcl	$-1, %ebx
    movl	%ebx, %eax
    addq	$16, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
    .size	unlink, .-unlink
    .cfi_endproc
                                        # -- End function
    .globl	rmdir                           # -- Begin function rmdir
    .type	rmdir,@function
rmdir:                                  # @rmdir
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
    movq	%rdi, %rdx
    movq	$0, (%rsp)
    xorl	%ebx, %ebx
    movl	$13, %edi
    movl	$512, %ecx                      # imm = 0x200
    movq	$-100, %rsi
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    movq	%rax, %r14
    cmpq	$-4095, %rax                    # imm = 0xF001
    jb	.LBB12_2
# %bb.1:                                # %next.33.i
    movq	%r14, %r15
    negq	%r15
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movl	$4, %edx
    movq	%r15, %rsi
    callq	append_host_pointer@PLT
.LBB12_2:                               # %asmx_linux_errno.exit
    cmpq	$-4095, %r14                    # imm = 0xF001
    adcl	$-1, %ebx
    movl	%ebx, %eax
    addq	$16, %rsp
    .cfi_def_cfa_offset 32
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
    .size	rmdir, .-rmdir
    .cfi_endproc
                                        # -- End function
    .globl	mkdtemp                         # -- Begin function mkdtemp
    .type	mkdtemp,@function
mkdtemp:                                # @mkdtemp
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
    movq	%rdi, %rbx
    callq	strlen@PLT
    cmpq	$6, %rax
    jae	.LBB13_1
.LBB13_11:
    xorl	%eax, %eax
.LBB13_12:                              # %common.ret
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
.LBB13_1:                               # %next.352
    .cfi_def_cfa_offset 64
    leaq	(%rbx,%rax), %rbp
    addq	$-6, %rbp
    movl	$127, %r15d
    movq	linux_random@GOTPCREL(%rip), %r12
    movq	linux_temp_alphabet@GOTPCREL(%rip), %r14
    .p2align	4
.LBB13_2:                               # %next.363
                                        # =>This Inner Loop Header: Depth=1
    movq	$0, (%rsp)
    movl	$16, %edi
    movl	$8, %edx
    movq	%r12, %rsi
    xorl	%ecx, %ecx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    cmpq	$8, %rax
    jne	.LBB13_3
# %bb.7:                                # %bb.randomize
                                        #   in Loop: Header=BB13_2 Depth=1
    movq	(%r12), %rax
    movl	%eax, %ecx
    andl	$63, %ecx
    movzbl	(%rcx,%r14), %ecx
    movb	%cl, (%rbp)
    movl	%eax, %ecx
    shrl	$6, %ecx
    andl	$63, %ecx
    movzbl	(%rcx,%r14), %ecx
    movb	%cl, 1(%rbp)
    movl	%eax, %ecx
    shrl	$12, %ecx
    andl	$63, %ecx
    movzbl	(%rcx,%r14), %ecx
    movb	%cl, 2(%rbp)
    movl	%eax, %ecx
    shrl	$18, %ecx
    andl	$63, %ecx
    movzbl	(%rcx,%r14), %ecx
    movb	%cl, 3(%rbp)
    movl	%eax, %ecx
    shrl	$24, %ecx
    andl	$63, %ecx
    movzbl	(%rcx,%r14), %ecx
    movb	%cl, 4(%rbp)
    shrq	$30, %rax
    andl	$63, %eax
    movzbl	(%rax,%r14), %eax
    movb	%al, 5(%rbp)
    movq	$0, (%rsp)
    movl	$14, %edi
    movl	$448, %ecx                      # imm = 0x1C0
    movq	$-100, %rsi
    movq	%rbx, %rdx
    xorl	%r8d, %r8d
    xorl	%r9d, %r9d
    callq	asmx_linux_call@PLT
    testq	%rax, %rax
    je	.LBB13_8
# %bb.9:                                # %next.415
                                        #   in Loop: Header=BB13_2 Depth=1
    movq	%rax, %r12
    cmpq	$-4095, %rax                    # imm = 0xF001
    jb	.LBB13_11
# %bb.10:                               # %asmx_linux_errno.exit25
                                        #   in Loop: Header=BB13_2 Depth=1
    movq	%r12, %r13
    negq	%r13
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movl	$4, %edx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movq	%r13, %rsi
    callq	append_host_pointer@PLT
    cmpq	$-17, %r12
    je	.LBB13_5
    jmp	.LBB13_11
    .p2align	4
.LBB13_3:                               # %next.378
                                        #   in Loop: Header=BB13_2 Depth=1
    cmpq	$-4095, %rax                    # imm = 0xF001
    jb	.LBB13_11
# %bb.4:                                # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB13_2 Depth=1
    movq	%rax, %r12
    negq	%r12
    movq	%rax, %r13
    callq	asmx_host_big_endian@PLT
    movl	%eax, %ecx
    movl	$4, %edx
    movq	linux_errno@GOTPCREL(%rip), %rdi
    movq	%r12, %rsi
    callq	append_host_pointer@PLT
    cmpq	$-4, %r13
    jne	.LBB13_11
.LBB13_5:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB13_2 Depth=1
    xorl  %eax, %eax
    testq	%r15, %r15
    movq	linux_random@GOTPCREL(%rip), %r12
    je	.LBB13_12
# %bb.6:                                # %next.363.backedge
                                        #   in Loop: Header=BB13_2 Depth=1
    decq	%r15
    jmp	.LBB13_2
.LBB13_8:
    movq	%rbx, %rax
    jmp	.LBB13_12
    .size	mkdtemp, .-mkdtemp
    .cfi_endproc
                                        # -- End function
    .type	linux_environment,@object       # @linux_environment
    .bss
    .globl	linux_environment
linux_environment:
    .zero	8
    .size	linux_environment, 8

    .type	linux_errno,@object             # @linux_errno
    .globl	linux_errno
linux_errno:
    .zero	4
    .size	linux_errno, 4

    .type	linux_random,@object            # @linux_random
    .globl	linux_random
linux_random:
    .zero	8
    .size	linux_random, 8

    .type	linux_path_name,@object         # @linux_path_name
    .section	.rodata,"a",@progbits
    .globl	linux_path_name
linux_path_name:
    .asciz	"PATH"
    .size	linux_path_name, 5

    .type	linux_default_path,@object      # @linux_default_path
    .globl	linux_default_path
linux_default_path:
    .asciz	"/bin:/usr/bin"
    .size	linux_default_path, 14

    .type	linux_temp_alphabet,@object     # @linux_temp_alphabet
    .globl	linux_temp_alphabet
linux_temp_alphabet:
    .asciz	"0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_-"
    .size	linux_temp_alphabet, 65

    .section	".note.GNU-stack","",@progbits
