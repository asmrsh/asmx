    .file	"<stdin>"
    .text
    .globl	floating_record                 # -- Begin function floating_record
    .p2align	1
    .type	floating_record,@function
floating_record:                        # @floating_record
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
    lgrl	%r8, floating_operations@GOT
    lgrl	%r11, floating_suffix32@GOT
    lgrl	%r10, floating_suffix64@GOT
    stg	%r3, 160(%r15)                  # 8-byte Spill
    lgr	%r9, %r2
    lghi	%r6, 0
    j	.LBB0_2
.LBB0_1:                                # %bb.advance
                                        #   in Loop: Header=BB0_2 Depth=1
    cli	6(%r13), 0
    la	%r8, 6(%r13)
    la	%r6, 1(%r6)
    je	.LBB0_6
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    lgr	%r7, %r2
    la	%r12, 1(%r2,%r8)
    la	%r13, 0(%r2,%r8)
    lgr	%r2, %r12
    brasl	%r14, strlen@PLT
    la	%r13, 1(%r2,%r13)
    lgr	%r2, %r9
    lgr	%r3, %r8
    lgr	%r4, %r7
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB0_1
# %bb.3:                                # %next.31
                                        #   in Loop: Header=BB0_2 Depth=1
    agr	%r7, %r9
    lgr	%r2, %r7
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_7
# %bb.4:                                # %next.42
                                        #   in Loop: Header=BB0_2 Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_1
# %bb.5:
    lghi	%r0, 5
    j	.LBB0_8
.LBB0_6:
    lghi	%r2, 0
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB0_7:
    lghi	%r0, 4
.LBB0_8:                                # %bb.matched
    llc	%r1, 5(%r13)
    cije	%r1, 0, .LBB0_11
# %bb.9:                                # %bb.matched
    llgfr	%r1, %r1
    lghi	%r2, 0
    cgrje	%r0, %r1, .LBB0_11
# %bb.10:                               # %common.ret
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB0_11:                               # %bb.write
    la	%r2, 1(%r13)
    lr	%r1, %r12
    srl	%r1, 8
    lr	%r3, %r12
    srl	%r3, 16
    srlg	%r4, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r13, %r12, 56
    lg	%r11, 160(%r15)                 # 8-byte Reload
    stc	%r12, 0(%r11)
    srl	%r12, 24
    stc	%r13, 7(%r11)
    stc	%r14, 6(%r11)
    stc	%r5, 5(%r11)
    stc	%r4, 4(%r11)
    stc	%r12, 3(%r11)
    stc	%r3, 2(%r11)
    stc	%r1, 1(%r11)
    stc	%r0, 8(%r11)
    mvi	15(%r11), 0
    mvhhi	13(%r11), 0
    mvhi	9(%r11), 0
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r3, %r6, 32
    srlg	%r4, %r6, 40
    srlg	%r5, %r6, 48
    srlg	%r14, %r6, 56
    stc	%r6, 16(%r11)
    srl	%r6, 24
    stc	%r14, 23(%r11)
    stc	%r5, 22(%r11)
    stc	%r4, 21(%r11)
    stc	%r3, 20(%r11)
    stc	%r6, 19(%r11)
    stc	%r1, 18(%r11)
    stc	%r0, 17(%r11)
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.Lfunc_end0:
    .size	floating_record, .Lfunc_end0-floating_record
    .cfi_endproc
                                        # -- End function
    .globl	floating_type                   # -- Begin function floating_type
    .p2align	1
    .type	floating_type,@function
floating_type:                          # @floating_type
# %bb.0:                                # %entry
    cgije	%r2, 0, .LBB1_2
# %bb.1:                                # %entry
    lgr	%r3, %r2
.LBB1_2:                                # %entry
    lgr	%r2, %r3
    br	%r14
.Lfunc_end1:
    .size	floating_type, .Lfunc_end1-floating_type
                                        # -- End function
    .globl	floating_suffix                 # -- Begin function floating_suffix
    .p2align	1
    .type	floating_suffix,@function
floating_suffix:                        # @floating_suffix
# %bb.0:                                # %entry
    cgijlh	%r2, 4, .LBB2_2
# %bb.1:
    lgrl	%r2, floating_ir32@GOT
    br	%r14
.LBB2_2:                                # %entry
    lgrl	%r2, floating_ir64@GOT
    br	%r14
.Lfunc_end2:
    .size	floating_suffix, .Lfunc_end2-floating_suffix
                                        # -- End function
    .globl	asmx_emit_float                 # -- Begin function asmx_emit_float
    .p2align	1
    .type	asmx_emit_float,@function
asmx_emit_float:                        # @asmx_emit_float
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
    aghi	%r15, -384
    .cfi_def_cfa_offset 544
    lgr	%r10, %r2
    lrvg	%r2, 0(%r2)
    stg	%r6, 376(%r15)                  # 8-byte Spill
    lgr	%r9, %r5
    lgr	%r13, %r4
    lgr	%r11, %r3
    la	%r3, 64(%r5)
    brasl	%r14, floating_record@PLT
    cgije	%r2, 0, .LBB3_14
# %bb.1:                                # %next.116
    llgc	%r7, 2(%r2)
    sllg	%r1, %r7, 1
    la	%r0, 2(%r1)
    lhi	%r12, 1
    cgrjlh	%r11, %r0, .LBB3_37
# %bb.2:                                # %next.139
    llgc	%r0, 73(%r9)
    llgc	%r4, 72(%r9)
    llgc	%r1, 74(%r9)
    sllg	%r0, %r0, 8
    llgc	%r3, 75(%r9)
    stg	%r4, 328(%r15)                  # 8-byte Spill
    ogr	%r0, %r4
    sllg	%r1, %r1, 16
    llgc	%r4, 76(%r9)
    rosbg	%r1, %r3, 0, 39, 24
    llgc	%r3, 77(%r9)
    ogr	%r1, %r0
    sllg	%r4, %r4, 32
    llgc	%r0, 78(%r9)
    rosbg	%r4, %r3, 0, 23, 40
    lgb	%r3, 79(%r9)
    lr	%r4, %r1
    sllg	%r5, %r0, 48
    llc	%r1, 0(%r2)
    rosbg	%r5, %r3, 0, 7, 56
    llc	%r0, 1(%r2)
    ogr	%r5, %r4
    stg	%r5, 368(%r15)                  # 8-byte Spill
    cije	%r1, 0, .LBB3_4
# %bb.3:                                # %next.139
    llgfr	%r1, %r1
    stg	%r1, 368(%r15)                  # 8-byte Spill
.LBB3_4:                                # %next.139
    stg	%r10, 344(%r15)                 # 8-byte Spill
    stg	%r5, 176(%r15)                  # 8-byte Spill
    stg	%r5, 352(%r15)                  # 8-byte Spill
    cije	%r0, 0, .LBB3_6
# %bb.5:                                # %next.139
    llgfr	%r0, %r0
    stg	%r0, 352(%r15)                  # 8-byte Spill
.LBB3_6:                                # %next.139
    lb	%r0, 71(%r9)
    st	%r0, 240(%r15)                  # 4-byte Spill
    lb	%r0, 70(%r9)
    st	%r0, 232(%r15)                  # 4-byte Spill
    lb	%r0, 69(%r9)
    st	%r0, 224(%r15)                  # 4-byte Spill
    lb	%r0, 68(%r9)
    st	%r0, 200(%r15)                  # 4-byte Spill
    lb	%r0, 67(%r9)
    st	%r0, 192(%r15)                  # 4-byte Spill
    lb	%r0, 66(%r9)
    st	%r0, 188(%r15)                  # 4-byte Spill
    lb	%r0, 65(%r9)
    st	%r0, 216(%r15)                  # 4-byte Spill
    lb	%r0, 64(%r9)
    st	%r0, 208(%r15)                  # 4-byte Spill
    llgc	%r0, 80(%r9)
    stg	%r0, 320(%r15)                  # 8-byte Spill
    lb	%r0, 3(%r2)
    st	%r0, 172(%r15)                  # 4-byte Spill
    la	%r0, 96(%r9)
    stg	%r0, 336(%r15)                  # 8-byte Spill
    lg	%r2, 368(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_llvm_type@PLT
    stg	%r2, 360(%r15)                  # 8-byte Spill
    la	%r11, 96(%r9)
    cije	%r7, 0, .LBB3_11
# %bb.7:                                # %next.158.preheader
    la	%r8, 32(%r9)
    lg	%r1, 344(%r15)                  # 8-byte Reload
    la	%r12, 16(%r1)
    lgr	%r10, %r7
    la	%r11, 96(%r9)
.LBB3_8:                                # %next.158
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r1, 0(%r12)
    cli	0(%r1), 44
    jlh	.LBB3_15
# %bb.9:                                # %next.171
                                        #   in Loop: Header=BB3_8 Depth=1
    lrvg	%r2, 8(%r12)
    lgr	%r3, %r9
    lgr	%r4, %r13
    lg	%r5, 376(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB3_15
# %bb.10:                               # %next.184
                                        #   in Loop: Header=BB3_8 Depth=1
    lb	%r0, 20(%r13)
    lb	%r1, 21(%r13)
    lrv	%r4, 16(%r13)
    risbg	%r5, %r0, 24, 159, 32
    llgc	%r2, 22(%r13)
    lgb	%r3, 23(%r13)
    rosbg	%r5, %r1, 16, 23, 40
    lr	%r5, %r4
    sllg	%r6, %r2, 48
    rosbg	%r6, %r3, 0, 7, 56
    ogr	%r6, %r5
    la	%r4, 1(%r6)
    srlg	%r5, %r4, 56
    stc	%r5, 23(%r13)
    srlg	%r5, %r4, 48
    stc	%r5, 22(%r13)
    srlg	%r5, %r4, 40
    stc	%r5, 21(%r13)
    srlg	%r5, %r4, 32
    stc	%r5, 20(%r13)
    l	%r5, 16(%r13)
    stc	%r4, 16(%r13)
    srl	%r4, 24
    stc	%r4, 19(%r13)
    la	%r4, 1(%r6)
    srl	%r4, 16
    stc	%r4, 18(%r13)
    la	%r4, 1(%r6)
    srl	%r4, 8
    stc	%r4, 17(%r13)
    stc	%r3, 7(%r8)
    stc	%r2, 6(%r8)
    stc	%r1, 5(%r8)
    stc	%r0, 4(%r8)
    st	%r5, 0(%r8)
    la	%r3, 64(%r9)
    mvghi	160(%r15), 1
    lgr	%r2, %r11
    lg	%r4, 368(%r15)                  # 8-byte Reload
    lgr	%r5, %r9
    brasl	%r14, asmx_render_cast@PLT
    lgr	%r11, %r2
    la	%r8, 8(%r8)
    la	%r12, 16(%r12)
    brctg	%r10, .LBB3_8
.LBB3_11:                               # %bb.instruction
    lb	%r5, 16(%r13)
    lb	%r6, 17(%r13)
    lb	%r12, 18(%r13)
    lb	%r14, 19(%r13)
    llgcr	%r1, %r5
    rosbg	%r1, %r6, 48, 55, 8
    llgc	%r0, 20(%r13)
    rosbg	%r1, %r14, 32, 39, 24
    rosbg	%r1, %r12, 40, 47, 16
    llgc	%r2, 21(%r13)
    sllg	%r0, %r0, 32
    llgc	%r3, 22(%r13)
    lgb	%r4, 23(%r13)
    rosbg	%r0, %r2, 0, 23, 40
    lr	%r0, %r1
    sllg	%r10, %r3, 48
    rosbg	%r10, %r4, 0, 7, 56
    ogr	%r10, %r0
    la	%r1, 1(%r10)
    la	%r2, 1(%r10)
    srl	%r2, 8
    srlg	%r3, %r1, 56
    stc	%r3, 23(%r13)
    srlg	%r3, %r1, 48
    stc	%r3, 22(%r13)
    srlg	%r3, %r1, 40
    stc	%r3, 21(%r13)
    srlg	%r3, %r1, 32
    stc	%r3, 20(%r13)
    la	%r3, 1(%r10)
    srl	%r3, 16
    stc	%r1, 16(%r13)
    srl	%r1, 24
    stc	%r1, 19(%r13)
    stc	%r3, 18(%r13)
    stc	%r2, 17(%r13)
    srlg	%r2, %r0, 32
    srlg	%r3, %r0, 40
    srlg	%r4, %r10, 48
    srlg	%r0, %r10, 56
    la	%r1, 64(%r9)
    stg	%r0, 280(%r15)                  # 8-byte Spill
    stc	%r0, 7(%r1)
    stg	%r4, 256(%r15)                  # 8-byte Spill
    stc	%r4, 6(%r1)
    stg	%r3, 264(%r15)                  # 8-byte Spill
    stc	%r3, 5(%r1)
    stg	%r2, 272(%r15)                  # 8-byte Spill
    stc	%r2, 4(%r1)
    stg	%r14, 296(%r15)                 # 8-byte Spill
    stc	%r14, 3(%r1)
    stg	%r12, 288(%r15)                 # 8-byte Spill
    stc	%r12, 2(%r1)
    stc	%r6, 1(%r1)
    llc	%r0, 175(%r15)                  # 4-byte Folded Reload
    st	%r0, 172(%r15)                  # 4-byte Spill
    stg	%r5, 312(%r15)                  # 8-byte Spill
    stc	%r5, 0(%r1)
    stg	%r10, 248(%r15)                 # 8-byte Spill
    cijlh	%r0, 2, .LBB3_16
# %bb.12:                               # %bb.call_intrinsic
    lg	%r1, 544(%r15)
    lg	%r0, 320(%r15)                  # 8-byte Reload
    sllg	%r0, %r0, 1
    llgc	%r2, 4(%r1)
    lg	%r14, 328(%r15)                 # 8-byte Reload
    agr	%r14, %r0
    lghi	%r3, 1
    lrv	%r4, 0(%r1)
    sllg	%r0, %r2, 32
    llgc	%r2, 5(%r1)
    llgc	%r5, 6(%r1)
    sllg	%r3, %r3, 60(%r14)
    lr	%r0, %r4
    lgb	%r4, 7(%r1)
    rosbg	%r0, %r2, 0, 23, 40
    rosbg	%r3, %r5, 0, 15, 48
    srlg	%r2, %r3, 48
    rosbg	%r3, %r4, 0, 7, 56
    ogr	%r0, %r3
    lr	%r4, %r0
    srl	%r4, 8
    lr	%r5, %r0
    srl	%r5, 16
    srlg	%r14, %r0, 32
    srlg	%r12, %r0, 40
    srlg	%r3, %r3, 56
    stc	%r2, 6(%r1)
    stc	%r3, 7(%r1)
    stc	%r0, 0(%r1)
    srl	%r0, 24
    stc	%r12, 5(%r1)
    stc	%r14, 4(%r1)
    stc	%r0, 3(%r1)
    stc	%r5, 2(%r1)
    stc	%r4, 1(%r1)
    lg	%r2, 352(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_llvm_type@PLT
    cghsi	176(%r15), 4                    # 8-byte Folded Reload
    jlh	.LBB3_17
# %bb.13:
    lgrl	%r0, floating_ir32@GOT
    j	.LBB3_18
.LBB3_14:
    lhi	%r12, 2
    j	.LBB3_37
.LBB3_15:
    lhi	%r12, 1
    j	.LBB3_37
.LBB3_16:                               # %next.225
    la	%r1, 80(%r9)
    l	%r0, 208(%r15)                  # 4-byte Reload
    stc	%r0, 72(%r9)
    l	%r0, 216(%r15)                  # 4-byte Reload
    stc	%r0, 73(%r9)
    l	%r0, 188(%r15)                  # 4-byte Reload
    stc	%r0, 74(%r9)
    l	%r0, 192(%r15)                  # 4-byte Reload
    stc	%r0, 75(%r9)
    l	%r0, 200(%r15)                  # 4-byte Reload
    stc	%r0, 76(%r9)
    lgrl	%r3, floating_ir_plain@GOT
    l	%r0, 224(%r15)                  # 4-byte Reload
    stc	%r0, 77(%r9)
    l	%r0, 232(%r15)                  # 4-byte Reload
    stc	%r0, 78(%r9)
    l	%r0, 240(%r15)                  # 4-byte Reload
    stc	%r0, 79(%r9)
    lg	%r0, 360(%r15)                  # 8-byte Reload
    j	.LBB3_19
.LBB3_17:                               # %bb.call_intrinsic
    lgrl	%r0, floating_ir64@GOT
.LBB3_18:                               # %bb.call_intrinsic
    lr	%r1, %r2
    srl	%r1, 8
    lr	%r3, %r2
    srl	%r3, 16
    srlg	%r4, %r2, 32
    srlg	%r5, %r2, 40
    srlg	%r14, %r2, 48
    srlg	%r12, %r2, 56
    stc	%r2, 72(%r9)
    srl	%r2, 24
    stc	%r12, 79(%r9)
    stc	%r14, 78(%r9)
    stc	%r5, 77(%r9)
    stc	%r4, 76(%r9)
    stc	%r2, 75(%r9)
    stc	%r3, 74(%r9)
    stc	%r1, 73(%r9)
    l	%r1, 240(%r15)                  # 4-byte Reload
    stc	%r1, 87(%r9)
    l	%r1, 232(%r15)                  # 4-byte Reload
    stc	%r1, 86(%r9)
    l	%r1, 224(%r15)                  # 4-byte Reload
    stc	%r1, 85(%r9)
    l	%r1, 200(%r15)                  # 4-byte Reload
    stc	%r1, 84(%r9)
    l	%r1, 192(%r15)                  # 4-byte Reload
    stc	%r1, 83(%r9)
    l	%r1, 188(%r15)                  # 4-byte Reload
    stc	%r1, 82(%r9)
    lgrl	%r3, floating_ir_call@GOT
    l	%r1, 216(%r15)                  # 4-byte Reload
    stc	%r1, 81(%r9)
    l	%r1, 208(%r15)                  # 4-byte Reload
    stc	%r1, 80(%r9)
    la	%r1, 88(%r9)
.LBB3_19:                               # %bb.parameters
    lr	%r2, %r0
    srl	%r2, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r12, %r0, 48
    srlg	%r10, %r0, 56
    stc	%r0, 0(%r1)
    srl	%r0, 24
    stc	%r10, 7(%r1)
    stc	%r12, 6(%r1)
    stc	%r14, 5(%r1)
    stc	%r5, 4(%r1)
    stc	%r0, 3(%r1)
    stc	%r4, 2(%r1)
    la	%r4, 64(%r9)
    lghi	%r5, 0
    stc	%r2, 1(%r1)
    lgr	%r2, %r11
    brasl	%r14, asmx_render@PLT
    stg	%r6, 304(%r15)                  # 8-byte Spill
    cije	%r7, 0, .LBB3_26
# %bb.20:                               # %bb.parameter_value.peel
    lg	%r0, 360(%r15)                  # 8-byte Reload
    srlg	%r8, %r0, 8
    srlg	%r12, %r0, 16
    srlg	%r10, %r0, 24
    srlg	%r11, %r0, 32
    srlg	%r1, %r0, 40
    srlg	%r5, %r0, 48
    chsi	172(%r15), 2                    # 4-byte Folded Reload
    srlg	%r4, %r0, 56
    jlh	.LBB3_22
# %bb.21:
    lgrl	%r3, floating_ir_parameter@GOT
    j	.LBB3_23
.LBB3_22:                               # %bb.parameter_value.peel
    lgrl	%r3, floating_ir_operand@GOT
.LBB3_23:                               # %bb.parameter_value.peel
    mvc	64(8,%r9), 32(%r9)
    stc	%r0, 72(%r9)
    stg	%r4, 200(%r15)                  # 8-byte Spill
    stc	%r4, 79(%r9)
    stg	%r5, 208(%r15)                  # 8-byte Spill
    stc	%r5, 78(%r9)
    stg	%r1, 216(%r15)                  # 8-byte Spill
    stc	%r1, 77(%r9)
    stc	%r11, 76(%r9)
    stc	%r10, 75(%r9)
    stc	%r12, 74(%r9)
    la	%r4, 64(%r9)
    lghi	%r5, 0
    stc	%r8, 73(%r9)
    stg	%r3, 192(%r15)                  # 8-byte Spill
    brasl	%r14, asmx_render@PLT
    cije	%r7, 1, .LBB3_26
# %bb.24:                               # %bb.parameter_value.preheader
    la	%r6, 40(%r9)
    aghi	%r7, -1
    stg	%r12, 368(%r15)                 # 8-byte Spill
    stg	%r10, 240(%r15)                 # 8-byte Spill
    stg	%r11, 232(%r15)                 # 8-byte Spill
    stg	%r8, 224(%r15)                  # 8-byte Spill
    lg	%r11, 216(%r15)                 # 8-byte Reload
    lg	%r10, 208(%r15)                 # 8-byte Reload
    lg	%r8, 200(%r15)                  # 8-byte Reload
    lg	%r12, 192(%r15)                 # 8-byte Reload
.LBB3_25:                               # %bb.parameter_value
                                        # =>This Inner Loop Header: Depth=1
    la	%r4, 64(%r9)
    lghi	%r5, 0
    lgrl	%r3, floating_ir_comma@GOT
    brasl	%r14, asmx_render@PLT
    lg	%r0, 0(%r6)
    stg	%r0, 64(%r9)
    lg	%r0, 360(%r15)                  # 8-byte Reload
    stc	%r0, 72(%r9)
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stc	%r0, 73(%r9)
    lg	%r0, 368(%r15)                  # 8-byte Reload
    stc	%r0, 74(%r9)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stc	%r0, 75(%r9)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stc	%r0, 76(%r9)
    stc	%r11, 77(%r9)
    stc	%r10, 78(%r9)
    la	%r4, 64(%r9)
    lghi	%r5, 0
    stc	%r8, 79(%r9)
    lgr	%r3, %r12
    brasl	%r14, asmx_render@PLT
    la	%r6, 8(%r6)
    brctg	%r7, .LBB3_25
.LBB3_26:                               # %bb.close
    l	%r0, 172(%r15)                  # 4-byte Reload
    cijlh	%r0, 1, .LBB3_28
# %bb.27:                               # %next.334
    lgr	%r11, %r2
    lg	%r7, 352(%r15)                  # 8-byte Reload
    lgr	%r2, %r7
    brasl	%r14, asmx_llvm_type@PLT
    lgrl	%r3, floating_ir_conversion@GOT
    la	%r4, 64(%r9)
    lgr	%r5, %r2
    lgr	%r2, %r11
    brasl	%r14, asmx_render@PLT
    lhi	%r12, 1
    la	%r10, 64(%r9)
    lg	%r8, 344(%r15)                  # 8-byte Reload
    lg	%r11, 312(%r15)                 # 8-byte Reload
    lg	%r6, 304(%r15)                  # 8-byte Reload
    j	.LBB3_32
.LBB3_28:                               # %bb.complete
    lhi	%r12, 1
    la	%r10, 64(%r9)
    lg	%r8, 344(%r15)                  # 8-byte Reload
    lg	%r7, 352(%r15)                  # 8-byte Reload
    lg	%r6, 304(%r15)                  # 8-byte Reload
    cijlh	%r0, 2, .LBB3_30
# %bb.29:
    lgrl	%r3, floating_ir_close@GOT
    j	.LBB3_31
.LBB3_30:                               # %bb.complete
    lgrl	%r3, floating_ir_nl@GOT
.LBB3_31:                               # %bb.complete
    lg	%r11, 312(%r15)                 # 8-byte Reload
    la	%r4, 64(%r9)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
.LBB3_32:                               # %bb.result_value
    stc	%r11, 0(%r10)
    stc	%r6, 1(%r10)
    lg	%r0, 288(%r15)                  # 8-byte Reload
    stc	%r0, 2(%r10)
    lg	%r0, 296(%r15)                  # 8-byte Reload
    stc	%r0, 3(%r10)
    lg	%r0, 272(%r15)                  # 8-byte Reload
    stc	%r0, 4(%r10)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stc	%r0, 5(%r10)
    lg	%r0, 256(%r15)                  # 8-byte Reload
    stc	%r0, 6(%r10)
    lg	%r0, 280(%r15)                  # 8-byte Reload
    stc	%r0, 7(%r10)
    cgijlh	%r7, 7, .LBB3_34
# %bb.33:                               # %bb.comparison
    lgrl	%r3, floating_ir_boolean@GOT
    lghi	%r5, 0
    lgr	%r4, %r10
    brasl	%r14, asmx_render@PLT
    j	.LBB3_35
.LBB3_34:                               # %next.362
    lgrl	%r3, floating_ir_result@GOT
    la	%r4, 64(%r9)
    lghi	%r5, 0
    lgr	%r11, %r2
    lgr	%r2, %r9
    brasl	%r14, asmx_render@PLT
    la	%r3, 64(%r9)
    mvghi	160(%r15), 0
    lgr	%r2, %r11
    lgr	%r4, %r7
    lgr	%r5, %r9
    lg	%r6, 248(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render_cast@PLT
.LBB3_35:                               # %bb.assign
    lgr	%r11, %r2
    lrvg	%r9, 8(%r8)
    lgr	%r2, %r9
    lgr	%r3, %r13
    lg	%r4, 376(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB3_37
# %bb.36:                               # %next.403
    lgrl	%r3, floating_ir_store@GOT
    lgr	%r2, %r11
    lgr	%r4, %r10
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 8(%r13)
    lg	%r2, 336(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r12
    afi	%r12, -268435456
    srl	%r12, 31
.LBB3_37:                               # %common.ret
    llgfr	%r2, %r12
    lmg	%r6, %r15, 432(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_emit_float, .Lfunc_end3-asmx_emit_float
    .cfi_endproc
                                        # -- End function
    .globl	asmx_declare_float              # -- Begin function asmx_declare_float
    .p2align	1
    .type	asmx_declare_float,@function
asmx_declare_float:                     # @asmx_declare_float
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
    aghi	%r15, -264
    .cfi_def_cfa_offset 424
    lgrl	%r13, floating_operations@GOT
    lgrl	%r11, floating_ir_text@GOT
    lgrl	%r10, floating_ir_comma@GOT
    lgr	%r9, %r4
    stg	%r3, 256(%r15)                  # 8-byte Spill
    stg	%r2, 176(%r15)                  # 8-byte Spill
    lghi	%r12, 0
    mvhi	164(%r15), 2                    # 4-byte Folded Spill
    j	.LBB4_2
.LBB4_1:                                # %next.559
                                        #   in Loop: Header=BB4_2 Depth=1
    asi	164(%r15), 2                    # 4-byte Folded Spill
    cli	6(%r1), 0
    la	%r13, 6(%r1)
    lg	%r12, 168(%r15)                 # 8-byte Reload
    la	%r12, 1(%r12)
    je	.LBB4_18
.LBB4_2:                                # %next.437
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_5 Depth 2
                                        #       Child Loop BB4_15 Depth 3
    lgr	%r2, %r13
    brasl	%r14, strlen@PLT
    la	%r8, 1(%r2,%r13)
    la	%r13, 0(%r2,%r13)
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    la	%r1, 1(%r2,%r13)
    stg	%r12, 168(%r15)                 # 8-byte Spill
    sllg	%r7, %r12, 1
    srlg	%r0, %r8, 8
    stg	%r0, 232(%r15)                  # 8-byte Spill
    srlg	%r0, %r8, 16
    stg	%r0, 224(%r15)                  # 8-byte Spill
    srlg	%r0, %r8, 24
    stg	%r0, 216(%r15)                  # 8-byte Spill
    srlg	%r0, %r8, 32
    stg	%r0, 208(%r15)                  # 8-byte Spill
    srlg	%r0, %r8, 40
    stg	%r0, 200(%r15)                  # 8-byte Spill
    srlg	%r0, %r8, 48
    stg	%r0, 192(%r15)                  # 8-byte Spill
    stg	%r8, 240(%r15)                  # 8-byte Spill
    srlg	%r0, %r8, 56
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lghi	%r12, 4
    lhi	%r8, 1
    stg	%r1, 248(%r15)                  # 8-byte Spill
    j	.LBB4_5
.LBB4_3:                                # %bb.close
                                        #   in Loop: Header=BB4_5 Depth=2
    lghi	%r5, 0
    lgrl	%r3, floating_ir_close@GOT
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    la	%r2, 96(%r9)
    lg	%r3, 176(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    lg	%r1, 248(%r15)                  # 8-byte Reload
    cije	%r2, -1, .LBB4_16
.LBB4_4:                                # %bb.next_precision
                                        #   in Loop: Header=BB4_5 Depth=2
    la	%r7, 1(%r7)
    lghi	%r12, 5
    c	%r7, 164(%r15)                  # 4-byte Folded Reload
    lhi	%r8, 0
    je	.LBB4_1
.LBB4_5:                                # %bb.precision_entry
                                        #   Parent Loop BB4_2 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_15 Depth 3
    lg	%r0, 256(%r15)                  # 8-byte Reload
    srlg	%r0, %r0, 0(%r7)
    tmll	%r0, 1
    je	.LBB4_4
# %bb.6:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    llc	%r0, 1(%r1)
    lgr	%r2, %r12
    cije	%r0, 0, .LBB4_8
# %bb.7:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    llgfr	%r2, %r0
.LBB4_8:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    llc	%r0, 2(%r1)
    cije	%r0, 0, .LBB4_10
# %bb.9:                                # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    llgfr	%r12, %r0
.LBB4_10:                               # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    llc	%r6, 3(%r1)
    brasl	%r14, asmx_llvm_type@PLT
    lgr	%r13, %r2
    lgr	%r2, %r12
    brasl	%r14, asmx_llvm_type@PLT
    tmll	%r8, 1
    lgrl	%r0, floating_ir32@GOT
    jne	.LBB4_12
# %bb.11:                               # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    lgrl	%r0, floating_ir64@GOT
.LBB4_12:                               # %next.462
                                        #   in Loop: Header=BB4_5 Depth=2
    lr	%r1, %r2
    srl	%r1, 8
    lr	%r3, %r2
    srl	%r3, 16
    srlg	%r4, %r2, 56
    stc	%r4, 15(%r9)
    srlg	%r4, %r2, 48
    stc	%r4, 14(%r9)
    srlg	%r4, %r2, 40
    stc	%r4, 13(%r9)
    srlg	%r4, %r2, 32
    stc	%r2, 8(%r9)
    srl	%r2, 24
    stc	%r4, 12(%r9)
    stc	%r2, 11(%r9)
    stc	%r3, 10(%r9)
    stc	%r1, 9(%r9)
    lg	%r1, 192(%r15)                  # 8-byte Reload
    stc	%r1, 22(%r9)
    lg	%r1, 200(%r15)                  # 8-byte Reload
    stc	%r1, 21(%r9)
    lg	%r1, 208(%r15)                  # 8-byte Reload
    stc	%r1, 20(%r9)
    lg	%r1, 216(%r15)                  # 8-byte Reload
    stc	%r1, 19(%r9)
    lg	%r1, 224(%r15)                  # 8-byte Reload
    stc	%r1, 18(%r9)
    lg	%r1, 232(%r15)                  # 8-byte Reload
    stc	%r1, 17(%r9)
    lg	%r1, 240(%r15)                  # 8-byte Reload
    stc	%r1, 16(%r9)
    lg	%r1, 184(%r15)                  # 8-byte Reload
    stc	%r1, 23(%r9)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    lr	%r3, %r0
    srl	%r3, 24
    srlg	%r4, %r0, 56
    stc	%r4, 31(%r9)
    srlg	%r4, %r0, 48
    stc	%r4, 30(%r9)
    srlg	%r4, %r0, 40
    stc	%r4, 29(%r9)
    srlg	%r4, %r0, 32
    stc	%r4, 28(%r9)
    stc	%r3, 27(%r9)
    stc	%r2, 26(%r9)
    stc	%r1, 25(%r9)
    la	%r2, 96(%r9)
    lghi	%r5, 0
    stc	%r0, 24(%r9)
    lgrl	%r3, floating_ir_declaration@GOT
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    cije	%r6, 0, .LBB4_3
# %bb.13:                               # %bb.parameter_type.peel
                                        #   in Loop: Header=BB4_5 Depth=2
    llgfr	%r12, %r6
    lgr	%r3, %r11
    lgr	%r4, %r9
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    cije	%r12, 1, .LBB4_3
# %bb.14:                               # %bb.parameter_type.preheader
                                        #   in Loop: Header=BB4_5 Depth=2
    aghi	%r12, -1
.LBB4_15:                               # %bb.parameter_type
                                        #   Parent Loop BB4_2 Depth=1
                                        #     Parent Loop BB4_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    lghi	%r5, 0
    lgr	%r3, %r10
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r11
    lgr	%r4, %r9
    lgr	%r5, %r13
    brasl	%r14, asmx_render@PLT
    brctg	%r12, .LBB4_15
    j	.LBB4_3
.LBB4_16:
    lhi	%r0, 1
.LBB4_17:                               # %common.ret
    llgfr	%r2, %r0
    lmg	%r6, %r15, 312(%r15)
    br	%r14
.LBB4_18:
    lhi	%r0, 0
    j	.LBB4_17
.Lfunc_end4:
    .size	asmx_declare_float, .Lfunc_end4-asmx_declare_float
    .cfi_endproc
                                        # -- End function
    .type	floating_operations,@object     # @floating_operations
    .section	.rodata,"a",@progbits
    .globl	floating_operations
floating_operations:
    .asciz	"fadd\000fadd\000\000\000\002\000\000fsub\000fsub\000\000\000\002\000\000fmul\000fmul\000\000\000\002\000\000fdiv\000fdiv\000\000\000\002\000\000fneg\000fneg\000\000\000\001\000\000fabs\000llvm.fabs.\000\000\000\001\002\000sqrt\000llvm.sqrt.\000\000\000\001\002\000fma\000llvm.fma.\000\000\000\003\002\000sitofp\000sitofp\000\001\000\001\001\000uitofp\000uitofp\000\001\000\001\001\000fptosi\000llvm.fptosi.sat.i64.\000\000\001\001\002\000fptoui\000llvm.fptoui.sat.i64.\000\000\001\001\002\000fcmpeq\000fcmp oeq\000\000\007\002\000\000fcmplt\000fcmp olt\000\000\007\002\000\000fcmple\000fcmp ole\000\000\007\002\000\000fpext\000fpext\000\004\005\001\001\005fptrunc\000fptrunc\000\005\004\001\001\004fcmpuno\000fcmp uno\000\000\007\002\000\000fptosi32\000llvm.fptosi.sat.i32.\000\000\002\001\002\000fptoui32\000llvm.fptoui.sat.i32.\000\000\002\001\002\000"
    .size	floating_operations, 434

    .type	floating_suffix32,@object       # @floating_suffix32
    .globl	floating_suffix32
floating_suffix32:
    .asciz	".f32"
    .size	floating_suffix32, 5

    .type	floating_suffix64,@object       # @floating_suffix64
    .globl	floating_suffix64
floating_suffix64:
    .asciz	".f64"
    .size	floating_suffix64, 5

    .type	floating_ir32,@object           # @floating_ir32
    .globl	floating_ir32
floating_ir32:
    .asciz	"f32"
    .size	floating_ir32, 4

    .type	floating_ir64,@object           # @floating_ir64
    .globl	floating_ir64
floating_ir64:
    .asciz	"f64"
    .size	floating_ir64, 4

    .type	floating_ir_plain,@object       # @floating_ir_plain
    .globl	floating_ir_plain
floating_ir_plain:
    .asciz	"  %fp.#0 = #b #c "
    .size	floating_ir_plain, 18

    .type	floating_ir_call,@object        # @floating_ir_call
    .globl	floating_ir_call
floating_ir_call:
    .asciz	"  %fp.#0 = call #b @#c#d("
    .size	floating_ir_call, 26

    .type	floating_ir_declaration,@object # @floating_ir_declaration
    .globl	floating_ir_declaration
floating_ir_declaration:
    .asciz	"declare #b @#c#d("
    .size	floating_ir_declaration, 18

    .type	floating_ir_parameter,@object   # @floating_ir_parameter
    .globl	floating_ir_parameter
floating_ir_parameter:
    .asciz	"#b %out.#0"
    .size	floating_ir_parameter, 11

    .type	floating_ir_operand,@object     # @floating_ir_operand
    .globl	floating_ir_operand
floating_ir_operand:
    .asciz	"%out.#0"
    .size	floating_ir_operand, 8

    .type	floating_ir_text,@object        # @floating_ir_text
    .globl	floating_ir_text
floating_ir_text:
    .asciz	"#s"
    .size	floating_ir_text, 3

    .type	floating_ir_nl,@object          # @floating_ir_nl
    .globl	floating_ir_nl
floating_ir_nl:
    .asciz	"\n"
    .size	floating_ir_nl, 2

    .type	floating_ir_close,@object       # @floating_ir_close
    .globl	floating_ir_close
floating_ir_close:
    .asciz	")\n"
    .size	floating_ir_close, 3

    .type	floating_ir_comma,@object       # @floating_ir_comma
    .globl	floating_ir_comma
floating_ir_comma:
    .asciz	", "
    .size	floating_ir_comma, 3

    .type	floating_ir_conversion,@object  # @floating_ir_conversion
    .globl	floating_ir_conversion
floating_ir_conversion:
    .asciz	" to #s\n"
    .size	floating_ir_conversion, 8

    .type	floating_ir_result,@object      # @floating_ir_result
    .globl	floating_ir_result
floating_ir_result:
    .asciz	"%fp.#0"
    .size	floating_ir_result, 7

    .type	floating_ir_boolean,@object     # @floating_ir_boolean
    .globl	floating_ir_boolean
floating_ir_boolean:
    .asciz	"  %r.#0 = zext i1 %fp.#0 to i64\n"
    .size	floating_ir_boolean, 33

    .type	floating_ir_store,@object       # @floating_ir_store
    .globl	floating_ir_store
floating_ir_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	floating_ir_store, 30

    .section	".note.GNU-stack","",@progbits
