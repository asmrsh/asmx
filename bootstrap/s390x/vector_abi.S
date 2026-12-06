    .file	"<stdin>"
    .text
    .globl	asmx_configure_vectors          # -- Begin function asmx_configure_vectors
    .p2align	1
    .type	asmx_configure_vectors,@function
asmx_configure_vectors:                 # @asmx_configure_vectors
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
    cli	0(%r3), 0
    je	.LBB0_25
# %bb.1:                                # %next.6
    lrvg	%r13, 8(%r2)
    lhi	%r11, 1
    cgije	%r13, 0, .LBB0_26
# %bb.2:                                # %next.14
    lgr	%r10, %r4
    lb	%r8, 1(%r3)
    lgrl	%r3, transfer_linux@GOT
    lgr	%r12, %r2
    lrvg	%r9, 24(%r2)
    lgr	%r2, %r13
    brasl	%r14, strstr@PLT
    cgije	%r2, 0, .LBB0_26
# %bb.3:                                # %next.22
    lgrl	%r3, transfer_x64@GOT
    lghi	%r4, 7
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB0_11
# %bb.4:                                # %next.31
    lgrl	%r3, transfer_arm@GOT
    lghi	%r4, 8
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB0_15
# %bb.5:                                # %next.40
    lgrl	%r3, transfer_riscv@GOT
    lghi	%r4, 8
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB0_14
# %bb.6:                                # %next.49
    lgrl	%r3, transfer_loong@GOT
    lghi	%r4, 12
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB0_14
# %bb.7:                                # %next.58
    llc	%r0, 104(%r12)
    cije	%r0, 1, .LBB0_16
# %bb.8:                                # %next.58
    cijlh	%r0, 2, .LBB0_20
# %bb.9:                                # %bb.n64
    tmll	%r8, 255
    jne	.LBB0_26
# %bb.10:                               # %next.113
    cli	6(%r13), 45
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    stc	%r0, 1(%r10)
    mvi	0(%r10), 3
    j	.LBB0_25
.LBB0_11:                               # %bb.x64
    tmll	%r8, 255
    je	.LBB0_25
# %bb.12:                               # %next.130
    cgijlh	%r9, 0, .LBB0_26
# %bb.13:                               # %next.132
    lgrl	%r2, transfer_avx_cpu@GOT
    lghi	%r3, 0
    j	.LBB0_23
.LBB0_14:                               # %bb.integer
    mvi	0(%r10), 1
    mvi	3(%r10), 32
    j	.LBB0_25
.LBB0_15:                               # %bb.arm
    mvi	3(%r10), 16
    j	.LBB0_25
.LBB0_16:                               # %bb.powerpc
    lgrl	%r3, transfer_power_le@GOT
    lghi	%r4, 12
    mvi	3(%r10), 32
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    lhi	%r11, 0
    lhi	%r0, 0
    cije	%r2, 0, .LBB0_18
# %bb.17:                               # %bb.powerpc
    lhi	%r0, 2
.LBB0_18:                               # %bb.powerpc
    stc	%r0, 0(%r10)
    cgijlh	%r9, 0, .LBB0_26
# %bb.19:                               # %next.106
    lgrl	%r2, transfer_power_cpu@GOT
    lghi	%r3, 1
    j	.LBB0_23
.LBB0_20:                               # %next.68
    lgrl	%r3, transfer_s390@GOT
    lghi	%r4, 6
    lgr	%r2, %r13
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB0_26
# %bb.21:                               # %next.68
    cgijlh	%r9, 0, .LBB0_26
# %bb.22:                               # %next.79
    lgrl	%r2, transfer_s390_cpu@GOT
    mvi	0(%r10), 2
    lghi	%r3, 0
    mvi	3(%r10), 8
.LBB0_23:                               # %bb.architecture
    brasl	%r14, asmx_host_arch_flag@PLT
    lhi	%r11, 1
    cgije	%r2, 0, .LBB0_26
# %bb.24:                               # %next.139
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 88(%r12)
    srl	%r2, 24
    stc	%r14, 95(%r12)
    stc	%r5, 94(%r12)
    stc	%r4, 93(%r12)
    stc	%r3, 92(%r12)
    stc	%r2, 91(%r12)
    stc	%r1, 90(%r12)
    stc	%r0, 89(%r12)
.LBB0_25:                               # %common.ret
    lhi	%r11, 0
.LBB0_26:                               # %common.ret
    llgfr	%r2, %r11
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_configure_vectors, .Lfunc_end0-asmx_configure_vectors
    .cfi_endproc
                                        # -- End function
    .globl	vector_transfer_type            # -- Begin function vector_transfer_type
    .p2align	1
    .type	vector_transfer_type,@function
vector_transfer_type:                   # @vector_transfer_type
    .cfi_startproc
# %bb.0:                                # %entry
    cgijlh	%r3, 1, .LBB1_3
# %bb.1:                                # %entry
    clgfi	%r2, 12
    jgh	asmx_llvm_type@PLT
.LBB1_2:                                # %common.ret
    lgrl	%r2, transfer_i128@GOT
    br	%r14
.LBB1_3:                                # %bb.native
    jg	asmx_llvm_type@PLT
.Lfunc_end1:
    .size	vector_transfer_type, .Lfunc_end1-vector_transfer_type
    .cfi_endproc
                                        # -- End function
    .globl	vector_reverse_indices          # -- Begin function vector_reverse_indices
    .p2align	1
    .type	vector_reverse_indices,@function
vector_reverse_indices:                 # @vector_reverse_indices
# %bb.0:                                # %entry
    aghi	%r2, -7
    clgijh	%r2, 11, .LBB2_7
# %bb.1:                                # %entry
    sllg	%r1, %r2, 2
    larl	%r3, .LJTI2_0
    agf	%r3, 0(%r1,%r3)
    lgrl	%r2, transfer_reverse2@GOT
    br	%r3
.LBB2_2:                                # %bb.lanes4
    lgrl	%r2, transfer_reverse4@GOT
    br	%r14
.LBB2_3:                                # %bb.lanes8
    lgrl	%r2, transfer_reverse8@GOT
    br	%r14
.LBB2_4:                                # %bb.lanes16
    lgrl	%r2, transfer_reverse16@GOT
    br	%r14
.LBB2_5:                                # %bb.lanes32
    lgrl	%r2, transfer_reverse32@GOT
.LBB2_6:                                # %common.ret
    br	%r14
.LBB2_7:                                # %bb.invalid
    lghi	%r2, 0
    br	%r14
.Lfunc_end2:
    .size	vector_reverse_indices, .Lfunc_end2-vector_reverse_indices
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_4-.LJTI2_0
    .long	.LBB2_3-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_6-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_6-.LJTI2_0
    .long	.LBB2_5-.LJTI2_0
    .long	.LBB2_4-.LJTI2_0
    .long	.LBB2_3-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_3-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
                                        # -- End function
    .text
    .globl	vector_transfer_width           # -- Begin function vector_transfer_width
    .p2align	1
    .type	vector_transfer_width,@function
vector_transfer_width:                  # @vector_transfer_width
# %bb.0:                                # %entry
    clgfi	%r2, 12
    lghi	%r2, 256
    bhr	%r14
.LBB3_1:                                # %entry
    lghi	%r2, 128
    br	%r14
.Lfunc_end3:
    .size	vector_transfer_width, .Lfunc_end3-vector_transfer_width
                                        # -- End function
    .globl	asmx_receive_vector             # -- Begin function asmx_receive_vector
    .p2align	1
    .type	asmx_receive_vector,@function
asmx_receive_vector:                    # @asmx_receive_vector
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
    aghi	%r15, -320
    .cfi_def_cfa_offset 480
    lg	%r9, 488(%r15)
    lg	%r0, 504(%r15)
    llc	%r11, 0(%r9)
    lg	%r1, 496(%r15)
    lg	%r10, 480(%r15)
    lgr	%r8, %r5
    lgr	%r12, %r2
    cijlh	%r11, 3, .LBB4_2
# %bb.1:                                # %bb.n64_receive
    stg	%r0, 184(%r15)
    stg	%r1, 176(%r15)
    stg	%r9, 168(%r15)
    stg	%r10, 160(%r15)
    lgr	%r2, %r12
    lgr	%r5, %r8
    brasl	%r14, asmx_receive_n64_vector@PLT
    lmg	%r6, %r15, 368(%r15)
    br	%r14
.LBB4_2:                                # %next.202
    lgr	%r13, %r4
    lgr	%r7, %r3
    lgr	%r2, %r3
    brasl	%r14, asmx_is_identifier@PLT
    lhi	%r0, 1
    cgije	%r2, 0, .LBB4_29
# %bb.3:                                # %next.207
    stg	%r7, 280(%r15)                  # 8-byte Spill
    cijlh	%r11, 1, .LBB4_6
# %bb.4:                                # %next.207
    clgijhe	%r12, 13, .LBB4_6
# %bb.5:
    lgrl	%r7, transfer_i128@GOT
    j	.LBB4_7
.LBB4_6:                                # %bb.native.i
    lgr	%r2, %r12
    brasl	%r14, asmx_llvm_type@PLT
    lgr	%r7, %r2
.LBB4_7:                                # %vector_transfer_type.exit
    lgr	%r0, %r13
    lghi	%r1, 256
    clgijh	%r12, 12, .LBB4_9
# %bb.8:                                # %vector_transfer_type.exit
    lghi	%r1, 128
.LBB4_9:                                # %vector_transfer_type.exit
    stg	%r1, 296(%r15)                  # 8-byte Spill
    lrvg	%r1, 8(%r10)
    stg	%r1, 288(%r15)                  # 8-byte Spill
    lg	%r2, 496(%r15)
    lay	%r1, 8192(%r2)
    stg	%r1, 272(%r15)                  # 8-byte Spill
    lay	%r6, 12320(%r2)
    srlg	%r1, %r8, 8
    srlg	%r3, %r8, 16
    srlg	%r4, %r8, 24
    srlg	%r5, %r8, 32
    srlg	%r14, %r8, 40
    srlg	%r13, %r8, 48
    srlg	%r10, %r8, 56
    stcy	%r8, 8192(%r2)
    stg	%r10, 216(%r15)                 # 8-byte Spill
    stcy	%r10, 8199(%r2)
    stg	%r13, 224(%r15)                 # 8-byte Spill
    stcy	%r13, 8198(%r2)
    stg	%r14, 232(%r15)                 # 8-byte Spill
    stcy	%r14, 8197(%r2)
    stg	%r5, 240(%r15)                  # 8-byte Spill
    stcy	%r5, 8196(%r2)
    stg	%r4, 248(%r15)                  # 8-byte Spill
    stcy	%r4, 8195(%r2)
    stg	%r3, 256(%r15)                  # 8-byte Spill
    stcy	%r3, 8194(%r2)
    stg	%r1, 264(%r15)                  # 8-byte Spill
    stcy	%r1, 8193(%r2)
    clgijl	%r12, 13, .LBB4_12
# %bb.10:                               # %next.231
    llc	%r1, 3(%r9)
    cije	%r1, 0, .LBB4_12
# %bb.11:                               # %next.235
    lr	%r2, %r7
    srl	%r2, 8
    lr	%r3, %r7
    srl	%r3, 16
    srlg	%r4, %r7, 32
    srlg	%r5, %r7, 40
    srlg	%r14, %r7, 48
    srlg	%r13, %r7, 56
    lg	%r9, 496(%r15)
    stcy	%r7, 8200(%r9)
    lr	%r10, %r7
    srl	%r10, 24
    stcy	%r13, 8207(%r9)
    stcy	%r14, 8206(%r9)
    stcy	%r5, 8205(%r9)
    stcy	%r4, 8204(%r9)
    stcy	%r10, 8203(%r9)
    stcy	%r3, 8202(%r9)
    stcy	%r2, 8201(%r9)
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r13, %r0, 56
    stcy	%r0, 8208(%r9)
    srl	%r0, 24
    stcy	%r13, 8215(%r9)
    stcy	%r14, 8214(%r9)
    stcy	%r5, 8213(%r9)
    stcy	%r4, 8212(%r9)
    stcy	%r0, 8211(%r9)
    stcy	%r3, 8210(%r9)
    stcy	%r2, 8209(%r9)
    lhi	%r0, 0
    sthy	%r0, 8221(%r9)
    stcy	%r1, 8216(%r9)
    lgrl	%r3, transfer_load@GOT
    sty	%r0, 8217(%r9)
    lay	%r4, 8192(%r9)
    lghi	%r5, 0
    mviy	8223(%r9), 0
    lgr	%r2, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r13, %r2
    lgrl	%r3, transfer_loaded@GOT
    lay	%r2, 12320(%r9)
    lay	%r4, 8192(%r9)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lay	%r0, 12320(%r9)
.LBB4_12:                               # %bb.order
    cijlh	%r11, 2, .LBB4_16
# %bb.13:                               # %next.267
    aghi	%r12, -7
    clgijh	%r12, 11, .LBB4_20
# %bb.14:                               # %next.267
    sllg	%r1, %r12, 2
    larl	%r3, .LJTI4_0
    agf	%r3, 0(%r1,%r3)
    lgrl	%r1, transfer_reverse2@GOT
    br	%r3
.LBB4_15:                               # %bb.lanes4.i
    lgrl	%r1, transfer_reverse4@GOT
    j	.LBB4_21
.LBB4_16:                               # %bb.order.bb.unpack_crit_edge
    srlg	%r10, %r7, 8
    srlg	%r1, %r7, 16
    srlg	%r3, %r7, 24
    srlg	%r4, %r7, 32
    srlg	%r5, %r7, 40
    srlg	%r9, %r7, 48
    srlg	%r11, %r7, 56
    lgr	%r6, %r0
    lg	%r13, 496(%r15)
    j	.LBB4_22
.LBB4_17:                               # %bb.lanes8.i
    lgrl	%r1, transfer_reverse8@GOT
    j	.LBB4_21
.LBB4_18:                               # %bb.lanes16.i
    lgrl	%r1, transfer_reverse16@GOT
    j	.LBB4_21
.LBB4_19:                               # %bb.lanes32.i
    lgrl	%r1, transfer_reverse32@GOT
    j	.LBB4_21
.LBB4_20:                               # %bb.invalid.i
    lghi	%r1, 0
.LBB4_21:                               # %vector_reverse_indices.exit
    srlg	%r10, %r7, 8
    srlg	%r3, %r7, 16
    stg	%r3, 192(%r15)                  # 8-byte Spill
    srlg	%r4, %r7, 24
    stg	%r4, 208(%r15)                  # 8-byte Spill
    srlg	%r5, %r7, 32
    stg	%r5, 304(%r15)                  # 8-byte Spill
    srlg	%r14, %r7, 40
    stg	%r14, 312(%r15)                 # 8-byte Spill
    srlg	%r9, %r7, 48
    srlg	%r11, %r7, 56
    lg	%r13, 496(%r15)
    stcy	%r7, 8200(%r13)
    stcy	%r11, 8207(%r13)
    stcy	%r9, 8206(%r13)
    stcy	%r14, 8205(%r13)
    stcy	%r5, 8204(%r13)
    stcy	%r4, 8203(%r13)
    stcy	%r3, 8202(%r13)
    stcy	%r10, 8201(%r13)
    lr	%r3, %r0
    srl	%r3, 8
    srlg	%r4, %r0, 56
    stcy	%r4, 8215(%r13)
    srlg	%r4, %r0, 48
    stcy	%r4, 8214(%r13)
    srlg	%r4, %r0, 40
    stcy	%r4, 8213(%r13)
    srlg	%r4, %r0, 32
    stcy	%r4, 8212(%r13)
    lr	%r4, %r0
    srl	%r4, 16
    stcy	%r0, 8208(%r13)
    srl	%r0, 24
    stcy	%r0, 8211(%r13)
    stcy	%r4, 8210(%r13)
    stcy	%r3, 8209(%r13)
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r3, %r1, 56
    stcy	%r3, 8223(%r13)
    srlg	%r3, %r1, 48
    stcy	%r3, 8222(%r13)
    srlg	%r3, %r1, 40
    stcy	%r3, 8221(%r13)
    srlg	%r3, %r1, 32
    stcy	%r1, 8216(%r13)
    srl	%r1, 24
    stcy	%r3, 8220(%r13)
    stcy	%r1, 8219(%r13)
    lgrl	%r3, transfer_shuffle@GOT
    stcy	%r4, 8218(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    stcy	%r0, 8217(%r13)
    brasl	%r14, asmx_render@PLT
    lgr	%r12, %r2
    lgrl	%r3, transfer_shuffled@GOT
    lay	%r2, 12320(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
    lg	%r5, 312(%r15)                  # 8-byte Reload
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lg	%r3, 208(%r15)                  # 8-byte Reload
    lg	%r1, 192(%r15)                  # 8-byte Reload
    lgr	%r2, %r12
.LBB4_22:                               # %bb.unpack
    stcy	%r7, 8200(%r13)
    stcy	%r10, 8201(%r13)
    stcy	%r1, 8202(%r13)
    stcy	%r3, 8203(%r13)
    stcy	%r4, 8204(%r13)
    stcy	%r5, 8205(%r13)
    stcy	%r9, 8206(%r13)
    stcy	%r11, 8207(%r13)
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r3, %r6, 32
    srlg	%r4, %r6, 40
    srlg	%r5, %r6, 48
    srlg	%r14, %r6, 56
    stcy	%r6, 8208(%r13)
    srl	%r6, 24
    stcy	%r14, 8215(%r13)
    stcy	%r5, 8214(%r13)
    stcy	%r4, 8213(%r13)
    stcy	%r3, 8212(%r13)
    stcy	%r6, 8211(%r13)
    stcy	%r1, 8210(%r13)
    stcy	%r0, 8209(%r13)
    lg	%r12, 296(%r15)                 # 8-byte Reload
    srlg	%r0, %r12, 8
    lhi	%r1, 0
    sthy	%r1, 8222(%r13)
    sty	%r1, 8218(%r13)
    stcy	%r12, 8216(%r13)
    lgrl	%r3, transfer_unpack@GOT
    stg	%r0, 208(%r15)                  # 8-byte Spill
    stcy	%r0, 8217(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    lghi	%r9, 0
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB4_28
# %bb.23:                               # %next.325
    srlg	%r0, %r12, 6
    stg	%r0, 192(%r15)                  # 8-byte Spill
    lghi	%r7, 0
    stg	%r8, 200(%r15)                  # 8-byte Spill
.LBB4_24:                               # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    srlg	%r8, %r7, 8
    srlg	%r10, %r7, 16
    srlg	%r13, %r7, 24
    srlg	%r0, %r7, 32
    srlg	%r6, %r7, 40
    srlg	%r2, %r7, 48
    srlg	%r11, %r7, 56
    lg	%r1, 272(%r15)                  # 8-byte Reload
    stc	%r7, 0(%r1)
    stc	%r11, 7(%r1)
    stg	%r2, 304(%r15)                  # 8-byte Spill
    stc	%r2, 6(%r1)
    stc	%r6, 5(%r1)
    stg	%r0, 312(%r15)                  # 8-byte Spill
    stc	%r0, 4(%r1)
    stc	%r13, 3(%r1)
    stc	%r10, 2(%r1)
    lg	%r12, 496(%r15)
    lay	%r2, 8224(%r12)
    lay	%r4, 8192(%r12)
    stc	%r8, 1(%r1)
    lgrl	%r3, transfer_slot@GOT
    lg	%r5, 280(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lay	%r2, 8224(%r12)
    lg	%r3, 480(%r15)
    lg	%r4, 504(%r15)
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB4_28
# %bb.25:                               # %next.349
                                        #   in Loop: Header=BB4_24 Depth=1
    stcy	%r8, 8201(%r12)
    stcy	%r10, 8202(%r12)
    stcy	%r13, 8203(%r12)
    lg	%r8, 200(%r15)                  # 8-byte Reload
    stcy	%r8, 8192(%r12)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stcy	%r0, 8193(%r12)
    lg	%r0, 256(%r15)                  # 8-byte Reload
    stcy	%r0, 8194(%r12)
    lg	%r0, 248(%r15)                  # 8-byte Reload
    stcy	%r0, 8195(%r12)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stcy	%r0, 8196(%r12)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stcy	%r0, 8197(%r12)
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stcy	%r0, 8198(%r12)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stcy	%r0, 8199(%r12)
    stcy	%r7, 8200(%r12)
    lg	%r0, 312(%r15)                  # 8-byte Reload
    stcy	%r0, 8204(%r12)
    stcy	%r6, 8205(%r12)
    lg	%r0, 304(%r15)                  # 8-byte Reload
    stcy	%r0, 8206(%r12)
    stcy	%r11, 8207(%r12)
    lhi	%r1, 0
    sthy	%r1, 8214(%r12)
    lg	%r0, 296(%r15)                  # 8-byte Reload
    stcy	%r0, 8208(%r12)
    sty	%r1, 8210(%r12)
    lg	%r0, 208(%r15)                  # 8-byte Reload
    stcy	%r0, 8209(%r12)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 56
    stcy	%r4, 8223(%r12)
    srlg	%r4, %r9, 48
    stcy	%r9, 8216(%r12)
    stcy	%r4, 8222(%r12)
    lr	%r4, %r9
    srl	%r4, 24
    stcy	%r3, 8221(%r12)
    stcy	%r2, 8220(%r12)
    stcy	%r4, 8219(%r12)
    stcy	%r1, 8218(%r12)
    lay	%r4, 8192(%r12)
    lghi	%r5, 0
    stcy	%r0, 8217(%r12)
    lgr	%r2, %r12
    lgrl	%r3, transfer_extract@GOT
    brasl	%r14, asmx_render@PLT
    lay	%r4, 8192(%r12)
    lay	%r5, 8224(%r12)
    lgrl	%r3, transfer_save@GOT
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r12
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB4_28
# %bb.26:                               # %next.391
                                        #   in Loop: Header=BB4_24 Depth=1
    la	%r7, 1(%r7)
    cg	%r7, 192(%r15)                  # 8-byte Folded Reload
    la	%r9, 64(%r9)
    jlh	.LBB4_24
# %bb.27:
    lhi	%r0, 0
    j	.LBB4_29
.LBB4_28:
    lhi	%r0, 1
.LBB4_29:                               # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 368(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_receive_vector, .Lfunc_end4-asmx_receive_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI4_0:
    .long	.LBB4_18-.LJTI4_0
    .long	.LBB4_17-.LJTI4_0
    .long	.LBB4_15-.LJTI4_0
    .long	.LBB4_21-.LJTI4_0
    .long	.LBB4_15-.LJTI4_0
    .long	.LBB4_21-.LJTI4_0
    .long	.LBB4_19-.LJTI4_0
    .long	.LBB4_18-.LJTI4_0
    .long	.LBB4_17-.LJTI4_0
    .long	.LBB4_15-.LJTI4_0
    .long	.LBB4_17-.LJTI4_0
    .long	.LBB4_15-.LJTI4_0
                                        # -- End function
    .text
    .globl	asmx_send_vector                # -- Begin function asmx_send_vector
    .p2align	1
    .type	asmx_send_vector,@function
asmx_send_vector:                       # @asmx_send_vector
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
    aghi	%r15, -336
    .cfi_def_cfa_offset 496
    llc	%r12, 0(%r6)
    lg	%r0, 504(%r15)
    lg	%r8, 496(%r15)
    lgr	%r13, %r2
    cijlh	%r12, 3, .LBB5_2
# %bb.1:                                # %bb.n64_send
    stg	%r0, 168(%r15)
    stg	%r8, 160(%r15)
    lgr	%r2, %r13
    brasl	%r14, asmx_send_n64_vector@PLT
    lmg	%r6, %r15, 384(%r15)
    br	%r14
.LBB5_2:                                # %next.434
    lgr	%r10, %r4
    lgr	%r11, %r5
    lgr	%r9, %r3
    lgr	%r2, %r3
    brasl	%r14, asmx_is_identifier@PLT
    lhi	%r0, 1
    cgije	%r2, 0, .LBB5_29
# %bb.3:                                # %next.439
    cijlh	%r12, 1, .LBB5_6
# %bb.4:                                # %next.439
    clgijhe	%r13, 13, .LBB5_6
# %bb.5:
    lgrl	%r2, transfer_i128@GOT
    j	.LBB5_7
.LBB5_6:                                # %bb.native.i
    lgr	%r2, %r13
    brasl	%r14, asmx_llvm_type@PLT
.LBB5_7:                                # %vector_transfer_type.exit
    stg	%r9, 304(%r15)                  # 8-byte Spill
    st	%r12, 180(%r15)                 # 4-byte Spill
    stg	%r2, 184(%r15)                  # 8-byte Spill
    stg	%r13, 192(%r15)                 # 8-byte Spill
    lghi	%r7, 256
    clgijh	%r13, 12, .LBB5_9
# %bb.8:                                # %vector_transfer_type.exit
    lghi	%r7, 128
.LBB5_9:                                # %vector_transfer_type.exit
    stg	%r11, 312(%r15)                 # 8-byte Spill
    lrvg	%r0, 8(%r11)
    stg	%r0, 288(%r15)                  # 8-byte Spill
    lay	%r1, 8192(%r8)
    stg	%r1, 296(%r15)                  # 8-byte Spill
    srlg	%r0, %r7, 6
    stg	%r0, 200(%r15)                  # 8-byte Spill
    srlg	%r0, %r10, 8
    stg	%r0, 272(%r15)                  # 8-byte Spill
    srlg	%r0, %r10, 16
    stg	%r0, 264(%r15)                  # 8-byte Spill
    srlg	%r0, %r10, 24
    stg	%r0, 256(%r15)                  # 8-byte Spill
    srlg	%r0, %r10, 32
    stg	%r0, 248(%r15)                  # 8-byte Spill
    srlg	%r0, %r10, 40
    stg	%r0, 240(%r15)                  # 8-byte Spill
    srlg	%r0, %r10, 48
    stg	%r0, 232(%r15)                  # 8-byte Spill
    stg	%r10, 280(%r15)                 # 8-byte Spill
    srlg	%r0, %r10, 56
    stg	%r0, 224(%r15)                  # 8-byte Spill
    srlg	%r0, %r7, 8
    stg	%r0, 216(%r15)                  # 8-byte Spill
    lghi	%r12, 0
    lghi	%r10, 0
    stg	%r7, 208(%r15)                  # 8-byte Spill
.LBB5_10:                               # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    srlg	%r11, %r10, 8
    srlg	%r13, %r10, 16
    srlg	%r9, %r10, 24
    srlg	%r6, %r10, 32
    srlg	%r0, %r10, 40
    srlg	%r7, %r10, 48
    srlg	%r2, %r10, 56
    lg	%r1, 296(%r15)                  # 8-byte Reload
    stc	%r10, 0(%r1)
    stg	%r2, 320(%r15)                  # 8-byte Spill
    stc	%r2, 7(%r1)
    stc	%r7, 6(%r1)
    stg	%r0, 328(%r15)                  # 8-byte Spill
    stc	%r0, 5(%r1)
    stc	%r6, 4(%r1)
    stc	%r9, 3(%r1)
    stc	%r13, 2(%r1)
    lay	%r2, 8224(%r8)
    lay	%r4, 8192(%r8)
    stc	%r11, 1(%r1)
    lgrl	%r3, transfer_slot@GOT
    lg	%r5, 304(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lay	%r2, 8224(%r8)
    lay	%r3, 12320(%r8)
    lg	%r4, 312(%r15)                  # 8-byte Reload
    lg	%r5, 504(%r15)
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB5_17
# %bb.11:                               # %next.481
                                        #   in Loop: Header=BB5_10 Depth=1
    stcy	%r11, 8201(%r8)
    stcy	%r13, 8202(%r8)
    stcy	%r9, 8203(%r8)
    lg	%r0, 280(%r15)                  # 8-byte Reload
    stcy	%r0, 8192(%r8)
    lg	%r0, 272(%r15)                  # 8-byte Reload
    stcy	%r0, 8193(%r8)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stcy	%r0, 8194(%r8)
    lg	%r0, 256(%r15)                  # 8-byte Reload
    stcy	%r0, 8195(%r8)
    lg	%r0, 248(%r15)                  # 8-byte Reload
    stcy	%r0, 8196(%r8)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stcy	%r0, 8197(%r8)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stcy	%r0, 8198(%r8)
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stcy	%r0, 8199(%r8)
    stcy	%r10, 8200(%r8)
    stcy	%r6, 8204(%r8)
    lg	%r0, 328(%r15)                  # 8-byte Reload
    stcy	%r0, 8205(%r8)
    stcy	%r7, 8206(%r8)
    lg	%r0, 320(%r15)                  # 8-byte Reload
    stcy	%r0, 8207(%r8)
    lhi	%r0, 0
    sthy	%r0, 8214(%r8)
    lg	%r7, 208(%r15)                  # 8-byte Reload
    stcy	%r7, 8208(%r8)
    sty	%r0, 8210(%r8)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stcy	%r0, 8209(%r8)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r2, %r12, 32
    srlg	%r3, %r12, 40
    srlg	%r4, %r12, 56
    stcy	%r4, 8223(%r8)
    srlg	%r4, %r12, 48
    stcy	%r12, 8216(%r8)
    stcy	%r4, 8222(%r8)
    lr	%r4, %r12
    srl	%r4, 24
    stcy	%r3, 8221(%r8)
    stcy	%r2, 8220(%r8)
    stcy	%r4, 8219(%r8)
    stcy	%r1, 8218(%r8)
    lay	%r4, 8192(%r8)
    lay	%r5, 12320(%r8)
    stcy	%r0, 8217(%r8)
    lgr	%r2, %r8
    lgrl	%r3, transfer_place@GOT
    brasl	%r14, asmx_render@PLT
    lgr	%r1, %r10
    slgfi	%r1, 1
    lgrl	%r3, transfer_first@GOT
    jle	.LBB5_13
# %bb.12:                               # %next.481
                                        #   in Loop: Header=BB5_10 Depth=1
    lgrl	%r3, transfer_merge@GOT
.LBB5_13:                               # %next.481
                                        #   in Loop: Header=BB5_10 Depth=1
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r4, %r1
    srl	%r4, 16
    lr	%r5, %r1
    srl	%r5, 24
    srlg	%r14, %r1, 32
    srlg	%r13, %r1, 40
    srlg	%r11, %r1, 48
    srlg	%r9, %r1, 56
    stcy	%r9, 8223(%r8)
    stcy	%r11, 8222(%r8)
    stcy	%r13, 8221(%r8)
    stcy	%r14, 8220(%r8)
    stcy	%r5, 8219(%r8)
    stcy	%r4, 8218(%r8)
    stcy	%r0, 8217(%r8)
    lay	%r4, 8192(%r8)
    lghi	%r5, 0
    stcy	%r1, 8216(%r8)
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r8
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB5_17
# %bb.14:                               # %next.533
                                        #   in Loop: Header=BB5_10 Depth=1
    la	%r10, 1(%r10)
    cg	%r10, 200(%r15)                 # 8-byte Folded Reload
    la	%r12, 64(%r12)
    jlh	.LBB5_10
# %bb.15:                               # %next.540
    lg	%r0, 280(%r15)                  # 8-byte Reload
    stcy	%r0, 8192(%r8)
    lg	%r0, 272(%r15)                  # 8-byte Reload
    stcy	%r0, 8193(%r8)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stcy	%r0, 8194(%r8)
    lg	%r0, 256(%r15)                  # 8-byte Reload
    stcy	%r0, 8195(%r8)
    lg	%r0, 248(%r15)                  # 8-byte Reload
    stcy	%r0, 8196(%r8)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stcy	%r0, 8197(%r8)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stcy	%r0, 8198(%r8)
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stcy	%r0, 8199(%r8)
    lhi	%r0, 0
    sthy	%r0, 8206(%r8)
    stcy	%r7, 8200(%r8)
    sty	%r0, 8202(%r8)
    lg	%r1, 216(%r15)                  # 8-byte Reload
    stcy	%r1, 8201(%r8)
    lg	%r1, 200(%r15)                  # 8-byte Reload
    ahi	%r1, -1
    sthy	%r0, 8213(%r8)
    sty	%r0, 8209(%r8)
    stcy	%r1, 8208(%r8)
    l	%r11, 180(%r15)                 # 4-byte Reload
    mviy	8215(%r8), 0
    lg	%r12, 184(%r15)                 # 8-byte Reload
    cijlh	%r11, 2, .LBB5_18
# %bb.16:
    lgrl	%r3, transfer_out_raw@GOT
    j	.LBB5_19
.LBB5_17:
    lhi	%r0, 1
    j	.LBB5_29
.LBB5_18:                               # %next.540
    lgrl	%r3, transfer_out@GOT
.LBB5_19:                               # %next.540
    lg	%r13, 192(%r15)                 # 8-byte Reload
    lay	%r4, 8192(%r8)
    lgr	%r2, %r8
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    cijlh	%r11, 2, .LBB5_28
# %bb.20:                               # %next.570
    aghi	%r13, -7
    clgijh	%r13, 11, .LBB5_26
# %bb.21:                               # %next.570
    sllg	%r1, %r13, 2
    larl	%r3, .LJTI5_0
    agf	%r3, 0(%r1,%r3)
    lgrl	%r0, transfer_reverse2@GOT
    br	%r3
.LBB5_22:                               # %bb.lanes4.i
    lgrl	%r0, transfer_reverse4@GOT
    j	.LBB5_27
.LBB5_23:                               # %bb.lanes8.i
    lgrl	%r0, transfer_reverse8@GOT
    j	.LBB5_27
.LBB5_24:                               # %bb.lanes16.i
    lgrl	%r0, transfer_reverse16@GOT
    j	.LBB5_27
.LBB5_25:                               # %bb.lanes32.i
    lgrl	%r0, transfer_reverse32@GOT
    j	.LBB5_27
.LBB5_26:                               # %bb.invalid.i
    lghi	%r0, 0
.LBB5_27:                               # %vector_reverse_indices.exit
    lr	%r1, %r12
    srl	%r1, 8
    lr	%r3, %r12
    srl	%r3, 16
    srlg	%r4, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r13, %r12, 56
    stcy	%r12, 8200(%r8)
    srl	%r12, 24
    stcy	%r13, 8207(%r8)
    stcy	%r14, 8206(%r8)
    stcy	%r5, 8205(%r8)
    stcy	%r4, 8204(%r8)
    stcy	%r12, 8203(%r8)
    stcy	%r3, 8202(%r8)
    stcy	%r1, 8201(%r8)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r3, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r13, %r0, 56
    stcy	%r0, 8208(%r8)
    srl	%r0, 24
    stcy	%r13, 8215(%r8)
    stcy	%r14, 8214(%r8)
    stcy	%r5, 8213(%r8)
    stcy	%r3, 8212(%r8)
    stcy	%r0, 8211(%r8)
    lgrl	%r3, transfer_out_shuffle@GOT
    stcy	%r4, 8210(%r8)
    lay	%r4, 8192(%r8)
    lghi	%r5, 0
    stcy	%r1, 8209(%r8)
    brasl	%r14, asmx_render@PLT
.LBB5_28:                               # %bb.complete
    lgr	%r2, %r8
    lg	%r3, 288(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
.LBB5_29:                               # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 384(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_send_vector, .Lfunc_end5-asmx_send_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI5_0:
    .long	.LBB5_24-.LJTI5_0
    .long	.LBB5_23-.LJTI5_0
    .long	.LBB5_22-.LJTI5_0
    .long	.LBB5_27-.LJTI5_0
    .long	.LBB5_22-.LJTI5_0
    .long	.LBB5_27-.LJTI5_0
    .long	.LBB5_25-.LJTI5_0
    .long	.LBB5_24-.LJTI5_0
    .long	.LBB5_23-.LJTI5_0
    .long	.LBB5_22-.LJTI5_0
    .long	.LBB5_23-.LJTI5_0
    .long	.LBB5_22-.LJTI5_0
                                        # -- End function
    .type	transfer_i128,@object           # @transfer_i128
    .globl	transfer_i128
transfer_i128:
    .asciz	"i128"
    .size	transfer_i128, 5

    .type	transfer_linux,@object          # @transfer_linux
    .globl	transfer_linux
transfer_linux:
    .asciz	"linux-"
    .size	transfer_linux, 7

    .type	transfer_x64,@object            # @transfer_x64
    .globl	transfer_x64
transfer_x64:
    .asciz	"x86_64-"
    .size	transfer_x64, 8

    .type	transfer_arm,@object            # @transfer_arm
    .globl	transfer_arm
transfer_arm:
    .asciz	"aarch64-"
    .size	transfer_arm, 9

    .type	transfer_riscv,@object          # @transfer_riscv
    .globl	transfer_riscv
transfer_riscv:
    .asciz	"riscv64-"
    .size	transfer_riscv, 9

    .type	transfer_loong,@object          # @transfer_loong
    .globl	transfer_loong
transfer_loong:
    .asciz	"loongarch64-"
    .size	transfer_loong, 13

    .type	transfer_s390,@object           # @transfer_s390
    .globl	transfer_s390
transfer_s390:
    .asciz	"s390x-"
    .size	transfer_s390, 7

    .type	transfer_power_le,@object       # @transfer_power_le
    .globl	transfer_power_le
transfer_power_le:
    .asciz	"powerpc64le-"
    .size	transfer_power_le, 13

    .type	transfer_avx_cpu,@object        # @transfer_avx_cpu
    .globl	transfer_avx_cpu
transfer_avx_cpu:
    .asciz	"haswell"
    .size	transfer_avx_cpu, 8

    .type	transfer_s390_cpu,@object       # @transfer_s390_cpu
    .globl	transfer_s390_cpu
transfer_s390_cpu:
    .asciz	"z13"
    .size	transfer_s390_cpu, 4

    .type	transfer_power_cpu,@object      # @transfer_power_cpu
    .globl	transfer_power_cpu
transfer_power_cpu:
    .asciz	"pwr8"
    .size	transfer_power_cpu, 5

    .type	transfer_reverse2,@object       # @transfer_reverse2
    .globl	transfer_reverse2
transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	transfer_reverse2, 25

    .type	transfer_reverse4,@object       # @transfer_reverse4
    .globl	transfer_reverse4
transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse4, 39

    .type	transfer_reverse8,@object       # @transfer_reverse8
    .globl	transfer_reverse8
transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse8, 67

    .type	transfer_reverse16,@object      # @transfer_reverse16
    .globl	transfer_reverse16
transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse16, 130

    .type	transfer_reverse32,@object      # @transfer_reverse32
    .globl	transfer_reverse32
transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse32, 258

    .type	transfer_slot,@object           # @transfer_slot
    .globl	transfer_slot
transfer_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	transfer_slot, 15

    .type	transfer_load,@object           # @transfer_load
    .globl	transfer_load
transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"
    .size	transfer_load, 43

    .type	transfer_loaded,@object         # @transfer_loaded
    .globl	transfer_loaded
transfer_loaded:
    .asciz	"%vecload.#0"
    .size	transfer_loaded, 12

    .type	transfer_shuffle,@object        # @transfer_shuffle
    .globl	transfer_shuffle
transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"
    .size	transfer_shuffle, 51

    .type	transfer_shuffled,@object       # @transfer_shuffled
    .globl	transfer_shuffled
transfer_shuffled:
    .asciz	"%vecrev.#0"
    .size	transfer_shuffled, 11

    .type	transfer_unpack,@object         # @transfer_unpack
    .globl	transfer_unpack
transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"
    .size	transfer_unpack, 36

    .type	transfer_extract,@object        # @transfer_extract
    .globl	transfer_extract
transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"
    .size	transfer_extract, 96

    .type	transfer_save,@object           # @transfer_save
    .globl	transfer_save
transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"
    .size	transfer_save, 39

    .type	transfer_place,@object          # @transfer_place
    .globl	transfer_place
transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"
    .size	transfer_place, 86

    .type	transfer_first,@object          # @transfer_first
    .globl	transfer_first
transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"
    .size	transfer_first, 44

    .type	transfer_merge,@object          # @transfer_merge
    .globl	transfer_merge
transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"
    .size	transfer_merge, 57

    .type	transfer_out,@object            # @transfer_out
    .globl	transfer_out
transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out, 45

    .type	transfer_out_raw,@object        # @transfer_out_raw
    .globl	transfer_out_raw
transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out_raw, 45

    .type	transfer_out_shuffle,@object    # @transfer_out_shuffle
    .globl	transfer_out_shuffle
transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"
    .size	transfer_out_shuffle, 53

    .section	".note.GNU-stack","",@progbits
