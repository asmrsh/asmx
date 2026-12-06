    .file	"<stdin>"
    .text
    .globl	o32_register                    # -- Begin function o32_register
    .p2align	1
    .type	o32_register,@function
o32_register:                           # @o32_register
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
    cli	0(%r2), 36
    jlh	.LBB0_11
# %bb.1:                                # %next.7
    lgr	%r11, %r3
    lgrl	%r3, o32_zero_name@GOT
    la	%r13, 1(%r2)
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    lgrl	%r12, o32_zero_value@GOT
    cgijlh	%r2, 0, .LBB0_12
# %bb.2:                                # %next.17
    lgr	%r2, %r13
    lgr	%r3, %r11
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB0_6
# %bb.3:                                # %next.24
    lrvg	%r11, 0(%r11)
    cgije	%r11, 0, .LBB0_12
# %bb.4:                                # %next.28
    lay	%r0, -2(%r11)
    clgijl	%r0, 14, .LBB0_10
# %bb.5:                                # %next.28
    risbg	%r0, %r11, 0, 190, 0
    lghi	%r12, 0
    cgijlh	%r0, 24, .LBB0_12
    j	.LBB0_10
.LBB0_6:                                # %next.47.preheader
    larl	%r1, o32_aliases@GOT
    lghi	%r12, 8
    ag	%r12, 0(%r1)
    lghi	%r11, 2
    j	.LBB0_8
.LBB0_7:                                # %bb.advance
                                        #   in Loop: Header=BB0_8 Depth=1
    la	%r11, 1(%r11)
    la	%r12, 4(%r12)
    cgije	%r11, 26, .LBB0_11
.LBB0_8:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    cli	0(%r12), 0
    je	.LBB0_7
# %bb.9:                                # %next.51
                                        #   in Loop: Header=BB0_8 Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_7
.LBB0_10:                               # %bb.found
    sllg	%r12, %r11, 2
    larl	%r1, o32_names@GOT
    ag	%r12, 0(%r1)
    j	.LBB0_12
.LBB0_11:
    lghi	%r12, 0
.LBB0_12:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end0:
    .size	o32_register, .Lfunc_end0-o32_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_mips_o32_pointer_mask      # -- Begin function asmx_mips_o32_pointer_mask
    .p2align	1
    .type	asmx_mips_o32_pointer_mask,@function
asmx_mips_o32_pointer_mask:             # @asmx_mips_o32_pointer_mask
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    lghi	%r0, 0
    cgije	%r2, 0, .LBB1_7
# %bb.1:                                # %next.77
    llgc	%r3, 1(%r2)
    llgc	%r1, 0(%r2)
    llgc	%r4, 2(%r2)
    sllg	%r3, %r3, 8
    llgc	%r5, 3(%r2)
    ogr	%r3, %r1
    sllg	%r4, %r4, 16
    llgc	%r14, 4(%r2)
    rosbg	%r4, %r5, 0, 39, 24
    ogr	%r4, %r3
    llgc	%r3, 5(%r2)
    sllg	%r5, %r14, 32
    lgb	%r14, 7(%r2)
    llgc	%r13, 6(%r2)
    rosbg	%r5, %r3, 0, 23, 40
    lr	%r5, %r4
    sllg	%r4, %r14, 56
    rosbg	%r4, %r13, 0, 15, 48
    ogr	%r4, %r5
    je	.LBB1_7
# %bb.2:                                # %next.84.lr.ph
    risbg	%r1, %r1, 62, 191, 0
    lghi	%r3, 0
    clgijl	%r4, 4, .LBB1_6
# %bb.3:                                # %next.84.lr.ph.new
    sgr	%r4, %r1
.LBB1_4:                                # %next.84
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r5, %r2
    agr	%r5, %r3
    cli	24(%r5), 3
    ipm	%r14
    afi	%r14, -268435456
    risbg	%r14, %r14, 63, 191, 33
    lr	%r13, %r3
    nill	%r13, 60
    sllg	%r14, %r14, 0(%r13)
    ogr	%r14, %r0
    cli	25(%r5), 3
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    lr	%r13, %r3
    ahi	%r13, 1
    nill	%r13, 61
    sllg	%r0, %r0, 0(%r13)
    ogr	%r0, %r14
    cli	26(%r5), 3
    ipm	%r14
    afi	%r14, -268435456
    risbg	%r14, %r14, 63, 191, 33
    lr	%r13, %r3
    ahi	%r13, 2
    nill	%r13, 62
    sllg	%r14, %r14, 0(%r13)
    ogr	%r14, %r0
    cli	27(%r5), 3
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    sllg	%r0, %r0, 3(%r3)
    ogr	%r0, %r14
    la	%r3, 4(%r3)
    cgrjlh	%r4, %r3, .LBB1_4
# %bb.5:                                # %bb.done.loopexit.unr-lcssa
    cgije	%r1, 0, .LBB1_7
.LBB1_6:                                # %next.84.epil
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r4, %r2
    agr	%r4, %r3
    cli	24(%r4), 3
    ipm	%r4
    afi	%r4, -268435456
    risbg	%r4, %r4, 63, 191, 33
    sllg	%r4, %r4, 0(%r3)
    ogr	%r0, %r4
    la	%r3, 1(%r3)
    brctg	%r1, .LBB1_6
.LBB1_7:                                # %bb.done
    lgr	%r2, %r0
    lmg	%r13, %r15, 104(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_mips_o32_pointer_mask, .Lfunc_end1-asmx_mips_o32_pointer_mask
                                        # -- End function
    .globl	o32_scalar_register             # -- Begin function o32_scalar_register
    .p2align	1
    .type	o32_scalar_register,@function
o32_scalar_register:                    # @o32_scalar_register
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r10, %r15, 80(%r15)
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cli	0(%r2), 36
    jlh	.LBB2_13
# %bb.1:                                # %next.7.i
    lgr	%r13, %r4
    lgr	%r10, %r3
    lgrl	%r3, o32_zero_name@GOT
    la	%r11, 1(%r2)
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    lgrl	%r12, o32_zero_value@GOT
    cgije	%r2, 0, .LBB2_4
.LBB2_2:                                # %next.111
    llgc	%r1, 1(%r12)
    aghi	%r1, -52
    clgijh	%r1, 3, .LBB2_14
# %bb.3:                                # %next.119
    srlg	%r0, %r13, 0(%r1)
    tmll	%r0, 1
    jne	.LBB2_13
    j	.LBB2_14
.LBB2_4:                                # %next.17.i
    lgr	%r2, %r11
    lgr	%r3, %r10
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB2_8
# %bb.5:                                # %next.24.i
    lrvg	%r10, 0(%r10)
    cgije	%r10, 0, .LBB2_2
# %bb.6:                                # %next.28.i
    lay	%r0, -2(%r10)
    clgijl	%r0, 14, .LBB2_12
# %bb.7:                                # %next.28.i
    risbg	%r0, %r10, 0, 190, 0
    cgijlh	%r0, 24, .LBB2_13
    j	.LBB2_12
.LBB2_8:                                # %next.47.i.preheader
    larl	%r1, o32_aliases@GOT
    lghi	%r12, 8
    ag	%r12, 0(%r1)
    lghi	%r10, 2
    j	.LBB2_10
.LBB2_9:                                # %bb.advance.i
                                        #   in Loop: Header=BB2_10 Depth=1
    la	%r10, 1(%r10)
    la	%r12, 4(%r12)
    cgije	%r10, 26, .LBB2_13
.LBB2_10:                               # %next.47.i
                                        # =>This Inner Loop Header: Depth=1
    cli	0(%r12), 0
    je	.LBB2_9
# %bb.11:                               # %next.51.i
                                        #   in Loop: Header=BB2_10 Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_9
.LBB2_12:                               # %o32_register.exit
    sllg	%r12, %r10, 2
    larl	%r1, o32_names@GOT
    alg	%r12, 0(%r1)
    jnhe	.LBB2_2
.LBB2_13:                               # %bb.invalid
    lghi	%r12, 0
.LBB2_14:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end2:
    .size	o32_scalar_register, .Lfunc_end2-o32_scalar_register
    .cfi_endproc
                                        # -- End function
    .globl	o32_memory                      # -- Begin function o32_memory
    .p2align	1
    .type	o32_memory,@function
o32_memory:                             # @o32_memory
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
    aghi	%r15, -184
    .cfi_def_cfa_offset 344
    risbg	%r0, %r5, 0, 190, 0
    lghi	%r11, 0
    cgijlh	%r0, 6, .LBB3_30
# %bb.1:                                # %next.144
    lgr	%r10, %r4
    lgr	%r13, %r3
    lgr	%r8, %r5
    lgr	%r12, %r2
    lrvg	%r2, 0(%r4)
    lgrl	%r3, o32_memory_codes@GOT
    lghi	%r4, 6
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB3_30
# %bb.2:                                # %next.155
    llgc	%r7, 4(%r2)
    lrvg	%r0, 8(%r10)
    llgc	%r9, 5(%r2)
    lgr	%r2, %r0
    lgr	%r3, %r13
    lgr	%r4, %r6
    brasl	%r14, o32_scalar_register@PLT
    cgije	%r2, 0, .LBB3_30
# %bb.3:                                # %next.176
    cli	0(%r2), 48
    jlh	.LBB3_5
# %bb.4:                                # %next.176
    risbg	%r0, %r9, 62, 190, 0
    je	.LBB3_30
.LBB3_5:                                # %next.187
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB3_30
# %bb.6:                                # %next.195
    lghi	%r1, 24
    cgije	%r8, 6, .LBB3_8
# %bb.7:                                # %next.195
    lghi	%r1, 32
.LBB3_8:                                # %next.195
    lrvg	%r3, 0(%r10,%r1)
    cli	0(%r3), 40
    jlh	.LBB3_30
# %bb.9:                                # %next.206
    lrvg	%r3, 16(%r1,%r10)
    cli	0(%r3), 41
    jlh	.LBB3_30
# %bb.10:                               # %next.217
    stg	%r2, 176(%r15)                  # 8-byte Spill
    lrvg	%r2, 8(%r1,%r10)
    lgr	%r3, %r13
    brasl	%r14, o32_register@PLT
    cgije	%r2, 0, .LBB3_30
# %bb.11:                               # %next.229
    lgr	%r6, %r2
    cgijlh	%r8, 6, .LBB3_13
# %bb.12:
    lgrl	%r10, o32_zero_value@GOT
    lgr	%r2, %r12
    j	.LBB3_14
.LBB3_13:                               # %next.232
    lrvg	%r10, 24(%r10)
    lgr	%r2, %r10
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lgr	%r2, %r12
    je	.LBB3_30
.LBB3_14:                               # %bb.endian
    lghi	%r1, 0
    cije	%r7, 0, .LBB3_16
# %bb.15:                               # %bb.endian
    lg	%r0, 344(%r15)
    risbg	%r1, %r0, 63, 191, 0
.LBB3_16:                               # %bb.endian
    srlg	%r0, %r9, 1
    lghi	%r5, 16
    cije	%r7, 1, .LBB3_18
# %bb.17:                               # %bb.endian
    lghi	%r5, 32
.LBB3_18:                               # %bb.endian
    stg	%r1, 160(%r15)                  # 8-byte Spill
    ngr	%r0, %r1
    stg	%r5, 168(%r15)                  # 8-byte Spill
    je	.LBB3_20
# %bb.19:                               # %next.255
    lgr	%r3, %r13
    lg	%r4, 176(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_byte_swap@PLT
    lgrl	%r1, o32_memory_bytes@GOT
    stg	%r1, 176(%r15)                  # 8-byte Spill
.LBB3_20:                               # %bb.access
    lgr	%r5, %r7
    mghi	%r5, 3
    larl	%r1, o32_memory_widths@GOT
    ag	%r5, 0(%r1)
    tmll	%r9, 2
    jne	.LBB3_22
# %bb.21:
    lgrl	%r3, o32_memory_load@GOT
    j	.LBB3_23
.LBB3_22:                               # %bb.access
    lgrl	%r3, o32_memory_store@GOT
.LBB3_23:                               # %bb.access
    lg	%r1, 176(%r15)                  # 8-byte Reload
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r14, %r1, 32
    srlg	%r11, %r1, 40
    srlg	%r8, %r1, 48
    srlg	%r12, %r1, 56
    stc	%r1, 8(%r13)
                                        # kill: def $r1l killed $r1l killed $r1d
    srl	%r1, 24
    stc	%r12, 15(%r13)
    stc	%r8, 14(%r13)
    stc	%r11, 13(%r13)
    stc	%r14, 12(%r13)
    stc	%r1, 11(%r13)
    stc	%r4, 10(%r13)
    stc	%r0, 9(%r13)
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r4, %r6, 32
    srlg	%r14, %r6, 40
    srlg	%r12, %r6, 48
    srlg	%r11, %r6, 56
    stc	%r6, 16(%r13)
    srl	%r6, 24
    stc	%r11, 23(%r13)
    stc	%r12, 22(%r13)
    stc	%r14, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r6, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r4, %r10, 32
    srlg	%r14, %r10, 40
    srlg	%r12, %r10, 48
    srlg	%r11, %r10, 56
    stc	%r10, 24(%r13)
    srl	%r10, 24
    stc	%r11, 31(%r13)
    stc	%r12, 30(%r13)
    stc	%r14, 29(%r13)
    stc	%r4, 28(%r13)
    stc	%r10, 27(%r13)
    stc	%r1, 26(%r13)
    stc	%r0, 25(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    tmll	%r9, 2
    lghi	%r11, 1
    jne	.LBB3_30
# %bb.24:                               # %next.297
    cghsi	160(%r15), 0                    # 8-byte Folded Reload
    je	.LBB3_26
# %bb.25:                               # %next.299
    lgr	%r3, %r13
    lg	%r10, 176(%r15)                 # 8-byte Reload
    lgr	%r4, %r10
    lg	%r5, 168(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_byte_swap@PLT
    lgrl	%r3, o32_swapped_value@GOT
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
.LBB3_26:                               # %bb.signed_load
    tmll	%r9, 1
    je	.LBB3_30
# %bb.27:                               # %next.320
    lhi	%r0, 16
    cije	%r7, 1, .LBB3_29
# %bb.28:                               # %next.320
    lhi	%r0, 24
.LBB3_29:                               # %next.320
    lgrl	%r3, o32_sign_load@GOT
    stc	%r0, 0(%r13)
    mvi	7(%r13), 0
    mvhhi	5(%r13), 0
    mvhi	1(%r13), 0
    lgr	%r4, %r13
    lg	%r5, 176(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
.LBB3_30:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end3:
    .size	o32_memory, .Lfunc_end3-o32_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_mips_o32_reorder           # -- Begin function asmx_mips_o32_reorder
    .p2align	1
    .type	asmx_mips_o32_reorder,@function
asmx_mips_o32_reorder:                  # @asmx_mips_o32_reorder
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    cgijlh	%r3, 2, .LBB4_4
# %bb.1:                                # %next.344
    lgr	%r13, %r2
    lgr	%r12, %r4
    lrvg	%r2, 0(%r2)
    lgrl	%r3, o32_set@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_5
# %bb.2:                                # %next.354
    lrvg	%r13, 8(%r13)
    lgrl	%r3, o32_noreorder@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    je	.LBB4_6
.LBB4_3:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB4_4:
    lgr	%r2, %r4
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB4_5:
    lgr	%r2, %r12
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB4_6:                                # %next.364
    lgrl	%r3, o32_reorder@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_9
# %bb.7:                                # %next.372
    lgrl	%r3, o32_push@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_9
# %bb.8:                                # %next.380
    lgrl	%r3, o32_pop@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lgr	%r2, %r12
    je	.LBB4_3
.LBB4_9:                                # %bb.unknown_order
    lghi	%r2, 0
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_mips_o32_reorder, .Lfunc_end4-asmx_mips_o32_reorder
    .cfi_endproc
                                        # -- End function
    .globl	o32_trap                        # -- Begin function o32_trap
    .p2align	1
    .type	o32_trap,@function
o32_trap:                               # @o32_trap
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
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r0, %r5
    oill	%r0, 2
    lghi	%r11, 0
    cgijlh	%r0, 6, .LBB5_15
# %bb.1:                                # %next.406
    lgr	%r12, %r5
    lgr	%r10, %r4
    lgr	%r13, %r3
    lgr	%r7, %r2
    lrvg	%r2, 0(%r4)
    lgrl	%r3, o32_traps@GOT
    lghi	%r4, 17
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB5_15
# %bb.2:                                # %next.417
    llgc	%r8, 16(%r2)
    cgijlh	%r12, 6, .LBB5_6
# %bb.3:                                # %next.425
    tmll	%r8, 2
    jne	.LBB5_15
# %bb.4:                                # %next.427
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 44
    jlh	.LBB5_15
# %bb.5:                                # %next.435
    lrvg	%r0, 40(%r10)
    lgr	%r12, %r2
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    ltgr	%r0, %r2
    lgr	%r2, %r12
    je	.LBB5_15
.LBB5_6:                                # %bb.operands
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB5_15
# %bb.7:                                # %next.452
    lgr	%r9, %r2
    lrvg	%r2, 8(%r10)
    lgr	%r3, %r13
    lgr	%r4, %r6
    brasl	%r14, o32_scalar_register@PLT
    cgije	%r2, 0, .LBB5_15
# %bb.8:                                # %next.463
    lgr	%r12, %r2
    lrvg	%r2, 24(%r10)
    lgr	%r3, %r13
    tmll	%r8, 2
    jne	.LBB5_10
# %bb.9:                                # %next.467
    lgr	%r4, %r6
    brasl	%r14, o32_scalar_register@PLT
    ltgr	%r0, %r2
    lgr	%r2, %r7
    jlh	.LBB5_12
    j	.LBB5_15
.LBB5_10:                               # %bb.constant
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_15
# %bb.11:                               # %next.483
    lgr	%r2, %r7
    lgb	%r0, 1(%r13)
    llgc	%r1, 0(%r13)
    sllg	%r0, %r0, 56
    rosbg	%r0, %r1, 0, 15, 48
    srag	%r0, %r0, 48
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r3, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r11, 7(%r13)
    stc	%r14, 6(%r13)
    stc	%r5, 5(%r13)
    stc	%r3, 4(%r13)
    lgrl	%r3, o32_narrow_immediate@GOT
    stc	%r0, 3(%r13)
    stc	%r4, 2(%r13)
    lghi	%r5, 0
    stc	%r1, 1(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r0, o32_immediate@GOT
.LBB5_12:                               # %bb.operands_ready
    lr	%r1, %r12
    srl	%r1, 8
    lr	%r3, %r12
    srl	%r3, 16
    srlg	%r4, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r11, %r12, 56
    stc	%r12, 16(%r13)
    srl	%r12, 24
    stc	%r11, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    stc	%r4, 20(%r13)
    stc	%r12, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r1, 17(%r13)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 24(%r13)
    srl	%r0, 24
    stc	%r12, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r5, 29(%r13)
    stc	%r4, 28(%r13)
    stc	%r0, 27(%r13)
    stc	%r3, 26(%r13)
    tmll	%r8, 1
    stc	%r1, 25(%r13)
    je	.LBB5_14
# %bb.13:                               # %next.510
    lgrl	%r3, o32_sign_left@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, o32_sign_right@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r0, o32_left@GOT
    lr	%r1, %r0
    lr	%r3, %r0
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 16(%r13)
                                        # kill: def $r0l killed $r0l killed $r0d
    srl	%r0, 8
    srl	%r1, 16
    srl	%r3, 24
    stc	%r12, 23(%r13)
    stc	%r14, 22(%r13)
    stc	%r5, 21(%r13)
    lgrl	%r5, o32_right@GOT
    stc	%r4, 20(%r13)
    stc	%r3, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r5
    lr	%r1, %r5
    srlg	%r3, %r5, 32
    srlg	%r4, %r5, 40
    srlg	%r14, %r5, 48
    srlg	%r12, %r5, 56
    stc	%r5, 24(%r13)
                                        # kill: def $r5l killed $r5l killed $r5d
    srl	%r5, 8
    srl	%r0, 16
    srl	%r1, 24
    stc	%r12, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r4, 29(%r13)
    stc	%r3, 28(%r13)
    stc	%r1, 27(%r13)
    stc	%r0, 26(%r13)
    stc	%r5, 25(%r13)
.LBB5_14:                               # %bb.condition
    la	%r0, 8(%r9)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r3, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r12, 7(%r13)
    stc	%r14, 6(%r13)
    stc	%r5, 5(%r13)
    stc	%r3, 4(%r13)
    lgrl	%r3, o32_conditional_trap@GOT
    stc	%r0, 3(%r13)
    stc	%r4, 2(%r13)
    lghi	%r5, 0
    stc	%r1, 1(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r11, 1
.LBB5_15:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end5:
    .size	o32_trap, .Lfunc_end5-o32_trap
    .cfi_endproc
                                        # -- End function
    .globl	o32_branches                    # -- Begin function o32_branches
    .p2align	1
    .type	o32_branches,@function
o32_branches:                           # @o32_branches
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
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r10, %r4
    lrvg	%r7, 0(%r4)
    lgr	%r13, %r3
    lgr	%r12, %r2
    cgijlh	%r5, 2, .LBB6_5
# %bb.1:                                # %bb.unconditional
    lgrl	%r3, o32_jump@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_11
# %bb.2:                                # %next.676
    lrvg	%r2, 8(%r10)
    lgrl	%r11, o32_branch_jump@GOT
    mvi	0(%r12), 0
.LBB6_3:                                # %bb.label
    brasl	%r14, asmx_native_label@PLT
    cgije	%r2, 0, .LBB6_11
# %bb.4:                                # %next.686
    lgr	%r5, %r2
    lgr	%r2, %r6
    lgr	%r3, %r11
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 3
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB6_5:                                # %next.564
    lgr	%r8, %r5
    lgrl	%r3, o32_ne@GOT
    lg	%r9, 320(%r15)
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    ltgr	%r11, %r2
    jlh	.LBB6_7
# %bb.6:                                # %next.572
    lgrl	%r3, o32_eq@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_13
.LBB6_7:                                # %bb.two_registers
    lghi	%r2, 0
    cgijlh	%r8, 6, .LBB6_12
# %bb.8:                                # %next.607
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 44
    jlh	.LBB6_12
# %bb.9:                                # %next.615
    lrvg	%r2, 24(%r10)
    lgr	%r3, %r13
    lgr	%r4, %r9
    brasl	%r14, o32_scalar_register@PLT
    ltgr	%r8, %r2
    lghi	%r2, 0
    je	.LBB6_12
# %bb.10:
    lghi	%r1, 40
    j	.LBB6_20
.LBB6_11:
    lghi	%r2, 0
.LBB6_12:                               # %common.ret
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB6_13:                               # %next.580
    lgrl	%r3, o32_nez@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_16
# %bb.14:                               # %bb.one_register
    lghi	%r2, 0
    cgijlh	%r8, 4, .LBB6_12
# %bb.15:
    lgrl	%r8, o32_zero_value@GOT
    lghi	%r11, 1
    j	.LBB6_19
.LBB6_16:                               # %next.588
    lgr	%r11, %r2
    lgrl	%r3, o32_eqz@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB6_12
# %bb.17:                               # %next.588
    cgijlh	%r8, 4, .LBB6_12
# %bb.18:
    lgrl	%r8, o32_zero_value@GOT
.LBB6_19:                               # %bb.left_operand
    lghi	%r1, 24
.LBB6_20:                               # %bb.left_operand
    lrvg	%r2, 16(%r10)
    cli	0(%r2), 44
    lghi	%r2, 0
    jlh	.LBB6_12
# %bb.21:                               # %next.636
    lrvg	%r2, 8(%r10)
    lrvg	%r10, 0(%r1,%r10)
    lgr	%r3, %r13
    lgr	%r4, %r9
    brasl	%r14, o32_scalar_register@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB6_12
# %bb.22:                               # %next.647
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r2, 2(%r13)
    stc	%r1, 1(%r13)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r8, 8(%r13)
    srl	%r8, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    stc	%r2, 12(%r13)
    stc	%r8, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    cgijlh	%r11, 0, .LBB6_24
# %bb.23:
    lgrl	%r3, o32_branch_eq@GOT
    j	.LBB6_25
.LBB6_24:                               # %next.647
    lgrl	%r3, o32_branch_ne@GOT
.LBB6_25:                               # %next.647
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r11, o32_branch_conditional@GOT
    lgr	%r2, %r10
    j	.LBB6_3
.Lfunc_end6:
    .size	o32_branches, .Lfunc_end6-o32_branches
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_mips_o32             # -- Begin function asmx_lower_mips_o32
    .p2align	1
    .type	asmx_lower_mips_o32,@function
asmx_lower_mips_o32:                    # @asmx_lower_mips_o32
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
    lg	%r8, 360(%r15)
    lgr	%r10, %r5
    lgr	%r11, %r6
    lgr	%r9, %r4
    lgr	%r13, %r3
    lgr	%r12, %r2
    cgije	%r5, 2, .LBB7_11
# %bb.1:                                # %next.709
    lgr	%r0, %r10
    oill	%r0, 2
    cgijlh	%r0, 6, .LBB7_9
# %bb.2:                                # %next.718
    lrvg	%r2, 0(%r9)
    lgrl	%r3, o32_operations@GOT
    lghi	%r4, 17
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB7_9
# %bb.3:                                # %next.729
    lgr	%r1, %r2
    cghi	%r10, 6
    lb	%r0, 16(%r2)
    ipm	%r2
    afi	%r2, -268435456
    srl	%r2, 31
    llgcr	%r7, %r0
    lay	%r11, -4(%r7)
    ahi	%r0, -1
    llcr	%r0, %r0
    chi	%r0, 10
    ipm	%r0
    risbg	%r0, %r0, 63, 191, 36
    clgfi	%r11, 5
    ipm	%r3
    risbg	%r3, %r3, 63, 191, 35
    nr	%r3, %r0
    cr	%r2, %r3
    lghi	%r2, 0
    je	.LBB7_12
# %bb.4:                                # %next.752
    lrvg	%r3, 16(%r9)
    cli	0(%r3), 44
    jlh	.LBB7_12
# %bb.5:                                # %next.760
    stg	%r1, 184(%r15)                  # 8-byte Spill
    lrvg	%r2, 8(%r9)
    lgr	%r3, %r13
    lgr	%r4, %r8
    brasl	%r14, o32_scalar_register@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.6:                                # %next.771
    lb	%r1, 0(%r2)
    cijh	%r7, 10, .LBB7_17
# %bb.7:                                # %next.771
    llcr	%r0, %r1
    cijlh	%r0, 48, .LBB7_17
.LBB7_8:
    lghi	%r2, 0
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB7_9:                                # %bb.memory
    lg	%r0, 368(%r15)
    stg	%r0, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r10
    lgr	%r6, %r8
    brasl	%r14, o32_memory@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    jlh	.LBB7_12
# %bb.10:                               # %next.1019
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r10
    lgr	%r6, %r8
    brasl	%r14, o32_trap@PLT
    ltgr	%r0, %r2
    lghi	%r2, 1
    jlh	.LBB7_12
.LBB7_11:                               # %bb.branch
    ltg	%r0, 352(%r15)
    lghi	%r2, 0
    je	.LBB7_13
.LBB7_12:                               # %common.ret
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB7_13:                               # %next.1034
    stg	%r8, 160(%r15)
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r9
    lgr	%r5, %r10
    lgr	%r6, %r11
    brasl	%r14, o32_branches@PLT
    cgijlh	%r10, 2, .LBB7_12
# %bb.14:                               # %next.1034
    cgijlh	%r2, 0, .LBB7_12
# %bb.15:                               # %next.1053
    lghi	%r5, 2
    lghi	%r6, 14
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r9
    brasl	%r14, asmx_lower_other@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB7_12
# %bb.16:                               # %next.1053
    lghi	%r2, 4
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB7_17:                               # %next.782
    st	%r1, 172(%r15)                  # 4-byte Spill
    stg	%r2, 176(%r15)                  # 8-byte Spill
    lrvg	%r10, 24(%r9)
    risbg	%r6, %r7, 56, 190, 0
    cgijlh	%r6, 2, .LBB7_22
# %bb.18:                               # %bb.move_immediate
    lgr	%r2, %r10
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB7_12
# %bb.19:                               # %next.918
    lg	%r1, 176(%r15)                  # 8-byte Reload
    cijlh	%r7, 3, .LBB7_28
# %bb.20:
    lgrl	%r9, o32_sixteen@GOT
.LBB7_21:                               # %bb.binary_result
    lg	%r4, 184(%r15)                  # 8-byte Reload
    j	.LBB7_26
.LBB7_22:                               # %next.791
    lgr	%r2, %r10
    lgr	%r3, %r13
    lgr	%r4, %r8
    brasl	%r14, o32_scalar_register@PLT
    cgije	%r2, 0, .LBB7_8
# %bb.23:                               # %next.800
    lgr	%r10, %r2
    lg	%r1, 176(%r15)                  # 8-byte Reload
    lghi	%r2, 0
    cije	%r7, 1, .LBB7_28
# %bb.24:                               # %next.800
    lg	%r4, 184(%r15)                  # 8-byte Reload
    cijlh	%r7, 10, .LBB7_33
# %bb.25:
    lgrl	%r0, o32_zero_value@GOT
    lgr	%r9, %r10
    lgr	%r10, %r0
.LBB7_26:                               # %bb.binary_result
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r2, %r9
    srl	%r2, 16
    srlg	%r3, %r9, 32
    srlg	%r5, %r9, 40
    srlg	%r14, %r9, 48
    srlg	%r11, %r9, 56
    stc	%r9, 24(%r13)
    srl	%r9, 24
    stc	%r11, 31(%r13)
    stc	%r14, 30(%r13)
    stc	%r5, 29(%r13)
    stc	%r3, 28(%r13)
    stc	%r9, 27(%r13)
    stc	%r2, 26(%r13)
    stc	%r0, 25(%r13)
    cijh	%r7, 10, .LBB7_31
# %bb.27:
    lgrl	%r3, o32_binary@GOT
    j	.LBB7_29
.LBB7_28:
    lgrl	%r3, o32_move@GOT
    lg	%r4, 184(%r15)                  # 8-byte Reload
.LBB7_29:                               # %bb.render
    la	%r0, 8(%r4)
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r11, %r0, 48
    srlg	%r9, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r9, 7(%r13)
    stc	%r11, 6(%r13)
    stc	%r14, 5(%r13)
    stc	%r5, 4(%r13)
    stc	%r0, 3(%r13)
    stc	%r4, 2(%r13)
    stc	%r2, 1(%r13)
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r2, %r1
    srl	%r2, 16
    srlg	%r4, %r1, 32
    srlg	%r5, %r1, 40
    srlg	%r14, %r1, 48
    srlg	%r11, %r1, 56
    stc	%r1, 8(%r13)
    srl	%r1, 24
    stc	%r11, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r1, 11(%r13)
    stc	%r2, 10(%r13)
    stc	%r0, 9(%r13)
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
    lghi	%r5, 0
    stc	%r0, 17(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lghi	%r2, 1
    cijlh	%r7, 9, .LBB7_12
# %bb.30:                               # %next.954
    lgrl	%r3, o32_complement@GOT
    lghi	%r5, 0
    lgr	%r2, %r0
    lgr	%r4, %r13
    j	.LBB7_43
.LBB7_31:                               # %bb.overflow
    llc	%r11, 175(%r15)                 # 4-byte Folded Reload
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 16(%r13)
    srl	%r10, 24
    stc	%r5, 23(%r13)
    stc	%r4, 22(%r13)
    stc	%r3, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r10, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    cijlh	%r7, 13, .LBB7_40
# %bb.32:
    lgrl	%r3, o32_sub_overflow@GOT
    j	.LBB7_41
.LBB7_33:                               # %next.808
    lrvg	%r1, 32(%r9)
    cli	0(%r1), 44
    jlh	.LBB7_12
# %bb.34:                               # %next.816
    lrvg	%r9, 40(%r9)
    clgijl	%r11, 2, .LBB7_37
# %bb.35:                               # %switch.early.test
    cijh	%r7, 12, .LBB7_44
# %bb.36:                               # %switch.early.test
    lhi	%r0, 1
    sll	%r0, 0(%r7)
    tmll	%r0, 4480
    je	.LBB7_44
.LBB7_37:                               # %bb.immediate_rhs
    lgr	%r2, %r9
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB7_12
# %bb.38:                               # %next.855
    cije	%r7, 4, .LBB7_47
# %bb.39:                               # %next.861
    lgb	%r0, 1(%r13)
    llgc	%r1, 0(%r13)
    sllg	%r0, %r0, 56
    rosbg	%r0, %r1, 0, 15, 48
    srag	%r0, %r0, 48
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 0(%r13)
    srl	%r0, 24
    stc	%r14, 7(%r13)
    stc	%r5, 6(%r13)
    stc	%r4, 5(%r13)
    stc	%r3, 4(%r13)
    lgrl	%r3, o32_narrow_immediate@GOT
    stc	%r0, 3(%r13)
    stc	%r2, 2(%r13)
    lghi	%r5, 0
    stc	%r1, 1(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r9, o32_immediate@GOT
    lgr	%r12, %r2
    j	.LBB7_45
.LBB7_40:                               # %bb.overflow
    lgrl	%r3, o32_add_overflow@GOT
.LBB7_41:                               # %bb.overflow
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, o32_trap_overflow@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lghi	%r2, 1
    cije	%r11, 48, .LBB7_12
# %bb.42:                               # %next.993
    lgrl	%r3, o32_overflow_result@GOT
    lgr	%r2, %r0
    lgr	%r4, %r13
    lg	%r5, 176(%r15)                  # 8-byte Reload
.LBB7_43:                               # %common.ret
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB7_44:                               # %next.839
    lgr	%r2, %r9
    lgr	%r3, %r13
    lgr	%r4, %r8
    brasl	%r14, o32_scalar_register@PLT
    ltgr	%r9, %r2
    lghi	%r2, 0
    je	.LBB7_12
.LBB7_45:                               # %bb.signed_inputs
    cgijlh	%r6, 6, .LBB7_47
# %bb.46:                               # %next.885
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 16(%r13)
    srl	%r10, 24
    stc	%r5, 23(%r13)
    stc	%r4, 22(%r13)
    stc	%r3, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r10, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stc	%r9, 24(%r13)
    srl	%r9, 24
    stc	%r5, 31(%r13)
    stc	%r4, 30(%r13)
    stc	%r3, 29(%r13)
    stc	%r2, 28(%r13)
    lgrl	%r3, o32_sign_left@GOT
    stc	%r9, 27(%r13)
    stc	%r1, 26(%r13)
    lghi	%r5, 0
    stc	%r0, 25(%r13)
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, o32_sign_right@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r10, o32_left@GOT
    lgrl	%r9, o32_right@GOT
    lgr	%r12, %r2
.LBB7_47:
    lg	%r1, 176(%r15)                  # 8-byte Reload
    j	.LBB7_21
.Lfunc_end7:
    .size	asmx_lower_mips_o32, .Lfunc_end7-asmx_lower_mips_o32
    .cfi_endproc
                                        # -- End function
    .type	o32_operations,@object          # @o32_operations
    .section	.rodata,"a",@progbits
    .globl	o32_operations
o32_operations:
    .asciz	"move\000\000\000\000mov32\000\000\000\001li\000\000\000\000\000\000mov32\000\000\000\002lui\000\000\000\000\000shl32\000\000\000\003addu\000\000\000\000add32\000\000\000\000addiu\000\000\000add32\000\000\000\005subu\000\000\000\000sub32\000\000\000\000mul\000\000\000\000\000mul32\000\000\000\000and\000\000\000\000\000and32\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000\000andi\000\000\000\000and32\000\000\000\004ori\000\000\000\000\000or32\000\000\000\000\004xori\000\000\000\000xor32\000\000\000\004sll\000\000\000\000\000shl32\000\000\000\004srl\000\000\000\000\000lshr32\000\000\004sra\000\000\000\000\000ashr32\000\000\004sllv\000\000\000\000shl32\000\000\000\000srlv\000\000\000\000lshr32\000\000\000srav\000\000\000\000ashr32\000\000\000slt\000\000\000\000\000slt\000\000\000\000\000\006slti\000\000\000\000slt\000\000\000\000\000\007sltu\000\000\000\000ult\000\000\000\000\000\000sltiu\000\000\000ult\000\000\000\000\000\bnor\000\000\000\000\000or32\000\000\000\000\tnegu\000\000\000\000sub32\000\000\000\nadd\000\000\000\000\000add32\000\000\000\013addi\000\000\000\000add32\000\000\000\fsub\000\000\000\000\000sub32\000\000\000\r"
    .size	o32_operations, 477

    .type	o32_traps,@object               # @o32_traps
    .globl	o32_traps
o32_traps:
    .asciz	"teq\000\000\000\000\000eq\000\000\000\000\000\000\000tne\000\000\000\000\000ne\000\000\000\000\000\000\000tlt\000\000\000\000\000slt\000\000\000\000\000\001tge\000\000\000\000\000sge\000\000\000\000\000\001tltu\000\000\000\000ult\000\000\000\000\000\000tgeu\000\000\000\000uge\000\000\000\000\000\000teqi\000\000\000\000eq\000\000\000\000\000\000\002tnei\000\000\000\000ne\000\000\000\000\000\000\002tlti\000\000\000\000slt\000\000\000\000\000\003tgei\000\000\000\000sge\000\000\000\000\000\003tltiu\000\000\000ult\000\000\000\000\000\002tgeiu\000\000\000uge\000\000\000\000\000\002"
    .size	o32_traps, 205

    .type	o32_aliases,@object             # @o32_aliases
    .globl	o32_aliases
o32_aliases:
    .asciz	"\000\000\000\000\000\000\000\000v0\000\000v1\000\000a0\000\000a1\000\000a2\000\000a3\000\000t0\000\000t1\000\000t2\000\000t3\000\000t4\000\000t5\000\000t6\000\000t7\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t8\000\000t9\000"
    .size	o32_aliases, 104

    .type	o32_names,@object               # @o32_names
    .globl	o32_names
o32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25"
    .size	o32_names, 104

    .type	o32_zero_name,@object           # @o32_zero_name
    .globl	o32_zero_name
o32_zero_name:
    .asciz	"zero"
    .size	o32_zero_name, 5

    .type	o32_zero_value,@object          # @o32_zero_value
    .globl	o32_zero_value
o32_zero_value:
    .asciz	"0"
    .size	o32_zero_value, 2

    .type	o32_sixteen,@object             # @o32_sixteen
    .globl	o32_sixteen
o32_sixteen:
    .asciz	"16"
    .size	o32_sixteen, 3

    .type	o32_immediate,@object           # @o32_immediate
    .globl	o32_immediate
o32_immediate:
    .asciz	"__asmx_o32_imm"
    .size	o32_immediate, 15

    .type	o32_left,@object                # @o32_left
    .globl	o32_left
o32_left:
    .asciz	"__asmx_o32_left"
    .size	o32_left, 16

    .type	o32_right,@object               # @o32_right
    .globl	o32_right
o32_right:
    .asciz	"__asmx_o32_right"
    .size	o32_right, 17

    .type	o32_complement,@object          # @o32_complement
    .globl	o32_complement
o32_complement:
    .asciz	"    xor32 #b, #b, -1\n"
    .size	o32_complement, 22

    .type	o32_narrow_immediate,@object    # @o32_narrow_immediate
    .globl	o32_narrow_immediate
o32_narrow_immediate:
    .asciz	"    mov32 __asmx_o32_imm, #0\n"
    .size	o32_narrow_immediate, 30

    .type	o32_move,@object                # @o32_move
    .globl	o32_move
o32_move:
    .asciz	"    #a #b, #c\n"
    .size	o32_move, 15

    .type	o32_binary,@object              # @o32_binary
    .globl	o32_binary
o32_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	o32_binary, 19

    .type	o32_sign_left,@object           # @o32_sign_left
    .globl	o32_sign_left
o32_sign_left:
    .asciz	"    mov32s __asmx_o32_left, #c\n"
    .size	o32_sign_left, 32

    .type	o32_sign_right,@object          # @o32_sign_right
    .globl	o32_sign_right
o32_sign_right:
    .asciz	"    mov32s __asmx_o32_right, #d\n"
    .size	o32_sign_right, 33

    .type	o32_jump,@object                # @o32_jump
    .globl	o32_jump
o32_jump:
    .asciz	"b"
    .size	o32_jump, 2

    .type	o32_eq,@object                  # @o32_eq
    .globl	o32_eq
o32_eq:
    .asciz	"beq"
    .size	o32_eq, 4

    .type	o32_ne,@object                  # @o32_ne
    .globl	o32_ne
o32_ne:
    .asciz	"bne"
    .size	o32_ne, 4

    .type	o32_eqz,@object                 # @o32_eqz
    .globl	o32_eqz
o32_eqz:
    .asciz	"beqz"
    .size	o32_eqz, 5

    .type	o32_nez,@object                 # @o32_nez
    .globl	o32_nez
o32_nez:
    .asciz	"bnez"
    .size	o32_nez, 5

    .type	o32_branch_jump,@object         # @o32_branch_jump
    .globl	o32_branch_jump
o32_branch_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	o32_branch_jump, 20

    .type	o32_branch_eq,@object           # @o32_branch_eq
    .globl	o32_branch_eq
o32_branch_eq:
    .asciz	"    eq __asmx_o32_condition, #a, #b\n"
    .size	o32_branch_eq, 37

    .type	o32_branch_ne,@object           # @o32_branch_ne
    .globl	o32_branch_ne
o32_branch_ne:
    .asciz	"    ne __asmx_o32_condition, #a, #b\n"
    .size	o32_branch_ne, 37

    .type	o32_branch_conditional,@object  # @o32_branch_conditional
    .globl	o32_branch_conditional
o32_branch_conditional:
    .asciz	"    br __asmx_o32_condition, asmx_bb_#s\n"
    .size	o32_branch_conditional, 41

    .type	o32_set,@object                 # @o32_set
    .globl	o32_set
o32_set:
    .asciz	".set"
    .size	o32_set, 5

    .type	o32_noreorder,@object           # @o32_noreorder
    .globl	o32_noreorder
o32_noreorder:
    .asciz	"noreorder"
    .size	o32_noreorder, 10

    .type	o32_reorder,@object             # @o32_reorder
    .globl	o32_reorder
o32_reorder:
    .asciz	"reorder"
    .size	o32_reorder, 8

    .type	o32_push,@object                # @o32_push
    .globl	o32_push
o32_push:
    .asciz	"push"
    .size	o32_push, 5

    .type	o32_pop,@object                 # @o32_pop
    .globl	o32_pop
o32_pop:
    .asciz	"pop"
    .size	o32_pop, 4

    .type	o32_memory_codes,@object        # @o32_memory_codes
    .globl	o32_memory_codes
o32_memory_codes:
    .asciz	"lb\000\000\000\001lbu\000\000\000lh\000\000\001\001lhu\000\001\000lw\000\000\002\000sb\000\000\000\002sh\000\000\001\002sw\000\000\002\002"
    .size	o32_memory_codes, 49

    .type	o32_memory_widths,@object       # @o32_memory_widths
    .globl	o32_memory_widths
o32_memory_widths:
    .asciz	"8\000\00016\00032"
    .size	o32_memory_widths, 9

    .type	o32_memory_load,@object         # @o32_memory_load
    .globl	o32_memory_load
o32_memory_load:
    .asciz	"    load#s #b, #c, #d\n"
    .size	o32_memory_load, 23

    .type	o32_memory_store,@object        # @o32_memory_store
    .globl	o32_memory_store
o32_memory_store:
    .asciz	"    store#s #c, #d, #b\n"
    .size	o32_memory_store, 24

    .type	o32_memory_bytes,@object        # @o32_memory_bytes
    .globl	o32_memory_bytes
o32_memory_bytes:
    .asciz	"__asmx_endian_value"
    .size	o32_memory_bytes, 20

    .type	o32_swapped_value,@object       # @o32_swapped_value
    .globl	o32_swapped_value
o32_swapped_value:
    .asciz	"    mov32 #s, __asmx_endian_value\n"
    .size	o32_swapped_value, 35

    .type	o32_sign_load,@object           # @o32_sign_load
    .globl	o32_sign_load
o32_sign_load:
    .asciz	"    shl32 #s, #s, #0\n    ashr32 #s, #s, #0\n"
    .size	o32_sign_load, 44

    .type	o32_conditional_trap,@object    # @o32_conditional_trap
    .globl	o32_conditional_trap
o32_conditional_trap:
    .asciz	"    #a __asmx_o32_trap, #c, #d\n    .asmx_trap_if __asmx_o32_trap\n"
    .size	o32_conditional_trap, 66

    .type	o32_add_overflow,@object        # @o32_add_overflow
    .globl	o32_add_overflow
o32_add_overflow:
    .asciz	"    add32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #d, __asmx_o32_result\n"
    .size	o32_add_overflow, 139

    .type	o32_sub_overflow,@object        # @o32_sub_overflow
    .globl	o32_sub_overflow
o32_sub_overflow:
    .asciz	"    sub32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #c, #d\n"
    .size	o32_sub_overflow, 124

    .type	o32_trap_overflow,@object       # @o32_trap_overflow
    .globl	o32_trap_overflow
o32_trap_overflow:
    .asciz	"    and32 __asmx_o32_trap, __asmx_o32_over_a, __asmx_o32_over_b\n    lshr32 __asmx_o32_trap, __asmx_o32_trap, 31\n    .asmx_trap_if __asmx_o32_trap\n"
    .size	o32_trap_overflow, 147

    .type	o32_overflow_result,@object     # @o32_overflow_result
    .globl	o32_overflow_result
o32_overflow_result:
    .asciz	"    mov32 #s, __asmx_o32_result\n"
    .size	o32_overflow_result, 33

    .section	".note.GNU-stack","",@progbits
