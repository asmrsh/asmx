    .file	"<stdin>"
    .text
    .globl	asmx_rv_fp_name                 # -- Begin function asmx_rv_fp_name
    .p2align	1
    .type	asmx_rv_fp_name,@function
asmx_rv_fp_name:                        # @asmx_rv_fp_name
# %bb.0:                                # %entry
    lghi	%r0, 0
    clgijh	%r2, 31, .LBB0_2
# %bb.1:                                # %entry
    mghi	%r2, 7
    larl	%r1, rv_fp_names@GOT
    ag	%r2, 0(%r1)
    lgr	%r0, %r2
.LBB0_2:                                # %entry
    lgr	%r2, %r0
    br	%r14
.Lfunc_end0:
    .size	asmx_rv_fp_name, .Lfunc_end0-asmx_rv_fp_name
                                        # -- End function
    .globl	asmx_rv_fp_register             # -- Begin function asmx_rv_fp_register
    .p2align	1
    .type	asmx_rv_fp_register,@function
asmx_rv_fp_register:                    # @asmx_rv_fp_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cli	0(%r2), 102
    lghi	%r13, 0
    jlh	.LBB1_19
# %bb.1:                                # %next.21
    lgr	%r12, %r3
    llc	%r0, 1(%r2)
    cije	%r0, 116, .LBB1_11
# %bb.2:                                # %next.21
    cije	%r0, 115, .LBB1_7
# %bb.3:                                # %next.21
    cijlh	%r0, 97, .LBB1_16
# %bb.4:                                # %bb.argument
    la	%r2, 2(%r2)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB1_19
# %bb.5:                                # %next.35
    lrvg	%r1, 0(%r12)
    clgijh	%r1, 7, .LBB1_19
# %bb.6:                                # %next.41
    la	%r0, 10(%r1)
    clgijh	%r0, 31, .LBB1_19
    j	.LBB1_18
.LBB1_7:                                # %bb.saved
    la	%r2, 2(%r2)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB1_19
# %bb.8:                                # %next.52
    lrvg	%r1, 0(%r12)
    clgijh	%r1, 11, .LBB1_19
# %bb.9:                                # %next.58
    lghi	%r0, 8
    clgijl	%r1, 2, .LBB1_15
# %bb.10:                               # %next.58
    lghi	%r0, 16
    j	.LBB1_15
.LBB1_11:                               # %bb.temporary
    la	%r2, 2(%r2)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB1_19
# %bb.12:                               # %next.74
    lrvg	%r1, 0(%r12)
    clgijh	%r1, 11, .LBB1_19
# %bb.13:                               # %next.80
    lghi	%r0, 0
    clgijl	%r1, 8, .LBB1_15
# %bb.14:                               # %next.80
    lghi	%r0, 20
.LBB1_15:                               # %next.58
    agr	%r0, %r1
    clgijh	%r0, 31, .LBB1_19
    j	.LBB1_18
.LBB1_16:                               # %bb.raw
    la	%r2, 1(%r2)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB1_19
# %bb.17:                               # %next.94
    lrvg	%r0, 0(%r12)
    clgijh	%r0, 31, .LBB1_19
.LBB1_18:                               # %bb.name
    mghi	%r0, 7
    larl	%r1, rv_fp_names@GOT
    ag	%r0, 0(%r1)
    lgr	%r13, %r0
.LBB1_19:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_rv_fp_register, .Lfunc_end1-asmx_rv_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_box_float               # -- Begin function asmx_rv_box_float
    .p2align	1
    .type	asmx_rv_box_float,@function
asmx_rv_box_float:                      # @asmx_rv_box_float
    .cfi_startproc
# %bb.0:                                # %entry
    lgrl	%r0, rv_fp_box@GOT
    lgr	%r5, %r4
    lgr	%r4, %r3
    lgr	%r3, %r0
    jg	asmx_render@PLT
.Lfunc_end2:
    .size	asmx_rv_box_float, .Lfunc_end2-asmx_rv_box_float
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_return_float            # -- Begin function asmx_rv_return_float
    .p2align	1
    .type	asmx_rv_return_float,@function
asmx_rv_return_float:                   # @asmx_rv_return_float
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r0, rv_fp_unbox0@GOT
    lgr	%r5, %r4
    lgr	%r13, %r3
    lgr	%r3, %r0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, rv_fp_return@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r13, %r15, 264(%r15)
    jg	asmx_render@PLT
.Lfunc_end3:
    .size	asmx_rv_return_float, .Lfunc_end3-asmx_rv_return_float
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_rounding                  # -- Begin function rv_fp_rounding
    .p2align	1
    .type	rv_fp_rounding,@function
rv_fp_rounding:                         # @rv_fp_rounding
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r3, rv_fp_rne@GOT
    lgr	%r13, %r2
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_2
# %bb.1:                                # %common.ret
    lghi	%r2, 1
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.LBB4_2:                                # %next.150
    lgrl	%r3, rv_fp_dyn@GOT
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    jg	asmx_streq@PLT
.Lfunc_end4:
    .size	rv_fp_rounding, .Lfunc_end4-rv_fp_rounding
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_canonicalize              # -- Begin function rv_fp_canonicalize
    .p2align	1
    .type	rv_fp_canonicalize,@function
rv_fp_canonicalize:                     # @rv_fp_canonicalize
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    lgr	%r1, %r3
    cgijlh	%r5, 0, .LBB5_2
# %bb.1:
    lgrl	%r5, rv_fp_f64@GOT
    lgrl	%r0, rv_fp_nan64@GOT
    j	.LBB5_3
.LBB5_2:                                # %entry
    lgrl	%r5, rv_fp_f32@GOT
    lgrl	%r0, rv_fp_nan32@GOT
.LBB5_3:                                # %entry
    lr	%r3, %r4
    srl	%r3, 8
    lr	%r14, %r4
    srl	%r14, 16
    srlg	%r13, %r4, 32
    srlg	%r12, %r4, 40
    srlg	%r11, %r4, 48
    srlg	%r10, %r4, 56
    stc	%r4, 8(%r1)
    srl	%r4, 24
    stc	%r10, 15(%r1)
    stc	%r11, 14(%r1)
    stc	%r12, 13(%r1)
    stc	%r13, 12(%r1)
    stc	%r4, 11(%r1)
    stc	%r14, 10(%r1)
    stc	%r3, 9(%r1)
    lr	%r4, %r0
    srl	%r4, 8
    lr	%r14, %r0
    srl	%r14, 16
    srlg	%r13, %r0, 32
    srlg	%r3, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 16(%r1)
    srl	%r0, 24
    stc	%r11, 23(%r1)
    stc	%r12, 22(%r1)
    stc	%r3, 21(%r1)
    lgrl	%r3, rv_fp_canonical@GOT
    stc	%r13, 20(%r1)
    stc	%r0, 19(%r1)
    stc	%r14, 18(%r1)
    stc	%r4, 17(%r1)
    lgr	%r4, %r1
    lmg	%r10, %r15, 80(%r15)
    jg	asmx_render@PLT
.Lfunc_end5:
    .size	rv_fp_canonicalize, .Lfunc_end5-rv_fp_canonicalize
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_memory                    # -- Begin function rv_fp_memory
    .p2align	1
    .type	rv_fp_memory,@function
rv_fp_memory:                           # @rv_fp_memory
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r8, %r15, 64(%r15)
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
    lghi	%r10, 0
    cgijlh	%r5, 7, .LBB6_13
# %bb.1:                                # %next.203
    lgr	%r9, %r4
    lgr	%r13, %r3
    lgr	%r8, %r2
    lrvg	%r2, 8(%r4)
    brasl	%r14, asmx_rv_fp_register@PLT
    cgije	%r2, 0, .LBB6_13
# %bb.2:                                # %next.212
    lgr	%r12, %r2
    lrvg	%r11, 24(%r9)
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB6_13
# %bb.3:                                # %next.221
    lrvg	%r1, 32(%r9)
    cli	0(%r1), 40
    jlh	.LBB6_13
# %bb.4:                                # %next.229
    lrvg	%r1, 48(%r9)
    cli	0(%r1), 41
    jlh	.LBB6_13
# %bb.5:                                # %next.237
    lrvg	%r2, 40(%r9)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB6_13
# %bb.6:                                # %next.244
    lg	%r10, 320(%r15)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 8(%r13)
    lr	%r9, %r12
    srl	%r9, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r9, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 16(%r13)
    srl	%r2, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r2, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    cgijlh	%r6, 0, .LBB6_8
# %bb.7:
    lgrl	%r0, rv_fp_load64@GOT
    lgrl	%r3, rv_fp_store64@GOT
    j	.LBB6_9
.LBB6_8:                                # %next.244
    lgrl	%r0, rv_fp_load32@GOT
    lgrl	%r3, rv_fp_store32@GOT
.LBB6_9:                                # %next.244
    lgr	%r2, %r8
    cgije	%r10, 0, .LBB6_11
# %bb.10:                               # %next.244
    lgr	%r3, %r0
.LBB6_11:                               # %next.244
    lgr	%r4, %r13
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    ngr	%r10, %r6
    lghi	%r10, 1
    je	.LBB6_13
# %bb.12:                               # %next.280
    lgrl	%r3, rv_fp_box@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
.LBB6_13:                               # %common.ret
    lgr	%r2, %r10
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end6:
    .size	rv_fp_memory, .Lfunc_end6-rv_fp_memory
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_integer_type              # -- Begin function rv_fp_integer_type
    .p2align	1
    .type	rv_fp_integer_type,@function
rv_fp_integer_type:                     # @rv_fp_integer_type
# %bb.0:                                # %entry
    lgr	%r1, %r2
    llc	%r0, 0(%r2)
    cije	%r0, 108, .LBB7_2
# %bb.1:                                # %entry
    lghi	%r2, 0
    ciblh	%r0, 119, 0(%r14)
.LBB7_2:                                # %next.301
    cli	1(%r1), 117
    ipm	%r1
    afi	%r1, -268435456
    risbg	%r1, %r1, 63, 191, 33
    lghi	%r2, 1
    cije	%r0, 119, .LBB7_4
# %bb.3:                                # %next.301
    lghi	%r2, 3
.LBB7_4:                                # %next.301
    agr	%r2, %r1
    br	%r14
.Lfunc_end7:
    .size	rv_fp_integer_type, .Lfunc_end7-rv_fp_integer_type
                                        # -- End function
    .globl	rv_fp_integer_convert           # -- Begin function rv_fp_integer_convert
    .p2align	1
    .type	rv_fp_integer_convert,@function
rv_fp_integer_convert:                  # @rv_fp_integer_convert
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
    llc	%r7, 5(%r6)
    lgr	%r1, %r2
    lr	%r0, %r7
    ahi	%r0, -100
    lghi	%r2, 0
    clijh	%r0, 19, .LBB8_18
# %bb.1:                                # %entry
    llgfr	%r0, %r0
    sllg	%r14, %r0, 2
    larl	%r13, .LJTI8_0
    agf	%r13, 0(%r14,%r13)
    br	%r13
.LBB8_2:                                # %bb.decode_integer_source
    llc	%r0, 7(%r6)
    cije	%r0, 119, .LBB8_4
# %bb.3:                                # %bb.decode_integer_source
    cijlh	%r0, 108, .LBB8_18
.LBB8_4:                                # %rv_fp_integer_type.exit106
    cli	8(%r6), 117
    ipm	%r14
    afi	%r14, -268435456
    risbg	%r14, %r14, 63, 191, 33
    lghi	%r8, 1
    cije	%r0, 119, .LBB8_6
# %bb.5:                                # %rv_fp_integer_type.exit106
    lghi	%r8, 3
.LBB8_6:                                # %rv_fp_integer_type.exit106
    agr	%r8, %r14
    lr	%r0, %r7
    j	.LBB8_11
.LBB8_7:                                # %rv_fp_integer_type.exit
    cli	6(%r6), 117
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    lghi	%r8, 1
    cije	%r7, 119, .LBB8_9
# %bb.8:                                # %rv_fp_integer_type.exit
    lghi	%r8, 3
.LBB8_9:                                # %rv_fp_integer_type.exit
    agr	%r8, %r0
    risbg	%r0, %r8, 63, 191, 0
    lgr	%r14, %r0
    xilf	%r14, 7
    agr	%r14, %r6
    cli	0(%r14), 46
    jlh	.LBB8_18
# %bb.10:                               # %next.349
    sgr	%r6, %r0
    lb	%r0, 8(%r6)
.LBB8_11:                               # %bb.precision_kind
    llcr	%r9, %r0
    cije	%r9, 115, .LBB8_13
# %bb.12:                               # %bb.precision_kind
    cijlh	%r9, 100, .LBB8_18
.LBB8_13:                               # %next.371
    cijlh	%r9, 115, .LBB8_19
# %bb.14:
    lgrl	%r13, rv_fp_f32@GOT
    cgije	%r5, 6, .LBB8_20
.LBB8_15:                               # %next.385
    cije	%r7, 115, .LBB8_17
# %bb.16:                               # %next.385
    cijlh	%r7, 100, .LBB8_18
.LBB8_17:                               # %next.387
    lgr	%r6, %r1
    lgr	%r11, %r3
    cgije	%r5, 4, .LBB8_26
.LBB8_18:                               # %common.ret
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB8_19:                               # %next.371
    lgrl	%r13, rv_fp_f64@GOT
    cgijlh	%r5, 6, .LBB8_15
.LBB8_20:                               # %bb.rounding
    lrvg	%r5, 32(%r4)
    cli	0(%r5), 44
    jlh	.LBB8_18
# %bb.21:                               # %next.399
    lgr	%r6, %r1
    lgr	%r11, %r3
    lgr	%r10, %r4
    lrvg	%r12, 40(%r4)
    cije	%r7, 100, .LBB8_23
# %bb.22:                               # %next.399
    cijlh	%r7, 115, .LBB8_25
.LBB8_23:                               # %bb.nearest
    lgrl	%r3, rv_fp_rne@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    lgr	%r4, %r10
    cgijlh	%r2, 0, .LBB8_26
# %bb.24:                               # %rv_fp_rounding.exit
    lgrl	%r3, rv_fp_dyn@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    lgr	%r4, %r10
    ltgr	%r0, %r2
    lghi	%r2, 0
    jlh	.LBB8_26
    j	.LBB8_18
.LBB8_25:                               # %next.403
    lgrl	%r3, rv_fp_rtz@GOT
    lgr	%r2, %r12
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    lgr	%r4, %r10
    je	.LBB8_18
.LBB8_26:                               # %bb.operands
    lrvg	%r2, 8(%r4)
    lrvg	%r10, 24(%r4)
    cije	%r7, 100, .LBB8_28
# %bb.27:                               # %bb.operands
    cijlh	%r7, 115, .LBB8_33
.LBB8_28:                               # %bb.from_integer
    lgr	%r3, %r11
    brasl	%r14, asmx_rv_fp_register@PLT
    cgije	%r2, 0, .LBB8_37
# %bb.29:                               # %next.543
    lgr	%r12, %r2
    lgr	%r2, %r10
    brasl	%r14, asmx_rv_register@PLT
    ltgr	%r5, %r2
    lghi	%r2, 0
    je	.LBB8_18
# %bb.30:                               # %next.548
    lgr	%r1, %r6
    cgijh	%r8, 2, .LBB8_40
# %bb.31:                               # %next.550
    tmll	%r8, 1
    jne	.LBB8_38
# %bb.32:
    lgrl	%r3, rv_fp_zero_integer@GOT
    j	.LBB8_39
.LBB8_33:                               # %next.422
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB8_37
# %bb.34:                               # %next.427
    lgr	%r12, %r2
    lgr	%r2, %r10
    lgr	%r3, %r11
    brasl	%r14, asmx_rv_fp_register@PLT
    ltgr	%r5, %r2
    lghi	%r2, 0
    je	.LBB8_18
# %bb.35:                               # %next.434
    lgr	%r1, %r6
    cli	0(%r12), 48
    jlh	.LBB8_47
# %bb.36:                               # %bb.nop_result
    mvi	0(%r1), 0
    j	.LBB8_46
.LBB8_37:
    lghi	%r2, 0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB8_38:                               # %next.550
    lgrl	%r3, rv_fp_sign_integer@GOT
.LBB8_39:                               # %next.550
    lgr	%r2, %r1
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    lgrl	%r5, rv_fp_integer@GOT
    lgr	%r1, %r2
.LBB8_40:                               # %bb.to_float
    tmll	%r8, 1
    jne	.LBB8_42
# %bb.41:
    lgrl	%r0, rv_fp_unsigned@GOT
    j	.LBB8_43
.LBB8_42:                               # %bb.to_float
    lgrl	%r0, rv_fp_signed@GOT
.LBB8_43:                               # %bb.to_float
    lgr	%r4, %r11
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r14, %r0, 32
    srlg	%r11, %r0, 40
    srlg	%r10, %r0, 48
    srlg	%r8, %r0, 56
    stc	%r0, 0(%r4)
    srl	%r0, 24
    stc	%r8, 7(%r4)
    stc	%r10, 6(%r4)
    stc	%r11, 5(%r4)
    stc	%r14, 4(%r4)
    stc	%r0, 3(%r4)
    stc	%r3, 2(%r4)
    stc	%r2, 1(%r4)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r2, %r12
    srl	%r2, 16
    srlg	%r3, %r12, 32
    srlg	%r14, %r12, 40
    srlg	%r11, %r12, 48
    srlg	%r10, %r12, 56
    stc	%r12, 8(%r4)
    lr	%r8, %r12
    srl	%r8, 24
    stc	%r10, 15(%r4)
    stc	%r11, 14(%r4)
    stc	%r14, 13(%r4)
    stc	%r3, 12(%r4)
    stc	%r8, 11(%r4)
    stc	%r2, 10(%r4)
    stc	%r0, 9(%r4)
    lr	%r0, %r5
    srl	%r0, 8
    lr	%r2, %r5
    srl	%r2, 16
    srlg	%r14, %r5, 32
    srlg	%r3, %r5, 40
    srlg	%r11, %r5, 48
    srlg	%r10, %r5, 56
    stc	%r5, 16(%r4)
    srl	%r5, 24
    stc	%r10, 23(%r4)
    stc	%r11, 22(%r4)
    stc	%r3, 21(%r4)
    lgrl	%r3, rv_fp_arithmetic0@GOT
    stc	%r14, 20(%r4)
    stc	%r5, 19(%r4)
    stc	%r2, 18(%r4)
    stc	%r0, 17(%r4)
    lgr	%r2, %r1
    lgr	%r11, %r4
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lghi	%r2, 1
    cijlh	%r9, 115, .LBB8_18
# %bb.44:                               # %next.593
    lgrl	%r3, rv_fp_box@GOT
    lgr	%r2, %r0
    lgr	%r4, %r11
.LBB8_45:                               # %common.ret
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
.LBB8_46:                               # %common.ret
    lghi	%r2, 1
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB8_47:                               # %next.440
    cijlh	%r9, 115, .LBB8_49
# %bb.48:                               # %next.442
    lgrl	%r3, rv_fp_unbox0@GOT
    lgr	%r2, %r1
    lgr	%r10, %r11
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    lgrl	%r5, rv_fp_value0@GOT
    lgr	%r1, %r2
    j	.LBB8_50
.LBB8_49:
    lgr	%r10, %r11
.LBB8_50:                               # %bb.to_integer
    tmll	%r8, 1
    jne	.LBB8_52
# %bb.51:
    lgrl	%r4, rv_fp_sat_unsigned32@GOT
    lgrl	%r3, rv_fp_sat_unsigned64@GOT
    lgrl	%r0, rv_fp_unsigned_max32@GOT
    lgrl	%r11, rv_fp_unsigned_max64@GOT
    j	.LBB8_53
.LBB8_52:                               # %bb.to_integer
    lgrl	%r4, rv_fp_sat_signed32@GOT
    lgrl	%r3, rv_fp_sat_signed64@GOT
    lgrl	%r0, rv_fp_signed_max32@GOT
    lgrl	%r11, rv_fp_signed_max64@GOT
.LBB8_53:                               # %bb.to_integer
    lgr	%r2, %r10
    cghi	%r8, 2
    jh	.LBB8_55
# %bb.54:                               # %bb.to_integer
    lgr	%r3, %r4
.LBB8_55:                               # %bb.to_integer
    lr	%r4, %r3
    srl	%r4, 8
    lr	%r14, %r3
    srl	%r14, 16
    srlg	%r10, %r3, 32
    srlg	%r9, %r3, 40
    srlg	%r7, %r3, 48
    srlg	%r6, %r3, 56
    stc	%r3, 0(%r2)
    srl	%r3, 24
    stc	%r6, 7(%r2)
    stc	%r7, 6(%r2)
    stc	%r9, 5(%r2)
    stc	%r10, 4(%r2)
    stc	%r3, 3(%r2)
    stc	%r14, 2(%r2)
    stc	%r4, 1(%r2)
    lr	%r3, %r12
    srl	%r3, 8
    lr	%r4, %r12
    srl	%r4, 16
    srlg	%r14, %r12, 32
    srlg	%r10, %r12, 40
    srlg	%r9, %r12, 48
    srlg	%r7, %r12, 56
    stc	%r12, 8(%r2)
    lr	%r6, %r12
    srl	%r6, 24
    stc	%r7, 15(%r2)
    stc	%r9, 14(%r2)
    stc	%r10, 13(%r2)
    stc	%r14, 12(%r2)
    stc	%r6, 11(%r2)
    stc	%r4, 10(%r2)
    stc	%r3, 9(%r2)
    lr	%r4, %r5
    srl	%r4, 8
    lr	%r14, %r5
    srl	%r14, 16
    srlg	%r3, %r5, 32
    srlg	%r10, %r5, 40
    srlg	%r9, %r5, 48
    srlg	%r7, %r5, 56
    stc	%r5, 16(%r2)
    srl	%r5, 24
    stc	%r7, 23(%r2)
    stc	%r9, 22(%r2)
    stc	%r10, 21(%r2)
    stc	%r3, 20(%r2)
    lgrl	%r3, rv_fp_check_nan@GOT
    stc	%r5, 19(%r2)
    stc	%r14, 18(%r2)
    lgr	%r10, %r2
    stc	%r4, 17(%r2)
    jh	.LBB8_57
# %bb.56:                               # %bb.to_integer
    lgr	%r11, %r0
.LBB8_57:                               # %bb.to_integer
    lgr	%r2, %r1
    lgr	%r4, %r10
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, rv_fp_arithmetic0@GOT
    lgr	%r4, %r10
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, rv_fp_saturate_nan@GOT
    lgr	%r4, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lghi	%r2, 1
    cgijh	%r8, 2, .LBB8_18
# %bb.58:                               # %next.526
    lgrl	%r3, rv_fp_sign_result@GOT
    lgr	%r2, %r0
    lgr	%r4, %r10
    j	.LBB8_45
.Lfunc_end8:
    .size	rv_fp_integer_convert, .Lfunc_end8-rv_fp_integer_convert
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI8_0:
    .long	.LBB8_2-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_7-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_2-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
    .long	.LBB8_7-.LJTI8_0
                                        # -- End function
    .text
    .globl	asmx_lower_rv_float             # -- Begin function asmx_lower_rv_float
    .p2align	1
    .type	asmx_lower_rv_float,@function
asmx_lower_rv_float:                    # @asmx_lower_rv_float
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
    aghi	%r15, -192
    .cfi_def_cfa_offset 352
    lgr	%r11, %r2
    lghi	%r2, 0
    clgijl	%r5, 4, .LBB9_23
# %bb.1:                                # %next.613
    lrvg	%r6, 0(%r4)
    cli	0(%r6), 102
    jlh	.LBB9_23
# %bb.2:                                # %next.621
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 44
    jlh	.LBB9_23
# %bb.3:                                # %next.629
    lgr	%r10, %r5
    stg	%r3, 184(%r15)                  # 8-byte Spill
    lrvg	%r7, 8(%r4)
    lgrl	%r3, rv_fp_to_d@GOT
    lgr	%r9, %r4
    lrvg	%r8, 24(%r4)
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    lghi	%r12, 0
    jlh	.LBB9_5
# %bb.4:                                # %next.642
    lgrl	%r3, rv_fp_to_s@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    lghi	%r12, 1
    je	.LBB9_11
.LBB9_5:                                # %bb.bits_to_float
    cgijlh	%r10, 4, .LBB9_23
# %bb.6:                                # %next.1070
    lgr	%r2, %r7
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_rv_fp_register@PLT
    lgr	%r10, %r2
    lgr	%r2, %r8
    brasl	%r14, asmx_rv_register@PLT
    lgr	%r5, %r2
    lhi	%r13, 1
.LBB9_7:                                # %bb.bit_move
    lghi	%r2, 0
    cgije	%r10, 0, .LBB9_23
# %bb.8:                                # %bb.bit_move
    lg	%r4, 184(%r15)                  # 8-byte Reload
    cgije	%r5, 0, .LBB9_23
# %bb.9:                                # %next.1094
    lgr	%r1, %r11
    cli	0(%r10), 48
    jlh	.LBB9_15
.LBB9_10:                               # %bb.nop_result
    mvi	0(%r1), 0
    j	.LBB9_22
.LBB9_11:                               # %next.650
    lgrl	%r3, rv_fp_from_d@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    ipm	%r13
    cgijlh	%r2, 0, .LBB9_13
# %bb.12:                               # %next.658
    lgrl	%r3, rv_fp_from_s@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_24
.LBB9_13:                               # %bb.bits_to_integer
    cgijlh	%r10, 4, .LBB9_80
# %bb.14:                               # %next.1082
    afi	%r13, 1879048192
    srl	%r13, 31
    lgr	%r2, %r7
    brasl	%r14, asmx_rv_register@PLT
    lgr	%r10, %r2
    lgr	%r2, %r8
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_rv_fp_register@PLT
    lgr	%r5, %r2
    lghi	%r12, 0
    j	.LBB9_7
.LBB9_15:                               # %next.1100
    cije	%r13, 0, .LBB9_17
# %bb.16:
    lgrl	%r3, rv_fp_mov@GOT
    j	.LBB9_18
.LBB9_17:                               # %next.1100
    lgrl	%r3, rv_fp_mov32@GOT
.LBB9_18:                               # %next.1100
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r14, %r10, 32
    srlg	%r13, %r10, 40
    srlg	%r11, %r10, 48
    srlg	%r9, %r10, 56
    stc	%r10, 8(%r4)
    lr	%r8, %r10
    srl	%r8, 24
    stc	%r9, 15(%r4)
    stc	%r11, 14(%r4)
    stc	%r13, 13(%r4)
    stc	%r14, 12(%r4)
    stc	%r8, 11(%r4)
    stc	%r2, 10(%r4)
    stc	%r0, 9(%r4)
    lgr	%r2, %r1
    brasl	%r14, asmx_render@PLT
.LBB9_19:                               # %bb.box
    lgr	%r0, %r2
.LBB9_20:                               # %bb.box
    lghi	%r2, 1
    cgije	%r12, 0, .LBB9_23
# %bb.21:                               # %next.993
    lgrl	%r3, rv_fp_box@GOT
    lgr	%r2, %r0
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
.LBB9_22:                               # %common.ret
    lghi	%r2, 1
.LBB9_23:                               # %common.ret
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB9_24:                               # %next.666
    lgrl	%r3, rv_fp_ext@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    ltgr	%r13, %r2
    lghi	%r2, 0
    lghi	%r12, 0
    jlh	.LBB9_26
# %bb.25:                               # %next.674
    lgrl	%r3, rv_fp_trunc@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    lghi	%r12, 1
    je	.LBB9_34
.LBB9_26:                               # %bb.extend
    cgije	%r10, 4, .LBB9_30
# %bb.27:                               # %bb.extend
    cgijlh	%r10, 6, .LBB9_23
# %bb.28:                               # %next.1126
    lrvg	%r1, 32(%r9)
    cli	0(%r1), 44
    jlh	.LBB9_23
# %bb.29:                               # %next.1134
    lrvg	%r2, 40(%r9)
    brasl	%r14, rv_fp_rounding@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB9_23
.LBB9_30:                               # %bb.cast
    lgr	%r2, %r7
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_rv_fp_register@PLT
    cgije	%r2, 0, .LBB9_80
# %bb.31:                               # %next.1148
    lgr	%r10, %r2
    lgr	%r2, %r8
    lg	%r9, 184(%r15)                  # 8-byte Reload
    lgr	%r3, %r9
    brasl	%r14, asmx_rv_fp_register@PLT
    ltgr	%r5, %r2
    lghi	%r2, 0
    je	.LBB9_23
# %bb.32:                               # %next.1155
    cgije	%r13, 0, .LBB9_37
# %bb.33:                               # %next.1157
    lgrl	%r3, rv_fp_unbox0@GOT
    lgr	%r2, %r11
    lg	%r4, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lg	%r9, 184(%r15)                  # 8-byte Reload
    lgrl	%r5, rv_fp_value0@GOT
    lgrl	%r3, rv_fp_extend@GOT
    lgr	%r11, %r2
    j	.LBB9_38
.LBB9_34:                               # %next.682
    lgrl	%r3, rv_fp_convert@GOT
    lghi	%r4, 5
    lgr	%r2, %r6
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB9_40
# %bb.35:                               # %next.691
    lgrl	%r3, rv_fp_flw@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_41
# %bb.36:                               # %bb.load_single
    lghi	%r6, 1
    j	.LBB9_43
.LBB9_37:
    lgrl	%r3, rv_fp_narrow@GOT
.LBB9_38:                               # %bb.cast_conversion
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r14, %r10, 48
    srlg	%r13, %r10, 56
    stc	%r10, 8(%r9)
    lr	%r8, %r10
    srl	%r8, 24
    stc	%r13, 15(%r9)
    stc	%r14, 14(%r9)
    stc	%r4, 13(%r9)
    stc	%r2, 12(%r9)
    stc	%r8, 11(%r9)
    stc	%r1, 10(%r9)
    stc	%r0, 9(%r9)
    lgr	%r2, %r11
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r9
.LBB9_39:                               # %bb.box
    lgr	%r4, %r10
    lgr	%r5, %r12
    brasl	%r14, rv_fp_canonicalize@PLT
    j	.LBB9_19
.LBB9_40:                               # %bb.conversion
    lgr	%r2, %r11
    lg	%r3, 184(%r15)                  # 8-byte Reload
    lgr	%r4, %r9
    lgr	%r5, %r10
    brasl	%r14, rv_fp_integer_convert@PLT
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB9_41:                               # %next.699
    lgrl	%r3, rv_fp_fld@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_45
# %bb.42:                               # %bb.load_double
    lghi	%r6, 0
.LBB9_43:                               # %bb.load_single
    mvghi	160(%r15), 1
.LBB9_44:                               # %bb.load_single
    lgr	%r2, %r11
    lg	%r3, 184(%r15)                  # 8-byte Reload
    lgr	%r4, %r9
    lgr	%r5, %r10
    brasl	%r14, rv_fp_memory@PLT
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB9_45:                               # %next.707
    lgrl	%r3, rv_fp_fsw@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_47
# %bb.46:                               # %bb.store_single
    lghi	%r6, 1
    mvghi	160(%r15), 0
    j	.LBB9_44
.LBB9_47:                               # %next.715
    lgrl	%r3, rv_fp_fsd@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_49
# %bb.48:                               # %bb.store_double
    lghi	%r6, 0
    mvghi	160(%r15), 0
    j	.LBB9_44
.LBB9_49:                               # %next.728.preheader
    lgrl	%r12, rv_fp_operations@GOT
    la	%r1, 18(%r12)
    stg	%r1, 176(%r15)                  # 8-byte Spill
    j	.LBB9_51
.LBB9_50:                               # %bb.advance
                                        #   in Loop: Header=BB9_51 Depth=1
    lg	%r12, 176(%r15)                 # 8-byte Reload
    cli	0(%r12), 0
    la	%r1, 18(%r12)
    stg	%r1, 176(%r15)                  # 8-byte Spill
    je	.LBB9_80
.LBB9_51:                               # %next.728
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    brasl	%r14, strlen@PLT
    lgr	%r4, %r2
    lgr	%r2, %r6
    lgr	%r3, %r12
    lgr	%r13, %r4
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB9_50
# %bb.52:                               # %next.740
                                        #   in Loop: Header=BB9_51 Depth=1
    lgr	%r2, %r13
    agr	%r2, %r6
    lgr	%r13, %r2
    lgrl	%r3, rv_fp_s@GOT
    brasl	%r14, asmx_streq@PLT
    ltgr	%r12, %r2
    jlh	.LBB9_54
# %bb.53:                               # %next.751
                                        #   in Loop: Header=BB9_51 Depth=1
    lgr	%r2, %r13
    lgrl	%r3, rv_fp_d@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB9_50
.LBB9_54:                               # %bb.prepare
    lg	%r1, 176(%r15)                  # 8-byte Reload
    lb	%r6, -2(%r1)
    llgc	%r0, -1(%r1)
    stg	%r0, 168(%r15)                  # 8-byte Spill
    risbg	%r1, %r6, 55, 190, 1
    la	%r0, 2(%r1)
    cgrjlh	%r10, %r0, .LBB9_57
.LBB9_55:                               # %bb.destination
    lg	%r0, 168(%r15)                  # 8-byte Reload
    lgr	%r2, %r7
    tmll	%r0, 8
    jne	.LBB9_61
# %bb.56:                               # %next.812
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_rv_fp_register@PLT
    j	.LBB9_62
.LBB9_57:                               # %next.776
    la	%r1, 4(%r1)
    cgrjlh	%r10, %r1, .LBB9_80
# %bb.58:                               # %next.776
    lg	%r1, 168(%r15)                  # 8-byte Reload
    risbg	%r1, %r1, 62, 190, 0
    je	.LBB9_80
# %bb.59:                               # %next.787
    sllg	%r1, %r0, 3
    lrvg	%r2, 0(%r9,%r1)
    cli	0(%r2), 44
    jlh	.LBB9_80
# %bb.60:                               # %next.798
    lrvg	%r2, 8(%r1,%r9)
    brasl	%r14, rv_fp_rounding@PLT
    cgijlh	%r2, 0, .LBB9_55
    j	.LBB9_80
.LBB9_61:                               # %bb.integer_result
    brasl	%r14, asmx_rv_register@PLT
.LBB9_62:                               # %bb.first_operand
    ltgr	%r10, %r2
    je	.LBB9_80
# %bb.63:                               # %next.822
    cli	0(%r10), 48
    lg	%r3, 184(%r15)                  # 8-byte Reload
    lgr	%r1, %r11
    je	.LBB9_10
# %bb.64:                               # %next.828
    lgr	%r2, %r8
    brasl	%r14, asmx_rv_fp_register@PLT
    cgije	%r2, 0, .LBB9_80
# %bb.65:                               # %next.835
    lgr	%r7, %r2
    llcr	%r6, %r6
    cijlh	%r6, 1, .LBB9_72
# %bb.66:                               # %bb.normalize.thread
    lghi	%r6, 0
    cgije	%r12, 0, .LBB9_68
# %bb.67:                               # %next.879.thread
    lgrl	%r3, rv_fp_unbox0@GOT
    lgr	%r2, %r11
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r5, %r7
    brasl	%r14, asmx_render@PLT
    lgrl	%r7, rv_fp_value0@GOT
    lgr	%r11, %r2
.LBB9_68:
    lghi	%r8, 0
.LBB9_69:                               # %bb.arithmetic
    lg	%r1, 176(%r15)                  # 8-byte Reload
    lay	%r0, -10(%r1)
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r13, %r0, 56
    lg	%r1, 184(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r1)
    srl	%r0, 24
    stc	%r13, 7(%r1)
    stc	%r14, 6(%r1)
    stc	%r5, 5(%r1)
    stc	%r4, 4(%r1)
    stc	%r0, 3(%r1)
    stc	%r3, 2(%r1)
    stc	%r2, 1(%r1)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r2, %r10
    srl	%r2, 16
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 8(%r1)
    lr	%r13, %r10
    srl	%r13, 24
    stc	%r14, 15(%r1)
    stc	%r5, 14(%r1)
    stc	%r4, 13(%r1)
    stc	%r3, 12(%r1)
    stc	%r13, 11(%r1)
    stc	%r2, 10(%r1)
    stc	%r0, 9(%r1)
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r2, %r7
    srl	%r2, 16
    srlg	%r3, %r7, 32
    srlg	%r4, %r7, 40
    srlg	%r5, %r7, 48
    srlg	%r14, %r7, 56
    stc	%r7, 16(%r1)
    lr	%r13, %r7
    srl	%r13, 24
    stc	%r14, 23(%r1)
    stc	%r5, 22(%r1)
    stc	%r4, 21(%r1)
    stc	%r3, 20(%r1)
    stc	%r13, 19(%r1)
    stc	%r2, 18(%r1)
    stc	%r0, 17(%r1)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r2, %r8
    srl	%r2, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 24(%r1)
    lr	%r13, %r8
    srl	%r13, 24
    stc	%r14, 31(%r1)
    stc	%r5, 30(%r1)
    stc	%r4, 29(%r1)
    stc	%r3, 28(%r1)
    stc	%r13, 27(%r1)
    stc	%r2, 26(%r1)
    lg	%r2, 168(%r15)                  # 8-byte Reload
    tmll	%r2, 4
    stc	%r0, 25(%r1)
    jne	.LBB9_81
# %bb.70:                               # %next.938
    cgijlh	%r12, 0, .LBB9_82
# %bb.71:
    lgrl	%r5, rv_fp_f64@GOT
    j	.LBB9_83
.LBB9_72:                               # %next.839
    lrvg	%r1, 32(%r9)
    cli	0(%r1), 44
    jlh	.LBB9_80
# %bb.73:                               # %next.847
    lrvg	%r2, 40(%r9)
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_rv_fp_register@PLT
    ltgr	%r8, %r2
    lghi	%r2, 0
    je	.LBB9_23
# %bb.74:                               # %next.856
    chi	%r6, 2
    lghi	%r6, 0
    je	.LBB9_77
# %bb.75:                               # %next.860
    lrvg	%r1, 48(%r9)
    cli	0(%r1), 44
    jlh	.LBB9_23
# %bb.76:                               # %next.868
    lrvg	%r2, 56(%r9)
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_rv_fp_register@PLT
    ltgr	%r6, %r2
    lghi	%r2, 0
    je	.LBB9_23
.LBB9_77:                               # %bb.normalize
    cgije	%r12, 0, .LBB9_69
# %bb.78:                               # %next.879
    lgrl	%r3, rv_fp_unbox0@GOT
    lgr	%r2, %r11
    lg	%r11, 184(%r15)                 # 8-byte Reload
    lgr	%r4, %r11
    lgr	%r5, %r7
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, rv_fp_unbox1@GOT
    lgr	%r4, %r11
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
    lgrl	%r7, rv_fp_value0@GOT
    lgrl	%r8, rv_fp_value1@GOT
    lgr	%r11, %r2
    cgije	%r6, 0, .LBB9_94
# %bb.79:                               # %next.905
    lgrl	%r3, rv_fp_unbox2@GOT
    lgr	%r2, %r11
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_render@PLT
    lgrl	%r6, rv_fp_value2@GOT
    lgr	%r11, %r2
    j	.LBB9_69
.LBB9_80:
    lghi	%r2, 0
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB9_81:                               # %bb.same_precision_move
    lgrl	%r3, rv_fp_mov@GOT
    lgr	%r2, %r11
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r5, %r7
    j	.LBB9_90
.LBB9_82:                               # %next.938
    lgrl	%r5, rv_fp_f32@GOT
.LBB9_83:                               # %next.938
    cgijlh	%r6, 0, .LBB9_85
# %bb.84:
    lgrl	%r3, rv_fp_arithmetic1@GOT
    j	.LBB9_86
.LBB9_85:                               # %next.938
    lgrl	%r3, rv_fp_arithmetic2@GOT
.LBB9_86:                               # %next.938
    cgijlh	%r8, 0, .LBB9_88
# %bb.87:
    lgrl	%r3, rv_fp_arithmetic0@GOT
.LBB9_88:                               # %next.938
    lgr	%r2, %r11
    lg	%r4, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    cgije	%r6, 0, .LBB9_91
# %bb.89:                               # %next.956
    lgrl	%r3, rv_fp_arithmetic3@GOT
    lgr	%r2, %r0
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
.LBB9_90:                               # %bb.finalize
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
.LBB9_91:                               # %bb.finalize
    lg	%r1, 168(%r15)                  # 8-byte Reload
    tmll	%r1, 8
    lghi	%r2, 1
    jne	.LBB9_23
# %bb.92:                               # %next.978
    lg	%r1, 168(%r15)                  # 8-byte Reload
    tmll	%r1, 1
    je	.LBB9_20
# %bb.93:                               # %next.982
    lgr	%r2, %r0
    lg	%r3, 184(%r15)                  # 8-byte Reload
    j	.LBB9_39
.LBB9_94:
    lghi	%r6, 0
    j	.LBB9_69
.Lfunc_end9:
    .size	asmx_lower_rv_float, .Lfunc_end9-asmx_lower_rv_float
    .cfi_endproc
                                        # -- End function
    .type	rv_fp_operations,@object        # @rv_fp_operations
    .section	.rodata,"a",@progbits
    .globl	rv_fp_operations
rv_fp_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002\003fsub\000\000\000\000fsub\000\000\000\000\002\003fmul\000\000\000\000fmul\000\000\000\000\002\003fdiv\000\000\000\000fdiv\000\000\000\000\002\003fsqrt\000\000\000sqrt\000\000\000\000\001\003fmadd\000\000\000fma\000\000\000\000\000\003\003fabs\000\000\000\000fabs\000\000\000\000\001\000fneg\000\000\000\000fneg\000\000\000\000\001\000fmv\000\000\000\000\000mov\000\000\000\000\000\001\004feq\000\000\000\000\000fcmpeq\000\000\002\bflt\000\000\000\000\000fcmplt\000\000\002\bfle\000\000\000\000\000fcmple\000\000\002\b"
    .size	rv_fp_operations, 217

    .type	rv_fp_names,@object             # @rv_fp_names
    .globl	rv_fp_names
rv_fp_names:
    .asciz	"freg0\000\000freg1\000\000freg2\000\000freg3\000\000freg4\000\000freg5\000\000freg6\000\000freg7\000\000freg8\000\000freg9\000\000freg10\000freg11\000freg12\000freg13\000freg14\000freg15\000freg16\000freg17\000freg18\000freg19\000freg20\000freg21\000freg22\000freg23\000freg24\000freg25\000freg26\000freg27\000freg28\000freg29\000freg30\000freg31"
    .size	rv_fp_names, 224

    .type	rv_fp_rne,@object               # @rv_fp_rne
    .globl	rv_fp_rne
rv_fp_rne:
    .asciz	"rne"
    .size	rv_fp_rne, 4

    .type	rv_fp_dyn,@object               # @rv_fp_dyn
    .globl	rv_fp_dyn
rv_fp_dyn:
    .asciz	"dyn"
    .size	rv_fp_dyn, 4

    .type	rv_fp_f32,@object               # @rv_fp_f32
    .globl	rv_fp_f32
rv_fp_f32:
    .asciz	".f32"
    .size	rv_fp_f32, 5

    .type	rv_fp_f64,@object               # @rv_fp_f64
    .globl	rv_fp_f64
rv_fp_f64:
    .asciz	".f64"
    .size	rv_fp_f64, 5

    .type	rv_fp_s,@object                 # @rv_fp_s
    .globl	rv_fp_s
rv_fp_s:
    .asciz	".s"
    .size	rv_fp_s, 3

    .type	rv_fp_d,@object                 # @rv_fp_d
    .globl	rv_fp_d
rv_fp_d:
    .asciz	".d"
    .size	rv_fp_d, 3

    .type	rv_fp_box,@object               # @rv_fp_box
    .globl	rv_fp_box
rv_fp_box:
    .asciz	"    or #s, #s, 0xffffffff00000000\n"
    .size	rv_fp_box, 35

    .type	rv_fp_unbox0,@object            # @rv_fp_unbox0
    .globl	rv_fp_unbox0
rv_fp_unbox0:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp0, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox0, 140

    .type	rv_fp_unbox1,@object            # @rv_fp_unbox1
    .globl	rv_fp_unbox1
rv_fp_unbox1:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp1, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox1, 140

    .type	rv_fp_unbox2,@object            # @rv_fp_unbox2
    .globl	rv_fp_unbox2
rv_fp_unbox2:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp2, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox2, 140

    .type	rv_fp_value0,@object            # @rv_fp_value0
    .globl	rv_fp_value0
rv_fp_value0:
    .asciz	"__asmx_rv_fp0"
    .size	rv_fp_value0, 14

    .type	rv_fp_value1,@object            # @rv_fp_value1
    .globl	rv_fp_value1
rv_fp_value1:
    .asciz	"__asmx_rv_fp1"
    .size	rv_fp_value1, 14

    .type	rv_fp_value2,@object            # @rv_fp_value2
    .globl	rv_fp_value2
rv_fp_value2:
    .asciz	"__asmx_rv_fp2"
    .size	rv_fp_value2, 14

    .type	rv_fp_arithmetic0,@object       # @rv_fp_arithmetic0
    .globl	rv_fp_arithmetic0
rv_fp_arithmetic0:
    .asciz	"    #a#s #b, #c\n"
    .size	rv_fp_arithmetic0, 17

    .type	rv_fp_arithmetic1,@object       # @rv_fp_arithmetic1
    .globl	rv_fp_arithmetic1
rv_fp_arithmetic1:
    .asciz	"    #a#s #b, #c, #d\n"
    .size	rv_fp_arithmetic1, 21

    .type	rv_fp_arithmetic2,@object       # @rv_fp_arithmetic2
    .globl	rv_fp_arithmetic2
rv_fp_arithmetic2:
    .asciz	"    #a#s #b, #c, #d, "
    .size	rv_fp_arithmetic2, 22

    .type	rv_fp_arithmetic3,@object       # @rv_fp_arithmetic3
    .globl	rv_fp_arithmetic3
rv_fp_arithmetic3:
    .asciz	"#s\n"
    .size	rv_fp_arithmetic3, 4

    .type	rv_fp_canonical,@object         # @rv_fp_canonical
    .globl	rv_fp_canonical
rv_fp_canonical:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #b, #b\n    select #b, __asmx_rv_nan, #c, #b\n"
    .size	rv_fp_canonical, 74

    .type	rv_fp_nan32,@object             # @rv_fp_nan32
    .globl	rv_fp_nan32
rv_fp_nan32:
    .asciz	"0x7fc00000"
    .size	rv_fp_nan32, 11

    .type	rv_fp_nan64,@object             # @rv_fp_nan64
    .globl	rv_fp_nan64
rv_fp_nan64:
    .asciz	"0x7ff8000000000000"
    .size	rv_fp_nan64, 19

    .type	rv_fp_mov,@object               # @rv_fp_mov
    .globl	rv_fp_mov
rv_fp_mov:
    .asciz	"    mov #b, #s\n"
    .size	rv_fp_mov, 16

    .type	rv_fp_mov32,@object             # @rv_fp_mov32
    .globl	rv_fp_mov32
rv_fp_mov32:
    .asciz	"    mov32s #b, #s\n"
    .size	rv_fp_mov32, 19

    .type	rv_fp_to_d,@object              # @rv_fp_to_d
    .globl	rv_fp_to_d
rv_fp_to_d:
    .asciz	"fmv.d.x"
    .size	rv_fp_to_d, 8

    .type	rv_fp_to_s,@object              # @rv_fp_to_s
    .globl	rv_fp_to_s
rv_fp_to_s:
    .asciz	"fmv.w.x"
    .size	rv_fp_to_s, 8

    .type	rv_fp_from_d,@object            # @rv_fp_from_d
    .globl	rv_fp_from_d
rv_fp_from_d:
    .asciz	"fmv.x.d"
    .size	rv_fp_from_d, 8

    .type	rv_fp_from_s,@object            # @rv_fp_from_s
    .globl	rv_fp_from_s
rv_fp_from_s:
    .asciz	"fmv.x.w"
    .size	rv_fp_from_s, 8

    .type	rv_fp_ext,@object               # @rv_fp_ext
    .globl	rv_fp_ext
rv_fp_ext:
    .asciz	"fcvt.d.s"
    .size	rv_fp_ext, 9

    .type	rv_fp_trunc,@object             # @rv_fp_trunc
    .globl	rv_fp_trunc
rv_fp_trunc:
    .asciz	"fcvt.s.d"
    .size	rv_fp_trunc, 9

    .type	rv_fp_extend,@object            # @rv_fp_extend
    .globl	rv_fp_extend
rv_fp_extend:
    .asciz	"    fpext.f64 #b, #s\n"
    .size	rv_fp_extend, 22

    .type	rv_fp_narrow,@object            # @rv_fp_narrow
    .globl	rv_fp_narrow
rv_fp_narrow:
    .asciz	"    fptrunc.f32 #b, #s\n"
    .size	rv_fp_narrow, 24

    .type	rv_fp_return,@object            # @rv_fp_return
    .globl	rv_fp_return
rv_fp_return:
    .asciz	"    ret __asmx_rv_fp0\n"
    .size	rv_fp_return, 23

    .type	rv_fp_flw,@object               # @rv_fp_flw
    .globl	rv_fp_flw
rv_fp_flw:
    .asciz	"flw"
    .size	rv_fp_flw, 4

    .type	rv_fp_fld,@object               # @rv_fp_fld
    .globl	rv_fp_fld
rv_fp_fld:
    .asciz	"fld"
    .size	rv_fp_fld, 4

    .type	rv_fp_fsw,@object               # @rv_fp_fsw
    .globl	rv_fp_fsw
rv_fp_fsw:
    .asciz	"fsw"
    .size	rv_fp_fsw, 4

    .type	rv_fp_fsd,@object               # @rv_fp_fsd
    .globl	rv_fp_fsd
rv_fp_fsd:
    .asciz	"fsd"
    .size	rv_fp_fsd, 4

    .type	rv_fp_load32,@object            # @rv_fp_load32
    .globl	rv_fp_load32
rv_fp_load32:
    .asciz	"    load32 #b, #c, #s\n"
    .size	rv_fp_load32, 23

    .type	rv_fp_load64,@object            # @rv_fp_load64
    .globl	rv_fp_load64
rv_fp_load64:
    .asciz	"    load64 #b, #c, #s\n"
    .size	rv_fp_load64, 23

    .type	rv_fp_store32,@object           # @rv_fp_store32
    .globl	rv_fp_store32
rv_fp_store32:
    .asciz	"    store32 #c, #s, #b\n"
    .size	rv_fp_store32, 24

    .type	rv_fp_store64,@object           # @rv_fp_store64
    .globl	rv_fp_store64
rv_fp_store64:
    .asciz	"    store64 #c, #s, #b\n"
    .size	rv_fp_store64, 24

    .type	rv_fp_convert,@object           # @rv_fp_convert
    .globl	rv_fp_convert
rv_fp_convert:
    .asciz	"fcvt."
    .size	rv_fp_convert, 6

    .type	rv_fp_rtz,@object               # @rv_fp_rtz
    .globl	rv_fp_rtz
rv_fp_rtz:
    .asciz	"rtz"
    .size	rv_fp_rtz, 4

    .type	rv_fp_signed,@object            # @rv_fp_signed
    .globl	rv_fp_signed
rv_fp_signed:
    .asciz	"sitofp"
    .size	rv_fp_signed, 7

    .type	rv_fp_unsigned,@object          # @rv_fp_unsigned
    .globl	rv_fp_unsigned
rv_fp_unsigned:
    .asciz	"uitofp"
    .size	rv_fp_unsigned, 7

    .type	rv_fp_sat_signed32,@object      # @rv_fp_sat_signed32
    .globl	rv_fp_sat_signed32
rv_fp_sat_signed32:
    .asciz	"fptosi32"
    .size	rv_fp_sat_signed32, 9

    .type	rv_fp_sat_unsigned32,@object    # @rv_fp_sat_unsigned32
    .globl	rv_fp_sat_unsigned32
rv_fp_sat_unsigned32:
    .asciz	"fptoui32"
    .size	rv_fp_sat_unsigned32, 9

    .type	rv_fp_sat_signed64,@object      # @rv_fp_sat_signed64
    .globl	rv_fp_sat_signed64
rv_fp_sat_signed64:
    .asciz	"fptosi"
    .size	rv_fp_sat_signed64, 7

    .type	rv_fp_sat_unsigned64,@object    # @rv_fp_sat_unsigned64
    .globl	rv_fp_sat_unsigned64
rv_fp_sat_unsigned64:
    .asciz	"fptoui"
    .size	rv_fp_sat_unsigned64, 7

    .type	rv_fp_signed_max32,@object      # @rv_fp_signed_max32
    .globl	rv_fp_signed_max32
rv_fp_signed_max32:
    .asciz	"0x7fffffff"
    .size	rv_fp_signed_max32, 11

    .type	rv_fp_unsigned_max32,@object    # @rv_fp_unsigned_max32
    .globl	rv_fp_unsigned_max32
rv_fp_unsigned_max32:
    .asciz	"0xffffffff"
    .size	rv_fp_unsigned_max32, 11

    .type	rv_fp_signed_max64,@object      # @rv_fp_signed_max64
    .globl	rv_fp_signed_max64
rv_fp_signed_max64:
    .asciz	"0x7fffffffffffffff"
    .size	rv_fp_signed_max64, 19

    .type	rv_fp_unsigned_max64,@object    # @rv_fp_unsigned_max64
    .globl	rv_fp_unsigned_max64
rv_fp_unsigned_max64:
    .asciz	"-1"
    .size	rv_fp_unsigned_max64, 3

    .type	rv_fp_zero_integer,@object      # @rv_fp_zero_integer
    .globl	rv_fp_zero_integer
rv_fp_zero_integer:
    .asciz	"    mov32 __asmx_rv_int, #s\n"
    .size	rv_fp_zero_integer, 29

    .type	rv_fp_sign_integer,@object      # @rv_fp_sign_integer
    .globl	rv_fp_sign_integer
rv_fp_sign_integer:
    .asciz	"    mov32s __asmx_rv_int, #s\n"
    .size	rv_fp_sign_integer, 30

    .type	rv_fp_integer,@object           # @rv_fp_integer
    .globl	rv_fp_integer
rv_fp_integer:
    .asciz	"__asmx_rv_int"
    .size	rv_fp_integer, 14

    .type	rv_fp_check_nan,@object         # @rv_fp_check_nan
    .globl	rv_fp_check_nan
rv_fp_check_nan:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #c, #c\n"
    .size	rv_fp_check_nan, 37

    .type	rv_fp_saturate_nan,@object      # @rv_fp_saturate_nan
    .globl	rv_fp_saturate_nan
rv_fp_saturate_nan:
    .asciz	"    select #b, __asmx_rv_nan, #s, #b\n"
    .size	rv_fp_saturate_nan, 38

    .type	rv_fp_sign_result,@object       # @rv_fp_sign_result
    .globl	rv_fp_sign_result
rv_fp_sign_result:
    .asciz	"    mov32s #s, #s\n"
    .size	rv_fp_sign_result, 19

    .section	".note.GNU-stack","",@progbits
