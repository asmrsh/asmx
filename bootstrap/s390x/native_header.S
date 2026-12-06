    .file	"<stdin>"
    .text
    .globl	asmx_native_fp_register         # -- Begin function asmx_native_fp_register
    .p2align	1
    .type	asmx_native_fp_register,@function
asmx_native_fp_register:                # @asmx_native_fp_register
    .cfi_startproc
# %bb.0:                                # %entry
    cgije	%r2, 1, .LBB0_5
# %bb.1:                                # %entry
    cgije	%r2, 3, .LBB0_4
# %bb.2:                                # %entry
    cgijlh	%r2, 16, .LBB0_7
# %bb.3:                                # %bb.sparc_fp
    lgr	%r2, %r3
    lgr	%r3, %r4
    jg	asmx_sparc_fp_argument@PLT
.LBB0_4:                                # %bb.riscv
    la	%r2, 10(%r3)
    jg	asmx_rv_fp_name@PLT
.LBB0_5:                                # %bb.sse
    lgr	%r2, %r3
    clgfi	%r4, 6
    jgh	asmx_x86_packed_name@PLT
.LBB0_6:                                # %next.23
    lgr	%r3, %r4
    jg	asmx_x86_fp_name@PLT
.LBB0_7:                                # %next.14
    lgr	%r2, %r3
    jg	asmx_arm_fp_name@PLT
.Lfunc_end0:
    .size	asmx_native_fp_register, .Lfunc_end0-asmx_native_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_parameter           # -- Begin function asmx_native_parameter
    .p2align	1
    .type	asmx_native_parameter,@function
asmx_native_parameter:                  # @asmx_native_parameter
# %bb.0:                                # %entry
    cgijlh	%r2, 16, .LBB1_3
# %bb.1:                                # %bb.sparc_out
    clgijh	%r3, 5, .LBB1_9
# %bb.2:                                # %next.105
    sllg	%r2, %r3, 2
    larl	%r1, native_out_parameters@GOT
    ag	%r2, 0(%r1)
    br	%r14
.LBB1_3:                                # %next.55
    risbg	%r0, %r2, 0, 190, 0
    cgijlh	%r0, 14, .LBB1_6
# %bb.4:                                # %bb.mips_o32
    clgijh	%r3, 3, .LBB1_9
# %bb.5:                                # %next.93
    sllg	%r2, %r3, 2
    larl	%r1, native_o32_parameters@GOT
    ag	%r2, 0(%r1)
    br	%r14
.LBB1_6:                                # %next.61
    aghi	%r2, -1
    clgijh	%r2, 12, .LBB1_9
# %bb.7:                                # %next.61
    clgijh	%r3, 7, .LBB1_9
# %bb.8:                                # %next.72
    lgr	%r0, %r2
    sllg	%r2, %r3, 2
    larl	%r1, native_arguments@GOT
    ag	%r2, 0(%r1)
    sllg	%r0, %r0, 5
    agr	%r2, %r0
    cli	0(%r2), 0
    blhr	%r14
.LBB1_9:                                # %bb.missing
    lghi	%r2, 0
    br	%r14
.Lfunc_end1:
    .size	asmx_native_parameter, .Lfunc_end1-asmx_native_parameter
                                        # -- End function
    .globl	asmx_native_header              # -- Begin function asmx_native_header
    .p2align	1
    .type	asmx_native_header,@function
asmx_native_header:                     # @asmx_native_header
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
    aghi	%r15, -240
    .cfi_def_cfa_offset 400
    lg	%r13, 400(%r15)
    lgr	%r12, %r5
    lgr	%r9, %r4
    lgr	%r5, %r3
    stg	%r2, 216(%r15)                  # 8-byte Spill
    cgije	%r6, 0, .LBB2_2
# %bb.1:                                # %next.128
    lrvg	%r11, 16(%r6)
    j	.LBB2_3
.LBB2_2:
    lghi	%r11, 0
.LBB2_3:                                # %bb.header
    stg	%r6, 232(%r15)                  # 8-byte Spill
    lgrl	%r3, native_open@GOT
    lay	%r4, 8192(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r1, %r9
    nill	%r1, 65530
    stg	%r9, 208(%r15)                  # 8-byte Spill
    stg	%r1, 160(%r15)                  # 8-byte Spill
    cgije	%r12, 0, .LBB2_39
# %bb.4:                                # %next.156.lr.ph
    cghi	%r1, 10
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r1, %r9, 0, 190, 0
    stg	%r1, 176(%r15)                  # 8-byte Spill
    lay	%r3, -1(%r9)
    lay	%r1, -1(%r9)
    stg	%r1, 168(%r15)                  # 8-byte Spill
    sllg	%r3, %r3, 5
    larl	%r1, native_arguments@GOT
    ag	%r3, 0(%r1)
    stg	%r3, 224(%r15)                  # 8-byte Spill
    lgr	%r1, %r11
    rosbg	%r1, %r0, 63, 63, 33
    stg	%r1, 192(%r15)                  # 8-byte Spill
    lgrl	%r10, native_rv32_pair_names@GOT
    lghi	%r7, 0
    lghi	%r8, 0
    mvghi	184(%r15), 0                    # 8-byte Folded Spill
    stg	%r11, 200(%r15)                 # 8-byte Spill
    j	.LBB2_8
.LBB2_5:                                #   in Loop: Header=BB2_8 Depth=1
    lgr	%r9, %r2
.LBB2_6:                                # %bb.typed_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r2, %r6
    brasl	%r14, asmx_type_name@PLT
    lgr	%r5, %r2
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r14, %r11, 56
    stcy	%r11, 8200(%r13)
    srl	%r11, 24
    stcy	%r14, 8207(%r13)
    stcy	%r4, 8206(%r13)
    stcy	%r3, 8205(%r13)
    stcy	%r2, 8204(%r13)
    stcy	%r11, 8203(%r13)
    stcy	%r1, 8202(%r13)
    lay	%r4, 8192(%r13)
    stcy	%r0, 8201(%r13)
    lgr	%r2, %r9
    lgrl	%r3, native_typed_parameter@GOT
    brasl	%r14, asmx_render@PLT
    lg	%r9, 208(%r15)                  # 8-byte Reload
.LBB2_7:                                # %bb.advance
                                        #   in Loop: Header=BB2_8 Depth=1
    la	%r7, 1(%r7)
    la	%r10, 10(%r10)
    lg	%r11, 200(%r15)                 # 8-byte Reload
    cgrje	%r12, %r7, .LBB2_39
.LBB2_8:                                # %next.156
                                        # =>This Inner Loop Header: Depth=1
    cgije	%r7, 0, .LBB2_10
# %bb.9:                                # %next.158
                                        #   in Loop: Header=BB2_8 Depth=1
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    lgrl	%r3, native_separator@GOT
    brasl	%r14, asmx_render@PLT
.LBB2_10:                               # %bb.parameter_name
                                        #   in Loop: Header=BB2_8 Depth=1
    cgije	%r11, 0, .LBB2_16
# %bb.11:                               # %bb.explicit_type
                                        #   in Loop: Header=BB2_8 Depth=1
    lg	%r1, 232(%r15)                  # 8-byte Reload
    llc	%r0, 24(%r7,%r1)
    llgfr	%r6, %r0
    cijle	%r0, 3, .LBB2_17
# %bb.12:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cgije	%r9, 1, .LBB2_31
# %bb.13:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cgije	%r9, 3, .LBB2_30
# %bb.14:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cghi	%r9, 16
    jlh	.LBB2_33
# %bb.15:                               # %bb.sparc_fp.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r9, %r2
    lgr	%r2, %r7
    lgr	%r3, %r6
    brasl	%r14, asmx_sparc_fp_argument@PLT
    j	.LBB2_37
.LBB2_16:                               #   in Loop: Header=BB2_8 Depth=1
    lghi	%r6, 2
.LBB2_17:                               # %bb.integer_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cgijlh	%r9, 16, .LBB2_19
# %bb.18:                               # %bb.sparc_out.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r0, %r7
    lgrl	%r1, native_out_parameters@GOT
    clgijle	%r7, 5, .LBB2_21
    j	.LBB2_45
.LBB2_19:                               # %next.55.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cghsi	176(%r15), 14                   # 8-byte Folded Reload
    jlh	.LBB2_24
# %bb.20:                               # %bb.mips_o32.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r0, %r8
    lgrl	%r1, native_o32_parameters@GOT
    clgijh	%r8, 3, .LBB2_45
.LBB2_21:                               # %asmx_native_parameter.exit
                                        #   in Loop: Header=BB2_8 Depth=1
    sllg	%r11, %r0, 2
    algr	%r11, %r1
    jhe	.LBB2_45
.LBB2_22:                               # %bb.ordinary_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cghsi	192(%r15), 0                    # 8-byte Folded Reload
    la	%r8, 1(%r8)
    jlh	.LBB2_5
# %bb.23:                               # %next.208
                                        #   in Loop: Header=BB2_8 Depth=1
    lay	%r4, 8192(%r13)
    lgrl	%r3, native_parameter@GOT
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    j	.LBB2_7
.LBB2_24:                               # %next.61.i
                                        #   in Loop: Header=BB2_8 Depth=1
    clghsi	168(%r15), 12                   # 8-byte Folded Reload
    lhi	%r0, 1
    jh	.LBB2_105
# %bb.25:                               # %next.61.i
                                        #   in Loop: Header=BB2_8 Depth=1
    clgijh	%r8, 7, .LBB2_105
# %bb.26:                               # %next.72.i
                                        #   in Loop: Header=BB2_8 Depth=1
    sllg	%r11, %r8, 2
    ag	%r11, 224(%r15)                 # 8-byte Folded Reload
    cli	0(%r11), 0
    je	.LBB2_105
# %bb.27:                               # %next.189
                                        #   in Loop: Header=BB2_8 Depth=1
    cgijlh	%r9, 11, .LBB2_22
# %bb.28:                               # %next.189
                                        #   in Loop: Header=BB2_8 Depth=1
    cgijlh	%r6, 1, .LBB2_22
# %bb.29:                               # %next.198
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r9, %r2
    la	%r8, 2(%r8)
    lghi	%r6, 1
    lgr	%r11, %r10
    j	.LBB2_6
.LBB2_30:                               # %bb.riscv.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r9, %r2
    lg	%r1, 184(%r15)                  # 8-byte Reload
    la	%r2, 10(%r1)
    brasl	%r14, asmx_rv_fp_name@PLT
    j	.LBB2_37
.LBB2_31:                               # %bb.sse.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r9, %r2
    cijle	%r6, 6, .LBB2_36
# %bb.32:                               # %bb.packed.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lg	%r2, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_x86_packed_name@PLT
    j	.LBB2_37
.LBB2_33:                               # %next.14.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lgr	%r9, %r2
    lgr	%r2, %r7
    je	.LBB2_35
# %bb.34:                               # %next.14.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lg	%r2, 184(%r15)                  # 8-byte Reload
.LBB2_35:                               # %next.14.i
                                        #   in Loop: Header=BB2_8 Depth=1
    brasl	%r14, asmx_arm_fp_name@PLT
    j	.LBB2_37
.LBB2_36:                               # %next.23.i
                                        #   in Loop: Header=BB2_8 Depth=1
    lg	%r2, 184(%r15)                  # 8-byte Reload
    lgr	%r3, %r6
    brasl	%r14, asmx_x86_fp_name@PLT
.LBB2_37:                               # %asmx_native_fp_register.exit
                                        #   in Loop: Header=BB2_8 Depth=1
    ltgr	%r11, %r2
    je	.LBB2_45
# %bb.38:                               # %next.231
                                        #   in Loop: Header=BB2_8 Depth=1
    agsi	184(%r15), 1                    # 8-byte Folded Reload
    j	.LBB2_6
.LBB2_39:                               # %bb.return_type
    cgijlh	%r11, 0, .LBB2_46
# %bb.40:                               # %bb.return_type
    cghsi	160(%r15), 10                   # 8-byte Folded Reload
    je	.LBB2_46
# %bb.41:                               # %next.291.thread
    lgrl	%r3, native_close@GOT
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
    ltg	%r8, 232(%r15)                  # 8-byte Folded Reload
    ipm	%r0
.LBB2_42:
    afi	%r0, 1879048192
    srl	%r0, 31
    risbg	%r1, %r9, 0, 190, 0
    stg	%r1, 200(%r15)                  # 8-byte Spill
    cghi	%r1, 4
    ipm	%r1
    afi	%r1, 1879048192
    srl	%r1, 31
    cghi	%r9, 3
    ipm	%r3
    afi	%r3, 1879048192
    xilf	%r0, 1
    rosbg	%r0, %r3, 63, 63, 33
    nr	%r0, %r1
    jl	.LBB2_104
# %bb.43:                               # %next.305
    cgije	%r12, 0, .LBB2_104
# %bb.44:                               # %next.326.lr.ph
    lgrl	%r1, native_arguments@GOT
    lg	%r3, 208(%r15)                  # 8-byte Reload
    sllg	%r3, %r3, 5
    lay	%r6, -32(%r3,%r1)
    lgrl	%r11, native_narrow@GOT
    lghi	%r9, 0
    stg	%r6, 192(%r15)                  # 8-byte Spill
    lghi	%r7, 0
    lghi	%r10, 0
    j	.LBB2_57
.LBB2_45:
    lhi	%r0, 1
    j	.LBB2_105
.LBB2_46:                               # %bb.prologue
    ltgr	%r0, %r11
    lgr	%r11, %r2
    lg	%r8, 232(%r15)                  # 8-byte Reload
    jlh	.LBB2_48
# %bb.47:                               # %bb.prologue
    lghi	%r0, 2
.LBB2_48:                               # %bb.prologue
    lgr	%r2, %r0
    brasl	%r14, asmx_type_name@PLT
    lgrl	%r3, native_result@GOT
    lay	%r4, 8192(%r13)
    lgr	%r5, %r2
    lgr	%r2, %r11
    brasl	%r14, asmx_render@PLT
    cgijlh	%r9, 16, .LBB2_79
# %bb.49:                               # %bb.sparc_argument.preheader
    cgije	%r12, 0, .LBB2_104
# %bb.50:                               # %next.498.lr.ph
    lghi	%r11, 0
    lghi	%r10, 0
    j	.LBB2_52
.LBB2_51:                               # %bb.next_sparc
                                        #   in Loop: Header=BB2_52 Depth=1
    la	%r10, 1(%r10)
    la	%r11, 2(%r11)
    cgrje	%r12, %r10, .LBB2_104
.LBB2_52:                               # %next.498
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r1, %r8
    agr	%r1, %r10
    cli	24(%r1), 5
    jlh	.LBB2_51
# %bb.53:                               # %next.507
                                        #   in Loop: Header=BB2_52 Depth=1
    lghi	%r3, 5
    lgr	%r9, %r2
    lgr	%r2, %r10
    brasl	%r14, asmx_sparc_fp_argument@PLT
    lay	%r3, 8192(%r13)
    lghi	%r5, 64
    lgr	%r6, %r2
    lgr	%r2, %r9
    lgr	%r4, %r11
    brasl	%r14, asmx_sparc_float_write@PLT
    j	.LBB2_51
.LBB2_54:                               # %asmx_native_fp_register.exit198.thread
                                        #   in Loop: Header=BB2_57 Depth=1
    brasl	%r14, asmx_x86_packed_name@PLT
    la	%r9, 1(%r9)
    lgr	%r2, %r11
.LBB2_55:                               #   in Loop: Header=BB2_57 Depth=1
    lg	%r8, 232(%r15)                  # 8-byte Reload
    lgrl	%r11, native_narrow@GOT
.LBB2_56:                               # %bb.next_parameter
                                        #   in Loop: Header=BB2_57 Depth=1
    la	%r7, 1(%r7)
    la	%r6, 4(%r6)
    cgrje	%r12, %r7, .LBB2_104
.LBB2_57:                               # %next.326
                                        # =>This Inner Loop Header: Depth=1
    cghsi	200(%r15), 4                    # 8-byte Folded Reload
    jlh	.LBB2_61
# %bb.58:                               # %next.61.i202
                                        #   in Loop: Header=BB2_57 Depth=1
    clgijh	%r7, 7, .LBB2_66
# %bb.59:                               # %next.72.i207
                                        #   in Loop: Header=BB2_57 Depth=1
    cli	0(%r6), 0
    je	.LBB2_66
# %bb.60:                               #   in Loop: Header=BB2_57 Depth=1
    lgr	%r5, %r6
    j	.LBB2_67
.LBB2_61:                               # %next.328
                                        #   in Loop: Header=BB2_57 Depth=1
    llc	%r8, 24(%r7,%r8)
    cijle	%r8, 3, .LBB2_69
# %bb.62:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_57 Depth=1
    lg	%r1, 208(%r15)                  # 8-byte Reload
    llgfr	%r3, %r8
    lgr	%r11, %r2
    cgije	%r1, 1, .LBB2_74
# %bb.63:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_57 Depth=1
    cgije	%r1, 3, .LBB2_73
# %bb.64:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_57 Depth=1
    lgr	%r2, %r9
    cgijlh	%r1, 16, .LBB2_76
# %bb.65:                               # %bb.sparc_fp.i194
                                        #   in Loop: Header=BB2_57 Depth=1
    brasl	%r14, asmx_sparc_fp_argument@PLT
    j	.LBB2_77
.LBB2_66:                               # %bb.missing.i215
                                        #   in Loop: Header=BB2_57 Depth=1
    lghi	%r5, 0
.LBB2_67:                               # %bb.expand
                                        #   in Loop: Header=BB2_57 Depth=1
    lgr	%r3, %r11
.LBB2_68:                               # %bb.expand
                                        #   in Loop: Header=BB2_57 Depth=1
    lay	%r4, 8192(%r13)
    brasl	%r14, asmx_render@PLT
    j	.LBB2_56
.LBB2_69:                               # %next.61.i157
                                        #   in Loop: Header=BB2_57 Depth=1
    clgijh	%r10, 7, .LBB2_71
# %bb.70:                               # %next.72.i162
                                        #   in Loop: Header=BB2_57 Depth=1
    sllg	%r5, %r10, 2
    ag	%r5, 192(%r15)                  # 8-byte Folded Reload
    cli	0(%r5), 0
    jlh	.LBB2_72
.LBB2_71:                               # %bb.missing.i170
                                        #   in Loop: Header=BB2_57 Depth=1
    lghi	%r5, 0
.LBB2_72:                               # %asmx_native_parameter.exit183
                                        #   in Loop: Header=BB2_57 Depth=1
    chi	%r8, 2
    la	%r10, 1(%r10)
    lgrl	%r3, native_sign_extend@GOT
    lg	%r8, 232(%r15)                  # 8-byte Reload
    jlh	.LBB2_56
    j	.LBB2_68
.LBB2_73:                               # %bb.riscv.i184
                                        #   in Loop: Header=BB2_57 Depth=1
    la	%r2, 10(%r9)
    brasl	%r14, asmx_rv_fp_name@PLT
    j	.LBB2_77
.LBB2_74:                               # %bb.sse.i188
                                        #   in Loop: Header=BB2_57 Depth=1
    lgr	%r2, %r9
    cijh	%r8, 6, .LBB2_54
# %bb.75:                               # %next.23.i190
                                        #   in Loop: Header=BB2_57 Depth=1
    brasl	%r14, asmx_x86_fp_name@PLT
    j	.LBB2_77
.LBB2_76:                               # %next.14.i196
                                        #   in Loop: Header=BB2_57 Depth=1
    brasl	%r14, asmx_arm_fp_name@PLT
.LBB2_77:                               # %asmx_native_fp_register.exit198
                                        #   in Loop: Header=BB2_57 Depth=1
    lgr	%r4, %r2
    la	%r9, 1(%r9)
    lgr	%r2, %r11
    cijlh	%r8, 4, .LBB2_55
# %bb.78:                               # %next.362
                                        #   in Loop: Header=BB2_57 Depth=1
    lay	%r3, 8192(%r13)
    brasl	%r14, asmx_rv_box_float@PLT
    j	.LBB2_55
.LBB2_79:                               # %next.284
    cghi	%r8, 0
    ipm	%r0
    cgijlh	%r9, 11, .LBB2_91
# %bb.80:                               # %next.284
    cgije	%r8, 0, .LBB2_91
# %bb.81:                               # %bb.rv32_argument.preheader
    cgije	%r12, 0, .LBB2_104
# %bb.82:                               # %next.446.lr.ph
    lgrl	%r11, native_rv32_pair_names@GOT
    lgrl	%r9, native_arguments@GOT
    la	%r8, 24(%r8)
    lghi	%r7, 0
    j	.LBB2_84
.LBB2_83:                               # %bb.next_rv32
                                        #   in Loop: Header=BB2_84 Depth=1
    aghi	%r12, -1
    la	%r11, 10(%r11)
    la	%r8, 1(%r8)
    lgr	%r7, %r1
    je	.LBB2_104
.LBB2_84:                               # %next.446
                                        # =>This Inner Loop Header: Depth=1
    cli	0(%r8), 1
    la	%r1, 1(%r7)
    jlh	.LBB2_83
# %bb.85:                               # %next.61.i232
                                        #   in Loop: Header=BB2_84 Depth=1
    clgijh	%r7, 7, .LBB2_87
# %bb.86:                               # %next.72.i237
                                        #   in Loop: Header=BB2_84 Depth=1
    sllg	%r3, %r7, 2
    la	%r4, 0(%r3,%r9)
    cli	320(%r4), 0
    la	%r3, 320(%r3,%r9)
    jlh	.LBB2_88
.LBB2_87:                               # %asmx_native_parameter.exit258.thread333
                                        #   in Loop: Header=BB2_84 Depth=1
    lghi	%r3, 0
.LBB2_88:                               # %next.61.i262
                                        #   in Loop: Header=BB2_84 Depth=1
    lhi	%r0, 1
    clgijh	%r1, 7, .LBB2_105
# %bb.89:                               # %next.72.i267
                                        #   in Loop: Header=BB2_84 Depth=1
    sllg	%r1, %r1, 2
    la	%r4, 0(%r1,%r9)
    cli	320(%r4), 0
    je	.LBB2_105
# %bb.90:                               # %next.469
                                        #   in Loop: Header=BB2_84 Depth=1
    la	%r0, 320(%r1,%r9)
    lr	%r1, %r3
    srl	%r1, 8
    lr	%r4, %r3
    srl	%r4, 16
    srlg	%r5, %r3, 32
    srlg	%r14, %r3, 40
    srlg	%r6, %r3, 48
    srlg	%r10, %r3, 56
    stcy	%r3, 8200(%r13)
    srl	%r3, 24
    stcy	%r10, 8207(%r13)
    stcy	%r6, 8206(%r13)
    stcy	%r14, 8205(%r13)
    stcy	%r5, 8204(%r13)
    stcy	%r3, 8203(%r13)
    stcy	%r4, 8202(%r13)
    stcy	%r1, 8201(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r10, %r0, 56
    stcy	%r0, 8208(%r13)
    srl	%r0, 24
    stcy	%r10, 8215(%r13)
    stcy	%r14, 8214(%r13)
    stcy	%r5, 8213(%r13)
    stcy	%r4, 8212(%r13)
    stcy	%r0, 8211(%r13)
    stcy	%r3, 8210(%r13)
    lay	%r4, 8192(%r13)
    stcy	%r1, 8209(%r13)
    lgrl	%r3, native_rv32_split@GOT
    lgr	%r5, %r11
    brasl	%r14, asmx_render@PLT
    la	%r1, 2(%r7)
    j	.LBB2_83
.LBB2_91:                               # %next.291
    lgr	%r1, %r9
    aghi	%r1, -3
    lghi	%r3, -2
    clgrjl	%r1, %r3, .LBB2_42
# %bb.92:                               # %bb.alias_parameter.preheader
    cgije	%r12, 0, .LBB2_104
# %bb.93:                               # %next.391.lr.ph
    la	%r10, 24(%r8)
    lghi	%r11, 0
    j	.LBB2_97
.LBB2_94:                               # %next.406
                                        #   in Loop: Header=BB2_97 Depth=1
    lgr	%r2, %r11
    brasl	%r14, asmx_x86_packed_name@PLT
    lay	%r3, 8192(%r13)
    lgr	%r4, %r2
    lgr	%r2, %r9
    lgr	%r5, %r8
    brasl	%r14, asmx_x86_sync_low@PLT
.LBB2_95:                               # %bb.next_float
                                        #   in Loop: Header=BB2_97 Depth=1
    la	%r11, 1(%r11)
.LBB2_96:                               # %bb.next_alias
                                        #   in Loop: Header=BB2_97 Depth=1
    aghi	%r12, -1
    la	%r10, 1(%r10)
    je	.LBB2_104
.LBB2_97:                               # %next.391
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r10)
    cijl	%r0, 4, .LBB2_96
# %bb.98:                               # %next.400
                                        #   in Loop: Header=BB2_97 Depth=1
    cghsi	208(%r15), 2                    # 8-byte Folded Reload
    jlh	.LBB2_101
# %bb.99:                               # %bb.arm_alias
                                        #   in Loop: Header=BB2_97 Depth=1
    cijl	%r0, 7, .LBB2_95
# %bb.100:                              # %next.426
                                        #   in Loop: Header=BB2_97 Depth=1
    lgr	%r9, %r2
    lgr	%r2, %r11
    brasl	%r14, asmx_arm_fp_name@PLT
    lay	%r3, 8192(%r13)
    lghi	%r5, 1
    lgr	%r4, %r2
    lgr	%r2, %r9
    brasl	%r14, asmx_arm_vector_low@PLT
    j	.LBB2_95
.LBB2_101:                              # %next.402
                                        #   in Loop: Header=BB2_97 Depth=1
    cije	%r0, 4, .LBB2_95
# %bb.102:                              # %next.406
                                        #   in Loop: Header=BB2_97 Depth=1
    lgr	%r9, %r2
    lghi	%r8, 3
    cijh	%r0, 6, .LBB2_94
# %bb.103:                              # %next.406
                                        #   in Loop: Header=BB2_97 Depth=1
    lghi	%r8, 1
    j	.LBB2_94
.LBB2_104:                              # %bb.emit
    lgr	%r2, %r13
    lg	%r3, 216(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
.LBB2_105:                              # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 288(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_native_header, .Lfunc_end2-asmx_native_header
    .cfi_endproc
                                        # -- End function
    .globl	native_rv32_pair                # -- Begin function native_rv32_pair
    .p2align	1
    .type	native_rv32_pair,@function
native_rv32_pair:                       # @native_rv32_pair
# %bb.0:                                # %entry
    mghi	%r2, 10
    larl	%r1, native_rv32_pair_names@GOT
    ag	%r2, 0(%r1)
    br	%r14
.Lfunc_end3:
    .size	native_rv32_pair, .Lfunc_end3-native_rv32_pair
                                        # -- End function
    .type	native_arguments,@object        # @native_arguments
    .section	.rodata,"a",@progbits
    .globl	native_arguments
native_arguments:
    .asciz	"rdi\000rsi\000rdx\000rcx\000r8\000\000r9\000\000\000\000\000\000\000\000\000\000x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000\000\000\000\000\000\000\000\000\000\000\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000ia0\000ia1\000ia2\000ia3\000ia4\000ia5\000ia6\000ia7\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11"
    .size	native_arguments, 416

    .type	native_open,@object             # @native_open
    .globl	native_open
native_open:
    .asciz	".func #s("
    .size	native_open, 10

    .type	native_o32_parameters,@object   # @native_o32_parameters
    .globl	native_o32_parameters
native_o32_parameters:
    .asciz	"r4\000\000r5\000\000r6\000\000r7\000"
    .size	native_o32_parameters, 16

    .type	native_out_parameters,@object   # @native_out_parameters
    .globl	native_out_parameters
native_out_parameters:
    .asciz	"o0\000\000o1\000\000o2\000\000o3\000\000o4\000\000o5\000"
    .size	native_out_parameters, 24

    .type	native_rv32_pair_names,@object  # @native_rv32_pair_names
    .globl	native_rv32_pair_names
native_rv32_pair_names:
    .asciz	"rv_pair_0\000rv_pair_1\000rv_pair_2\000rv_pair_3\000rv_pair_4\000rv_pair_5\000rv_pair_6\000rv_pair_7"
    .size	native_rv32_pair_names, 80

    .type	native_rv32_split,@object       # @native_rv32_split
    .globl	native_rv32_split
native_rv32_split:
    .asciz	"    mov32 #b, #s\n    lshr #c, #s, 32\n"
    .size	native_rv32_split, 38

    .type	native_separator,@object        # @native_separator
    .globl	native_separator
native_separator:
    .asciz	", "
    .size	native_separator, 3

    .type	native_parameter,@object        # @native_parameter
    .globl	native_parameter
native_parameter:
    .asciz	"#s"
    .size	native_parameter, 3

    .type	native_typed_parameter,@object  # @native_typed_parameter
    .globl	native_typed_parameter
native_typed_parameter:
    .asciz	"#b:#s"
    .size	native_typed_parameter, 6

    .type	native_result,@object           # @native_result
    .globl	native_result
native_result:
    .asciz	") -> #s\n"
    .size	native_result, 9

    .type	native_close,@object            # @native_close
    .globl	native_close
native_close:
    .asciz	")\n"
    .size	native_close, 3

    .type	native_narrow,@object           # @native_narrow
    .globl	native_narrow
native_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	native_narrow, 18

    .type	native_sign_extend,@object      # @native_sign_extend
    .globl	native_sign_extend
native_sign_extend:
    .asciz	"    mov32s #s, #s\n"
    .size	native_sign_extend, 19

    .section	".note.GNU-stack","",@progbits
