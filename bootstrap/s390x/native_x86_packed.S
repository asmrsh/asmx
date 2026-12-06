    .file	"<stdin>"
    .text
    .globl	packed_operand                  # -- Begin function packed_operand
    .p2align	1
    .type	packed_operand,@function
packed_operand:                         # @packed_operand
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r1, %r2
    cli	0(%r2), 37
    lghi	%r2, 0
    jlh	.LBB0_6
# %bb.1:                                # %next.7
    llgc	%r13, 1(%r1)
    aghi	%r13, -120
    clgijh	%r13, 1, .LBB0_6
# %bb.2:                                # %next.15
    llh	%r0, 2(%r1)
    lrvr	%r0, %r0
    srl	%r0, 16
    chi	%r0, 28013
    jlh	.LBB0_6
# %bb.3:                                # %next.21
    lb	%r0, 4(%r1)
    ahi	%r0, -58
    llcr	%r0, %r0
    chi	%r0, 246
    jl	.LBB0_6
# %bb.4:                                # %next.31
    la	%r2, 4(%r1)
    lgr	%r12, %r3
    brasl	%r14, asmx_literal@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB0_6
# %bb.5:                                # %next.38
    lrvg	%r2, 0(%r12)
    stc	%r13, 64(%r12)
    brasl	%r14, asmx_x86_packed_name@PLT
.LBB0_6:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end0:
    .size	packed_operand, .Lfunc_end0-packed_operand
    .cfi_endproc
                                        # -- End function
    .globl	packed_copy                     # -- Begin function packed_copy
    .p2align	1
    .type	packed_copy,@function
packed_copy:                            # @packed_copy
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
    aghi	%r15, -256
    .cfi_def_cfa_offset 416
    lgr	%r13, %r4
    lgr	%r11, %r3
    lghi	%r0, 2
    cgije	%r6, 0, .LBB1_2
# %bb.1:                                # %entry
    lghi	%r0, 4
.LBB1_2:                                # %entry
    srlg	%r1, %r13, 8
    srlg	%r3, %r13, 16
    srlg	%r4, %r13, 24
    srlg	%r14, %r13, 32
    srlg	%r12, %r13, 40
    srlg	%r10, %r13, 48
    srlg	%r9, %r13, 56
    srlg	%r8, %r5, 8
    srlg	%r7, %r5, 16
    srlg	%r6, %r5, 24
    stg	%r6, 200(%r15)                  # 8-byte Spill
    srlg	%r6, %r5, 32
    stg	%r6, 192(%r15)                  # 8-byte Spill
    srlg	%r6, %r5, 40
    stg	%r6, 184(%r15)                  # 8-byte Spill
    srlg	%r6, %r5, 48
    stg	%r6, 176(%r15)                  # 8-byte Spill
    srlg	%r6, %r5, 56
    stg	%r6, 168(%r15)                  # 8-byte Spill
    cgijlh	%r5, 0, .LBB1_4
# %bb.3:
    lgrl	%r6, packed_zero_word@GOT
    j	.LBB1_5
.LBB1_4:                                # %entry
    lgrl	%r6, packed_copy_word@GOT
.LBB1_5:                                # %entry
    stg	%r6, 160(%r15)                  # 8-byte Spill
    lghi	%r6, 0
    stg	%r3, 248(%r15)                  # 8-byte Spill
    stg	%r13, 240(%r15)                 # 8-byte Spill
    stg	%r10, 232(%r15)                 # 8-byte Spill
    stg	%r9, 224(%r15)                  # 8-byte Spill
    stg	%r8, 216(%r15)                  # 8-byte Spill
    stg	%r4, 208(%r15)                  # 8-byte Spill
.LBB1_6:                                # %next.61
                                        # =>This Inner Loop Header: Depth=1
    stc	%r6, 0(%r11)
    mvi	7(%r11), 0
    mvhhi	5(%r11), 0
    mvhi	1(%r11), 0
    stc	%r13, 8(%r11)
    stc	%r1, 9(%r11)
    stc	%r3, 10(%r11)
    stc	%r4, 11(%r11)
    stc	%r14, 12(%r11)
    stc	%r12, 13(%r11)
    stc	%r10, 14(%r11)
    stc	%r9, 15(%r11)
    stc	%r5, 16(%r11)
    stc	%r8, 17(%r11)
    stc	%r7, 18(%r11)
    lg	%r3, 200(%r15)                  # 8-byte Reload
    stc	%r3, 19(%r11)
    lg	%r3, 192(%r15)                  # 8-byte Reload
    stc	%r3, 20(%r11)
    lg	%r3, 184(%r15)                  # 8-byte Reload
    stc	%r3, 21(%r11)
    lg	%r3, 176(%r15)                  # 8-byte Reload
    stc	%r3, 22(%r11)
    lg	%r3, 168(%r15)                  # 8-byte Reload
    stc	%r3, 23(%r11)
    lg	%r3, 160(%r15)                  # 8-byte Reload
    lgr	%r4, %r11
    lgr	%r8, %r5
    lgr	%r5, %r13
    lgr	%r9, %r0
    lgr	%r13, %r1
    lgr	%r10, %r7
    lgr	%r7, %r12
    lgr	%r12, %r14
    brasl	%r14, asmx_render@PLT
    lgr	%r14, %r12
    lgr	%r12, %r7
    lgr	%r7, %r10
    lg	%r4, 208(%r15)                  # 8-byte Reload
    lg	%r10, 232(%r15)                 # 8-byte Reload
    lg	%r3, 248(%r15)                  # 8-byte Reload
    lgr	%r5, %r8
    lg	%r8, 216(%r15)                  # 8-byte Reload
    lgr	%r1, %r13
    lg	%r13, 240(%r15)                 # 8-byte Reload
    lgr	%r0, %r9
    lg	%r9, 224(%r15)                  # 8-byte Reload
    la	%r6, 1(%r6)
    cgrjlh	%r0, %r6, .LBB1_6
# %bb.7:                                # %bb.complete
    lghi	%r2, 1
    lmg	%r6, %r15, 304(%r15)
    br	%r14
.Lfunc_end1:
    .size	packed_copy, .Lfunc_end1-packed_copy
    .cfi_endproc
                                        # -- End function
    .globl	packed_access                   # -- Begin function packed_access
    .p2align	1
    .type	packed_access,@function
packed_access:                          # @packed_access
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -184
    .cfi_def_cfa_offset 344
    lgr	%r13, %r3
    lgr	%r3, %r4
    lgr	%r4, %r5
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    cgije	%r2, 0, .LBB2_3
# %bb.1:                                # %next.104
    ltg	%r3, 352(%r15)
    lg	%r4, 344(%r15)
    lrvg	%r0, 16(%r13)
    lgrl	%r5, packed_shapes@GOT
    lrvg	%r1, 24(%r13)
    sllg	%r4, %r4, 3
    la	%r5, 48(%r4,%r5)
    jlh	.LBB2_4
# %bb.2:
    lgrl	%r4, packed_vload@GOT
    j	.LBB2_5
.LBB2_3:                                # %common.ret
    lghi	%r2, 0
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB2_4:                                # %next.104
    lgrl	%r4, packed_vstore@GOT
    lgr	%r3, %r0
    lgr	%r0, %r1
    lgr	%r1, %r6
    lgr	%r6, %r3
.LBB2_5:                                # %next.104
    stg	%r1, 168(%r15)
    stg	%r0, 160(%r15)
    mvghi	176(%r15), 0
    lgr	%r3, %r13
    brasl	%r14, asmx_expand_native_vector@PLT
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end2:
    .size	packed_access, .Lfunc_end2-packed_access
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_packed           # -- Begin function asmx_lower_x86_packed
    .p2align	1
    .type	asmx_lower_x86_packed,@function
asmx_lower_x86_packed:                  # @asmx_lower_x86_packed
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
    aghi	%r15, -248
    .cfi_def_cfa_offset 408
    lgr	%r7, %r4
    lrvg	%r10, 0(%r4)
    lgrl	%r0, packed_vzero@GOT
    lgr	%r6, %r5
    lgr	%r13, %r3
    lgr	%r11, %r2
    lgr	%r2, %r10
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB3_4
# %bb.1:                                # %bb.zero_all_upper
    lghi	%r12, 0
    cgijlh	%r6, 1, .LBB3_64
# %bb.2:                                # %next.635.preheader
    lghi	%r2, 0
    brasl	%r14, asmx_x86_packed_name@PLT
    lgrl	%r10, packed_zero_upper@GOT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 1
    lghi	%r12, 1
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 2
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 3
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 4
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 5
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 6
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 7
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 8
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 9
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 10
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 11
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 12
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 13
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 14
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 15
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r13
.LBB3_3:                                # %common.ret
    brasl	%r14, asmx_render@PLT
    j	.LBB3_64
.LBB3_4:                                # %next.167
    lghi	%r12, 0
    clgijl	%r6, 4, .LBB3_64
# %bb.5:                                # %next.171
    llc	%r9, 0(%r10)
    chi	%r9, 118
    ipm	%r0
    afi	%r0, -268435456
    lgrl	%r3, packed_operations@GOT
    risbg	%r2, %r0, 63, 191, 33
    agr	%r2, %r10
    lghi	%r4, 10
    brasl	%r14, asmx_x86_find@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.6:                                # %next.187
    llc	%r0, 8(%r2)
    cije	%r0, 0, .LBB3_25
# %bb.7:                                # %next.193
    llgfr	%r3, %r0
    chi	%r9, 118
    ipm	%r0
    afi	%r0, -268435456
    chi	%r3, 9
    ipm	%r4
    srl	%r0, 31
    lr	%r10, %r4
    afi	%r10, 1879048192
    srl	%r10, 31
    nr	%r10, %r0
    lghi	%r8, -6
    jl	.LBB3_9
# %bb.8:                                # %next.193
    lghi	%r8, -4
.LBB3_9:                                # %next.193
    agr	%r8, %r6
    clgijh	%r8, 7, .LBB3_64
# %bb.10:                               # %next.209
    la	%r0, 1(%r8)
    sllg	%r1, %r0, 3
    lrvg	%r1, 8(%r1,%r7)
    cli	0(%r1), 44
    jlh	.LBB3_64
# %bb.11:                               # %next.226
    la	%r0, 1(%r8)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    stg	%r4, 208(%r15)                  # 8-byte Spill
    stg	%r3, 240(%r15)                  # 8-byte Spill
    sllg	%r1, %r6, 3
    stg	%r1, 224(%r15)                  # 8-byte Spill
    lrvg	%r0, -8(%r1,%r7)
    llgc	%r6, 9(%r2)
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, packed_operand@PLT
    stg	%r2, 232(%r15)                  # 8-byte Spill
    cgije	%r2, 0, .LBB3_64
# %bb.12:                               # %next.240
    stg	%r6, 200(%r15)                  # 8-byte Spill
    llgc	%r6, 64(%r13)
    lg	%r1, 240(%r15)                  # 8-byte Reload
    cije	%r9, 118, .LBB3_14
# %bb.13:                               # %next.240
    risbg	%r0, %r6, 63, 191, 0
    jlh	.LBB3_64
.LBB3_14:                               # %next.249
    la	%r4, 8(%r7)
    cgije	%r8, 0, .LBB3_45
# %bb.15:
    lgrl	%r14, packed_memory_input@GOT
.LBB3_16:                               # %bb.second_operand
    lgr	%r2, %r14
    cije	%r1, 9, .LBB3_18
# %bb.17:                               # %bb.second_operand
    lg	%r2, 232(%r15)                  # 8-byte Reload
.LBB3_18:                               # %bb.second_operand
    cije	%r10, 0, .LBB3_22
# %bb.19:                               # %next.274
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lrvg	%r1, -16(%r2,%r7)
    cli	0(%r1), 44
    jlh	.LBB3_64
# %bb.20:                               # %next.287
    la	%r1, 8(%r7)
    stg	%r1, 192(%r15)                  # 8-byte Spill
    lgr	%r10, %r14
    lrvg	%r2, -24(%r2,%r7)
    lgr	%r3, %r13
    brasl	%r14, packed_operand@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.21:                               # %next.299
    llc	%r0, 64(%r13)
    lg	%r1, 240(%r15)                  # 8-byte Reload
    lgr	%r14, %r10
    lg	%r4, 192(%r15)                  # 8-byte Reload
    crjlh	%r0, %r6, .LBB3_64
.LBB3_22:                               # %bb.arithmetic
    stg	%r6, 184(%r15)                  # 8-byte Spill
    cijlh	%r1, 5, .LBB3_47
# %bb.23:                               # %bb.arithmetic
    cgrjlh	%r2, %r14, .LBB3_47
# %bb.24:                               # %bb.zero_vector
    lghi	%r5, 0
    lgr	%r2, %r11
    lgr	%r3, %r13
    lg	%r7, 232(%r15)                  # 8-byte Reload
    lgr	%r4, %r7
    j	.LBB3_33
.LBB3_25:                               # %bb.move
    cgijlh	%r6, 4, .LBB3_34
# %bb.26:                               # %bb.move_register
    lrvg	%r1, 16(%r7)
    cli	0(%r1), 44
    jlh	.LBB3_64
# %bb.27:                               # %next.544
    lrvg	%r2, 8(%r7)
    lgr	%r3, %r13
    brasl	%r14, packed_operand@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.28:                               # %next.553
    lgr	%r10, %r2
    lrvg	%r2, 24(%r7)
    llgc	%r0, 64(%r13)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lgr	%r3, %r13
    brasl	%r14, packed_operand@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.29:                               # %next.564
    lgr	%r7, %r2
    llc	%r0, 64(%r13)
    lg	%r2, 184(%r15)                  # 8-byte Reload
    cr	%r0, %r2
    ipm	%r0
    afi	%r0, 1879048192
    lghi	%r1, 0
    cije	%r9, 118, .LBB3_31
# %bb.30:                               # %next.564
    risbg	%r1, %r2, 63, 191, 0
.LBB3_31:                               # %next.564
    rosbg	%r1, %r0, 63, 63, 33
    cgijlh	%r1, 0, .LBB3_64
# %bb.32:                               # %next.579
    lghi	%r5, 2
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r10
    brasl	%r14, asmx_x86_sync_low@PLT
    lgr	%r3, %r13
    lgr	%r4, %r7
    lgr	%r5, %r10
    lg	%r6, 184(%r15)                  # 8-byte Reload
.LBB3_33:                               # %bb.updated
    brasl	%r14, packed_copy@PLT
    j	.LBB3_61
.LBB3_34:                               # %next.438
    lgr	%r0, %r6
    aghi	%r0, -12
    lghi	%r1, -6
    clgrjl	%r0, %r1, .LBB3_64
# %bb.35:                               # %next.444
    lrvg	%r2, 8(%r7)
    lgr	%r3, %r13
    brasl	%r14, packed_operand@PLT
    ltgr	%r10, %r2
    je	.LBB3_41
# %bb.36:                               # %bb.store
    lrvg	%r1, 16(%r7)
    cli	0(%r1), 44
    jlh	.LBB3_64
# %bb.37:                               # %bb.memory.thread
    llgc	%r0, 64(%r13)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    cije	%r9, 118, .LBB3_39
# %bb.38:                               # %bb.memory.thread
    lg	%r0, 184(%r15)                  # 8-byte Reload
    risbg	%r0, %r0, 63, 191, 0
    jlh	.LBB3_64
.LBB3_39:                               # %next.509
    la	%r8, 24(%r7)
    lghi	%r5, 2
    aghi	%r6, -3
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r10
    brasl	%r14, asmx_x86_sync_low@PLT
    lghi	%r12, 1
    lgr	%r7, %r10
.LBB3_40:                               # %bb.transferred
    stg	%r12, 168(%r15)
    mvc	160(8,%r15), 184(%r15)          # 8-byte Folded Reload
    lgr	%r3, %r13
    lgr	%r4, %r8
    lgr	%r5, %r6
    lgr	%r6, %r7
    brasl	%r14, packed_access@PLT
    cghi	%r2, 0
    ipm	%r0
    afi	%r0, 1879048192
    risbg	%r12, %r0, 63, 191, 33
    cgije	%r10, 0, .LBB3_60
    j	.LBB3_64
.LBB3_41:                               # %next.453
    la	%r8, 8(%r7)
    aghi	%r6, -3
    sllg	%r1, %r6, 3
    lrvg	%r2, 0(%r1,%r8)
    cli	0(%r2), 44
    jlh	.LBB3_64
# %bb.42:                               # %next.468
    lrvg	%r2, 16(%r1,%r7)
    lgr	%r3, %r13
    brasl	%r14, packed_operand@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.43:                               # %bb.memory
    lgr	%r7, %r2
    llgc	%r0, 64(%r13)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    cije	%r9, 118, .LBB3_54
# %bb.44:                               # %bb.memory
    risbg	%r0, %r0, 63, 191, 0
    lgr	%r2, %r11
    jlh	.LBB3_64
    j	.LBB3_40
.LBB3_45:                               # %next.252
    lrvg	%r2, 0(%r4)
    lgr	%r3, %r13
    brasl	%r14, packed_operand@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.46:                               # %next.261
    lgr	%r14, %r2
    llc	%r0, 64(%r13)
    lg	%r1, 240(%r15)                  # 8-byte Reload
    la	%r4, 8(%r7)
    crje	%r0, %r6, .LBB3_16
    j	.LBB3_64
.LBB3_47:                               # %next.316
    chi	%r1, 6
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    chi	%r1, 15
    ipm	%r1
    afi	%r1, -268435456
    rosbg	%r0, %r1, 63, 63, 33
    lgr	%r7, %r14
    lgr	%r10, %r2
    cijlh	%r0, 0, .LBB3_49
# %bb.48:                               # %next.316
    lgr	%r7, %r2
    lgr	%r10, %r14
.LBB3_49:                               # %next.316
    lg	%r5, 216(%r15)                  # 8-byte Reload
    cgije	%r8, 0, .LBB3_53
# %bb.50:                               # %next.351
    stg	%r6, 160(%r15)
    mvghi	168(%r15), 0
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r6, %r14
    brasl	%r14, packed_access@PLT
    cgije	%r2, 0, .LBB3_64
# %bb.51:                               # %next.369
    lgr	%r8, %r10
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    lg	%r0, 240(%r15)                  # 8-byte Reload
    la	%r2, 0(%r2,%r11)
    cijlh	%r0, 9, .LBB3_55
# %bb.52:
    lg	%r10, 200(%r15)                 # 8-byte Reload
    j	.LBB3_59
.LBB3_53:                               # %bb.join_first
    lgr	%r8, %r10
    lghi	%r5, 2
    lgr	%r6, %r2
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r7
    lgr	%r10, %r14
    brasl	%r14, asmx_x86_sync_low@PLT
    cgr	%r6, %r10
    lg	%r10, 200(%r15)                 # 8-byte Reload
    jlh	.LBB3_57
    j	.LBB3_59
.LBB3_54:
    lgr	%r2, %r11
    j	.LBB3_40
.LBB3_55:                               # %next.377
    lg	%r10, 200(%r15)                 # 8-byte Reload
    cije	%r0, 6, .LBB3_57
# %bb.56:                               # %next.377
    cijlh	%r0, 15, .LBB3_65
.LBB3_57:                               # %bb.join_second
    lghi	%r5, 2
    lgr	%r3, %r13
    lgr	%r4, %r8
.LBB3_58:                               # %bb.expanded
    brasl	%r14, asmx_x86_sync_low@PLT
.LBB3_59:                               # %bb.expanded
    lg	%r0, 208(%r15)                  # 8-byte Reload
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    lg	%r4, 240(%r15)                  # 8-byte Reload
    mghi	%r4, 12
    sllg	%r5, %r10, 4
    larl	%r1, packed_shapes@GOT
    ag	%r5, 0(%r1)
    larl	%r1, packed_portable@GOT
    ag	%r4, 0(%r1)
    lg	%r1, 184(%r15)                  # 8-byte Reload
    sllg	%r1, %r1, 3
    agr	%r5, %r1
    stg	%r0, 176(%r15)
    stg	%r8, 168(%r15)
    stg	%r7, 160(%r15)
    lgr	%r3, %r13
    lg	%r7, 232(%r15)                  # 8-byte Reload
    lgr	%r6, %r7
    brasl	%r14, asmx_expand_native_vector@PLT
.LBB3_60:                               # %bb.transferred
    cgije	%r2, 0, .LBB3_64
.LBB3_61:                               # %bb.updated
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    la	%r2, 0(%r2,%r11)
    lghi	%r5, 3
    lgr	%r3, %r13
    lgr	%r4, %r7
    brasl	%r14, asmx_x86_sync_low@PLT
    lghi	%r12, 1
    cijlh	%r9, 118, .LBB3_64
# %bb.62:                               # %bb.updated
    cghsi	184(%r15), 0                    # 8-byte Folded Reload
    jlh	.LBB3_64
# %bb.63:                               # %next.616
    lgrl	%r3, packed_zero_upper@GOT
    lgr	%r4, %r13
    lgr	%r5, %r7
    j	.LBB3_3
.LBB3_64:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 296(%r15)
    br	%r14
.LBB3_65:                               # %next.379
    lghi	%r5, 2
    lgr	%r3, %r13
    lgr	%r4, %r7
    j	.LBB3_58
.Lfunc_end3:
    .size	asmx_lower_x86_packed, .Lfunc_end3-asmx_lower_x86_packed
    .cfi_endproc
                                        # -- End function
    .type	packed_operations,@object       # @packed_operations
    .section	.rodata,"a",@progbits
    .globl	packed_operations
packed_operations:
    .asciz	"movdqa\000\000\000\003movdqu\000\000\000\003movaps\000\000\000\003movups\000\000\000\003movapd\000\000\000\003movupd\000\000\000\003paddb\000\000\000\001\000paddw\000\000\000\001\001paddd\000\000\000\001\002paddq\000\000\000\001\003psubb\000\000\000\002\000psubw\000\000\000\002\001psubd\000\000\000\002\002psubq\000\000\000\002\003pand\000\000\000\000\003\003por\000\000\000\000\000\004\003pxor\000\000\000\000\005\003pandn\000\000\000\006\003andps\000\000\000\003\003orps\000\000\000\000\004\003xorps\000\000\000\005\003andnps\000\000\006\003andpd\000\000\000\003\003orpd\000\000\000\000\004\003xorpd\000\000\000\005\003andnpd\000\000\006\003addps\000\000\000\001\004addpd\000\000\000\001\005subps\000\000\000\002\004subpd\000\000\000\002\005mulps\000\000\000\007\004mulpd\000\000\000\007\005divps\000\000\000\b\004divpd\000\000\000\b\005sqrtps\000\000\t\004sqrtpd\000\000\t\005paddusb\000\n\000paddusw\000\n\001psubusb\000\013\000psubusw\000\013\001paddsb\000\000\f\000paddsw\000\000\f\001psubsb\000\000\r\000psubsw\000\000\r\001pcmpeqb\000\016\000pcmpeqw\000\016\001pcmpeqd\000\016\002pcmpeqq\000\016\003pcmpgtb\000\017\000pcmpgtw\000\017\001pcmpgtd\000\017\002pcmpgtq\000\017\003pmullw\000\000\007\001pmulld\000\000\007\002"
    .size	packed_operations, 541

    .type	packed_portable,@object         # @packed_portable
    .globl	packed_portable
packed_portable:
    .asciz	"vmov\000\000\000\000\000\000\000\000vadd\000\000\000\000\000\000\000\000vsub\000\000\000\000\000\000\000\000vand\000\000\000\000\000\000\000\000vor\000\000\000\000\000\000\000\000\000vxor\000\000\000\000\000\000\000\000vandn\000\000\000\000\000\000\000vmul\000\000\000\000\000\000\000\000vdiv\000\000\000\000\000\000\000\000vsqrt\000\000\000\000\000\000\000vuadd_sat\000\000\000vusub_sat\000\000\000vsadd_sat\000\000\000vssub_sat\000\000\000vcmpeq\000\000\000\000\000\000vcmplt\000\000\000\000\000"
    .size	packed_portable, 192

    .type	packed_shapes,@object           # @packed_shapes
    .globl	packed_shapes
packed_shapes:
    .asciz	"i8x16\000\000\000i8x32\000\000\000i16x8\000\000\000i16x16\000\000i32x4\000\000\000i32x8\000\000\000i64x2\000\000\000i64x4\000\000\000f32x4\000\000\000f32x8\000\000\000f64x2\000\000\000f64x4\000\000"
    .size	packed_shapes, 96

    .type	packed_vzero,@object            # @packed_vzero
    .globl	packed_vzero
packed_vzero:
    .asciz	"vzeroupper"
    .size	packed_vzero, 11

    .type	packed_vload,@object            # @packed_vload
    .globl	packed_vload
packed_vload:
    .asciz	"vload"
    .size	packed_vload, 6

    .type	packed_vstore,@object           # @packed_vstore
    .globl	packed_vstore
packed_vstore:
    .asciz	"vstore"
    .size	packed_vstore, 7

    .type	packed_memory_input,@object     # @packed_memory_input
    .globl	packed_memory_input
packed_memory_input:
    .asciz	"sse_packed_mem"
    .size	packed_memory_input, 15

    .type	packed_copy_word,@object        # @packed_copy_word
    .globl	packed_copy_word
packed_copy_word:
    .asciz	"    mov __asmx_v_#b_#0, __asmx_v_#c_#0\n"
    .size	packed_copy_word, 40

    .type	packed_zero_word,@object        # @packed_zero_word
    .globl	packed_zero_word
packed_zero_word:
    .asciz	"    mov __asmx_v_#s_#0, 0\n"
    .size	packed_zero_word, 27

    .type	packed_zero_upper,@object       # @packed_zero_upper
    .globl	packed_zero_upper
packed_zero_upper:
    .asciz	"    mov __asmx_v_#s_2, 0\n    mov __asmx_v_#s_3, 0\n"
    .size	packed_zero_upper, 51

    .section	".note.GNU-stack","",@progbits
