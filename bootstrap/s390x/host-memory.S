    .file	"<stdin>"
    .text
    .globl	malloc                          # -- Begin function malloc
    .p2align	1
    .type	malloc,@function
malloc:                                 # @malloc
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lghi	%r0, -17
    lghi	%r11, 0
    clgrjh	%r2, %r0, .LBB0_3
# %bb.1:                                # %next.7
    la	%r13, 16(%r2)
    mvghi	168(%r15), 0
    mvghi	160(%r15), -1
    lghi	%r2, 4
    lghi	%r3, 0
    lghi	%r5, 3
    lghi	%r6, 34
    lgr	%r4, %r13
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r12, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cijlh	%r2, 0, .LBB0_3
# %bb.2:                                # %next.21
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    srlg	%r2, %r13, 32
    srlg	%r3, %r13, 40
    srlg	%r4, %r13, 48
    srlg	%r5, %r13, 56
    stc	%r13, 0(%r12)
    srl	%r13, 24
    stc	%r5, 7(%r12)
    stc	%r4, 6(%r12)
    stc	%r3, 5(%r12)
    stc	%r2, 4(%r12)
    stc	%r13, 3(%r12)
    stc	%r1, 2(%r12)
    stc	%r0, 1(%r12)
    la	%r11, 16(%r12)
.LBB0_3:                                # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end0:
    .size	malloc, .Lfunc_end0-malloc
    .cfi_endproc
                                        # -- End function
    .globl	free                            # -- Begin function free
    .p2align	1
    .type	free,@function
free:                                   # @free
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    cgije	%r2, 0, .LBB1_2
# %bb.1:                                # %next.32
    lay	%r3, -16(%r2)
    lrvg	%r4, -16(%r2)
    mvghi	168(%r15), 0
    lghi	%r2, 5
    lghi	%r5, 0
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
.LBB1_2:                                # %bb.done
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end1:
    .size	free, .Lfunc_end1-free
    .cfi_endproc
                                        # -- End function
    .globl	asmx_size_product               # -- Begin function asmx_size_product
    .p2align	1
    .type	asmx_size_product,@function
asmx_size_product:                      # @asmx_size_product
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    srlg	%r4, %r3, 32
    srlg	%r1, %r2, 32
    lgr	%r0, %r4
    msgr	%r0, %r1
    cghi	%r0, 0
    lghi	%r0, 0
    jlh	.LBB2_5
# %bb.1:                                # %next.57
    llgfr	%r5, %r2
    llgfr	%r14, %r3
    msgr	%r1, %r14
    msgr	%r4, %r5
    lgr	%r13, %r1
    ogr	%r13, %r4
    clgfi	%r13, 4294967295
    jh	.LBB2_5
# %bb.2:                                # %next.77
    msgr	%r14, %r5
    srlg	%r0, %r14, 32
    agr	%r1, %r4
    agr	%r1, %r0
    srlg	%r0, %r1, 32
    cgijlh	%r0, 0, .LBB2_4
# %bb.3:
    msgr	%r3, %r2
    lgr	%r0, %r3
    j	.LBB2_5
.LBB2_4:                                # %next.77
    lghi	%r0, 0
.LBB2_5:                                # %common.ret
    lgr	%r2, %r0
    lmg	%r13, %r15, 104(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_size_product, .Lfunc_end2-asmx_size_product
                                        # -- End function
    .globl	calloc                          # -- Begin function calloc
    .p2align	1
    .type	calloc,@function
calloc:                                 # @calloc
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r0, %r2
    srlg	%r5, %r3, 32
    srlg	%r4, %r2, 32
    lgr	%r1, %r5
    msgr	%r1, %r4
    lghi	%r2, 0
    cghi	%r1, 0
    lghi	%r1, 0
    jlh	.LBB3_4
# %bb.1:                                # %next.57.i
    llgfr	%r14, %r0
    llgfr	%r13, %r3
    msgr	%r4, %r13
    msgr	%r5, %r14
    lgr	%r1, %r4
    ogr	%r1, %r5
    clgfi	%r1, 4294967295
    lghi	%r1, 0
    jh	.LBB3_4
# %bb.2:                                # %next.77.i
    msgr	%r13, %r14
    srlg	%r1, %r13, 32
    agr	%r4, %r5
    agr	%r4, %r1
    srlg	%r1, %r4, 32
    cgijlh	%r1, 0, .LBB3_8
# %bb.3:
    lgr	%r1, %r3
    msgr	%r1, %r0
.LBB3_4:                                # %asmx_size_product.exit
    cgije	%r0, 0, .LBB3_9
.LBB3_5:                                # %asmx_size_product.exit
    cgije	%r3, 0, .LBB3_9
# %bb.6:                                # %asmx_size_product.exit
    cgijlh	%r1, 0, .LBB3_9
.LBB3_7:                                # %common.ret
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB3_8:                                # %next.77.i
    lghi	%r1, 0
    cgijlh	%r0, 0, .LBB3_5
.LBB3_9:                                # %next.116
    lghi	%r0, -17
    clgrjh	%r1, %r0, .LBB3_7
# %bb.10:                               # %next.7.i
    la	%r13, 16(%r1)
    mvghi	168(%r15), 0
    mvghi	160(%r15), -1
    lghi	%r2, 4
    lghi	%r3, 0
    lghi	%r5, 3
    lghi	%r6, 34
    lgr	%r4, %r13
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r12, %r2
    brasl	%r14, asmx_linux_errno@PLT
    lgr	%r0, %r2
    lghi	%r2, 0
    cijlh	%r0, 0, .LBB3_7
# %bb.11:                               # %next.21.i
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    srlg	%r2, %r13, 32
    srlg	%r3, %r13, 40
    srlg	%r4, %r13, 48
    srlg	%r5, %r13, 56
    stc	%r13, 0(%r12)
    srl	%r13, 24
    stc	%r5, 7(%r12)
    stc	%r4, 6(%r12)
    stc	%r3, 5(%r12)
    stc	%r2, 4(%r12)
    stc	%r13, 3(%r12)
    stc	%r1, 2(%r12)
    stc	%r0, 1(%r12)
    la	%r2, 16(%r12)
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end3:
    .size	calloc, .Lfunc_end3-calloc
    .cfi_endproc
                                        # -- End function
    .globl	memcpy                          # -- Begin function memcpy
    .p2align	1
    .type	memcpy,@function
memcpy:                                 # @memcpy
# %bb.0:                                # %entry
    cgije	%r4, 0, .LBB4_7
# %bb.1:                                # %next.130.preheader
    risbg	%r0, %r4, 62, 191, 0
    lghi	%r1, 0
    clgijl	%r4, 4, .LBB4_5
# %bb.2:                                # %next.130.preheader.new
    nill	%r4, 65532
.LBB4_3:                                # %next.130
                                        # =>This Inner Loop Header: Depth=1
    lb	%r5, 0(%r1,%r3)
    stc	%r5, 0(%r1,%r2)
    lb	%r5, 1(%r1,%r3)
    stc	%r5, 1(%r1,%r2)
    lb	%r5, 2(%r1,%r3)
    stc	%r5, 2(%r1,%r2)
    lb	%r5, 3(%r1,%r3)
    stc	%r5, 3(%r1,%r2)
    la	%r1, 4(%r1)
    cgrjlh	%r4, %r1, .LBB4_3
# %bb.4:                                # %bb.done.loopexit.unr-lcssa
    cgibe	%r0, 0, 0(%r14)
.LBB4_5:                                # %next.130.epil.preheader
    lgr	%r4, %r1
    agr	%r4, %r2
    agr	%r3, %r1
.LBB4_6:                                # %next.130.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r1, 0(%r3)
    stc	%r1, 0(%r4)
    la	%r4, 1(%r4)
    la	%r3, 1(%r3)
    brctg	%r0, .LBB4_6
.LBB4_7:                                # %bb.done
    br	%r14
.Lfunc_end4:
    .size	memcpy, .Lfunc_end4-memcpy
                                        # -- End function
    .globl	memset                          # -- Begin function memset
    .p2align	1
    .type	memset,@function
memset:                                 # @memset
# %bb.0:                                # %entry
    cgije	%r4, 0, .LBB5_7
# %bb.1:                                # %next.149.lr.ph
    lbr	%r0, %r3
    risbg	%r1, %r4, 62, 191, 0
    lghi	%r3, 0
    clgijl	%r4, 4, .LBB5_5
# %bb.2:                                # %next.149.lr.ph.new
    nill	%r4, 65532
    lgr	%r5, %r2
.LBB5_3:                                # %next.149
                                        # =>This Inner Loop Header: Depth=1
    stc	%r0, 0(%r5)
    stc	%r0, 1(%r5)
    stc	%r0, 2(%r5)
    stc	%r0, 3(%r5)
    la	%r3, 4(%r3)
    la	%r5, 4(%r5)
    cgrjlh	%r4, %r3, .LBB5_3
# %bb.4:                                # %bb.done.loopexit.unr-lcssa
    cgibe	%r1, 0, 0(%r14)
.LBB5_5:                                # %next.149.epil.preheader
    agr	%r3, %r2
.LBB5_6:                                # %next.149.epil
                                        # =>This Inner Loop Header: Depth=1
    stc	%r0, 0(%r3)
    la	%r3, 1(%r3)
    brctg	%r1, .LBB5_6
.LBB5_7:                                # %bb.done
    br	%r14
.Lfunc_end5:
    .size	memset, .Lfunc_end5-memset
                                        # -- End function
    .globl	strlen                          # -- Begin function strlen
    .p2align	1
    .type	strlen,@function
strlen:                                 # @strlen
# %bb.0:                                # %entry
    lgr	%r0, %r2
    lghi	%r2, -1
.LBB6_1:                                # %bb.loop
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r1, %r0
    agr	%r1, %r2
    cli	1(%r1), 0
    je	.LBB6_6
# %bb.2:                                # %bb.loop.1
                                        #   in Loop: Header=BB6_1 Depth=1
    cli	2(%r1), 0
    je	.LBB6_7
# %bb.3:                                # %bb.loop.2
                                        #   in Loop: Header=BB6_1 Depth=1
    cli	3(%r1), 0
    je	.LBB6_8
# %bb.4:                                # %bb.loop.3
                                        #   in Loop: Header=BB6_1 Depth=1
    cli	4(%r1), 0
    la	%r2, 4(%r2)
    jlh	.LBB6_1
# %bb.5:                                # %bb.done
    br	%r14
.LBB6_6:                                # %bb.donesplitsplitsplit
    la	%r2, 1(%r2)
    br	%r14
.LBB6_7:                                # %bb.loop.1.bb.donesplitsplit_crit_edge
    la	%r2, 2(%r2)
    br	%r14
.LBB6_8:                                # %bb.loop.2.bb.donesplit_crit_edge
    la	%r2, 3(%r2)
    br	%r14
.Lfunc_end6:
    .size	strlen, .Lfunc_end6-strlen
                                        # -- End function
    .globl	strdup                          # -- Begin function strdup
    .p2align	1
    .type	strdup,@function
strdup:                                 # @strdup
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lghi	%r11, 0
    lghi	%r1, -1
.LBB7_1:                                # %bb.loop.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r3, %r2
    agr	%r3, %r1
    cli	1(%r3), 0
    je	.LBB7_6
# %bb.2:                                # %bb.loop.i.1
                                        #   in Loop: Header=BB7_1 Depth=1
    cli	2(%r3), 0
    je	.LBB7_7
# %bb.3:                                # %bb.loop.i.2
                                        #   in Loop: Header=BB7_1 Depth=1
    cli	3(%r3), 0
    je	.LBB7_8
# %bb.4:                                # %bb.loop.i.3
                                        #   in Loop: Header=BB7_1 Depth=1
    cli	4(%r3), 0
    la	%r11, 4(%r11)
    la	%r1, 4(%r1)
    jlh	.LBB7_1
# %bb.5:                                # %bb.loop.i.3.strlen.exit_crit_edge
    la	%r10, 1(%r1)
    lgr	%r11, %r1
    j	.LBB7_9
.LBB7_6:                                # %bb.loop.i.strlen.exitsplitsplit_crit_edge
    la	%r10, 2(%r1)
    j	.LBB7_9
.LBB7_7:                                # %bb.loop.i.1.strlen.exitsplit_crit_edge
    la	%r11, 1(%r11)
    la	%r10, 3(%r1)
    j	.LBB7_9
.LBB7_8:
    la	%r0, 2(%r11)
    la	%r10, 3(%r11)
    lgr	%r11, %r0
.LBB7_9:                                # %strlen.exit
    lghi	%r0, -17
    lghi	%r12, 0
    clgrjh	%r10, %r0, .LBB7_20
# %bb.10:                               # %next.7.i
    lgr	%r9, %r2
    la	%r8, 17(%r11)
    mvghi	168(%r15), 0
    mvghi	160(%r15), -1
    la	%r4, 17(%r11)
    lghi	%r2, 4
    lghi	%r3, 0
    lghi	%r5, 3
    lghi	%r6, 34
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r13, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cijlh	%r2, 0, .LBB7_20
# %bb.11:                               # %malloc.exit
    la	%r1, 17(%r11)
    srl	%r1, 8
    la	%r0, 17(%r11)
    srl	%r0, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r8, 0(%r13)
    srl	%r8, 24
    stc	%r5, 7(%r13)
    stc	%r4, 6(%r13)
    stc	%r3, 5(%r13)
    stc	%r2, 4(%r13)
    stc	%r8, 3(%r13)
    stc	%r0, 2(%r13)
    la	%r0, 16(%r13)
    stc	%r1, 1(%r13)
    cgije	%r0, 0, .LBB7_20
# %bb.12:                               # %next.178
    cgije	%r10, 0, .LBB7_19
# %bb.13:                               # %next.130.i.preheader
    lgr	%r1, %r9
    la	%r4, 1(%r11)
    risbg	%r2, %r4, 62, 191, 0
    lghi	%r3, 0
    clgijl	%r11, 3, .LBB7_17
# %bb.14:                               # %next.130.i.preheader.new
    nill	%r4, 65532
.LBB7_15:                               # %next.130.i
                                        # =>This Inner Loop Header: Depth=1
    lb	%r5, 0(%r3,%r1)
    stc	%r5, 16(%r3,%r13)
    lb	%r5, 1(%r3,%r1)
    stc	%r5, 17(%r3,%r13)
    lb	%r5, 2(%r3,%r1)
    stc	%r5, 18(%r3,%r13)
    lb	%r5, 3(%r3,%r1)
    stc	%r5, 19(%r3,%r13)
    la	%r3, 4(%r3)
    cgrjlh	%r4, %r3, .LBB7_15
# %bb.16:                               # %bb.done.loopexit.unr-lcssa
    cgije	%r2, 0, .LBB7_19
.LBB7_17:                               # %next.130.i.epil.preheader
    la	%r4, 16(%r3,%r13)
    agr	%r1, %r3
.LBB7_18:                               # %next.130.i.epil
                                        # =>This Inner Loop Header: Depth=1
    lb	%r3, 0(%r1)
    stc	%r3, 0(%r4)
    la	%r4, 1(%r4)
    la	%r1, 1(%r1)
    brctg	%r2, .LBB7_18
.LBB7_19:
    lgr	%r12, %r0
.LBB7_20:                               # %bb.done
    lgr	%r2, %r12
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end7:
    .size	strdup, .Lfunc_end7-strdup
    .cfi_endproc
                                        # -- End function
    .globl	strncmp                         # -- Begin function strncmp
    .p2align	1
    .type	strncmp,@function
strncmp:                                # @strncmp
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    lhi	%r0, 0
    cgije	%r4, 0, .LBB8_15
# %bb.1:                                # %next.195.preheader
    lay	%r1, -3(%r4)
    lay	%r5, -2(%r4)
    lay	%r14, -1(%r4)
    lay	%r4, -4(%r4)
    lghi	%r13, 0
.LBB8_2:                                # %next.195
                                        # =>This Inner Loop Header: Depth=1
    llc	%r12, 0(%r13,%r2)
    llc	%r11, 0(%r13,%r3)
    crjlh	%r12, %r11, .LBB8_14
# %bb.3:                                # %next.206
                                        #   in Loop: Header=BB8_2 Depth=1
    cije	%r12, 0, .LBB8_15
# %bb.4:                                # %next.206
                                        #   in Loop: Header=BB8_2 Depth=1
    cgrje	%r14, %r13, .LBB8_15
# %bb.5:                                # %next.195.1
                                        #   in Loop: Header=BB8_2 Depth=1
    llc	%r12, 1(%r13,%r2)
    llc	%r11, 1(%r13,%r3)
    crjlh	%r12, %r11, .LBB8_14
# %bb.6:                                # %next.206.1
                                        #   in Loop: Header=BB8_2 Depth=1
    cije	%r12, 0, .LBB8_15
# %bb.7:                                # %next.206.1
                                        #   in Loop: Header=BB8_2 Depth=1
    cgrje	%r5, %r13, .LBB8_15
# %bb.8:                                # %next.195.2
                                        #   in Loop: Header=BB8_2 Depth=1
    llc	%r12, 2(%r13,%r2)
    llc	%r11, 2(%r13,%r3)
    crjlh	%r12, %r11, .LBB8_14
# %bb.9:                                # %next.206.2
                                        #   in Loop: Header=BB8_2 Depth=1
    cije	%r12, 0, .LBB8_15
# %bb.10:                               # %next.206.2
                                        #   in Loop: Header=BB8_2 Depth=1
    cgrje	%r1, %r13, .LBB8_15
# %bb.11:                               # %next.195.3
                                        #   in Loop: Header=BB8_2 Depth=1
    llc	%r12, 3(%r13,%r2)
    llc	%r11, 3(%r13,%r3)
    crjlh	%r12, %r11, .LBB8_14
# %bb.12:                               # %next.206.3
                                        #   in Loop: Header=BB8_2 Depth=1
    cije	%r12, 0, .LBB8_15
# %bb.13:                               # %next.206.3
                                        #   in Loop: Header=BB8_2 Depth=1
    cgr	%r4, %r13
    la	%r13, 4(%r13)
    jlh	.LBB8_2
    j	.LBB8_15
.LBB8_14:                               # %bb.result
    sr	%r12, %r11
    lr	%r0, %r12
.LBB8_15:                               # %common.ret
    lgfr	%r2, %r0
    lmg	%r11, %r15, 88(%r15)
    br	%r14
.Lfunc_end8:
    .size	strncmp, .Lfunc_end8-strncmp
                                        # -- End function
    .globl	strchr                          # -- Begin function strchr
    .p2align	1
    .type	strchr,@function
strchr:                                 # @strchr
# %bb.0:                                # %entry
    llc	%r4, 0(%r2)
    llcr	%r0, %r3
    crbe	%r4, %r0, 0(%r14)
.LBB9_1:                                # %next.224.preheader
    la	%r2, 4(%r2)
.LBB9_2:                                # %next.224
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r1, %r2
    tmll	%r4, 255
    lghi	%r2, 0
    je	.LBB9_11
# %bb.3:                                # %bb.loop
                                        #   in Loop: Header=BB9_2 Depth=1
    llc	%r3, -3(%r1)
    crje	%r3, %r0, .LBB9_12
# %bb.4:                                # %next.224.1
                                        #   in Loop: Header=BB9_2 Depth=1
    cije	%r3, 0, .LBB9_11
# %bb.5:                                # %bb.loop.1
                                        #   in Loop: Header=BB9_2 Depth=1
    llc	%r3, -2(%r1)
    crje	%r3, %r0, .LBB9_13
# %bb.6:                                # %next.224.2
                                        #   in Loop: Header=BB9_2 Depth=1
    cije	%r3, 0, .LBB9_11
# %bb.7:                                # %bb.loop.2
                                        #   in Loop: Header=BB9_2 Depth=1
    llc	%r3, -1(%r1)
    crje	%r3, %r0, .LBB9_14
# %bb.8:                                # %next.224.3
                                        #   in Loop: Header=BB9_2 Depth=1
    cije	%r3, 0, .LBB9_11
# %bb.9:                                # %bb.loop.3
                                        #   in Loop: Header=BB9_2 Depth=1
    llc	%r4, 0(%r1)
    la	%r2, 4(%r1)
    crjlh	%r4, %r0, .LBB9_2
# %bb.10:
    lgr	%r2, %r1
.LBB9_11:                               # %common.ret
    br	%r14
.LBB9_12:
    lay	%r2, -3(%r1)
    br	%r14
.LBB9_13:
    lay	%r2, -2(%r1)
    br	%r14
.LBB9_14:
    lay	%r2, -1(%r1)
    br	%r14
.Lfunc_end9:
    .size	strchr, .Lfunc_end9-strchr
                                        # -- End function
    .globl	strcspn                         # -- Begin function strcspn
    .p2align	1
    .type	strcspn,@function
strcspn:                                # @strcspn
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    llc	%r14, 0(%r2)
    cije	%r14, 0, .LBB10_13
# %bb.1:                                # %next.238.lr.ph
    lb	%r4, 0(%r3)
    la	%r3, 4(%r3)
    lghi	%r1, 0
    llcr	%r5, %r4
.LBB10_2:                               # %next.238
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB10_3 Depth 2
    llcr	%r0, %r14
    lgr	%r14, %r3
    lr	%r13, %r4
    crje	%r5, %r0, .LBB10_12
.LBB10_3:                               # %next.224.i
                                        #   Parent Loop BB10_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    tmll	%r13, 255
    je	.LBB10_11
# %bb.4:                                # %bb.loop.i
                                        #   in Loop: Header=BB10_3 Depth=2
    llc	%r13, -3(%r14)
    crje	%r13, %r0, .LBB10_12
# %bb.5:                                # %next.224.i.1
                                        #   in Loop: Header=BB10_3 Depth=2
    cije	%r13, 0, .LBB10_11
# %bb.6:                                # %bb.loop.i.1
                                        #   in Loop: Header=BB10_3 Depth=2
    llc	%r13, -2(%r14)
    crje	%r13, %r0, .LBB10_12
# %bb.7:                                # %next.224.i.2
                                        #   in Loop: Header=BB10_3 Depth=2
    cije	%r13, 0, .LBB10_11
# %bb.8:                                # %bb.loop.i.2
                                        #   in Loop: Header=BB10_3 Depth=2
    llc	%r13, -1(%r14)
    crje	%r13, %r0, .LBB10_12
# %bb.9:                                # %next.224.i.3
                                        #   in Loop: Header=BB10_3 Depth=2
    cije	%r13, 0, .LBB10_11
# %bb.10:                               # %bb.loop.i.3
                                        #   in Loop: Header=BB10_3 Depth=2
    llc	%r13, 0(%r14)
    la	%r14, 4(%r14)
    crjlh	%r13, %r0, .LBB10_3
    j	.LBB10_12
.LBB10_11:                              # %next.245
                                        #   in Loop: Header=BB10_2 Depth=1
    llc	%r14, 1(%r2,%r1)
    la	%r0, 1(%r1)
    lgr	%r1, %r0
    cijlh	%r14, 0, .LBB10_2
    j	.LBB10_14
.LBB10_12:
    lgr	%r0, %r1
    j	.LBB10_14
.LBB10_13:
    lghi	%r0, 0
.LBB10_14:                              # %bb.done
    lgr	%r2, %r0
    lmg	%r13, %r15, 104(%r15)
    br	%r14
.Lfunc_end10:
    .size	strcspn, .Lfunc_end10-strcspn
                                        # -- End function
    .globl	strstr                          # -- Begin function strstr
    .p2align	1
    .type	strstr,@function
strstr:                                 # @strstr
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    lghi	%r5, -1
.LBB11_1:                               # %bb.loop.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r1, %r3
    agr	%r1, %r5
    cli	1(%r1), 0
    je	.LBB11_5
# %bb.2:                                # %bb.loop.i.1
                                        #   in Loop: Header=BB11_1 Depth=1
    cli	2(%r1), 0
    je	.LBB11_6
# %bb.3:                                # %bb.loop.i.2
                                        #   in Loop: Header=BB11_1 Depth=1
    cli	3(%r1), 0
    je	.LBB11_25
# %bb.4:                                # %bb.loop.i.3
                                        #   in Loop: Header=BB11_1 Depth=1
    cli	4(%r1), 0
    la	%r5, 4(%r5)
    jlh	.LBB11_1
    j	.LBB11_7
.LBB11_5:                               # %strlen.exitsplitsplitsplit
    la	%r5, 1(%r5)
    cgijlh	%r5, 0, .LBB11_8
    j	.LBB11_26
.LBB11_6:                               # %bb.loop.i.1.strlen.exitsplitsplit_crit_edge
    la	%r5, 2(%r5)
.LBB11_7:                               # %strlen.exit
    cgije	%r5, 0, .LBB11_26
.LBB11_8:                               # %bb.loop.preheader
    cli	0(%r2), 0
    je	.LBB11_27
# %bb.9:                                # %next.195.i.preheader.preheader
    lay	%r0, -3(%r5)
    lay	%r1, -2(%r5)
    lay	%r4, -1(%r5)
    lay	%r5, -4(%r5)
    lgr	%r14, %r2
.LBB11_10:                              # %next.195.i.preheader
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB11_11 Depth 2
    lghi	%r2, 0
.LBB11_11:                              # %next.195.i
                                        #   Parent Loop BB11_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    llc	%r13, 0(%r2,%r14)
    llc	%r12, 0(%r2,%r3)
    crjlh	%r13, %r12, .LBB11_23
# %bb.12:                               # %next.206.i
                                        #   in Loop: Header=BB11_11 Depth=2
    cgrje	%r4, %r2, .LBB11_24
# %bb.13:                               # %next.206.i
                                        #   in Loop: Header=BB11_11 Depth=2
    cije	%r13, 0, .LBB11_24
# %bb.14:                               # %next.195.i.1
                                        #   in Loop: Header=BB11_11 Depth=2
    llc	%r13, 1(%r2,%r14)
    llc	%r12, 1(%r2,%r3)
    crjlh	%r13, %r12, .LBB11_23
# %bb.15:                               # %next.206.i.1
                                        #   in Loop: Header=BB11_11 Depth=2
    cgrje	%r1, %r2, .LBB11_24
# %bb.16:                               # %next.206.i.1
                                        #   in Loop: Header=BB11_11 Depth=2
    cije	%r13, 0, .LBB11_24
# %bb.17:                               # %next.195.i.2
                                        #   in Loop: Header=BB11_11 Depth=2
    llc	%r13, 2(%r2,%r14)
    llc	%r12, 2(%r2,%r3)
    crjlh	%r13, %r12, .LBB11_23
# %bb.18:                               # %next.206.i.2
                                        #   in Loop: Header=BB11_11 Depth=2
    cgrje	%r0, %r2, .LBB11_24
# %bb.19:                               # %next.206.i.2
                                        #   in Loop: Header=BB11_11 Depth=2
    cije	%r13, 0, .LBB11_24
# %bb.20:                               # %next.195.i.3
                                        #   in Loop: Header=BB11_11 Depth=2
    llc	%r13, 3(%r2,%r14)
    llc	%r12, 3(%r2,%r3)
    crjlh	%r13, %r12, .LBB11_23
# %bb.21:                               # %next.206.i.3
                                        #   in Loop: Header=BB11_11 Depth=2
    cgrje	%r5, %r2, .LBB11_24
# %bb.22:                               # %next.206.i.3
                                        #   in Loop: Header=BB11_11 Depth=2
    la	%r2, 4(%r2)
    cijlh	%r13, 0, .LBB11_11
    j	.LBB11_24
.LBB11_23:                              # %next.269
                                        #   in Loop: Header=BB11_10 Depth=1
    cli	1(%r14), 0
    la	%r14, 1(%r14)
    lghi	%r2, 0
    jlh	.LBB11_10
    j	.LBB11_26
.LBB11_24:                              # %bb.done.loopexit
    lgr	%r2, %r14
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.LBB11_25:                              # %bb.loop.i.2.strlen.exitsplit_crit_edge
    la	%r5, 3(%r5)
    cgijlh	%r5, 0, .LBB11_8
.LBB11_26:                              # %common.ret
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.LBB11_27:
    lghi	%r2, 0
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.Lfunc_end11:
    .size	strstr, .Lfunc_end11-strstr
                                        # -- End function
    .globl	asmx_host_big_endian            # -- Begin function asmx_host_big_endian
    .p2align	1
    .type	asmx_host_big_endian,@function
asmx_host_big_endian:                   # @asmx_host_big_endian
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    brasl	%r14, asmx_host_assets@PLT
    llgc	%r2, 36(%r2)
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end12:
    .size	asmx_host_big_endian, .Lfunc_end12-asmx_host_big_endian
    .cfi_endproc
                                        # -- End function
    .globl	htonl                           # -- Begin function htonl
    .p2align	1
    .type	htonl,@function
htonl:                                  # @htonl
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r2
    brasl	%r14, asmx_host_assets@PLT
    cli	36(%r2), 0
    jlh	.LBB13_2
# %bb.1:
    lrvr	%r13, %r13
.LBB13_2:                               # %entry
    lgfr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end13:
    .size	htonl, .Lfunc_end13-htonl
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
