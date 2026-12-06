    .file	"<stdin>"
    .text
    .globl	asmx_other_register             # -- Begin function asmx_other_register
    .p2align	1
    .type	asmx_other_register,@function
asmx_other_register:                    # @asmx_other_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lb	%r0, 0(%r2)
    lgr	%r12, %r5
    lgr	%r13, %r4
    llcr	%r0, %r0
    clgijle	%r3, 11, .LBB0_8
# %bb.1:                                # %bb.mips_register
    cijlh	%r0, 36, .LBB0_24
# %bb.2:                                # %next.163
    lgrl	%r3, loong_zero_register@GOT
    lgr	%r11, %r2
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_12
# %bb.3:                                # %next.171
    la	%r2, 1(%r11)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_24
# %bb.4:                                # %next.180
    lrvg	%r0, 0(%r13)
    cgije	%r0, 0, .LBB0_12
# %bb.5:                                # %next.180
    cgije	%r0, 1, .LBB0_24
# %bb.6:                                # %next.188
    clgijl	%r0, 16, .LBB0_26
# %bb.7:                                # %next.188
    risbg	%r1, %r0, 0, 190, 0
    cgijlh	%r1, 24, .LBB0_24
    j	.LBB0_26
.LBB0_8:                                # %next.9
    cgije	%r3, 8, .LBB0_14
# %bb.9:                                # %next.9
    cgijlh	%r3, 9, .LBB0_20
# %bb.10:                               # %bb.loong_register
    cijlh	%r0, 36, .LBB0_24
# %bb.11:                               # %next.84
    lgrl	%r3, loong_zero_register@GOT
    lgr	%r11, %r2
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_27
.LBB0_12:                               # %bb.constant_zero
    cgijlh	%r12, 0, .LBB0_24
# %bb.13:
    lgrl	%r2, other_zero@GOT
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB0_14:                               # %bb.s390_register
    cijlh	%r0, 37, .LBB0_24
# %bb.15:                               # %next.52
    cli	1(%r2), 114
    jlh	.LBB0_24
# %bb.16:                               # %next.58
    la	%r2, 2(%r2)
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_24
# %bb.17:                               # %next.67
    lrvg	%r0, 0(%r13)
    clgijh	%r0, 6, .LBB0_24
# %bb.18:                               # %next.73
    cgijlh	%r0, 6, .LBB0_26
# %bb.19:                               # %next.73
    risbg	%r1, %r12, 63, 191, 0
    jlh	.LBB0_24
    j	.LBB0_26
.LBB0_20:                               # %next.17
    chi	%r0, 37
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    agr	%r2, %r0
    cli	0(%r2), 114
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    agr	%r0, %r2
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_24
# %bb.21:                               # %next.36
    lrvg	%r0, 0(%r13)
    cgije	%r0, 0, .LBB0_25
# %bb.22:                               # %next.40
    lgr	%r1, %r0
    aghi	%r1, -13
    lghi	%r2, -10
.LBB0_23:                               # %next.40
    clgrjhe	%r1, %r2, .LBB0_26
.LBB0_24:                               # %bb.invalid
    lghi	%r2, 0
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB0_25:
    lghi	%r0, 0
.LBB0_26:                               # %bb.found
    sllg	%r2, %r0, 2
    larl	%r1, common_registers@GOT
    ag	%r2, 0(%r1)
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB0_27:                               # %next.92
    llc	%r0, 1(%r11)
    la	%r2, 2(%r11)
    cije	%r0, 97, .LBB0_34
# %bb.28:                               # %next.92
    cije	%r0, 116, .LBB0_33
# %bb.29:                               # %next.92
    cijlh	%r0, 114, .LBB0_24
# %bb.30:                               # %next.108
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_24
# %bb.31:                               # %next.115
    lrvg	%r0, 0(%r13)
    cgije	%r0, 0, .LBB0_12
# %bb.32:                               # %next.121
    lgr	%r1, %r0
    aghi	%r1, -21
    lghi	%r2, -17
    j	.LBB0_23
.LBB0_33:                               # %bb.loong_temporary
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    j	.LBB0_24
.LBB0_34:                               # %bb.loong_argument
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_24
# %bb.35:                               # %next.136
    lrvg	%r1, 0(%r13)
    clgijh	%r1, 7, .LBB0_24
# %bb.36:                               # %next.142
    la	%r0, 4(%r1)
    j	.LBB0_26
.Lfunc_end0:
    .size	asmx_other_register, .Lfunc_end0-asmx_other_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_other                # -- Begin function asmx_lower_other
    .p2align	1
    .type	asmx_lower_other,@function
asmx_lower_other:                       # @asmx_lower_other
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r7, %r15, 56(%r15)
    .cfi_offset %r7, -104
    .cfi_offset %r8, -96
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -200
    .cfi_def_cfa_offset 360
    lrvg	%r8, 0(%r4)
    lgr	%r13, %r3
    cgije	%r5, 1, .LBB1_6
# %bb.1:                                # %entry
    lgr	%r7, %r4
    lgr	%r10, %r5
    cgijlh	%r5, 2, .LBB1_11
# %bb.2:                                # %bb.return_register
    clgijle	%r6, 11, .LBB1_14
# %bb.3:                                # %bb.mips_return
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lgrl	%r3, mips_jr@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r11, 0
    cgije	%r2, 0, .LBB1_27
# %bb.4:                                # %next.505
    lrvg	%r10, 8(%r7)
    lgrl	%r3, mips_return_alias@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lgrl	%r3, other_s390_return@GOT
    lghi	%r9, 2
    cgijlh	%r2, 0, .LBB1_26
# %bb.5:                                # %next.515
    lgrl	%r0, mips_return_reg@GOT
    j	.LBB1_18
.LBB1_6:                                # %bb.return_single
    lghi	%r11, 0
    clgijh	%r6, 11, .LBB1_27
# %bb.7:                                # %bb.return_single
    cgije	%r6, 8, .LBB1_27
# %bb.8:                                # %next.452
    stg	%r2, 192(%r15)                  # 8-byte Spill
    cgijlh	%r6, 9, .LBB1_23
# %bb.9:                                # %bb.loong_return_single
    lgrl	%r3, other_loong_ret@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.10:
    lgrl	%r3, other_loong_return@GOT
    j	.LBB1_25
.LBB1_11:                               # %next.236
    risbg	%r0, %r10, 63, 189, 0
    lghi	%r11, 0
    cgijlh	%r0, 4, .LBB1_27
# %bb.12:                               # %next.245
    cgijlh	%r6, 8, .LBB1_28
# %bb.13:
    lgrl	%r3, s390_codes@GOT
    j	.LBB1_29
.LBB1_14:                               # %next.474
    cgijlh	%r6, 9, .LBB1_19
# %bb.15:                               # %bb.loong_return_register
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lgrl	%r3, other_loong_jr@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r11, 0
    cgije	%r2, 0, .LBB1_27
# %bb.16:                               # %next.532
    lrvg	%r10, 8(%r7)
    lgrl	%r3, other_loong_ra@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    lgrl	%r3, other_loong_return@GOT
    lghi	%r9, 2
    cgijlh	%r2, 0, .LBB1_26
# %bb.17:                               # %next.542
    lgrl	%r0, other_loong_r1@GOT
.LBB1_18:                               # %next.515
    lgr	%r2, %r10
    lgr	%r12, %r3
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    lgr	%r3, %r12
    cgijlh	%r2, 0, .LBB1_26
    j	.LBB1_27
.LBB1_19:                               # %next.476
    lghi	%r11, 0
    cgijlh	%r6, 8, .LBB1_27
# %bb.20:                               # %next.478
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lgrl	%r3, other_s390_br@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.21:                               # %next.486
    lrvg	%r2, 8(%r7)
    lgrl	%r3, other_s390_ret_reg@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.22:
    lgrl	%r3, other_s390_return@GOT
    j	.LBB1_25
.LBB1_23:                               # %next.454
    lgrl	%r3, other_ppc_ret@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.24:
    lgrl	%r3, other_ppc_return@GOT
.LBB1_25:                               # %common.ret.sink.split
    lghi	%r9, 2
.LBB1_26:                               # %common.ret.sink.split
    lghi	%r5, 0
    lg	%r2, 192(%r15)                  # 8-byte Reload
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r9
.LBB1_27:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r7, %r15, 256(%r15)
    br	%r14
.LBB1_28:                               # %next.245
    lgrl	%r3, ppc_codes@GOT
.LBB1_29:                               # %next.245
    cghi	%r6, 9
    ipm	%r9
    jlh	.LBB1_31
# %bb.30:
    lgrl	%r3, loong_codes@GOT
.LBB1_31:                               # %next.245
    clgfi	%r6, 11
    ipm	%r12
    stg	%r2, 192(%r15)                  # 8-byte Spill
    jle	.LBB1_33
# %bb.32:
    lgrl	%r3, mips_codes@GOT
.LBB1_33:                               # %next.245
    lghi	%r4, 24
    lgr	%r2, %r8
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.34:                               # %next.263
    lgr	%r1, %r2
    lrvg	%r2, 8(%r7)
    stg	%r1, 184(%r15)                  # 8-byte Spill
    lb	%r0, 20(%r1)
    st	%r0, 164(%r15)                  # 4-byte Spill
    lghi	%r5, 1
    lgr	%r3, %r6
    lgr	%r4, %r13
    brasl	%r14, asmx_other_register@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.35:                               # %next.279
    lrvg	%r1, 16(%r7)
    cli	0(%r1), 44
    jlh	.LBB1_27
# %bb.36:                               # %next.287
    stg	%r2, 176(%r15)                  # 8-byte Spill
    afi	%r9, -268435456
    srl	%r9, 31
    rosbg	%r9, %r12, 63, 63, 35
    stg	%r9, 168(%r15)                  # 8-byte Spill
    lrvg	%r12, 24(%r7)
    llc	%r9, 167(%r15)                  # 4-byte Folded Reload
    cijlh	%r9, 105, .LBB1_40
# %bb.37:                               # %bb.move_constant
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.38:                               # %next.353
    lg	%r0, 168(%r15)                  # 8-byte Reload
    chi	%r0, 0
    lg	%r0, 176(%r15)                  # 8-byte Reload
    jlh	.LBB1_43
# %bb.39:                               # %bb.check_constant
    lrvg	%r1, 0(%r13)
    aghi	%r1, -2048
    lghi	%r2, -4096
    clgrjl	%r1, %r2, .LBB1_27
    j	.LBB1_43
.LBB1_40:                               # %next.293
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r3, %r6
    lgr	%r4, %r13
    brasl	%r14, asmx_other_register@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.41:                               # %next.303
    lgr	%r12, %r2
    cije	%r9, 102, .LBB1_45
# %bb.42:                               # %next.303
    lg	%r0, 176(%r15)                  # 8-byte Reload
    cijlh	%r9, 109, .LBB1_48
.LBB1_43:                               # %bb.emit_move
    cgijlh	%r10, 4, .LBB1_27
# %bb.44:
    lgr	%r10, %r12
    lgrl	%r3, other_move@GOT
    j	.LBB1_47
.LBB1_45:                               # %bb.inplace_binary
    lg	%r0, 176(%r15)                  # 8-byte Reload
    lgr	%r1, %r0
    cgijlh	%r10, 4, .LBB1_27
.LBB1_46:                               # %bb.emit_binary
    lr	%r2, %r12
    srl	%r2, 8
    lr	%r4, %r12
    srl	%r4, 16
    srlg	%r3, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    lgr	%r11, %r12
    srlg	%r12, %r12, 56
    stc	%r11, 24(%r13)
    srl	%r11, 24
    stc	%r12, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r5, 29(%r13)
    stc	%r3, 28(%r13)
    lgrl	%r3, other_binary@GOT
    stc	%r11, 27(%r13)
    stc	%r4, 26(%r13)
    stc	%r2, 25(%r13)
    lgr	%r10, %r1
.LBB1_47:                               # %bb.emit
    lg	%r1, 184(%r15)                  # 8-byte Reload
    la	%r1, 8(%r1)
    lr	%r2, %r1
    srl	%r2, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r5, %r1, 32
    srlg	%r14, %r1, 40
    srlg	%r12, %r1, 48
    srlg	%r11, %r1, 56
    stc	%r1, 0(%r13)
    srl	%r1, 24
    stc	%r11, 7(%r13)
    stc	%r12, 6(%r13)
    stc	%r14, 5(%r13)
    stc	%r5, 4(%r13)
    stc	%r1, 3(%r13)
    stc	%r4, 2(%r13)
    stc	%r2, 1(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 8(%r13)
    srl	%r0, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r0, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r1, 9(%r13)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 16(%r13)
    srl	%r10, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r10, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lghi	%r9, 1
    j	.LBB1_26
.LBB1_48:                               # %next.311
    cgijlh	%r10, 6, .LBB1_27
# %bb.49:                               # %next.315
    lrvg	%r1, 32(%r7)
    cli	0(%r1), 44
    jlh	.LBB1_27
# %bb.50:                               # %next.323
    lrvg	%r10, 40(%r7)
    cijlh	%r9, 107, .LBB1_55
# %bb.51:                               # %bb.binary_constant
    lgr	%r2, %r10
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB1_27
# %bb.52:                               # %next.387
    lrvg	%r0, 0(%r13)
    aghi	%r0, -2048
    lghi	%r1, -4096
    clgr	%r0, %r1
    lg	%r0, 176(%r15)                  # 8-byte Reload
    jl	.LBB1_27
# %bb.53:                               # %next.398
    lg	%r1, 168(%r15)                  # 8-byte Reload
    cije	%r1, 0, .LBB1_59
# %bb.54:
    lgr	%r1, %r12
    lgr	%r12, %r10
    j	.LBB1_46
.LBB1_55:                               # %next.329
    lghi	%r5, 0
    lgr	%r2, %r10
    lgr	%r3, %r6
    lgr	%r4, %r13
    brasl	%r14, asmx_other_register@PLT
    lg	%r0, 176(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB1_27
# %bb.56:                               # %next.339
    cijlh	%r9, 114, .LBB1_58
# %bb.57:
    lgr	%r1, %r2
    j	.LBB1_46
.LBB1_58:                               # %next.339
    lgr	%r1, %r12
    lgr	%r12, %r2
    j	.LBB1_46
.LBB1_59:                               # %next.403
    lgr	%r11, %r12
    cli	1(%r12), 48
    jlh	.LBB1_63
# %bb.60:                               # %next.409
    lgrl	%r3, ppc_addi@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_62
# %bb.61:                               # %next.417
    lgrl	%r3, ppc_subi@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_63
.LBB1_62:                               # %bb.zero_base
    lgrl	%r1, other_zero@GOT
    j	.LBB1_64
.LBB1_63:
    lgr	%r1, %r11
.LBB1_64:                               # %bb.emit_binary
    lgr	%r12, %r10
    lg	%r0, 176(%r15)                  # 8-byte Reload
    j	.LBB1_46
.Lfunc_end1:
    .size	asmx_lower_other, .Lfunc_end1-asmx_lower_other
    .cfi_endproc
                                        # -- End function
    .type	ppc_codes,@object               # @ppc_codes
    .section	.rodata,"a",@progbits
    .globl	ppc_codes
ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	ppc_codes, 384

    .type	loong_codes,@object             # @loong_codes
    .globl	loong_codes
loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	loong_codes, 432

    .type	s390_codes,@object              # @s390_codes
    .globl	s390_codes
s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	s390_codes, 408

    .type	mips_codes,@object              # @mips_codes
    .globl	mips_codes
mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	mips_codes, 528

    .type	common_registers,@object        # @common_registers
    .globl	common_registers
common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"
    .size	common_registers, 128

    .type	other_move,@object              # @other_move
    .globl	other_move
other_move:
    .asciz	"    #a #b, #c\n"
    .size	other_move, 15

    .type	other_binary,@object            # @other_binary
    .globl	other_binary
other_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	other_binary, 19

    .type	other_ppc_ret,@object           # @other_ppc_ret
    .globl	other_ppc_ret
other_ppc_ret:
    .asciz	"blr"
    .size	other_ppc_ret, 4

    .type	other_ppc_return,@object        # @other_ppc_return
    .globl	other_ppc_return
other_ppc_return:
    .asciz	"    ret r3\n"
    .size	other_ppc_return, 12

    .type	other_s390_br,@object           # @other_s390_br
    .globl	other_s390_br
other_s390_br:
    .asciz	"br"
    .size	other_s390_br, 3

    .type	other_s390_ret_reg,@object      # @other_s390_ret_reg
    .globl	other_s390_ret_reg
other_s390_ret_reg:
    .asciz	"%r14"
    .size	other_s390_ret_reg, 5

    .type	other_s390_return,@object       # @other_s390_return
    .globl	other_s390_return
other_s390_return:
    .asciz	"    ret r2\n"
    .size	other_s390_return, 12

    .type	other_loong_ret,@object         # @other_loong_ret
    .globl	other_loong_ret
other_loong_ret:
    .asciz	"ret"
    .size	other_loong_ret, 4

    .type	other_loong_jr,@object          # @other_loong_jr
    .globl	other_loong_jr
other_loong_jr:
    .asciz	"jr"
    .size	other_loong_jr, 3

    .type	other_loong_ra,@object          # @other_loong_ra
    .globl	other_loong_ra
other_loong_ra:
    .asciz	"$ra"
    .size	other_loong_ra, 4

    .type	other_loong_r1,@object          # @other_loong_r1
    .globl	other_loong_r1
other_loong_r1:
    .asciz	"$r1"
    .size	other_loong_r1, 4

    .type	other_loong_return,@object      # @other_loong_return
    .globl	other_loong_return
other_loong_return:
    .asciz	"    ret r4\n"
    .size	other_loong_return, 12

    .type	other_zero,@object              # @other_zero
    .globl	other_zero
other_zero:
    .asciz	"0"
    .size	other_zero, 2

    .type	ppc_addi,@object                # @ppc_addi
    .globl	ppc_addi
ppc_addi:
    .asciz	"addi"
    .size	ppc_addi, 5

    .type	ppc_subi,@object                # @ppc_subi
    .globl	ppc_subi
ppc_subi:
    .asciz	"subi"
    .size	ppc_subi, 5

    .type	loong_zero_register,@object     # @loong_zero_register
    .globl	loong_zero_register
loong_zero_register:
    .asciz	"$zero"
    .size	loong_zero_register, 6

    .type	mips_jr,@object                 # @mips_jr
    .globl	mips_jr
mips_jr:
    .asciz	"jr"
    .size	mips_jr, 3

    .type	mips_return_alias,@object       # @mips_return_alias
    .globl	mips_return_alias
mips_return_alias:
    .asciz	"$ra"
    .size	mips_return_alias, 4

    .type	mips_return_reg,@object         # @mips_return_reg
    .globl	mips_return_reg
mips_return_reg:
    .asciz	"$31"
    .size	mips_return_reg, 4

    .section	".note.GNU-stack","",@progbits
