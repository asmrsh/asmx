    .file	"<stdin>"
    .text
    .globl	asmx_i386_argument              # -- Begin function asmx_i386_argument
    .p2align	1
    .type	asmx_i386_argument,@function
asmx_i386_argument:                     # @asmx_i386_argument
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r9, %r15, 72(%r15)
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lghi	%r13, 0
    cgijlh	%r5, 7, .LBB0_14
# %bb.1:                                # %next.8
    lgr	%r11, %r4
    lgr	%r10, %r2
    lgr	%r12, %r3
    lrvg	%r2, 0(%r4)
    lgrl	%r3, i386_move_name@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_14
# %bb.2:                                # %next.18
    lrvg	%r2, 24(%r11)
    lgrl	%r3, i386_stack_name@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_14
# %bb.3:                                # %next.28
    lrvg	%r1, 16(%r11)
    cli	0(%r1), 40
    jlh	.LBB0_14
# %bb.4:                                # %next.36
    lrvg	%r1, 32(%r11)
    cli	0(%r1), 41
    jlh	.LBB0_14
# %bb.5:                                # %next.44
    lrvg	%r1, 40(%r11)
    cli	0(%r1), 44
    jlh	.LBB0_14
# %bb.6:                                # %next.52
    lrvg	%r2, 8(%r11)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_14
# %bb.7:                                # %next.61
    lb	%r0, 0(%r12)
    tmll	%r0, 3
    jne	.LBB0_14
# %bb.8:                                # %next.67
    lb	%r2, 7(%r12)
    lb	%r3, 6(%r12)
    lb	%r4, 5(%r12)
    lb	%r5, 4(%r12)
    lb	%r14, 1(%r12)
    lb	%r9, 2(%r12)
    lb	%r1, 3(%r12)
    llgcr	%r0, %r0
    rosbg	%r0, %r14, 48, 55, 8
    risbg	%r14, %r9, 40, 175, 16
    rosbg	%r14, %r1, 32, 39, 24
    ogr	%r14, %r0
    risbg	%r0, %r5, 24, 159, 32
    rosbg	%r0, %r4, 16, 23, 40
    lr	%r0, %r14
    sllg	%r1, %r2, 56
    rosbg	%r1, %r3, 8, 15, 48
    ogr	%r1, %r0
    srlg	%r9, %r1, 2
    aghi	%r9, -1
    clgrjhe	%r9, %r6, .LBB0_14
# %bb.9:                                # %next.76
    lrvg	%r2, 48(%r11)
    lghi	%r3, 52
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB0_14
# %bb.10:                               # %next.84
    cli	2(%r2), 120
    jlh	.LBB0_14
# %bb.11:                               # %next.90
    llc	%r0, 1(%r2)
    ahi	%r0, -97
    clijh	%r0, 3, .LBB0_14
# %bb.12:                               # %next.90
    cije	%r0, 1, .LBB0_14
# %bb.13:                               # %next.106
    lgr	%r1, %r2
    lgr	%r2, %r10
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r3, %r1
    srl	%r3, 16
    srlg	%r4, %r1, 32
    srlg	%r5, %r1, 40
    srlg	%r14, %r1, 48
    srlg	%r13, %r1, 56
    stc	%r1, 0(%r12)
    srl	%r1, 24
    stc	%r13, 7(%r12)
    stc	%r14, 6(%r12)
    stc	%r5, 5(%r12)
    stc	%r4, 4(%r12)
    stc	%r1, 3(%r12)
    stc	%r3, 2(%r12)
    stc	%r0, 1(%r12)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r9, 8(%r12)
    srl	%r9, 24
    stc	%r14, 15(%r12)
    stc	%r5, 14(%r12)
    stc	%r4, 13(%r12)
    stc	%r3, 12(%r12)
    lgrl	%r3, i386_stack_load@GOT
    stc	%r9, 11(%r12)
    stc	%r1, 10(%r12)
    lghi	%r5, 0
    stc	%r0, 9(%r12)
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    lghi	%r13, 1
.LBB0_14:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_i386_argument, .Lfunc_end0-asmx_i386_argument
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_i386                 # -- Begin function asmx_lower_i386
    .p2align	1
    .type	asmx_lower_i386,@function
asmx_lower_i386:                        # @asmx_lower_i386
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r7, -104
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r8, %r5
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r10, %r2
    brasl	%r14, asmx_i386_argument@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    je	.LBB1_2
# %bb.1:                                # %common.ret
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB1_2:                                # %bb.check.preheader
    clgijl	%r8, 2, .LBB1_11
# %bb.3:                                # %next.147.preheader
    lgrl	%r9, i386_eax@GOT
    la	%r7, 8(%r12)
    lgr	%r13, %r8
    aghi	%r13, -1
    j	.LBB1_5
.LBB1_4:                                # %bb.next
                                        #   in Loop: Header=BB1_5 Depth=1
    aghi	%r13, -1
    la	%r7, 8(%r7)
    je	.LBB1_11
.LBB1_5:                                # %next.147
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r6, 0(%r7)
    cli	0(%r6), 37
    jlh	.LBB1_4
# %bb.6:                                # %next.158
                                        #   in Loop: Header=BB1_5 Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r6
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_4
# %bb.7:                                # %next.166
                                        #   in Loop: Header=BB1_5 Depth=1
    lgrl	%r2, i386_ecx@GOT
    lgr	%r3, %r6
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_4
# %bb.8:                                # %next.174
                                        #   in Loop: Header=BB1_5 Depth=1
    lgrl	%r2, i386_edx@GOT
    lgr	%r3, %r6
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_4
# %bb.9:                                # %next.182
                                        #   in Loop: Header=BB1_5 Depth=1
    lgrl	%r2, i386_cl@GOT
    lgr	%r3, %r6
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_4
# %bb.10:
    lghi	%r2, 0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB1_11:                               # %bb.lower
    lg	%r6, 320(%r15)
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r8
    brasl	%r14, asmx_lower_x86_full@PLT
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_lower_i386, .Lfunc_end1-asmx_lower_i386
    .cfi_endproc
                                        # -- End function
    .type	i386_move_name,@object          # @i386_move_name
    .section	.rodata,"a",@progbits
    .globl	i386_move_name
i386_move_name:
    .asciz	"movl"
    .size	i386_move_name, 5

    .type	i386_stack_name,@object         # @i386_stack_name
    .globl	i386_stack_name
i386_stack_name:
    .asciz	"%esp"
    .size	i386_stack_name, 5

    .type	i386_stack_load,@object         # @i386_stack_load
    .globl	i386_stack_load
i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"
    .size	i386_stack_load, 20

    .type	i386_eax,@object                # @i386_eax
    .globl	i386_eax
i386_eax:
    .asciz	"%eax"
    .size	i386_eax, 5

    .type	i386_ecx,@object                # @i386_ecx
    .globl	i386_ecx
i386_ecx:
    .asciz	"%ecx"
    .size	i386_ecx, 5

    .type	i386_edx,@object                # @i386_edx
    .globl	i386_edx
i386_edx:
    .asciz	"%edx"
    .size	i386_edx, 5

    .type	i386_cl,@object                 # @i386_cl
    .globl	i386_cl
i386_cl:
    .asciz	"%cl"
    .size	i386_cl, 4

    .section	".note.GNU-stack","",@progbits
