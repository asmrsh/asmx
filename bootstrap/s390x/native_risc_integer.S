    .file	"<stdin>"
    .text
    .globl	integer_lookup                  # -- Begin function integer_lookup
    .p2align	1
    .type	integer_lookup,@function
integer_lookup:                         # @integer_lookup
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
    cli	0(%r2), 0
    lghi	%r13, 0
    je	.LBB0_5
# %bb.1:                                # %next.5.preheader
    lgr	%r12, %r2
    lgr	%r11, %r3
.LBB0_2:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_4
# %bb.3:                                # %next.12
                                        #   in Loop: Header=BB0_2 Depth=1
    cli	17(%r12), 0
    la	%r12, 17(%r12)
    jlh	.LBB0_2
    j	.LBB0_5
.LBB0_4:
    lgr	%r13, %r12
.LBB0_5:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end0:
    .size	integer_lookup, .Lfunc_end0-integer_lookup
    .cfi_endproc
                                        # -- End function
    .globl	integer_comma                   # -- Begin function integer_comma
    .p2align	1
    .type	integer_comma,@function
integer_comma:                          # @integer_comma
# %bb.0:                                # %entry
    lrvg	%r1, 0(%r2,%r3)
    cli	0(%r1), 44
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    br	%r14
.Lfunc_end1:
    .size	integer_comma, .Lfunc_end1-integer_comma
                                        # -- End function
    .globl	arm_integer                     # -- Begin function arm_integer
    .p2align	1
    .type	arm_integer,@function
arm_integer:                            # @arm_integer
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    llc	%r7, 16(%r6)
    lgr	%r11, %r2
    chi	%r7, 5
    ipm	%r0
    afi	%r0, 1879048192
    srl	%r0, 31
    chi	%r7, 8
    ipm	%r2
    risbg	%r13, %r2, 63, 191, 36
    nr	%r13, %r0
    lghi	%r0, 6
    jl	.LBB2_2
# %bb.1:                                # %entry
    lghi	%r0, 8
.LBB2_2:                                # %entry
    lghi	%r2, 0
    cgrjlh	%r5, %r0, .LBB2_12
# %bb.3:                                # %next.51
    lrvg	%r5, 16(%r4)
    cli	0(%r5), 44
    jlh	.LBB2_12
# %bb.4:                                # %next.57
    lrvg	%r5, 32(%r4)
    cli	0(%r5), 44
    jlh	.LBB2_12
# %bb.5:                                # %next.63
    lrvg	%r5, 8(%r4)
    lb	%r0, 0(%r5)
    lr	%r14, %r0
    ahi	%r14, -121
    llcr	%r14, %r14
    chi	%r14, 254
    jl	.LBB2_12
# %bb.6:                                # %next.76
    chi	%r7, 3
    ipm	%r14
    afi	%r14, 1879048192
    srl	%r14, 31
    chi	%r7, 6
    ipm	%r12
    risbg	%r12, %r12, 63, 191, 36
    nr	%r12, %r14
    llgcr	%r12, %r0
    jl	.LBB2_8
# %bb.7:                                # %next.76
    cije	%r12, 119, .LBB2_12
.LBB2_8:                                # %next.88
    lgr	%r10, %r4
    lgr	%r2, %r5
    lgr	%r4, %r3
    lgr	%r3, %r12
    stg	%r4, 168(%r15)                  # 8-byte Spill
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.9:                                # %next.97
    cli	0(%r2), 48
    jlh	.LBB2_13
# %bb.10:                               # %bb.ignore
    mvi	0(%r11), 0
.LBB2_11:                               # %common.ret
    lghi	%r2, 1
.LBB2_12:                               # %common.ret
    lmg	%r7, %r15, 232(%r15)
    br	%r14
.LBB2_13:                               # %next.103
    lgr	%r1, %r10
    stg	%r2, 160(%r15)                  # 8-byte Spill
    lghi	%r8, 119
    cijh	%r7, 5, .LBB2_15
# %bb.14:                               # %next.103
    lgr	%r8, %r12
.LBB2_15:                               # %next.103
    lrvg	%r2, 24(%r1)
    lgr	%r3, %r8
    lg	%r4, 168(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.16:                               # %next.117
    lgr	%r9, %r2
    lrvg	%r2, 40(%r10)
    lgr	%r3, %r8
    lg	%r4, 168(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.17:                               # %next.128
    lgr	%r0, %r2
    cije	%r13, 0, .LBB2_19
# %bb.18:
    lgrl	%r10, risc_integer_zero@GOT
    j	.LBB2_21
.LBB2_19:                               # %next.131
    lgr	%r13, %r0
    lghi	%r3, 48
    lgr	%r2, %r10
    brasl	%r14, integer_comma@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.20:                               # %next.137
    lrvg	%r2, 56(%r10)
    lgr	%r3, %r12
    lg	%r4, 168(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_register@PLT
    ltgr	%r10, %r2
    lghi	%r2, 0
    lgr	%r0, %r13
    je	.LBB2_12
.LBB2_21:                               # %bb.operands
    la	%r8, 8(%r6)
    lr	%r2, %r9
    srl	%r2, 8
    lr	%r3, %r9
    srl	%r3, 16
    srlg	%r4, %r9, 32
    srlg	%r5, %r9, 40
    srlg	%r14, %r9, 48
    srlg	%r13, %r9, 56
    lg	%r1, 168(%r15)                  # 8-byte Reload
    stc	%r9, 8(%r1)
    srl	%r9, 24
    stc	%r13, 15(%r1)
    stc	%r14, 14(%r1)
    stc	%r5, 13(%r1)
    stc	%r4, 12(%r1)
    stc	%r9, 11(%r1)
    stc	%r3, 10(%r1)
    stc	%r2, 9(%r1)
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r13, %r0, 56
    stc	%r0, 16(%r1)
    srl	%r0, 24
    stc	%r13, 23(%r1)
    stc	%r14, 22(%r1)
    stc	%r5, 21(%r1)
    stc	%r4, 20(%r1)
    stc	%r0, 19(%r1)
    stc	%r3, 18(%r1)
    stc	%r2, 17(%r1)
    cijh	%r7, 5, .LBB2_25
# %bb.22:                               # %bb.operands
    cije	%r12, 119, .LBB2_25
# %bb.23:
    lgr	%r2, %r11
    j	.LBB2_31
.LBB2_24:
    lghi	%r2, 0
    lmg	%r7, %r15, 232(%r15)
    br	%r14
.LBB2_25:                               # %next.171
    chi	%r7, 2
    ipm	%r0
    afi	%r0, -268435456
    lr	%r1, %r7
    cijh	%r7, 6, .LBB2_27
# %bb.26:                               # %next.171
    lhi	%r1, 6
.LBB2_27:                               # %next.171
    rosbg	%r1, %r0, 63, 63, 33
    tmll	%r1, 1
    jne	.LBB2_29
# %bb.28:
    lgrl	%r3, risc_integer_low_words@GOT
    j	.LBB2_30
.LBB2_29:                               # %next.171
    lgrl	%r3, risc_integer_signed_words@GOT
.LBB2_30:                               # %next.171
    lghi	%r5, 0
    lgr	%r2, %r11
    lg	%r9, 168(%r15)                  # 8-byte Reload
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r1, %r9
    lgrl	%r0, risc_integer_left@GOT
    lr	%r3, %r0
    lr	%r4, %r0
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r13, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 8(%r9)
                                        # kill: def $r0l killed $r0l killed $r0d
    srl	%r0, 8
    srl	%r3, 16
    srl	%r4, 24
    stc	%r11, 15(%r9)
    stc	%r13, 14(%r9)
    stc	%r14, 13(%r9)
    lgrl	%r14, risc_integer_right@GOT
    stc	%r5, 12(%r9)
    stc	%r4, 11(%r9)
    stc	%r3, 10(%r9)
    stc	%r0, 9(%r9)
    lr	%r0, %r14
    lr	%r3, %r14
    srlg	%r4, %r14, 32
    srlg	%r5, %r14, 40
    srlg	%r13, %r14, 48
    srlg	%r11, %r14, 56
    stc	%r14, 16(%r9)
                                        # kill: def $r14l killed $r14l killed $r14d
    srl	%r14, 8
    srl	%r0, 16
    srl	%r3, 24
    stc	%r11, 23(%r9)
    stc	%r13, 22(%r9)
    stc	%r5, 21(%r9)
    stc	%r4, 20(%r9)
    stc	%r3, 19(%r9)
    stc	%r0, 18(%r9)
    stc	%r14, 17(%r9)
.LBB2_31:                               # %bb.arithmetic
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r3, %r8
    srl	%r3, 16
    srlg	%r4, %r8, 32
    srlg	%r5, %r8, 40
    srlg	%r14, %r8, 48
    srlg	%r13, %r8, 56
    stc	%r8, 0(%r1)
    srl	%r8, 24
    stc	%r13, 7(%r1)
    stc	%r14, 6(%r1)
    stc	%r5, 5(%r1)
    stc	%r4, 4(%r1)
    stc	%r8, 3(%r1)
    stc	%r3, 2(%r1)
    chi	%r7, 3
    stc	%r0, 1(%r1)
    jle	.LBB2_33
# %bb.32:                               # %bb.multiply
    lgrl	%r3, risc_integer_product@GOT
    lghi	%r5, 0
    lgr	%r9, %r1
    lgr	%r4, %r1
    brasl	%r14, asmx_render@PLT
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r4, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r10, 8(%r9)
    srl	%r10, 24
    stc	%r14, 15(%r9)
    stc	%r5, 14(%r9)
    stc	%r3, 13(%r9)
    lgrl	%r3, risc_integer_post_product@GOT
    stc	%r4, 12(%r9)
    stc	%r10, 11(%r9)
    stc	%r1, 10(%r9)
    stc	%r0, 9(%r9)
    lgr	%r4, %r9
    lg	%r5, 160(%r15)                  # 8-byte Reload
    j	.LBB2_36
.LBB2_33:                               # %next.200
    jlh	.LBB2_35
# %bb.34:                               # %bb.high
    lgrl	%r3, risc_integer_alu@GOT
    j	.LBB2_38
.LBB2_35:                               # %next.202
    lgrl	%r3, risc_integer_divisor@GOT
    lghi	%r5, 0
    lg	%r10, 168(%r15)                 # 8-byte Reload
    lgr	%r4, %r10
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, risc_integer_alu@GOT
    lgr	%r4, %r10
    lg	%r9, 160(%r15)                  # 8-byte Reload
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, risc_integer_arm_div@GOT
    lgr	%r4, %r10
    lgr	%r5, %r9
.LBB2_36:                               # %bb.narrow
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r2
    lghi	%r2, 1
    cijlh	%r12, 119, .LBB2_12
# %bb.37:                               # %next.265
    lgrl	%r3, risc_integer_word@GOT
    lgr	%r2, %r0
.LBB2_38:                               # %common.ret
    lg	%r4, 168(%r15)                  # 8-byte Reload
    lg	%r5, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    j	.LBB2_11
.Lfunc_end2:
    .size	arm_integer, .Lfunc_end2-arm_integer
    .cfi_endproc
                                        # -- End function
    .globl	rv_integer                      # -- Begin function rv_integer
    .p2align	1
    .type	rv_integer,@function
rv_integer:                             # @rv_integer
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
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lghi	%r10, 0
    cgijlh	%r5, 6, .LBB3_10
# %bb.1:                                # %next.290
    lrvg	%r1, 16(%r4)
    cli	0(%r1), 44
    jlh	.LBB3_10
# %bb.2:                                # %next.296
    lrvg	%r1, 32(%r4)
    cli	0(%r1), 44
    jlh	.LBB3_10
# %bb.3:                                # %next.302
    lgr	%r9, %r2
    lgr	%r13, %r3
    lgr	%r8, %r4
    lrvg	%r2, 8(%r4)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB3_10
# %bb.4:                                # %next.309
    cli	0(%r2), 48
    jlh	.LBB3_7
# %bb.5:                                # %bb.ignore
    mvi	0(%r9), 0
.LBB3_6:                                # %common.ret
    lghi	%r10, 1
    j	.LBB3_10
.LBB3_7:                                # %next.315
    lgr	%r12, %r2
    lrvg	%r2, 24(%r8)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB3_10
# %bb.8:                                # %next.322
    lgr	%r11, %r2
    lrvg	%r2, 40(%r8)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB3_10
# %bb.9:                                # %next.329
    lb	%r0, 16(%r6)
    lg	%r3, 328(%r15)
    lr	%r1, %r0
    ahi	%r1, -3
    llcr	%r1, %r1
    chi	%r1, 2
    ipm	%r1
    risbg	%r8, %r1, 63, 191, 36
    lgr	%r1, %r3
    ngr	%r1, %r8
    je	.LBB3_11
.LBB3_10:                               # %common.ret
    lgr	%r2, %r10
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB3_11:                               # %next.340
    ogr	%r8, %r3
    la	%r7, 8(%r6)
    llcr	%r10, %r0
    je	.LBB3_14
# %bb.12:                               # %next.347
    tmll	%r0, 1
    lgr	%r4, %r13
    stg	%r9, 160(%r15)                  # 8-byte Spill
    jne	.LBB3_15
# %bb.13:
    lgrl	%r3, risc_integer_signed_words@GOT
    j	.LBB3_16
.LBB3_14:
    lgr	%r3, %r13
    lgr	%r1, %r9
    j	.LBB3_19
.LBB3_15:                               # %next.347
    lgrl	%r3, risc_integer_low_words@GOT
.LBB3_16:                               # %next.347
    cijlh	%r10, 7, .LBB3_18
# %bb.17:
    lgrl	%r3, risc_integer_mixed_words@GOT
.LBB3_18:                               # %next.347
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r5, %r11
    srl	%r5, 16
    srlg	%r14, %r11, 32
    srlg	%r9, %r11, 40
    srlg	%r6, %r11, 48
    srlg	%r1, %r11, 56
    stc	%r11, 8(%r4)
    srl	%r11, 24
    stc	%r1, 15(%r4)
    stc	%r6, 14(%r4)
    stc	%r9, 13(%r4)
    stc	%r14, 12(%r4)
    stc	%r11, 11(%r4)
    stc	%r5, 10(%r4)
    stc	%r0, 9(%r4)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r11, %r2, 48
    srlg	%r9, %r2, 56
    stc	%r2, 16(%r4)
    srl	%r2, 24
    stc	%r9, 23(%r4)
    stc	%r11, 22(%r4)
    stc	%r14, 21(%r4)
    stc	%r5, 20(%r4)
    stc	%r2, 19(%r4)
    stc	%r1, 18(%r4)
    lghi	%r5, 0
    stc	%r0, 17(%r4)
    lg	%r2, 160(%r15)                  # 8-byte Reload
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r13
    lgrl	%r11, risc_integer_left@GOT
    lgrl	%r0, risc_integer_right@GOT
    lgr	%r1, %r2
    lgr	%r2, %r0
.LBB3_19:                               # %bb.arithmetic
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r4, %r7
    srl	%r4, 16
    srlg	%r5, %r7, 32
    srlg	%r14, %r7, 40
    srlg	%r9, %r7, 48
    srlg	%r6, %r7, 56
    stc	%r7, 0(%r3)
    srl	%r7, 24
    stc	%r6, 7(%r3)
    stc	%r9, 6(%r3)
    stc	%r14, 5(%r3)
    stc	%r5, 4(%r3)
    stc	%r7, 3(%r3)
    stc	%r4, 2(%r3)
    stc	%r0, 1(%r3)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r4, %r11
    srl	%r4, 16
    srlg	%r5, %r11, 32
    srlg	%r14, %r11, 40
    srlg	%r9, %r11, 48
    srlg	%r7, %r11, 56
    stc	%r11, 8(%r3)
    srl	%r11, 24
    stc	%r7, 15(%r3)
    stc	%r9, 14(%r3)
    stc	%r14, 13(%r3)
    stc	%r5, 12(%r3)
    stc	%r11, 11(%r3)
    stc	%r4, 10(%r3)
    stc	%r0, 9(%r3)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r4, %r2
    srl	%r4, 16
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r11, %r2, 48
    srlg	%r9, %r2, 56
    stc	%r2, 16(%r3)
    srl	%r2, 24
    stc	%r9, 23(%r3)
    stc	%r11, 22(%r3)
    stc	%r14, 21(%r3)
    stc	%r5, 20(%r3)
    stc	%r2, 19(%r3)
    stc	%r4, 18(%r3)
    stc	%r0, 17(%r3)
    lg	%r11, 328(%r15)
    cijl	%r10, 5, .LBB3_22
# %bb.20:                               # %bb.arithmetic
    risbg	%r0, %r11, 63, 191, 0
    je	.LBB3_22
# %bb.21:                               # %bb.product32
    lgrl	%r3, risc_integer_product@GOT
    lghi	%r5, 0
    lgr	%r2, %r1
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, risc_integer_rv_high32@GOT
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    j	.LBB3_6
.LBB3_22:                               # %next.394
    lgrl	%r3, risc_integer_alu@GOT
    lgr	%r2, %r1
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lghi	%r10, 1
    cgije	%r8, 0, .LBB3_10
# %bb.23:                               # %next.406
    cgijlh	%r11, 0, .LBB3_25
# %bb.24:
    lgrl	%r3, risc_integer_sign_word@GOT
    j	.LBB3_26
.LBB3_25:                               # %next.406
    lgrl	%r3, risc_integer_word@GOT
.LBB3_26:                               # %next.406
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    j	.LBB3_10
.Lfunc_end3:
    .size	rv_integer, .Lfunc_end3-rv_integer
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc_integer         # -- Begin function asmx_lower_risc_integer
    .p2align	1
    .type	asmx_lower_risc_integer,@function
asmx_lower_risc_integer:                # @asmx_lower_risc_integer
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
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lgr	%r13, %r5
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r10, %r2
    cgijlh	%r6, 2, .LBB4_2
# %bb.1:
    lgrl	%r9, risc_integer_arm@GOT
    j	.LBB4_3
.LBB4_2:                                # %entry
    lgrl	%r9, risc_integer_rv@GOT
.LBB4_3:                                # %entry
    cli	0(%r9), 0
    lrvg	%r8, 0(%r12)
    je	.LBB4_9
.LBB4_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB4_6
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB4_4 Depth=1
    cli	17(%r9), 0
    la	%r9, 17(%r9)
    jlh	.LBB4_4
    j	.LBB4_9
.LBB4_6:                                # %integer_lookup.exit
    cgije	%r9, 0, .LBB4_9
# %bb.7:                                # %next.467
    cgijlh	%r6, 2, .LBB4_12
# %bb.8:                                # %bb.lower_arm
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    lgr	%r6, %r9
    brasl	%r14, arm_integer@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB4_9:                                # %bb.extra
    cgijlh	%r6, 2, .LBB4_11
# %bb.10:                               # %common.ret
    lghi	%r2, 0
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB4_11:                               # %next.501
    cghi	%r6, 11
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    stg	%r0, 160(%r15)
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    lgr	%r6, %r8
    brasl	%r14, risc_rv_extra@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB4_12:                               # %next.469
    cghi	%r6, 11
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    stg	%r0, 160(%r15)
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    lgr	%r6, %r9
    brasl	%r14, rv_integer@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_lower_risc_integer, .Lfunc_end4-asmx_lower_risc_integer
    .cfi_endproc
                                        # -- End function
    .globl	risc_rv_extra                   # -- Begin function risc_rv_extra
    .p2align	1
    .type	risc_rv_extra,@function
risc_rv_extra:                          # @risc_rv_extra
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
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lgr	%r1, %r2
    cghi	%r5, 4
    ipm	%r13
    lgr	%r0, %r5
    oill	%r0, 2
    lghi	%r2, 0
    cgijlh	%r0, 6, .LBB5_30
# %bb.1:                                # %next.534
    lrvg	%r14, 16(%r4)
    cli	0(%r14), 44
    jlh	.LBB5_30
# %bb.2:                                # %next.540
    lgr	%r7, %r5
    lgr	%r9, %r1
    lgr	%r12, %r3
    lgr	%r11, %r4
    lrvg	%r2, 8(%r4)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB5_19
# %bb.3:                                # %next.547
    stg	%r2, 160(%r15)                  # 8-byte Spill
    lb	%r8, 0(%r2)
    lgrl	%r10, risc_rv_comparisons@GOT
    afi	%r13, -268435456
    risbg	%r13, %r13, 63, 191, 33
.LBB5_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r6
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_6
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB5_4 Depth=1
    cli	17(%r10), 0
    la	%r10, 17(%r10)
    jlh	.LBB5_4
    j	.LBB5_13
.LBB5_6:                                # %integer_lookup.exit
    cgije	%r10, 0, .LBB5_13
# %bb.7:                                # %next.559
    llgc	%r7, 16(%r10)
    risbg	%r0, %r7, 63, 191, 62
    cgrjlh	%r0, %r13, .LBB5_19
# %bb.8:                                # %next.576
    lrvg	%r2, 24(%r11)
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB5_19
# %bb.9:                                # %next.583
    lgr	%r0, %r2
    risbg	%r1, %r7, 61, 189, 0
    lghi	%r2, 0
    jlh	.LBB5_20
# %bb.10:                               # %next.586
    lrvg	%r1, 32(%r11)
    cli	0(%r1), 44
    jlh	.LBB5_30
# %bb.11:                               # %next.592
    lgr	%r6, %r0
    lrvg	%r2, 40(%r11)
    tmll	%r7, 2
    jne	.LBB5_28
# %bb.12:                               # %next.596
    brasl	%r14, asmx_rv_register@PLT
    ltgr	%r11, %r2
    lgr	%r0, %r6
    lghi	%r2, 0
    jlh	.LBB5_21
    j	.LBB5_30
.LBB5_13:                               # %bb.upper_immediate
    cgijlh	%r7, 4, .LBB5_19
# %bb.14:                               # %next.676
    lgrl	%r3, risc_rv_lui_name@GOT
    lgr	%r2, %r6
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_19
# %bb.15:                               # %next.684
    lrvg	%r2, 24(%r11)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB5_30
# %bb.16:                               # %next.693
    llcr	%r0, %r8
    cije	%r0, 48, .LBB5_22
# %bb.17:                               # %next.695
    lb	%r0, 0(%r12)
    llgc	%r2, 1(%r12)
    llgc	%r3, 2(%r12)
    llgc	%r4, 5(%r12)
    llgc	%r5, 3(%r12)
    llgc	%r14, 4(%r12)
    lgb	%r13, 6(%r12)
    sllg	%r4, %r4, 52
    sllg	%r2, %r2, 20
    rosbg	%r2, %r3, 0, 35, 28
    sllg	%r3, %r5, 36
    lgr	%r5, %r2
    rosbg	%r5, %r0, 44, 51, 12
    rosbg	%r3, %r14, 0, 19, 44
    lgr	%r14, %r5
    ogr	%r14, %r3
    rosbg	%r4, %r13, 0, 3, 60
    ogr	%r4, %r14
    sll	%r0, 4
    srl	%r5, 16
    srl	%r2, 24
    srlg	%r14, %r14, 32
    srlg	%r3, %r3, 40
    srlg	%r13, %r4, 48
    srlg	%r4, %r4, 56
    stc	%r0, 1(%r12)
    stc	%r3, 5(%r12)
    stc	%r2, 3(%r12)
    stc	%r5, 2(%r12)
    stc	%r14, 4(%r12)
    stc	%r4, 7(%r12)
    stc	%r13, 6(%r12)
    ltg	%r0, 328(%r15)
    mvi	0(%r12), 0
    lgr	%r2, %r9
    jlh	.LBB5_23
# %bb.18:
    lgrl	%r3, risc_rv_lui_sign@GOT
    j	.LBB5_24
.LBB5_19:
    lghi	%r2, 0
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB5_20:
    lgrl	%r11, risc_rv_zero@GOT
.LBB5_21:                               # %bb.compare
    llcr	%r1, %r8
    cijlh	%r1, 48, .LBB5_25
.LBB5_22:                               # %bb.noop
    mvi	0(%r9), 0
    j	.LBB5_36
.LBB5_23:                               # %next.695
    lgrl	%r3, risc_rv_lui_word@GOT
.LBB5_24:                               # %next.695
    lgr	%r4, %r12
    j	.LBB5_35
.LBB5_25:                               # %next.630
    ltg	%r1, 328(%r15)
    la	%r10, 8(%r10)
    lgr	%r2, %r9
    je	.LBB5_31
# %bb.26:                               # %next.632
    lr	%r3, %r0
    srl	%r3, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r13, %r0, 48
    srlg	%r9, %r0, 56
    stc	%r0, 8(%r12)
    srl	%r0, 24
    stc	%r9, 15(%r12)
    stc	%r13, 14(%r12)
    stc	%r14, 13(%r12)
    stc	%r5, 12(%r12)
    stc	%r0, 11(%r12)
    stc	%r4, 10(%r12)
    stc	%r3, 9(%r12)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r3, %r11
    srl	%r3, 16
    srlg	%r4, %r11, 32
    srlg	%r5, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r13, %r11, 56
    stc	%r11, 16(%r12)
    srl	%r11, 24
    stc	%r13, 23(%r12)
    stc	%r14, 22(%r12)
    stc	%r5, 21(%r12)
    stc	%r4, 20(%r12)
    stc	%r11, 19(%r12)
    stc	%r3, 18(%r12)
    tmll	%r7, 1
    stc	%r0, 17(%r12)
    jne	.LBB5_32
# %bb.27:
    lgrl	%r3, risc_integer_low_words@GOT
    j	.LBB5_33
.LBB5_28:                               # %bb.constant
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB5_30
# %bb.29:                               # %next.608
    lgr	%r4, %r12
    lgb	%r0, 1(%r12)
    llgc	%r1, 0(%r12)
    sllg	%r0, %r0, 60
    rosbg	%r0, %r1, 0, 11, 52
    srag	%r0, %r0, 52
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r13, %r0, 56
    stc	%r0, 0(%r12)
    srl	%r0, 24
    stc	%r13, 7(%r12)
    stc	%r14, 6(%r12)
    stc	%r5, 5(%r12)
    stc	%r3, 4(%r12)
    stc	%r0, 3(%r12)
    stc	%r2, 2(%r12)
    lgrl	%r3, risc_rv_immediate@GOT
    stc	%r1, 1(%r12)
    la	%r2, 128(%r12)
    lghi	%r5, 0
    la	%r11, 128(%r12)
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r6
    j	.LBB5_21
.LBB5_30:                               # %common.ret
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB5_31:
    lgr	%r4, %r12
    j	.LBB5_34
.LBB5_32:                               # %next.632
    lgrl	%r3, risc_integer_signed_words@GOT
.LBB5_33:                               # %next.632
    lghi	%r5, 0
    lgr	%r4, %r12
    brasl	%r14, asmx_render@PLT
    lgr	%r4, %r12
    lgrl	%r11, risc_integer_right@GOT
    lgrl	%r0, risc_integer_left@GOT
.LBB5_34:                               # %bb.emit
    lr	%r1, %r10
    srl	%r1, 8
    lr	%r3, %r10
    srl	%r3, 16
    srlg	%r5, %r10, 32
    srlg	%r14, %r10, 40
    srlg	%r13, %r10, 48
    srlg	%r12, %r10, 56
    stc	%r10, 0(%r4)
    srl	%r10, 24
    stc	%r12, 7(%r4)
    stc	%r13, 6(%r4)
    stc	%r14, 5(%r4)
    stc	%r5, 4(%r4)
    stc	%r10, 3(%r4)
    stc	%r3, 2(%r4)
    stc	%r1, 1(%r4)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r13, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 8(%r4)
    srl	%r0, 24
    stc	%r12, 15(%r4)
    stc	%r13, 14(%r4)
    stc	%r14, 13(%r4)
    stc	%r5, 12(%r4)
    stc	%r0, 11(%r4)
    stc	%r3, 10(%r4)
    stc	%r1, 9(%r4)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r5, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r13, %r11, 56
    stc	%r11, 16(%r4)
    srl	%r11, 24
    stc	%r13, 23(%r4)
    stc	%r14, 22(%r4)
    stc	%r3, 21(%r4)
    lgrl	%r3, risc_rv_comparison@GOT
    stc	%r5, 20(%r4)
    stc	%r11, 19(%r4)
    stc	%r1, 18(%r4)
    stc	%r0, 17(%r4)
.LBB5_35:                               # %common.ret
    lg	%r5, 160(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
.LBB5_36:                               # %bb.noop
    lghi	%r2, 1
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.Lfunc_end5:
    .size	risc_rv_extra, .Lfunc_end5-risc_rv_extra
    .cfi_endproc
                                        # -- End function
    .type	risc_integer_arm,@object        # @risc_integer_arm
    .section	.rodata,"a",@progbits
    .globl	risc_integer_arm
risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"
    .size	risc_integer_arm, 222

    .type	risc_integer_rv,@object         # @risc_integer_rv
    .globl	risc_integer_rv
risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"
    .size	risc_integer_rv, 188

    .type	risc_integer_zero,@object       # @risc_integer_zero
    .globl	risc_integer_zero
risc_integer_zero:
    .asciz	"0"
    .size	risc_integer_zero, 2

    .type	risc_integer_left,@object       # @risc_integer_left
    .globl	risc_integer_left
risc_integer_left:
    .asciz	"__asmx_int_left"
    .size	risc_integer_left, 16

    .type	risc_integer_right,@object      # @risc_integer_right
    .globl	risc_integer_right
risc_integer_right:
    .asciz	"__asmx_int_right"
    .size	risc_integer_right, 17

    .type	risc_integer_low_words,@object  # @risc_integer_low_words
    .globl	risc_integer_low_words
risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_low_words, 62

    .type	risc_integer_signed_words,@object # @risc_integer_signed_words
    .globl	risc_integer_signed_words
risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"
    .size	risc_integer_signed_words, 64

    .type	risc_integer_mixed_words,@object # @risc_integer_mixed_words
    .globl	risc_integer_mixed_words
risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_mixed_words, 63

    .type	risc_integer_alu,@object        # @risc_integer_alu
    .globl	risc_integer_alu
risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_integer_alu, 19

    .type	risc_integer_word,@object       # @risc_integer_word
    .globl	risc_integer_word
risc_integer_word:
    .asciz	"    mov32 #s, #s\n"
    .size	risc_integer_word, 18

    .type	risc_integer_sign_word,@object  # @risc_integer_sign_word
    .globl	risc_integer_sign_word
risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"
    .size	risc_integer_sign_word, 19

    .type	risc_integer_divisor,@object    # @risc_integer_divisor
    .globl	risc_integer_divisor
risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"
    .size	risc_integer_divisor, 31

    .type	risc_integer_arm_div,@object    # @risc_integer_arm_div
    .globl	risc_integer_arm_div
risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"
    .size	risc_integer_arm_div, 39

    .type	risc_integer_product,@object    # @risc_integer_product
    .globl	risc_integer_product
risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"
    .size	risc_integer_product, 36

    .type	risc_integer_post_product,@object # @risc_integer_post_product
    .globl	risc_integer_post_product
risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"
    .size	risc_integer_post_product, 35

    .type	risc_integer_rv_high32,@object  # @risc_integer_rv_high32
    .globl	risc_integer_rv_high32
risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"
    .size	risc_integer_rv_high32, 37

    .type	risc_rv_comparisons,@object     # @risc_rv_comparisons
    .globl	risc_rv_comparisons
risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"
    .size	risc_rv_comparisons, 137

    .type	risc_rv_zero,@object            # @risc_rv_zero
    .globl	risc_rv_zero
risc_rv_zero:
    .asciz	"0"
    .size	risc_rv_zero, 2

    .type	risc_rv_immediate,@object       # @risc_rv_immediate
    .globl	risc_rv_immediate
risc_rv_immediate:
    .asciz	"#0"
    .size	risc_rv_immediate, 3

    .type	risc_rv_comparison,@object      # @risc_rv_comparison
    .globl	risc_rv_comparison
risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_rv_comparison, 19

    .type	risc_rv_lui_name,@object        # @risc_rv_lui_name
    .globl	risc_rv_lui_name
risc_rv_lui_name:
    .asciz	"lui"
    .size	risc_rv_lui_name, 4

    .type	risc_rv_lui_word,@object        # @risc_rv_lui_word
    .globl	risc_rv_lui_word
risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"
    .size	risc_rv_lui_word, 18

    .type	risc_rv_lui_sign,@object        # @risc_rv_lui_sign
    .globl	risc_rv_lui_sign
risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"
    .size	risc_rv_lui_sign, 19

    .section	".note.GNU-stack","",@progbits
