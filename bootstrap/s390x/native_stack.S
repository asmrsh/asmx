    .file	"<stdin>"
    .text
    .globl	asmx_reset_native_stack         # -- Begin function asmx_reset_native_stack
    .p2align	1
    .type	asmx_reset_native_stack,@function
asmx_reset_native_stack:                # @asmx_reset_native_stack
# %bb.0:                                # %entry
    mvghi	24(%r2), 0
    mvghi	32(%r2), 0
    mvghi	40(%r2), 0
    mvhhi	48(%r2), 0
    mvi	50(%r2), 1
    mvghi	216(%r2), 0
    mvghi	224(%r2), 0
    mvghi	232(%r2), 0
    mvghi	240(%r2), 0
    mvghi	248(%r2), 0
    mvghi	256(%r2), 0
    mvghi	264(%r2), 0
    mvghi	272(%r2), 0
    mvghi	280(%r2), 0
    mvghi	288(%r2), 0
    mvghi	296(%r2), 0
    mvghi	304(%r2), 0
    br	%r14
.Lfunc_end0:
    .size	asmx_reset_native_stack, .Lfunc_end0-asmx_reset_native_stack
                                        # -- End function
    .globl	frame_preserved_slot            # -- Begin function frame_preserved_slot
    .p2align	1
    .type	frame_preserved_slot,@function
frame_preserved_slot:                   # @frame_preserved_slot
# %bb.0:                                # %entry
    lgr	%r1, %r2
    lghi	%r2, 0
    cgibe	%r3, 0, 0(%r14)
.LBB1_1:                                # %bb.next.preheader
    la	%r1, 224(%r1)
    lghi	%r4, 200
.LBB1_2:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r0, -8(%r1)
    cgrje	%r0, %r3, .LBB1_6
# %bb.3:                                # %next.33
                                        #   in Loop: Header=BB1_2 Depth=1
    lrvg	%r0, 0(%r1)
    cgrje	%r0, %r3, .LBB1_7
# %bb.4:                                # %next.33.1
                                        #   in Loop: Header=BB1_2 Depth=1
    la	%r4, 16(%r4)
    clgfi	%r4, 296
    la	%r1, 16(%r1)
    jl	.LBB1_2
# %bb.5:                                # %common.ret
    br	%r14
.LBB1_6:                                # %bb.next.common.ret.loopexitsplit_crit_edge
    aghi	%r1, -8
.LBB1_7:                                # %common.ret
    lgr	%r2, %r1
    br	%r14
.Lfunc_end1:
    .size	frame_preserved_slot, .Lfunc_end1-frame_preserved_slot
                                        # -- End function
    .globl	asmx_x86_frame_registers        # -- Begin function asmx_x86_frame_registers
    .p2align	1
    .type	asmx_x86_frame_registers,@function
asmx_x86_frame_registers:               # @asmx_x86_frame_registers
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
    lrvg	%r10, 0(%r2)
    cli	0(%r10), 46
    lghi	%r13, 1
    je	.LBB2_2
# %bb.1:                                # %next.56
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r9, %r2
    lgrl	%r3, frame_push@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_3
.LBB2_2:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB2_3:                                # %next.64
    lgrl	%r3, frame_pop@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_2
# %bb.4:                                # %next.64
    clgijl	%r11, 2, .LBB2_2
# %bb.5:                                # %next.77.lr.ph
    la	%r9, 8(%r9)
    aghi	%r11, -1
    j	.LBB2_7
.LBB2_6:                                # %bb.advance
                                        #   in Loop: Header=BB2_7 Depth=1
    aghi	%r11, -1
    la	%r9, 8(%r9)
    je	.LBB2_2
.LBB2_7:                                # %next.77
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r10, 0(%r9)
    cli	0(%r10), 37
    jlh	.LBB2_6
# %bb.8:                                # %next.88
                                        #   in Loop: Header=BB2_7 Depth=1
    lghi	%r3, 56
    lgr	%r2, %r10
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB2_12
# %bb.9:                                # %next.94
                                        #   in Loop: Header=BB2_7 Depth=1
    lghi	%r3, 52
    lgr	%r2, %r10
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB2_12
# %bb.10:                               # %next.100
                                        #   in Loop: Header=BB2_7 Depth=1
    lghi	%r3, 50
    lgr	%r2, %r10
    brasl	%r14, asmx_x86_register@PLT
    cgijlh	%r2, 0, .LBB2_12
# %bb.11:                               # %next.106
                                        #   in Loop: Header=BB2_7 Depth=1
    lghi	%r3, 49
    lgr	%r2, %r10
    brasl	%r14, asmx_x86_register@PLT
.LBB2_12:                               # %bb.selected
                                        #   in Loop: Header=BB2_7 Depth=1
    brasl	%r14, asmx_x86_preserved_index@PLT
    cgije	%r2, -1, .LBB2_6
# %bb.13:                               # %next.117
                                        #   in Loop: Header=BB2_7 Depth=1
    sllg	%r1, %r2, 3
    llc	%r0, 223(%r1,%r12)
    llc	%r2, 222(%r1,%r12)
    llc	%r3, 221(%r1,%r12)
    llc	%r4, 216(%r1,%r12)
    llc	%r5, 217(%r1,%r12)
    llc	%r14, 218(%r1,%r12)
    llc	%r10, 219(%r1,%r12)
    llc	%r1, 220(%r1,%r12)
    or	%r5, %r4
    or	%r5, %r14
    or	%r5, %r10
    or	%r5, %r1
    or	%r5, %r3
    or	%r5, %r2
    or	%r5, %r0
    jl	.LBB2_6
# %bb.14:
    lghi	%r13, 0
    j	.LBB2_2
.Lfunc_end2:
    .size	asmx_x86_frame_registers, .Lfunc_end2-asmx_x86_frame_registers
    .cfi_endproc
                                        # -- End function
    .globl	frame_character                 # -- Begin function frame_character
    .p2align	1
    .type	frame_character,@function
frame_character:                        # @frame_character
# %bb.0:                                # %entry
    sllg	%r1, %r3, 3
    lrvg	%r1, 0(%r2,%r1)
    llgc	%r2, 0(%r1)
    br	%r14
.Lfunc_end3:
    .size	frame_character, .Lfunc_end3-frame_character
                                        # -- End function
    .globl	frame_write                     # -- Begin function frame_write
    .p2align	1
    .type	frame_write,@function
frame_write:                            # @frame_write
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
    lgr	%r0, %r4
    lgr	%r12, %r3
    lgr	%r13, %r2
    lr	%r1, %r5
    srl	%r1, 8
    lr	%r2, %r5
    srl	%r2, 16
    srlg	%r3, %r5, 32
    srlg	%r4, %r5, 40
    srlg	%r14, %r5, 48
    srlg	%r11, %r5, 56
    stcy	%r5, 8192(%r12)
    srl	%r5, 24
    stcy	%r11, 8199(%r12)
    stcy	%r14, 8198(%r12)
    stcy	%r4, 8197(%r12)
    stcy	%r3, 8196(%r12)
    stcy	%r5, 8195(%r12)
    stcy	%r2, 8194(%r12)
    lay	%r4, 8192(%r12)
    stcy	%r1, 8193(%r12)
    lgr	%r2, %r12
    lgr	%r3, %r0
    lgr	%r5, %r6
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    lghi	%r2, -1
    je	.LBB4_2
# %bb.1:                                # %entry
    lghi	%r2, 1
.LBB4_2:                                # %entry
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end4:
    .size	frame_write, .Lfunc_end4-frame_write
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_frame_registers        # -- Begin function asmx_arm_frame_registers
    .p2align	1
    .type	asmx_arm_frame_registers,@function
asmx_arm_frame_registers:               # @asmx_arm_frame_registers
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
    lrvg	%r8, 0(%r2)
    cli	0(%r8), 46
    lghi	%r13, 1
    je	.LBB5_8
# %bb.1:                                # %next.183
    lgr	%r9, %r2
    lgr	%r12, %r5
    lgr	%r11, %r4
    lgr	%r10, %r3
    lgrl	%r3, frame_stp@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r7, 48
    lghi	%r6, 8
    cgijlh	%r2, 0, .LBB5_5
# %bb.2:                                # %next.191
    lgrl	%r3, frame_ldp@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB5_5
# %bb.3:                                # %next.199
    lgrl	%r3, frame_str@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r7, 32
    lghi	%r6, 6
    cgijlh	%r2, 0, .LBB5_5
# %bb.4:                                # %next.207
    lgrl	%r3, frame_ldr@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_6
.LBB5_5:                                # %bb.stack_base
    clgrjhe	%r10, %r6, .LBB5_7
.LBB5_6:                                # %bb.ordinary
    clgijl	%r10, 2, .LBB5_8
    j	.LBB5_9
.LBB5_7:                                # %next.220
    lrvg	%r2, 0(%r9,%r7)
    lgrl	%r3, frame_sp@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_9
.LBB5_8:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB5_9:                                # %next.236.lr.ph
    la	%r9, 8(%r9)
    aghi	%r10, -1
    j	.LBB5_11
.LBB5_10:                               # %bb.advance
                                        #   in Loop: Header=BB5_11 Depth=1
    aghi	%r10, -1
    la	%r9, 8(%r9)
    je	.LBB5_8
.LBB5_11:                               # %next.236
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r2, 0(%r9)
    lb	%r0, 0(%r2)
    lr	%r1, %r0
    ahi	%r1, -121
    llcr	%r1, %r1
    chi	%r1, 254
    jl	.LBB5_10
# %bb.12:                               # %next.252
                                        #   in Loop: Header=BB5_11 Depth=1
    llgcr	%r3, %r0
    lgr	%r4, %r12
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB5_10
# %bb.13:                               # %next.261
                                        #   in Loop: Header=BB5_11 Depth=1
    brasl	%r14, asmx_arm_preserved_index@PLT
    cgije	%r2, -1, .LBB5_10
# %bb.14:                               # %next.268
                                        #   in Loop: Header=BB5_11 Depth=1
    sllg	%r1, %r2, 3
    llc	%r0, 223(%r1,%r11)
    llc	%r2, 222(%r1,%r11)
    llc	%r3, 221(%r1,%r11)
    llc	%r4, 216(%r1,%r11)
    llc	%r5, 217(%r1,%r11)
    llc	%r14, 218(%r1,%r11)
    llc	%r8, 219(%r1,%r11)
    llc	%r1, 220(%r1,%r11)
    or	%r5, %r4
    or	%r5, %r14
    or	%r5, %r8
    or	%r5, %r1
    or	%r5, %r3
    or	%r5, %r2
    or	%r5, %r0
    jl	.LBB5_10
# %bb.15:
    lghi	%r13, 0
    j	.LBB5_8
.Lfunc_end5:
    .size	asmx_arm_frame_registers, .Lfunc_end5-asmx_arm_frame_registers
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_frame_registers         # -- Begin function asmx_rv_frame_registers
    .p2align	1
    .type	asmx_rv_frame_registers,@function
asmx_rv_frame_registers:                # @asmx_rv_frame_registers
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
    lrvg	%r9, 0(%r2)
    cli	0(%r9), 46
    lghi	%r13, 1
    je	.LBB6_16
# %bb.1:                                # %next.293
    lgr	%r10, %r2
    lgr	%r12, %r4
    lgr	%r11, %r3
    cgijlh	%r3, 7, .LBB6_7
# %bb.2:                                # %next.293
    risbg	%r0, %r5, 63, 191, 0
    je	.LBB6_7
# %bb.3:                                # %next.300
    lgrl	%r3, frame_sd@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_5
# %bb.4:                                # %next.308
    lgrl	%r3, frame_ld@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_8
.LBB6_5:                                # %bb.stack_base
    lrvg	%r9, 40(%r10)
    lgrl	%r3, frame_sp@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_16
# %bb.6:                                # %risc_frame_register.exit
    lgrl	%r3, frame_x2@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_16
    j	.LBB6_8
.LBB6_7:                                # %bb.ordinary
    clgijl	%r11, 2, .LBB6_16
.LBB6_8:                                # %next.330.lr.ph
    la	%r10, 8(%r10)
    aghi	%r11, -1
    j	.LBB6_10
.LBB6_9:                                # %bb.advance
                                        #   in Loop: Header=BB6_10 Depth=1
    aghi	%r11, -1
    la	%r10, 8(%r10)
    je	.LBB6_16
.LBB6_10:                               # %next.330
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r2, 0(%r10)
    llc	%r0, 0(%r2)
    cije	%r0, 120, .LBB6_12
# %bb.11:                               # %next.330
                                        #   in Loop: Header=BB6_10 Depth=1
    cijlh	%r0, 115, .LBB6_9
.LBB6_12:                               # %next.346
                                        #   in Loop: Header=BB6_10 Depth=1
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB6_9
# %bb.13:                               # %next.351
                                        #   in Loop: Header=BB6_10 Depth=1
    brasl	%r14, asmx_rv_preserved_index@PLT
    cgije	%r2, -1, .LBB6_9
# %bb.14:                               # %next.358
                                        #   in Loop: Header=BB6_10 Depth=1
    sllg	%r1, %r2, 3
    llc	%r0, 223(%r1,%r12)
    llc	%r2, 222(%r1,%r12)
    llc	%r3, 221(%r1,%r12)
    llc	%r4, 216(%r1,%r12)
    llc	%r5, 217(%r1,%r12)
    llc	%r14, 218(%r1,%r12)
    llc	%r9, 219(%r1,%r12)
    llc	%r1, 220(%r1,%r12)
    or	%r5, %r4
    or	%r5, %r14
    or	%r5, %r9
    or	%r5, %r1
    or	%r5, %r3
    or	%r5, %r2
    or	%r5, %r0
    jl	.LBB6_9
# %bb.15:
    lghi	%r13, 0
.LBB6_16:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end6:
    .size	asmx_rv_frame_registers, .Lfunc_end6-asmx_rv_frame_registers
    .cfi_endproc
                                        # -- End function
    .globl	frame_release                   # -- Begin function frame_release
    .p2align	1
    .type	frame_release,@function
frame_release:                          # @frame_release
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
    lgr	%r13, %r5
    lgr	%r12, %r4
    lgr	%r11, %r2
    la	%r1, 224(%r3)
    lghi	%r4, 200
    lghi	%r2, -1
.LBB7_1:                                # %bb.check_saves
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r0, -8(%r1)
    clgrjh	%r0, %r6, .LBB7_12
# %bb.2:                                # %next.384
                                        #   in Loop: Header=BB7_1 Depth=1
    lrvg	%r0, 0(%r1)
    clgrjh	%r0, %r6, .LBB7_12
# %bb.3:                                # %next.384.1
                                        #   in Loop: Header=BB7_1 Depth=1
    la	%r4, 16(%r4)
    clgfi	%r4, 296
    la	%r1, 16(%r1)
    jl	.LBB7_1
# %bb.4:                                # %next.390
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    srlg	%r2, %r6, 32
    srlg	%r4, %r6, 40
    srlg	%r5, %r6, 48
    srlg	%r14, %r6, 56
    stc	%r6, 24(%r3)
    lr	%r10, %r6
    srl	%r10, 24
    stc	%r14, 31(%r3)
    stc	%r5, 30(%r3)
    stc	%r4, 29(%r3)
    stc	%r2, 28(%r3)
    stc	%r10, 27(%r3)
    stc	%r1, 26(%r3)
    stc	%r0, 25(%r3)
    lrvg	%r0, 32(%r3)
    clgrjhe	%r6, %r0, .LBB7_6
# %bb.5:                                # %next.400
    mvghi	32(%r3), 0
.LBB7_6:                                # %bb.word.preheader
    clgrjle	%r13, %r6, .LBB7_10
# %bb.7:
    lgrl	%r10, frame_ir_kill@GOT
    lgr	%r9, %r12
    aghi	%r9, 8192
.LBB7_8:                                # %next.407
                                        # =>This Inner Loop Header: Depth=1
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    srlg	%r2, %r13, 32
    srlg	%r3, %r13, 40
    srlg	%r4, %r13, 48
    srlg	%r5, %r13, 56
    stcy	%r13, 8192(%r12)
    lr	%r14, %r13
    srl	%r14, 24
    stcy	%r5, 8199(%r12)
    stcy	%r4, 8198(%r12)
    stcy	%r3, 8197(%r12)
    stcy	%r2, 8196(%r12)
    stcy	%r14, 8195(%r12)
    stcy	%r1, 8194(%r12)
    lghi	%r5, 0
    stcy	%r0, 8193(%r12)
    lgr	%r2, %r12
    lgr	%r3, %r10
    lgr	%r4, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB7_11
# %bb.9:                                # %bb.word
                                        #   in Loop: Header=BB7_8 Depth=1
    aghi	%r13, -8
    clgrjh	%r13, %r6, .LBB7_8
.LBB7_10:
    lghi	%r2, 1
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB7_11:
    lghi	%r2, -1
.LBB7_12:                               # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end7:
    .size	frame_release, .Lfunc_end7-frame_release
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_x86_call_clobbers     # -- Begin function asmx_emit_x86_call_clobbers
    .p2align	1
    .type	asmx_emit_x86_call_clobbers,@function
asmx_emit_x86_call_clobbers:            # @asmx_emit_x86_call_clobbers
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
    lgrl	%r0, frame_x86_clobbers@GOT
    lghi	%r5, 0
    lgr	%r13, %r3
    lgr	%r3, %r0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 0
    brasl	%r14, asmx_x86_packed_name@PLT
    lgrl	%r12, frame_x86_fp_clobbers@GOT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 1
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 2
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 3
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 4
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 5
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 6
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 7
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 8
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 9
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 10
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 11
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 12
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 13
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 14
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    lghi	%r2, 15
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    lgr	%r4, %r13
    lmg	%r11, %r15, 248(%r15)
    jg	asmx_render@PLT
.Lfunc_end8:
    .size	asmx_emit_x86_call_clobbers, .Lfunc_end8-asmx_emit_x86_call_clobbers
    .cfi_endproc
                                        # -- End function
    .globl	frame_direct_call               # -- Begin function frame_direct_call
    .p2align	1
    .type	frame_direct_call,@function
frame_direct_call:                      # @frame_direct_call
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
    aghi	%r15, -240
    .cfi_def_cfa_offset 400
    lg	%r12, 408(%r15)
    lgr	%r13, %r5
    cgije	%r4, 2, .LBB9_3
# %bb.1:                                # %next.470
    lghi	%r11, -1
    cgijlh	%r13, 3, .LBB9_9
# %bb.2:                                # %next.470
    risbg	%r0, %r12, 63, 191, 0
    je	.LBB9_9
.LBB9_3:                                # %bb.alignment
    ltg	%r7, 416(%r15)
    lb	%r0, 24(%r6)
    je	.LBB9_8
# %bb.4:                                # %bb.tail_alignment
    lb	%r1, 31(%r6)
    lb	%r5, 30(%r6)
    lb	%r14, 29(%r6)
    lb	%r11, 28(%r6)
    lb	%r10, 27(%r6)
    lb	%r9, 26(%r6)
    lb	%r8, 25(%r6)
    or	%r5, %r1
    or	%r5, %r14
    or	%r5, %r11
    or	%r5, %r10
    or	%r5, %r9
    or	%r5, %r8
    or	%r5, %r0
    tmll	%r5, 255
    lghi	%r11, -1
    jne	.LBB9_9
# %bb.5:                                # %next.508
    cli	50(%r6), 0
    je	.LBB9_9
# %bb.6:                                # %next.512
    cgije	%r13, 1, .LBB9_12
.LBB9_7:                                # %bb.contract.sink.split
    lgr	%r10, %r3
    lghi	%r3, 0
    lgr	%r11, %r2
    lgr	%r2, %r13
    lgr	%r9, %r4
    brasl	%r14, asmx_native_parameter@PLT
    lgr	%r3, %r10
    lgr	%r4, %r9
    lgr	%r9, %r2
    lgr	%r2, %r11
    j	.LBB9_13
.LBB9_8:                                # %next.483
    cli	49(%r6), 0
    lghi	%r11, -1
    je	.LBB9_10
.LBB9_9:                                # %common.ret
    lgr	%r2, %r11
    lmg	%r7, %r15, 296(%r15)
    br	%r14
.LBB9_10:                               # %next.487
    nilf	%r0, 15
    cgijlh	%r13, 1, .LBB9_20
# %bb.11:                               # %bb.x86_alignment
    cijlh	%r0, 8, .LBB9_9
.LBB9_12:
    lgrl	%r9, frame_rax@GOT
.LBB9_13:                               # %bb.contract
    lg	%r10, 400(%r15)
    lrvg	%r8, 8(%r3)
    cgijlh	%r13, 1, .LBB9_16
# %bb.14:                               # %bb.x86_pointer
    lgr	%r12, %r2
    cli	0(%r8), 42
    jlh	.LBB9_23
# %bb.15:                               # %next.558
    la	%r2, 1(%r8)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    j	.LBB9_27
.LBB9_16:                               # %next.523
    cgije	%r12, 0, .LBB9_22
# %bb.17:                               # %next.525
    lgr	%r12, %r2
    cgijlh	%r13, 2, .LBB9_26
# %bb.18:                               # %bb.arm_pointer
    lghi	%r3, 120
    lgr	%r2, %r8
    lgr	%r4, %r10
    brasl	%r14, asmx_arm_register@PLT
    lghi	%r11, -1
    cgije	%r2, 0, .LBB9_9
# %bb.19:                               # %next.546
    stg	%r2, 176(%r15)                  # 8-byte Spill
    cli	0(%r2), 48
    je	.LBB9_9
    j	.LBB9_28
.LBB9_20:                               # %next.491
    cijlh	%r0, 0, .LBB9_9
# %bb.21:                               # %next.493
    llc	%r0, 39(%r6)
    llc	%r1, 38(%r6)
    llc	%r5, 37(%r6)
    llc	%r14, 32(%r6)
    llc	%r10, 33(%r6)
    llc	%r9, 34(%r6)
    llc	%r8, 35(%r6)
    llc	%r7, 36(%r6)
    or	%r10, %r14
    or	%r10, %r9
    or	%r10, %r8
    or	%r10, %r7
    lg	%r7, 416(%r15)
    or	%r10, %r5
    or	%r10, %r1
    or	%r10, %r0
    jl	.LBB9_7
    j	.LBB9_9
.LBB9_22:                               # %next.523.bb.direct_contract_crit_edge
    lgr	%r12, %r2
.LBB9_23:                               # %bb.direct_contract
    lgr	%r2, %r8
    lgr	%r3, %r6
    brasl	%r14, asmx_get_native_call_signature@PLT
    lghi	%r11, -1
    cgije	%r2, 0, .LBB9_9
# %bb.24:                               # %next.599
    lrvg	%r0, 8(%r2)
    clgijh	%r0, 2, .LBB9_9
# %bb.25:
    stg	%r12, 216(%r15)                 # 8-byte Spill
    mvghi	176(%r15), 0                    # 8-byte Folded Spill
    j	.LBB9_31
.LBB9_26:                               # %next.529
    lgr	%r2, %r3
    lgr	%r3, %r4
    lgr	%r4, %r10
    lgr	%r5, %r7
    brasl	%r14, frame_rv_indirect_pointer@PLT
.LBB9_27:                               # %bb.pointer_contract
    stg	%r2, 176(%r15)                  # 8-byte Spill
    cgije	%r2, 0, .LBB9_36
.LBB9_28:                               # %next.566
    stg	%r12, 216(%r15)                 # 8-byte Spill
    lrvg	%r4, 144(%r6)
    lay	%r2, 8000(%r10)
    lay	%r8, 8000(%r10)
    lgr	%r3, %r10
    brasl	%r14, asmx_native_indirect_name@PLT
    lay	%r2, 8000(%r10)
    lgr	%r3, %r6
    brasl	%r14, asmx_get_native_signature@PLT
    lghi	%r11, -1
    cgije	%r2, 0, .LBB9_9
# %bb.29:                               # %next.584
    lrvg	%r0, 8(%r2)
    cgijlh	%r0, 3, .LBB9_9
# %bb.30:                               # %next.590
    llihh	%r0, 1024
    stg	%r0, 8(%r2)
.LBB9_31:                               # %bb.register_contract
    lgr	%r3, %r13
    lgr	%r12, %r2
    brasl	%r14, asmx_native_word_contract@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.32:                               # %next.612
    stg	%r8, 192(%r15)                  # 8-byte Spill
    stg	%r9, 184(%r15)                  # 8-byte Spill
    lrvg	%r8, 0(%r12)
    stg	%r12, 208(%r15)                 # 8-byte Spill
    lrvg	%r2, 16(%r12)
    cgije	%r7, 0, .LBB9_39
# %bb.33:                               # %next.618
    lrvg	%r0, 152(%r6)
    lgr	%r1, %r2
    clgijle	%r2, 1, .LBB9_37
# %bb.34:                               # %next.618
    clgijle	%r0, 1, .LBB9_38
.LBB9_35:                               # %next.618
    cgrjlh	%r0, %r1, .LBB9_9
    j	.LBB9_39
.LBB9_36:
    lghi	%r11, -1
    j	.LBB9_9
.LBB9_37:                               # %next.618
    lghi	%r1, 1
    clgijh	%r0, 1, .LBB9_35
.LBB9_38:                               # %next.618
    lghi	%r0, 1
    cgrjlh	%r0, %r1, .LBB9_9
.LBB9_39:                               # %bb.register_result
    stg	%r2, 168(%r15)                  # 8-byte Spill
    risbg	%r0, %r2, 0, 190, 0
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lgr	%r1, %r10
    aghi	%r1, 8192
    stg	%r1, 232(%r15)                  # 8-byte Spill
    lgr	%r2, %r10
    cgije	%r8, 0, .LBB9_54
# %bb.40:                               # %next.651.lr.ph
    lg	%r1, 208(%r15)                  # 8-byte Reload
    la	%r10, 24(%r1)
    lghi	%r12, 0
    lgr	%r9, %r8
    lg	%r2, 400(%r15)
    j	.LBB9_44
.LBB9_41:                               # %next.694
                                        #   in Loop: Header=BB9_44 Depth=1
    lgr	%r2, %r12
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r4, %r2
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lg	%r3, 232(%r15)                  # 8-byte Reload
    lgr	%r5, %r7
    brasl	%r14, asmx_x86_sync_low@PLT
    lg	%r7, 416(%r15)
.LBB9_42:                               # %bb.next_float
                                        #   in Loop: Header=BB9_44 Depth=1
    la	%r12, 1(%r12)
.LBB9_43:                               # %bb.next_prepared
                                        #   in Loop: Header=BB9_44 Depth=1
    aghi	%r9, -1
    la	%r10, 1(%r10)
    je	.LBB9_54
.LBB9_44:                               # %next.651
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r10)
    cijl	%r0, 4, .LBB9_43
# %bb.45:                               # %next.660
                                        #   in Loop: Header=BB9_44 Depth=1
    cgijlh	%r13, 1, .LBB9_49
# %bb.46:                               # %bb.prepare_sse
                                        #   in Loop: Header=BB9_44 Depth=1
    cije	%r0, 4, .LBB9_42
# %bb.47:                               # %next.694
                                        #   in Loop: Header=BB9_44 Depth=1
    stg	%r2, 224(%r15)                  # 8-byte Spill
    lghi	%r7, 2
    cijh	%r0, 6, .LBB9_41
# %bb.48:                               # %next.694
                                        #   in Loop: Header=BB9_44 Depth=1
    lghi	%r7, 0
    j	.LBB9_41
.LBB9_49:                               # %next.662
                                        #   in Loop: Header=BB9_44 Depth=1
    cgijlh	%r13, 2, .LBB9_52
# %bb.50:                               # %bb.prepare_neon
                                        #   in Loop: Header=BB9_44 Depth=1
    cijl	%r0, 7, .LBB9_42
# %bb.51:                               # %next.714
                                        #   in Loop: Header=BB9_44 Depth=1
    stg	%r2, 224(%r15)                  # 8-byte Spill
    lgr	%r2, %r12
    brasl	%r14, asmx_arm_fp_name@PLT
    lghi	%r5, 0
    lgr	%r4, %r2
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lg	%r3, 232(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_arm_vector_low@PLT
    j	.LBB9_42
.LBB9_52:                               # %next.664
                                        #   in Loop: Header=BB9_44 Depth=1
    cijlh	%r0, 4, .LBB9_42
# %bb.53:                               # %next.668
                                        #   in Loop: Header=BB9_44 Depth=1
    lghi	%r4, 4
    stg	%r2, 224(%r15)                  # 8-byte Spill
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_native_fp_register@PLT
    lr	%r3, %r12
    srl	%r3, 8
    lr	%r0, %r12
    srl	%r0, 16
    srlg	%r1, %r12, 32
    stg	%r1, 200(%r15)                  # 8-byte Spill
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    lg	%r1, 400(%r15)
    stcy	%r12, 8192(%r1)
    lr	%r7, %r12
    srl	%r7, 24
    stcy	%r14, 8199(%r1)
    stcy	%r5, 8198(%r1)
    stcy	%r4, 8197(%r1)
    lg	%r4, 200(%r15)                  # 8-byte Reload
    stcy	%r4, 8196(%r1)
    stcy	%r7, 8195(%r1)
    stcy	%r0, 8194(%r1)
    stcy	%r3, 8193(%r1)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r7, %r2
    srl	%r7, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stcy	%r2, 8200(%r1)
    srl	%r2, 24
    stcy	%r14, 8207(%r1)
    stcy	%r5, 8206(%r1)
    stcy	%r4, 8205(%r1)
    stcy	%r3, 8204(%r1)
    stcy	%r2, 8203(%r1)
    stcy	%r7, 8202(%r1)
    lg	%r7, 416(%r15)
    lghi	%r5, 0
    stcy	%r0, 8201(%r1)
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lgrl	%r3, frame_ir_rv_unbox@GOT
    lg	%r4, 232(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    j	.LBB9_42
.LBB9_54:                               # %bb.write_call
    cghsi	160(%r15), 4                    # 8-byte Folded Reload
    jlh	.LBB9_56
# %bb.55:
    lgrl	%r9, frame_ir_fp_temp@GOT
    j	.LBB9_57
.LBB9_56:                               # %bb.write_call
    lg	%r9, 184(%r15)                  # 8-byte Reload
.LBB9_57:                               # %bb.write_call
    lg	%r12, 400(%r15)
    lg	%r10, 168(%r15)                 # 8-byte Reload
    stg	%r2, 224(%r15)                  # 8-byte Spill
    clgijle	%r10, 6, .LBB9_59
# %bb.58:
    lgrl	%r9, frame_ir_vector_temp@GOT
.LBB9_59:                               # %bb.write_call
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stcy	%r9, 8200(%r12)
    lr	%r14, %r9
    srl	%r14, 24
    stcy	%r5, 8207(%r12)
    stcy	%r4, 8206(%r12)
    stcy	%r3, 8205(%r12)
    stcy	%r2, 8204(%r12)
    stcy	%r14, 8203(%r12)
    stcy	%r1, 8202(%r12)
    ltg	%r2, 176(%r15)                  # 8-byte Folded Reload
    stcy	%r0, 8201(%r12)
    je	.LBB9_61
# %bb.60:                               # %next.746
    lr	%r1, %r2
    srl	%r1, 8
    lgr	%r14, %r2
    srl	%r2, 16
    srlg	%r0, %r14, 32
    srlg	%r3, %r14, 40
    srlg	%r4, %r14, 48
    srlg	%r5, %r14, 56
    stcy	%r14, 8208(%r12)
    srl	%r14, 24
    stcy	%r5, 8215(%r12)
    stcy	%r4, 8214(%r12)
    stcy	%r3, 8213(%r12)
    stcy	%r0, 8212(%r12)
    lgrl	%r3, frame_ir_icall_void@GOT
    lgrl	%r0, frame_ir_icall@GOT
    stcy	%r14, 8211(%r12)
    stcy	%r2, 8210(%r12)
    stcy	%r1, 8209(%r12)
    j	.LBB9_62
.LBB9_61:
    lgrl	%r3, frame_ir_call_void@GOT
    lgrl	%r0, frame_ir_call@GOT
.LBB9_62:                               # %bb.call_format
    lg	%r2, 224(%r15)                  # 8-byte Reload
    cgije	%r10, 6, .LBB9_64
# %bb.63:                               # %bb.call_format
    lgr	%r3, %r0
.LBB9_64:                               # %bb.call_format
    stg	%r13, 176(%r15)                 # 8-byte Spill
    stg	%r9, 200(%r15)                  # 8-byte Spill
    lg	%r4, 232(%r15)                  # 8-byte Reload
    lg	%r5, 192(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    cgije	%r8, 0, .LBB9_76
# %bb.65:                               # %next.769.lr.ph
    lgr	%r13, %r8
    lg	%r1, 208(%r15)                  # 8-byte Reload
    la	%r9, 24(%r1)
    lghi	%r8, 0
    lghi	%r12, 0
    j	.LBB9_68
.LBB9_66:                               # %bb.regular_argument
                                        #   in Loop: Header=BB9_68 Depth=1
    lgr	%r2, %r7
    lgrl	%r3, frame_ir_parameter@GOT
    lg	%r4, 232(%r15)                  # 8-byte Reload
.LBB9_67:                               # %bb.next_argument
                                        #   in Loop: Header=BB9_68 Depth=1
    brasl	%r14, asmx_render@PLT
    lgr	%r0, %r13
    aghi	%r0, -1
    ltgr	%r13, %r0
    la	%r9, 1(%r9)
    lgr	%r7, %r10
    je	.LBB9_76
.LBB9_68:                               # %next.769
                                        # =>This Inner Loop Header: Depth=1
    llc	%r0, 0(%r9)
    lgr	%r10, %r7
    cijle	%r0, 3, .LBB9_72
# %bb.69:                               # %bb.floating_argument
                                        #   in Loop: Header=BB9_68 Depth=1
    cghsi	176(%r15), 3                    # 8-byte Folded Reload
    llgfr	%r4, %r0
    jlh	.LBB9_74
# %bb.70:                               # %bb.floating_argument
                                        #   in Loop: Header=BB9_68 Depth=1
    cijlh	%r4, 4, .LBB9_74
# %bb.71:                               # %bb.unboxed_argument
                                        #   in Loop: Header=BB9_68 Depth=1
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r3, %r12, 32
    stg	%r2, 224(%r15)                  # 8-byte Spill
    srlg	%r2, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    lg	%r4, 232(%r15)                  # 8-byte Reload
    stc	%r12, 0(%r4)
    lr	%r7, %r12
    srl	%r7, 24
    stc	%r14, 7(%r4)
    stc	%r5, 6(%r4)
    stc	%r2, 5(%r4)
    stc	%r3, 4(%r4)
    stc	%r7, 3(%r4)
    stc	%r1, 2(%r4)
    stc	%r0, 1(%r4)
    lghi	%r5, 0
    la	%r12, 1(%r12)
    lg	%r2, 224(%r15)                  # 8-byte Reload
    lgrl	%r3, frame_ir_rv_argument@GOT
    j	.LBB9_67
.LBB9_72:                               # %next.778
                                        #   in Loop: Header=BB9_68 Depth=1
    lgr	%r7, %r2
    lg	%r2, 176(%r15)                  # 8-byte Reload
    lgr	%r3, %r8
    brasl	%r14, asmx_native_parameter@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.73:                               # %next.785
                                        #   in Loop: Header=BB9_68 Depth=1
    lgr	%r5, %r2
    la	%r8, 1(%r8)
    j	.LBB9_66
.LBB9_74:                               # %next.794
                                        #   in Loop: Header=BB9_68 Depth=1
    lgr	%r7, %r2
    lg	%r2, 176(%r15)                  # 8-byte Reload
    lgr	%r3, %r12
    brasl	%r14, asmx_native_fp_register@PLT
    cgije	%r2, 0, .LBB9_9
# %bb.75:                               # %next.803
                                        #   in Loop: Header=BB9_68 Depth=1
    lgr	%r5, %r2
    la	%r12, 1(%r12)
    j	.LBB9_66
.LBB9_76:                               # %bb.call_end
    cgije	%r7, 0, .LBB9_79
# %bb.77:                               # %next.833
    cghsi	168(%r15), 6                    # 8-byte Folded Reload
    jlh	.LBB9_81
# %bb.78:
    lgrl	%r3, frame_ir_tail_void@GOT
    j	.LBB9_82
.LBB9_79:                               # %bb.clobbers
    lg	%r13, 176(%r15)                 # 8-byte Reload
    cgijlh	%r13, 1, .LBB9_85
# %bb.80:                               # %bb.x86_clobbers
    mvi	40(%r6), 0
    lg	%r7, 232(%r15)                  # 8-byte Reload
    lgr	%r3, %r7
    brasl	%r14, asmx_emit_x86_call_clobbers@PLT
    lgr	%r11, %r2
    lg	%r9, 184(%r15)                  # 8-byte Reload
    j	.LBB9_91
.LBB9_81:                               # %next.833
    lgrl	%r3, frame_ir_tail_return@GOT
.LBB9_82:                               # %next.833
    lg	%r4, 232(%r15)                  # 8-byte Reload
    lg	%r5, 200(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render@PLT
    lghi	%r10, 2
.LBB9_83:                               # %common.ret.sink.split
    lg	%r2, 400(%r15)
    lg	%r3, 216(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    lghi	%r11, -1
    cije	%r2, -1, .LBB9_9
# %bb.84:                               # %common.ret.sink.split
    lgr	%r11, %r10
    j	.LBB9_9
.LBB9_85:                               # %next.872
    mvi	50(%r6), 0
    lg	%r9, 184(%r15)                  # 8-byte Reload
    cgijlh	%r13, 2, .LBB9_87
# %bb.86:
    lgrl	%r3, frame_arm_clobbers@GOT
    lgrl	%r11, frame_arm_fp_clobbers@GOT
    j	.LBB9_88
.LBB9_87:                               # %next.872
    lgrl	%r3, frame_rv_clobbers@GOT
    lgrl	%r11, frame_rv_fp_clobbers@GOT
.LBB9_88:                               # %next.872
    lg	%r7, 232(%r15)                  # 8-byte Reload
    lghi	%r5, 0
    lghi	%r12, 0
    lgr	%r4, %r7
    brasl	%r14, asmx_render@PLT
    lghi	%r5, 0
    lgr	%r3, %r11
    lgr	%r4, %r7
    brasl	%r14, asmx_render@PLT
    lgr	%r11, %r2
    cgijlh	%r13, 2, .LBB9_91
# %bb.89:                               # %next.917.preheader
    lgrl	%r10, frame_arm_fp_upper@GOT
.LBB9_90:                               # %next.917
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    brasl	%r14, asmx_arm_fp_name@PLT
    lgr	%r5, %r2
    lgr	%r2, %r11
    lgr	%r3, %r10
    lgr	%r4, %r7
    brasl	%r14, asmx_render@PLT
    la	%r12, 1(%r12)
    lgr	%r11, %r2
    cgijlh	%r12, 32, .LBB9_90
.LBB9_91:                               # %bb.assign_result
    lg	%r12, 168(%r15)                 # 8-byte Reload
    clgijle	%r12, 3, .LBB9_99
# %bb.92:                               # %bb.result_code
    lgrl	%r3, frame_ir_kill_result@GOT
    lgr	%r2, %r11
    lgr	%r4, %r7
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    lgr	%r9, %r12
    clgijle	%r12, 6, .LBB9_102
# %bb.93:                               # %bb.vector_copy
    lgr	%r8, %r2
    lghi	%r10, 4
    clgijh	%r9, 12, .LBB9_95
# %bb.94:                               # %bb.vector_copy
    lghi	%r10, 2
.LBB9_95:                               # %bb.vector_copy
    lghi	%r3, 0
    lghi	%r9, 0
    lgr	%r2, %r13
    lg	%r4, 168(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_native_fp_register@PLT
    lgrl	%r11, frame_ir_vector_copy@GOT
    lgr	%r12, %r2
    lgr	%r2, %r8
.LBB9_96:                               # %next.1017
                                        # =>This Inner Loop Header: Depth=1
    stc	%r9, 0(%r7)
    mvi	7(%r7), 0
    mvhhi	5(%r7), 0
    mvhi	1(%r7), 0
    lgr	%r3, %r11
    lgr	%r4, %r7
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    la	%r9, 1(%r9)
    cgrjlh	%r10, %r9, .LBB9_96
# %bb.97:                               # %bb.finish_vector
    cgijlh	%r13, 1, .LBB9_106
# %bb.98:                               # %next.1034
    lghi	%r5, 3
    lgr	%r3, %r7
    lgr	%r4, %r12
    brasl	%r14, asmx_x86_sync_low@PLT
    lghi	%r10, 1
    j	.LBB9_83
.LBB9_99:                               # %next.940
    lghi	%r10, 1
    cgijlh	%r13, 3, .LBB9_83
# %bb.100:                              # %next.940
    cghsi	168(%r15), 2                    # 8-byte Folded Reload
    jlh	.LBB9_83
# %bb.101:                              # %next.960.thread
    lgrl	%r3, frame_ir_signed@GOT
    lgr	%r2, %r11
    lgr	%r4, %r7
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    j	.LBB9_83
.LBB9_102:                              # %next.960
    cghsi	160(%r15), 4                    # 8-byte Folded Reload
    lghi	%r10, 1
    jlh	.LBB9_83
# %bb.103:                              # %next.962
    lghi	%r3, 0
    lgr	%r11, %r2
    lgr	%r2, %r13
    lgr	%r4, %r9
    brasl	%r14, asmx_native_fp_register@PLT
    lgrl	%r3, frame_ir_fp_copy@GOT
    lgr	%r12, %r2
    lgr	%r2, %r11
    lgr	%r4, %r7
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    cgijlh	%r13, 3, .LBB9_107
# %bb.104:                              # %next.962
    cgijlh	%r9, 4, .LBB9_107
# %bb.105:                              # %bb.box_result
    lgr	%r3, %r7
    lgr	%r4, %r12
    brasl	%r14, asmx_rv_box_float@PLT
    j	.LBB9_83
.LBB9_106:                              # %bb.unpack_neon
    lghi	%r5, 1
    lghi	%r10, 1
    lgr	%r3, %r7
    lgr	%r4, %r12
    brasl	%r14, asmx_arm_vector_low@PLT
    j	.LBB9_83
.LBB9_107:                              # %next.985
    cgijlh	%r13, 1, .LBB9_83
# %bb.108:                              # %next.985
    cgijlh	%r9, 5, .LBB9_83
# %bb.109:                              # %next.992
    lgr	%r13, %r2
    lghi	%r2, 0
    brasl	%r14, asmx_x86_packed_name@PLT
    lgr	%r4, %r2
    lghi	%r5, 1
    lgr	%r2, %r13
    lgr	%r3, %r7
    brasl	%r14, asmx_x86_sync_low@PLT
    j	.LBB9_83
.Lfunc_end9:
    .size	frame_direct_call, .Lfunc_end9-frame_direct_call
    .cfi_endproc
                                        # -- End function
    .globl	x86_frame_instruction           # -- Begin function x86_frame_instruction
    .p2align	1
    .type	x86_frame_instruction,@function
x86_frame_instruction:                  # @x86_frame_instruction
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
    aghi	%r15, -200
    .cfi_def_cfa_offset 360
    lgr	%r11, %r3
    lrvg	%r8, 0(%r3)
    lgrl	%r3, frame_call@GOT
    lgr	%r12, %r5
    lgr	%r9, %r4
    lgr	%r13, %r2
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB10_2
# %bb.1:                                # %next.1084
    lgrl	%r3, frame_callq@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_3
.LBB10_2:                               # %bb.call_form
    stg	%r6, 160(%r15)
    mvghi	176(%r15), 0
    lghi	%r5, 1
    mvghi	168(%r15), 0
    lgr	%r2, %r13
    lgr	%r3, %r11
    lgr	%r4, %r9
    lgr	%r6, %r12
    brasl	%r14, frame_direct_call@PLT
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_3:                               # %next.1092
    lgrl	%r3, frame_push@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    ltgr	%r7, %r2
    jlh	.LBB10_5
# %bb.4:                                # %next.1100
    lgrl	%r3, frame_pop@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_14
.LBB10_5:                               # %bb.push_pop
    lghi	%r2, -1
    cgijlh	%r9, 2, .LBB10_7
# %bb.6:                                # %next.1152
    cli	49(%r12), 0
    je	.LBB10_8
.LBB10_7:                               # %common.ret
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_8:                               # %next.1156
    lrvg	%r2, 8(%r11)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB10_45
# %bb.9:                                # %next.1164
    lgr	%r11, %r2
    brasl	%r14, asmx_x86_preserved_index@PLT
    lgr	%r9, %r2
    lrvg	%r10, 24(%r12)
    sllg	%r1, %r2, 3
    la	%r8, 216(%r1)
    cgije	%r7, 0, .LBB10_27
# %bb.10:                               # %next.1177
    la	%r5, 8(%r10)
    clgfi	%r5, 4096
    lghi	%r2, -1
    jh	.LBB10_7
# %bb.11:                               # %next.1183
    cgije	%r9, -1, .LBB10_41
# %bb.12:                               # %next.1185
    llc	%r0, 7(%r12,%r8)
    llc	%r1, 6(%r12,%r8)
    llc	%r3, 5(%r12,%r8)
    llc	%r4, 0(%r12,%r8)
    llc	%r14, 1(%r12,%r8)
    llc	%r10, 2(%r12,%r8)
    llc	%r9, 3(%r12,%r8)
    llc	%r7, 4(%r12,%r8)
    or	%r14, %r4
    or	%r14, %r10
    or	%r14, %r9
    or	%r14, %r7
    or	%r14, %r3
    or	%r14, %r1
    or	%r14, %r0
    jl	.LBB10_7
# %bb.13:                               # %next.1190
    srlg	%r1, %r5, 8
    lhi	%r0, 0
    sth	%r0, 6(%r12,%r8)
    st	%r0, 2(%r12,%r8)
    stc	%r5, 0(%r12,%r8)
    stc	%r1, 1(%r12,%r8)
    j	.LBB10_42
.LBB10_14:                              # %next.1108
    lgrl	%r3, frame_subq@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    ltgr	%r10, %r2
    jlh	.LBB10_16
# %bb.15:                               # %next.1116
    lgrl	%r3, frame_addq@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB10_31
.LBB10_16:                              # %bb.adjust
    lghi	%r2, 0
    cgijlh	%r9, 4, .LBB10_7
# %bb.17:                               # %next.1269
    lrvg	%r2, 24(%r11)
    lgrl	%r3, frame_rsp@GOT
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB10_7
# %bb.18:                               # %next.1279
    cli	49(%r12), 0
    lghi	%r2, -1
    jlh	.LBB10_7
# %bb.19:                               # %next.1283
    lghi	%r3, 2
    lgr	%r2, %r11
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 44, .LBB10_45
# %bb.20:                               # %next.1291
    lrvg	%r1, 8(%r11)
    cli	0(%r1), 36
    jlh	.LBB10_45
# %bb.21:                               # %next.1299
    la	%r2, 1(%r1)
    lgr	%r3, %r6
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB10_45
# %bb.22:                               # %next.1308
    llgc	%r1, 1(%r6)
    llgc	%r0, 0(%r6)
    llgc	%r2, 2(%r6)
    sllg	%r1, %r1, 8
    llgc	%r3, 3(%r6)
    ogr	%r1, %r0
    sllg	%r2, %r2, 16
    llgc	%r4, 4(%r6)
    rosbg	%r2, %r3, 0, 39, 24
    ogr	%r2, %r1
    llgc	%r1, 5(%r6)
    sllg	%r3, %r4, 32
    llgc	%r4, 6(%r6)
    lgb	%r5, 7(%r6)
    rosbg	%r3, %r1, 0, 23, 40
    lr	%r3, %r2
    sllg	%r1, %r4, 48
    rosbg	%r1, %r5, 0, 7, 56
    ogr	%r1, %r3
    clgfi	%r1, 4096
    lghi	%r2, -1
    jh	.LBB10_7
# %bb.23:                               # %next.1308
    risbg	%r0, %r0, 61, 191, 0
    jlh	.LBB10_7
# %bb.24:                               # %next.1318
    lrvg	%r5, 24(%r12)
    cgije	%r10, 0, .LBB10_63
# %bb.25:                               # %bb.expand
    agr	%r5, %r1
    clgfi	%r5, 4096
    jh	.LBB10_7
# %bb.26:                               # %next.1350
    stc	%r5, 24(%r12)
    srl	%r5, 8
    stc	%r5, 25(%r12)
    mvhhi	30(%r12), 0
    mvhi	26(%r12), 0
    lghi	%r2, 1
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_27:                              # %bb.pop_word
    clgijl	%r10, 8, .LBB10_45
# %bb.28:                               # %next.1215
    lgr	%r2, %r12
    lgr	%r3, %r10
    brasl	%r14, frame_preserved_slot@PLT
    cgije	%r9, -1, .LBB10_44
# %bb.29:                               # %next.1222
    agr	%r8, %r12
    cgrjlh	%r2, %r8, .LBB10_45
# %bb.30:                               # %next.1230
    mvghi	0(%r8), 0
    j	.LBB10_46
.LBB10_31:                              # %next.1124
    lgrl	%r3, frame_movq@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB10_7
# %bb.32:                               # %bb.move
    aghi	%r9, -6
    clgijh	%r9, 1, .LBB10_7
# %bb.33:                               # %next.1360
    lghi	%r3, 1
    lgr	%r2, %r11
    brasl	%r14, frame_character@PLT
    stg	%r2, 184(%r15)                  # 8-byte Spill
    lghi	%r8, 3
    cgije	%r2, 37, .LBB10_35
# %bb.34:                               # %next.1360
    lghi	%r8, 1
.LBB10_35:                              # %next.1360
    lgr	%r10, %r8
    agr	%r10, %r9
    sllg	%r7, %r10, 3
    lrvg	%r2, 8(%r7,%r11)
    lgrl	%r3, frame_rsp@GOT
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB10_7
# %bb.36:                               # %next.1386
    cli	49(%r12), 0
    lghi	%r2, -1
    jlh	.LBB10_7
# %bb.37:                               # %next.1390
    cgije	%r9, 0, .LBB10_49
# %bb.38:                               # %next.1392
    sllg	%r1, %r8, 3
    lrvg	%r2, 0(%r11,%r1)
    lgr	%r3, %r6
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB10_45
# %bb.39:                               # %bb.address
    stg	%r6, 192(%r15)                  # 8-byte Spill
    llgc	%r0, 0(%r6)
    tmll	%r0, 7
    jne	.LBB10_45
# %bb.40:
    lg	%r1, 192(%r15)                  # 8-byte Reload
    llgc	%r2, 1(%r1)
    llgc	%r3, 2(%r1)
    sllg	%r2, %r2, 8
    llgc	%r4, 3(%r1)
    ogr	%r2, %r0
    sllg	%r0, %r3, 16
    llgc	%r3, 4(%r1)
    rosbg	%r0, %r4, 0, 39, 24
    ogr	%r0, %r2
    llgc	%r2, 5(%r1)
    sllg	%r3, %r3, 32
    llgc	%r4, 6(%r1)
    lgb	%r1, 7(%r1)
    rosbg	%r3, %r2, 0, 23, 40
    lr	%r3, %r0
    sllg	%r0, %r4, 48
    rosbg	%r0, %r1, 0, 7, 56
    ogr	%r0, %r3
    j	.LBB10_50
.LBB10_41:                              # %next.1183.bb.push_value_crit_edge
    srlg	%r1, %r5, 8
    lhi	%r0, 0
.LBB10_42:                              # %bb.push_value
    stc	%r5, 24(%r12)
    stc	%r1, 25(%r12)
    stc	%r0, 26(%r12)
    stc	%r0, 27(%r12)
    lgrl	%r4, frame_ir_push@GOT
    stc	%r0, 28(%r12)
    stc	%r0, 29(%r12)
    stc	%r0, 30(%r12)
    stc	%r0, 31(%r12)
    lgr	%r2, %r13
    lgr	%r3, %r6
    lgr	%r6, %r11
.LBB10_43:                              # %next.1479
    brasl	%r14, frame_write@PLT
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_44:                              # %bb.pop_ordinary
    cgije	%r2, 0, .LBB10_46
.LBB10_45:
    lghi	%r2, -1
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_46:                              # %bb.pop_value
    lgrl	%r4, frame_ir_pop@GOT
    lgr	%r2, %r13
    lgr	%r3, %r6
    lgr	%r5, %r10
    lgr	%r9, %r6
    lgr	%r6, %r11
    brasl	%r14, frame_write@PLT
    cghi	%r2, -1
    lghi	%r2, -1
    je	.LBB10_7
# %bb.47:                               # %next.1250
    lgr	%r4, %r9
    lay	%r6, -8(%r10)
    lgr	%r2, %r13
    lgr	%r3, %r12
    lgr	%r5, %r10
.LBB10_48:                              # %next.1250
    brasl	%r14, frame_release@PLT
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB10_49:
    stg	%r6, 192(%r15)                  # 8-byte Spill
    lghi	%r0, 0
.LBB10_50:                              # %next.1410
    lrvg	%r9, 24(%r12)
    clgrjle	%r9, %r0, .LBB10_45
# %bb.51:                               # %next.1417
    sgr	%r9, %r0
    cghsi	184(%r15), 37                   # 8-byte Folded Reload
    jlh	.LBB10_53
# %bb.52:                               # %next.1422
    lgr	%r2, %r12
    lgr	%r3, %r9
    brasl	%r14, frame_preserved_slot@PLT
    cgijlh	%r2, 0, .LBB10_45
.LBB10_53:                              # %bb.brackets
    lgr	%r2, %r11
    lgr	%r3, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 40, .LBB10_45
# %bb.54:                               # %next.1438
    la	%r3, 2(%r10)
    lgr	%r2, %r11
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 41, .LBB10_45
# %bb.55:                               # %next.1449
    cghsi	184(%r15), 37                   # 8-byte Folded Reload
    lghi	%r3, 2
    je	.LBB10_57
# %bb.56:                               # %next.1449
    la	%r3, 3(%r10)
.LBB10_57:                              # %next.1449
    lgr	%r2, %r11
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 44, .LBB10_45
# %bb.58:                               # %next.1463
    cghsi	184(%r15), 37                   # 8-byte Folded Reload
    lghi	%r1, 8
    je	.LBB10_60
# %bb.59:                               # %next.1463
    la	%r1, 32(%r7)
.LBB10_60:                              # %next.1463
    lrvg	%r2, 0(%r11,%r1)
    lghi	%r3, 56
    brasl	%r14, asmx_x86_register@PLT
    ltgr	%r6, %r2
    lg	%r3, 192(%r15)                  # 8-byte Reload
    lghi	%r2, -1
    je	.LBB10_7
# %bb.61:                               # %next.1479
    cghsi	184(%r15), 37                   # 8-byte Folded Reload
    jlh	.LBB10_65
# %bb.62:
    lgrl	%r4, frame_ir_store@GOT
    j	.LBB10_66
.LBB10_63:                              # %next.1322
    clgrjl	%r5, %r1, .LBB10_7
# %bb.64:                               # %next.1327
    lgr	%r0, %r5
    sgr	%r0, %r1
    lgr	%r2, %r13
    lgr	%r3, %r12
    lgr	%r4, %r6
    lgr	%r6, %r0
    j	.LBB10_48
.LBB10_65:                              # %next.1479
    lgrl	%r4, frame_ir_load@GOT
.LBB10_66:                              # %next.1479
    lgr	%r2, %r13
    lgr	%r5, %r9
    j	.LBB10_43
.Lfunc_end10:
    .size	x86_frame_instruction, .Lfunc_end10-x86_frame_instruction
    .cfi_endproc
                                        # -- End function
    .globl	risc_frame_register             # -- Begin function risc_frame_register
    .p2align	1
    .type	risc_frame_register,@function
risc_frame_register:                    # @risc_frame_register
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
    lgr	%r11, %r3
    lgr	%r12, %r4
    lgr	%r13, %r2
    cgijlh	%r3, 2, .LBB11_2
# %bb.1:
    lgrl	%r3, frame_x30@GOT
    cgijlh	%r12, 0, .LBB11_3
    j	.LBB11_4
.LBB11_2:                               # %entry
    lgrl	%r3, frame_ra@GOT
    cgije	%r12, 0, .LBB11_4
.LBB11_3:
    lgrl	%r3, frame_sp@GOT
.LBB11_4:                               # %entry
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB11_8
# %bb.5:                                # %entry
    cgije	%r11, 2, .LBB11_8
# %bb.6:                                # %next.1525
    cgijlh	%r12, 0, .LBB11_9
# %bb.7:
    lgrl	%r3, frame_x1@GOT
    j	.LBB11_10
.LBB11_8:                               # %bb.done
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.LBB11_9:                               # %next.1525
    lgrl	%r3, frame_x2@GOT
.LBB11_10:                              # %next.1525
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    jg	asmx_streq@PLT
.Lfunc_end11:
    .size	risc_frame_register, .Lfunc_end11-risc_frame_register
    .cfi_endproc
                                        # -- End function
    .globl	frame_rv_indirect_pointer       # -- Begin function frame_rv_indirect_pointer
    .p2align	1
    .type	frame_rv_indirect_pointer,@function
frame_rv_indirect_pointer:              # @frame_rv_indirect_pointer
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
    lgr	%r13, %r2
    lrvg	%r2, 8(%r2)
    cgijlh	%r3, 2, .LBB12_4
.LBB12_1:                               # %bb.register
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB12_20
# %bb.2:                                # %next.1634
    cli	0(%r2), 48
    je	.LBB12_20
# %bb.3:                                # %common.ret
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB12_4:                               # %next.1540
    lgr	%r10, %r3
    lgr	%r12, %r4
    cgije	%r5, 0, .LBB12_7
# %bb.5:                                # %bb.verifies_tail
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB12_20
# %bb.6:                                # %next.1556
    cli	0(%r2), 48
    je	.LBB12_9
    j	.LBB12_20
.LBB12_7:                               # %next.1544
    lgrl	%r3, frame_ra@GOT
    lgr	%r11, %r2
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB12_9
# %bb.8:                                # %risc_frame_register.exit
    lgrl	%r3, frame_x1@GOT
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB12_20
.LBB12_9:                               # %bb.link_verified
    lrvg	%r1, 16(%r13)
    cli	0(%r1), 44
    jlh	.LBB12_20
# %bb.10:                               # %next.1570
    cgije	%r10, 4, .LBB12_21
# %bb.11:                               # %next.1570
    cgije	%r10, 6, .LBB12_16
# %bb.12:                               # %next.1570
    cgijlh	%r10, 7, .LBB12_20
# %bb.13:                               # %next.1582
    lrvg	%r1, 32(%r13)
    cli	0(%r1), 40
    jlh	.LBB12_20
# %bb.14:                               # %next.1590
    lghi	%r3, 6
    lgr	%r2, %r13
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 41, .LBB12_20
# %bb.15:
    lghi	%r1, 40
    lghi	%r2, 24
    j	.LBB12_18
.LBB12_16:                              # %bb.displacement
    lrvg	%r1, 32(%r13)
    cli	0(%r1), 44
    jlh	.LBB12_20
# %bb.17:
    lghi	%r1, 24
    lghi	%r2, 40
.LBB12_18:                              # %bb.zero
    lrvg	%r2, 0(%r2,%r13)
    lb	%r11, 7(%r1,%r13)
    lb	%r10, 6(%r1,%r13)
    lb	%r0, 5(%r1,%r13)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lb	%r9, 4(%r1,%r13)
    lb	%r8, 3(%r1,%r13)
    lb	%r7, 2(%r1,%r13)
    lb	%r6, 1(%r1,%r13)
    lb	%r13, 0(%r1,%r13)
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB12_20
# %bb.19:                               # %next.1621
    llc	%r0, 7(%r12)
    llc	%r1, 6(%r12)
    llc	%r2, 5(%r12)
    llc	%r3, 0(%r12)
    llc	%r4, 1(%r12)
    llc	%r5, 2(%r12)
    llc	%r14, 3(%r12)
    llc	%r12, 4(%r12)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r12
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    je	.LBB12_22
.LBB12_20:                              # %bb.invalid
    lghi	%r2, 0
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB12_21:                              # %bb.register_form
    lrvg	%r2, 24(%r13)
    j	.LBB12_1
.LBB12_22:
    sllg	%r0, %r11, 56
    llgcr	%r1, %r13
    rosbg	%r1, %r6, 48, 55, 8
    rosbg	%r1, %r7, 40, 47, 16
    rosbg	%r1, %r8, 32, 39, 24
    risbg	%r2, %r9, 24, 159, 32
    rosbg	%r0, %r10, 8, 15, 48
    lr	%r2, %r1
    lg	%r1, 160(%r15)                  # 8-byte Reload
    rosbg	%r2, %r1, 16, 23, 40
    ogr	%r2, %r0
    j	.LBB12_1
.Lfunc_end12:
    .size	frame_rv_indirect_pointer, .Lfunc_end12-frame_rv_indirect_pointer
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lift_tail                  # -- Begin function asmx_lift_tail
    .p2align	1
    .type	asmx_lift_tail,@function
asmx_lift_tail:                         # @asmx_lift_tail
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
    aghi	%r15, -184
    .cfi_def_cfa_offset 344
    clgijhe	%r4, 2, .LBB13_2
.LBB13_1:                               # %common.ret
    lghi	%r2, 0
    lmg	%r7, %r15, 240(%r15)
    br	%r14
.LBB13_2:                               # %next.1653
    lgr	%r13, %r4
    lgr	%r12, %r5
    lgr	%r11, %r3
    lgr	%r10, %r2
    lrvg	%r8, 0(%r3)
    lrvg	%r9, 8(%r3)
    cgije	%r5, 3, .LBB13_10
# %bb.3:                                # %next.1653
    cgije	%r12, 2, .LBB13_8
# %bb.4:                                # %next.1653
    cgijlh	%r12, 1, .LBB13_1
# %bb.5:                                # %bb.x86
    lgrl	%r3, frame_jmp@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB13_7
# %bb.6:                                # %next.1666
    lgrl	%r3, frame_jmpq@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB13_1
.LBB13_7:                               # %bb.x86_operand
    cli	0(%r9), 42
    lghi	%r7, 1
    jlh	.LBB13_12
    j	.LBB13_13
.LBB13_8:                               # %bb.arm
    lgrl	%r3, frame_br@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r7, 1
    cgijlh	%r2, 0, .LBB13_13
# %bb.9:                                # %next.1688
    lgrl	%r3, frame_b@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB13_12
    j	.LBB13_1
.LBB13_10:                              # %bb.rv
    lgrl	%r3, frame_tail@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r7, 0
    cgijlh	%r2, 0, .LBB13_13
# %bb.11:                               # %next.1704
    lgrl	%r3, frame_j@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB13_14
.LBB13_12:                              # %bb.named_branch
    lgr	%r2, %r9
    lgr	%r3, %r6
    brasl	%r14, asmx_get_native_call_signature@PLT
    lghi	%r7, 0
    cgije	%r2, 0, .LBB13_1
.LBB13_13:                              # %common.ret.sink.split
    lg	%r0, 344(%r15)
    stg	%r7, 168(%r15)
    stg	%r0, 160(%r15)
    mvghi	176(%r15), 1
    lgr	%r2, %r10
    lgr	%r3, %r11
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, frame_direct_call@PLT
    lmg	%r7, %r15, 240(%r15)
    br	%r14
.LBB13_14:                              # %next.1712
    lgrl	%r3, frame_jr@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r7, 1
    cgijlh	%r2, 0, .LBB13_13
# %bb.15:                               # %next.1720
    lgrl	%r3, frame_jalr@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r13, 2, .LBB13_1
# %bb.16:                               # %next.1720
    cgije	%r2, 0, .LBB13_1
# %bb.17:                               # %next.1732
    lgr	%r2, %r9
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB13_1
# %bb.18:                               # %next.1737
    cli	0(%r2), 48
    jlh	.LBB13_1
    j	.LBB13_13
.Lfunc_end13:
    .size	asmx_lift_tail, .Lfunc_end13-asmx_lift_tail
    .cfi_endproc
                                        # -- End function
    .globl	risc_frame_instruction          # -- Begin function risc_frame_instruction
    .p2align	1
    .type	risc_frame_instruction,@function
risc_frame_instruction:                 # @risc_frame_instruction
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
    lgr	%r10, %r3
    lrvg	%r8, 0(%r3)
    lgr	%r11, %r5
    lgr	%r7, %r4
    lgr	%r13, %r2
    cgijlh	%r5, 2, .LBB14_2
# %bb.1:
    lgrl	%r3, frame_bl@GOT
    j	.LBB14_3
.LBB14_2:                               # %entry
    lgrl	%r3, frame_call@GOT
.LBB14_3:                               # %entry
    lg	%r12, 344(%r15)
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB14_5
# %bb.4:                                # %bb.call_form
    stg	%r12, 160(%r15)
    mvghi	176(%r15), 0
    mvghi	168(%r15), 0
    j	.LBB14_10
.LBB14_5:                               # %next.1808
    cgijlh	%r11, 2, .LBB14_7
# %bb.6:
    lgrl	%r3, frame_blr@GOT
    j	.LBB14_8
.LBB14_7:                               # %next.1808
    lgrl	%r3, frame_jalr@GOT
.LBB14_8:                               # %next.1808
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB14_11
# %bb.9:                                # %bb.indirect_call
    stg	%r12, 160(%r15)
    mvghi	176(%r15), 0
    mvghi	168(%r15), 1
.LBB14_10:                              # %bb.call_form
    lgr	%r2, %r13
    lgr	%r3, %r10
    lgr	%r4, %r7
    lgr	%r5, %r11
    brasl	%r14, frame_direct_call@PLT
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB14_11:                              # %next.1821
    cgijlh	%r11, 2, .LBB14_13
# %bb.12:
    lgrl	%r3, frame_add@GOT
    j	.LBB14_14
.LBB14_13:                              # %next.1821
    lgrl	%r3, frame_addi@GOT
.LBB14_14:                              # %next.1821
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    ltgr	%r9, %r2
    je	.LBB14_32
.LBB14_15:                              # %bb.adjust
    lghi	%r2, 0
    cgijlh	%r7, 6, .LBB14_68
# %bb.16:                               # %next.1897
    lrvg	%r8, 8(%r10)
    lgrl	%r3, frame_sp@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB14_19
# %bb.17:                               # %next.1897
    cgije	%r11, 2, .LBB14_19
# %bb.18:                               # %next.1525.i
    lgrl	%r3, frame_x2@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
.LBB14_19:                              # %risc_frame_register.exit
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB14_68
# %bb.20:                               # %next.1907
    cli	49(%r6), 0
    lghi	%r2, -1
    jlh	.LBB14_68
# %bb.21:                               # %next.1911
    lrvg	%r2, 24(%r10)
    lghi	%r4, 1
    lgr	%r3, %r11
    brasl	%r14, risc_frame_register@PLT
    cgije	%r2, 0, .LBB14_66
# %bb.22:                               # %next.1921
    lghi	%r3, 2
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 44, .LBB14_66
# %bb.23:                               # %next.1929
    lghi	%r3, 4
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 44, .LBB14_66
# %bb.24:                               # %next.1937
    lrvg	%r1, 40(%r10)
    cli	0(%r1), 35
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    agr	%r2, %r1
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB14_66
# %bb.25:                               # %next.1953
    lrvg	%r1, 0(%r12)
    lghi	%r2, -1
    cgijlh	%r11, 2, .LBB14_29
# %bb.26:                               # %next.1957
    cgijl	%r1, 0, .LBB14_68
# %bb.27:                               # %next.1961
    cgijlh	%r9, 0, .LBB14_29
# %bb.28:
    lcgr	%r1, %r1
.LBB14_29:                              # %bb.width
    tmll	%r1, 7
    jne	.LBB14_68
# %bb.30:                               # %next.1971
    lrvg	%r5, 24(%r6)
    lgr	%r0, %r5
    sgr	%r0, %r1
    clgfi	%r0, 4096
    jh	.LBB14_68
# %bb.31:                               # %next.1980
    lgr	%r2, %r13
    lgr	%r3, %r6
    lgr	%r4, %r12
    lgr	%r6, %r0
    brasl	%r14, frame_release@PLT
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB14_32:                              # %next.1834
    cgijlh	%r11, 2, .LBB14_36
# %bb.33:                               # %next.1836
    lgrl	%r3, frame_sub@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB14_15
# %bb.34:                               # %next.1844
    lgr	%r2, %r13
    lgr	%r3, %r10
    lgr	%r4, %r7
    lgr	%r5, %r6
    lgr	%r9, %r6
    lgr	%r6, %r12
    brasl	%r14, arm_frame_special@PLT
    cgijlh	%r2, 0, .LBB14_68
# %bb.35:
    lgr	%r6, %r9
    lgrl	%r3, frame_str@GOT
    j	.LBB14_37
.LBB14_36:
    lgrl	%r3, frame_sd@GOT
.LBB14_37:                              # %bb.memory
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    ltgr	%r9, %r2
    jlh	.LBB14_42
# %bb.38:                               # %next.2006
    cgijlh	%r11, 2, .LBB14_40
# %bb.39:
    lgrl	%r3, frame_ldr@GOT
    j	.LBB14_41
.LBB14_40:                              # %next.2006
    lgrl	%r3, frame_ld@GOT
.LBB14_41:                              # %next.2006
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB14_67
.LBB14_42:                              # %bb.memory_form
    cgijlh	%r11, 2, .LBB14_54
# %bb.43:                               # %next.2021
    lghi	%r2, 0
    cgije	%r7, 8, .LBB14_45
# %bb.44:                               # %next.2021
    cgijlh	%r7, 6, .LBB14_68
.LBB14_45:                              # %next.2030
    lgr	%r8, %r9
    lrvg	%r2, 32(%r10)
    lghi	%r3, 2
    lghi	%r4, 1
    brasl	%r14, risc_frame_register@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB14_68
# %bb.46:                               # %next.2040
    tm	24(%r6), 15
    lghi	%r2, -1
    jne	.LBB14_68
# %bb.47:                               # %next.2046
    lghi	%r3, 3
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 91, .LBB14_66
# %bb.48:                               # %next.2054
    lghi	%r3, 7
    cgije	%r7, 8, .LBB14_50
# %bb.49:                               # %next.2054
    lghi	%r3, 5
.LBB14_50:                              # %next.2054
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 93, .LBB14_66
# %bb.51:                               # %next.2065
    lghi	%r9, 0
    cgije	%r7, 6, .LBB14_61
# %bb.52:                               # %next.2067
    lghi	%r3, 5
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cghi	%r2, 44
    lghi	%r2, -1
    jlh	.LBB14_68
# %bb.53:                               # %next.2075
    lrvg	%r1, 48(%r10)
    cli	0(%r1), 35
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    agr	%r2, %r1
    j	.LBB14_59
.LBB14_54:                              # %bb.rv_memory
    lghi	%r2, 0
    cgijlh	%r7, 7, .LBB14_68
# %bb.55:                               # %next.2088
    lgr	%r8, %r9
    lrvg	%r2, 40(%r10)
    lghi	%r4, 1
    lgr	%r3, %r11
    brasl	%r14, risc_frame_register@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB14_68
# %bb.56:                               # %next.2098
    lghi	%r3, 4
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cghi	%r2, 40
    lghi	%r2, -1
    jlh	.LBB14_68
# %bb.57:                               # %next.2106
    lghi	%r3, 6
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cghi	%r2, 41
    lghi	%r2, -1
    jlh	.LBB14_68
# %bb.58:                               # %next.2114
    lrvg	%r2, 24(%r10)
.LBB14_59:                              # %bb.displacement_value
    lgr	%r3, %r12
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB14_66
# %bb.60:                               # %next.2123
    lrvg	%r9, 0(%r12)
.LBB14_61:                              # %bb.memory_address
    cli	49(%r6), 0
    lghi	%r2, -1
    jlh	.LBB14_68
# %bb.62:                               # %next.2129
    lghi	%r3, 2
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 44, .LBB14_66
# %bb.63:                               # %next.2129
    risbg	%r0, %r9, 61, 191, 0
    jlh	.LBB14_66
# %bb.64:                               # %next.2141
    lrvg	%r4, 24(%r6)
    lghi	%r2, -1
    clgrjle	%r4, %r9, .LBB14_68
# %bb.65:                               # %next.2148
    lrvg	%r3, 8(%r10)
    sgr	%r4, %r9
    stg	%r8, 168(%r15)
    stg	%r12, 160(%r15)
    lgr	%r2, %r13
    lgr	%r5, %r11
    brasl	%r14, risc_frame_slot@PLT
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB14_66:
    lghi	%r2, -1
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB14_67:
    lghi	%r2, 0
.LBB14_68:                              # %common.ret
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end14:
    .size	risc_frame_instruction, .Lfunc_end14-risc_frame_instruction
    .cfi_endproc
                                        # -- End function
    .globl	risc_frame_slot                 # -- Begin function risc_frame_slot
    .p2align	1
    .type	risc_frame_slot,@function
risc_frame_slot:                        # @risc_frame_slot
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
    lg	%r8, 328(%r15)
    ltgr	%r12, %r4
    lgr	%r9, %r5
    lgr	%r10, %r3
    lgr	%r13, %r2
    je	.LBB15_9
# %bb.1:                                # %bb.next.i.preheader
    la	%r1, 224(%r6)
    lghi	%r2, 200
.LBB15_2:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r0, -8(%r1)
    cgrje	%r0, %r12, .LBB15_5
# %bb.3:                                # %next.33.i
                                        #   in Loop: Header=BB15_2 Depth=1
    lrvg	%r0, 0(%r1)
    cgrje	%r0, %r12, .LBB15_6
# %bb.4:                                # %next.33.i.1
                                        #   in Loop: Header=BB15_2 Depth=1
    la	%r2, 16(%r2)
    clgfi	%r2, 296
    la	%r1, 16(%r1)
    jl	.LBB15_2
    j	.LBB15_9
.LBB15_5:                               # %frame_preserved_slot.exitsplit
    aghi	%r1, -8
.LBB15_6:                               # %frame_preserved_slot.exit
    cgije	%r1, 0, .LBB15_9
# %bb.7:                                # %frame_preserved_slot.exit
    risbg	%r0, %r8, 63, 191, 0
    lghi	%r2, -1
    je	.LBB15_9
.LBB15_8:                               # %common.ret
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB15_9:                               # %next.2191
    cgijlh	%r9, 2, .LBB15_11
# %bb.10:
    lgrl	%r3, frame_x30@GOT
    j	.LBB15_12
.LBB15_11:                              # %next.2191
    lgrl	%r3, frame_ra@GOT
.LBB15_12:                              # %next.2191
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB15_15
# %bb.13:                               # %next.2191
    cgije	%r9, 2, .LBB15_15
# %bb.14:                               # %next.1525.i
    lgrl	%r3, frame_x1@GOT
    lgr	%r2, %r10
    brasl	%r14, asmx_streq@PLT
.LBB15_15:                              # %risc_frame_register.exit
    lg	%r11, 320(%r15)
    cgije	%r2, 0, .LBB15_19
# %bb.16:                               # %next.2201
    cgije	%r8, 0, .LBB15_22
# %bb.17:                               # %bb.save_link
    cli	50(%r6), 0
    je	.LBB15_35
# %bb.18:                               # %next.2217
    srlg	%r0, %r12, 8
    srlg	%r1, %r12, 16
    srlg	%r2, %r12, 24
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 32(%r6)
    stc	%r14, 39(%r6)
    stc	%r5, 38(%r6)
    stc	%r4, 37(%r6)
    stc	%r3, 36(%r6)
    stc	%r2, 35(%r6)
    stc	%r1, 34(%r6)
    stc	%r0, 33(%r6)
    stcy	%r14, 8199(%r11)
    stcy	%r5, 8198(%r11)
    stcy	%r4, 8197(%r11)
    stcy	%r3, 8196(%r11)
    stcy	%r2, 8195(%r11)
    stcy	%r1, 8194(%r11)
    lgrl	%r3, frame_ir_kill@GOT
    stcy	%r0, 8193(%r11)
    lay	%r4, 8192(%r11)
    lghi	%r5, 0
    stcy	%r12, 8192(%r11)
    lgr	%r2, %r11
    j	.LBB15_40
.LBB15_19:                              # %bb.value_register
    cgijlh	%r9, 2, .LBB15_24
# %bb.20:                               # %bb.arm_name
    lghi	%r3, 120
    lgr	%r2, %r10
    lgr	%r4, %r11
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB15_35
# %bb.21:                               # %next.2251
    lgr	%r10, %r2
    brasl	%r14, asmx_arm_preserved_index@PLT
    cgijlh	%r2, -1, .LBB15_26
    j	.LBB15_32
.LBB15_22:                              # %next.2203
    lrvg	%r0, 32(%r6)
    lghi	%r2, -1
    cgrjlh	%r0, %r12, .LBB15_8
# %bb.23:                               # %next.2210
    mvi	50(%r6), 1
    j	.LBB15_41
.LBB15_24:                              # %next.2235
    lgr	%r2, %r10
    brasl	%r14, asmx_rv_register@PLT
    cgije	%r2, 0, .LBB15_35
# %bb.25:                               # %next.2240
    lgr	%r10, %r2
    brasl	%r14, asmx_rv_preserved_index@PLT
    cgije	%r2, -1, .LBB15_32
.LBB15_26:                              # %next.2258
    sllg	%r1, %r2, 3
    lrvg	%r0, 216(%r1,%r6)
    cgije	%r8, 0, .LBB15_29
# %bb.27:                               # %bb.save_preserved
    cgijlh	%r0, 0, .LBB15_32
# %bb.28:                               # %next.2276
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r2, %r12
    srl	%r2, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 216(%r1,%r6)
    lr	%r9, %r12
    srl	%r9, 24
    stc	%r14, 223(%r1,%r6)
    stc	%r5, 222(%r1,%r6)
    stc	%r4, 221(%r1,%r6)
    stc	%r3, 220(%r1,%r6)
    lgrl	%r3, frame_ir_push@GOT
    stc	%r9, 219(%r1,%r6)
    stc	%r2, 218(%r1,%r6)
    stc	%r0, 217(%r1,%r6)
    j	.LBB15_39
.LBB15_29:                              # %next.2267
    cgrjlh	%r12, %r0, .LBB15_31
# %bb.30:                               # %bb.restore_preserved
    lgrl	%r3, frame_ir_pop@GOT
    lghi	%r0, 0
    stg	%r0, 216(%r1,%r6)
    j	.LBB15_39
.LBB15_31:                              # %next.2272
    cgije	%r0, 0, .LBB15_35
.LBB15_32:                              # %next.2287
    lrvg	%r0, 32(%r6)
    cgije	%r8, 0, .LBB15_36
# %bb.33:                               # %bb.store
    lgrl	%r3, frame_ir_store@GOT
    cgrjlh	%r0, %r12, .LBB15_39
# %bb.34:                               # %next.2305
    mvghi	32(%r6), 0
    j	.LBB15_39
.LBB15_35:
    lghi	%r2, -1
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB15_36:                              # %next.2294
    lghi	%r2, -1
    cgrje	%r0, %r12, .LBB15_8
# %bb.37:                               # %next.2296
    cli	0(%r10), 48
    je	.LBB15_8
# %bb.38:
    lgrl	%r3, frame_ir_load@GOT
.LBB15_39:                              # %bb.output
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r2, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stcy	%r12, 8192(%r11)
    srl	%r12, 24
    stcy	%r14, 8199(%r11)
    stcy	%r5, 8198(%r11)
    stcy	%r4, 8197(%r11)
    stcy	%r2, 8196(%r11)
    stcy	%r12, 8195(%r11)
    stcy	%r1, 8194(%r11)
    lay	%r4, 8192(%r11)
    stcy	%r0, 8193(%r11)
    lgr	%r2, %r11
    lgr	%r5, %r10
.LBB15_40:                              # %bb.output
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    lghi	%r2, -1
    je	.LBB15_8
.LBB15_41:                              # %bb.output
    lghi	%r2, 1
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end15:
    .size	risc_frame_slot, .Lfunc_end15-risc_frame_slot
    .cfi_endproc
                                        # -- End function
    .globl	arm_frame_special               # -- Begin function arm_frame_special
    .p2align	1
    .type	arm_frame_special,@function
arm_frame_special:                      # @arm_frame_special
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
    lgr	%r10, %r3
    lrvg	%r13, 0(%r3)
    lgrl	%r3, frame_stp@GOT
    lgr	%r11, %r5
    lgr	%r7, %r4
    lgr	%r12, %r2
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    ltgr	%r9, %r2
    jlh	.LBB16_2
# %bb.1:                                # %next.2337
    lgrl	%r3, frame_ldp@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB16_18
.LBB16_2:                               # %bb.pair
    lghi	%r13, 0
    clgijl	%r7, 8, .LBB16_39
# %bb.3:                                # %next.2407
    lrvg	%r2, 48(%r10)
    lgrl	%r3, frame_sp@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB16_39
# %bb.4:                                # %next.2417
    cli	49(%r11), 0
    lghi	%r13, -1
    jlh	.LBB16_39
# %bb.5:                                # %next.2421
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB16_39
# %bb.6:                                # %next.2429
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 44
    jlh	.LBB16_39
# %bb.7:                                # %next.2437
    lrvg	%r1, 40(%r10)
    cli	0(%r1), 91
    jlh	.LBB16_39
# %bb.8:                                # %next.2445
    lrvg	%r8, 24(%r11)
    lghi	%r3, 7
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgije	%r2, 93, .LBB16_25
# %bb.9:                                # %next.2445
    cijlh	%r2, 44, .LBB16_39
# %bb.10:                               # %next.2460
    risbg	%r0, %r7, 0, 190, 0
    cgijlh	%r0, 10, .LBB16_39
# %bb.11:                               # %next.2469
    lghi	%r3, 9
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 93, .LBB16_39
# %bb.12:                               # %next.2477
    lrvg	%r1, 64(%r10)
    cli	0(%r1), 35
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    agr	%r2, %r1
    lgr	%r3, %r6
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB16_39
# %bb.13:                               # %next.2486
    lrvg	%r2, 0(%r6)
    cgijlh	%r7, 11, .LBB16_31
# %bb.14:                               # %next.2490
    lgr	%r7, %r2
    lghi	%r3, 10
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 33, .LBB16_39
# %bb.15:                               # %next.2490
    cgijhe	%r7, 0, .LBB16_39
# %bb.16:                               # %next.2502
    sgr	%r8, %r7
    clgfi	%r8, 4096
    jh	.LBB16_39
# %bb.17:                               # %next.2509
    stc	%r8, 24(%r11)
    lr	%r0, %r8
    srl	%r0, 8
    stc	%r0, 25(%r11)
    mvhhi	30(%r11), 0
    mvhi	26(%r11), 0
    lghi	%r2, 0
    j	.LBB16_31
.LBB16_18:                              # %next.2345
    lgrl	%r3, frame_mov@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    lghi	%r13, 0
    cgije	%r2, 0, .LBB16_39
# %bb.19:                               # %next.2345
    cgijlh	%r7, 4, .LBB16_39
# %bb.20:                               # %next.2357
    lrvg	%r2, 8(%r10)
    lgrl	%r3, frame_x29@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB16_39
# %bb.21:                               # %next.2367
    lrvg	%r2, 24(%r10)
    lgrl	%r3, frame_sp@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB16_39
# %bb.22:                               # %next.2377
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    lghi	%r13, -1
    jlh	.LBB16_39
# %bb.23:                               # %next.2385
    llc	%r0, 303(%r11)
    llc	%r1, 302(%r11)
    llc	%r2, 301(%r11)
    llc	%r3, 296(%r11)
    llc	%r4, 297(%r11)
    llc	%r5, 298(%r11)
    llc	%r14, 299(%r11)
    llc	%r11, 300(%r11)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r11
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    je	.LBB16_39
# %bb.24:                               # %next.2389
    lgrl	%r4, frame_ir_kill_result@GOT
    lgrl	%r0, frame_x29@GOT
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r3, %r6
    lgr	%r6, %r0
    brasl	%r14, frame_write@PLT
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB16_25:                              # %bb.after_bracket
    lghi	%r2, 0
    cgije	%r7, 8, .LBB16_31
# %bb.26:                               # %bb.after_bracket
    cgijlh	%r7, 10, .LBB16_39
# %bb.27:                               # %next.2521
    lghi	%r3, 8
    lgr	%r2, %r10
    brasl	%r14, frame_character@PLT
    cgijlh	%r2, 44, .LBB16_39
# %bb.28:                               # %next.2529
    lrvg	%r1, 72(%r10)
    cli	0(%r1), 35
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    agr	%r2, %r1
    lgr	%r3, %r6
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB16_39
# %bb.29:                               # %next.2538
    lrvg	%r0, 0(%r6)
    clgrjl	%r8, %r0, .LBB16_39
# %bb.30:                               # %next.2545
    lgr	%r1, %r8
    sgr	%r1, %r0
    lghi	%r2, 0
    j	.LBB16_32
.LBB16_31:
    lgr	%r1, %r8
.LBB16_32:                              # %bb.access
    lgr	%r0, %r8
    ogr	%r0, %r1
    tmll	%r0, 15
    jne	.LBB16_39
# %bb.33:                               # %bb.access
    risbg	%r0, %r2, 61, 191, 0
    jlh	.LBB16_39
# %bb.34:                               # %bb.access
    clgrjle	%r8, %r2, .LBB16_39
# %bb.35:                               # %next.2566
    lgr	%r7, %r8
    sgr	%r7, %r2
    clgijl	%r7, 16, .LBB16_39
# %bb.36:                               # %next.2573
    stg	%r1, 176(%r15)                  # 8-byte Spill
    lrvg	%r3, 8(%r10)
    stg	%r9, 168(%r15)
    lghi	%r5, 2
    stg	%r6, 184(%r15)                  # 8-byte Spill
    stg	%r6, 160(%r15)
    lgr	%r2, %r12
    lgr	%r4, %r7
    lgr	%r6, %r11
    brasl	%r14, risc_frame_slot@PLT
    cgijlh	%r2, 1, .LBB16_39
# %bb.37:                               # %next.2593
    lrvg	%r3, 24(%r10)
    aghi	%r7, -8
    stg	%r9, 168(%r15)
    lghi	%r5, 2
    lg	%r10, 184(%r15)                 # 8-byte Reload
    stg	%r10, 160(%r15)
    lgr	%r2, %r12
    lgr	%r4, %r7
    lgr	%r6, %r11
    brasl	%r14, risc_frame_slot@PLT
    cgijlh	%r2, 1, .LBB16_39
# %bb.38:                               # %next.2615
    cg	%r8, 176(%r15)                  # 8-byte Folded Reload
    lghi	%r13, 1
    jlh	.LBB16_40
.LBB16_39:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB16_40:                              # %next.2620
    lgr	%r4, %r10
    lgr	%r2, %r12
    lgr	%r3, %r11
    lgr	%r5, %r8
    lg	%r6, 176(%r15)                  # 8-byte Reload
    brasl	%r14, frame_release@PLT
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.Lfunc_end16:
    .size	arm_frame_special, .Lfunc_end16-arm_frame_special
    .cfi_endproc
                                        # -- End function
    .globl	arm_stack_offset                # -- Begin function arm_stack_offset
    .p2align	1
    .type	arm_stack_offset,@function
arm_stack_offset:                       # @arm_stack_offset
    .cfi_startproc
# %bb.0:                                # %entry
    cli	0(%r2), 35
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    agr	%r2, %r0
    jg	asmx_literal@PLT
.Lfunc_end17:
    .size	arm_stack_offset, .Lfunc_end17-arm_stack_offset
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lift_stack                 # -- Begin function asmx_lift_stack
    .p2align	1
    .type	asmx_lift_stack,@function
asmx_lift_stack:                        # @asmx_lift_stack
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lg	%r0, 328(%r15)
    lgr	%r13, %r6
    cgijlh	%r5, 1, .LBB18_3
# %bb.1:                                # %next.2661
    lgr	%r5, %r13
    lgr	%r6, %r0
    brasl	%r14, x86_frame_instruction@PLT
    cgijlh	%r2, 1, .LBB18_5
# %bb.2:                                # %next.2676
    mvghi	40(%r13), 0
    j	.LBB18_4
.LBB18_3:                               # %bb.risc
    stg	%r0, 160(%r15)
    lgr	%r6, %r13
    brasl	%r14, risc_frame_instruction@PLT
    cgijlh	%r2, 1, .LBB18_5
.LBB18_4:                               # %bb.used
    mvi	48(%r13), 1
    lghi	%r2, 1
.LBB18_5:                               # %bb.done
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.Lfunc_end18:
    .size	asmx_lift_stack, .Lfunc_end18-asmx_lift_stack
    .cfi_endproc
                                        # -- End function
    .type	frame_call,@object              # @frame_call
    .section	.rodata,"a",@progbits
    .globl	frame_call
frame_call:
    .asciz	"call"
    .size	frame_call, 5

    .type	frame_callq,@object             # @frame_callq
    .globl	frame_callq
frame_callq:
    .asciz	"callq"
    .size	frame_callq, 6

    .type	frame_bl,@object                # @frame_bl
    .globl	frame_bl
frame_bl:
    .asciz	"bl"
    .size	frame_bl, 3

    .type	frame_blr,@object               # @frame_blr
    .globl	frame_blr
frame_blr:
    .asciz	"blr"
    .size	frame_blr, 4

    .type	frame_jalr,@object              # @frame_jalr
    .globl	frame_jalr
frame_jalr:
    .asciz	"jalr"
    .size	frame_jalr, 5

    .type	frame_jmp,@object               # @frame_jmp
    .globl	frame_jmp
frame_jmp:
    .asciz	"jmp"
    .size	frame_jmp, 4

    .type	frame_jmpq,@object              # @frame_jmpq
    .globl	frame_jmpq
frame_jmpq:
    .asciz	"jmpq"
    .size	frame_jmpq, 5

    .type	frame_b,@object                 # @frame_b
    .globl	frame_b
frame_b:
    .asciz	"b"
    .size	frame_b, 2

    .type	frame_br,@object                # @frame_br
    .globl	frame_br
frame_br:
    .asciz	"br"
    .size	frame_br, 3

    .type	frame_j,@object                 # @frame_j
    .globl	frame_j
frame_j:
    .asciz	"j"
    .size	frame_j, 2

    .type	frame_jr,@object                # @frame_jr
    .globl	frame_jr
frame_jr:
    .asciz	"jr"
    .size	frame_jr, 3

    .type	frame_tail,@object              # @frame_tail
    .globl	frame_tail
frame_tail:
    .asciz	"tail"
    .size	frame_tail, 5

    .type	frame_push,@object              # @frame_push
    .globl	frame_push
frame_push:
    .asciz	"pushq"
    .size	frame_push, 6

    .type	frame_pop,@object               # @frame_pop
    .globl	frame_pop
frame_pop:
    .asciz	"popq"
    .size	frame_pop, 5

    .type	frame_subq,@object              # @frame_subq
    .globl	frame_subq
frame_subq:
    .asciz	"subq"
    .size	frame_subq, 5

    .type	frame_addq,@object              # @frame_addq
    .globl	frame_addq
frame_addq:
    .asciz	"addq"
    .size	frame_addq, 5

    .type	frame_movq,@object              # @frame_movq
    .globl	frame_movq
frame_movq:
    .asciz	"movq"
    .size	frame_movq, 5

    .type	frame_sub,@object               # @frame_sub
    .globl	frame_sub
frame_sub:
    .asciz	"sub"
    .size	frame_sub, 4

    .type	frame_add,@object               # @frame_add
    .globl	frame_add
frame_add:
    .asciz	"add"
    .size	frame_add, 4

    .type	frame_addi,@object              # @frame_addi
    .globl	frame_addi
frame_addi:
    .asciz	"addi"
    .size	frame_addi, 5

    .type	frame_str,@object               # @frame_str
    .globl	frame_str
frame_str:
    .asciz	"str"
    .size	frame_str, 4

    .type	frame_ldr,@object               # @frame_ldr
    .globl	frame_ldr
frame_ldr:
    .asciz	"ldr"
    .size	frame_ldr, 4

    .type	frame_stp,@object               # @frame_stp
    .globl	frame_stp
frame_stp:
    .asciz	"stp"
    .size	frame_stp, 4

    .type	frame_ldp,@object               # @frame_ldp
    .globl	frame_ldp
frame_ldp:
    .asciz	"ldp"
    .size	frame_ldp, 4

    .type	frame_mov,@object               # @frame_mov
    .globl	frame_mov
frame_mov:
    .asciz	"mov"
    .size	frame_mov, 4

    .type	frame_x29,@object               # @frame_x29
    .globl	frame_x29
frame_x29:
    .asciz	"x29"
    .size	frame_x29, 4

    .type	frame_sd,@object                # @frame_sd
    .globl	frame_sd
frame_sd:
    .asciz	"sd"
    .size	frame_sd, 3

    .type	frame_ld,@object                # @frame_ld
    .globl	frame_ld
frame_ld:
    .asciz	"ld"
    .size	frame_ld, 3

    .type	frame_rsp,@object               # @frame_rsp
    .globl	frame_rsp
frame_rsp:
    .asciz	"%rsp"
    .size	frame_rsp, 5

    .type	frame_sp,@object                # @frame_sp
    .globl	frame_sp
frame_sp:
    .asciz	"sp"
    .size	frame_sp, 3

    .type	frame_x2,@object                # @frame_x2
    .globl	frame_x2
frame_x2:
    .asciz	"x2"
    .size	frame_x2, 3

    .type	frame_ra,@object                # @frame_ra
    .globl	frame_ra
frame_ra:
    .asciz	"ra"
    .size	frame_ra, 3

    .type	frame_x1,@object                # @frame_x1
    .globl	frame_x1
frame_x1:
    .asciz	"x1"
    .size	frame_x1, 3

    .type	frame_x30,@object               # @frame_x30
    .globl	frame_x30
frame_x30:
    .asciz	"x30"
    .size	frame_x30, 4

    .type	frame_rax,@object               # @frame_rax
    .globl	frame_rax
frame_rax:
    .asciz	"rax"
    .size	frame_rax, 4

    .type	frame_ir_call,@object           # @frame_ir_call
    .globl	frame_ir_call
frame_ir_call:
    .asciz	"    call #b, #s"
    .size	frame_ir_call, 16

    .type	frame_ir_call_void,@object      # @frame_ir_call_void
    .globl	frame_ir_call_void
frame_ir_call_void:
    .asciz	"    call_void #s"
    .size	frame_ir_call_void, 17

    .type	frame_ir_icall,@object          # @frame_ir_icall
    .globl	frame_ir_icall
frame_ir_icall:
    .asciz	"    .asmx_icall #b, #s, #c"
    .size	frame_ir_icall, 27

    .type	frame_ir_icall_void,@object     # @frame_ir_icall_void
    .globl	frame_ir_icall_void
frame_ir_icall_void:
    .asciz	"    .asmx_icall_void #s, #c"
    .size	frame_ir_icall_void, 28

    .type	frame_ir_tail_return,@object    # @frame_ir_tail_return
    .globl	frame_ir_tail_return
frame_ir_tail_return:
    .asciz	"\n    ret #s\n"
    .size	frame_ir_tail_return, 13

    .type	frame_ir_tail_void,@object      # @frame_ir_tail_void
    .globl	frame_ir_tail_void
frame_ir_tail_void:
    .asciz	"\n    ret\n"
    .size	frame_ir_tail_void, 10

    .type	frame_ir_parameter,@object      # @frame_ir_parameter
    .globl	frame_ir_parameter
frame_ir_parameter:
    .asciz	", #s"
    .size	frame_ir_parameter, 5

    .type	frame_ir_store,@object          # @frame_ir_store
    .globl	frame_ir_store
frame_ir_store:
    .asciz	"    mov __asmx_stack_#0, #s\n"
    .size	frame_ir_store, 29

    .type	frame_ir_load,@object           # @frame_ir_load
    .globl	frame_ir_load
frame_ir_load:
    .asciz	"    mov #s, __asmx_stack_#0\n"
    .size	frame_ir_load, 29

    .type	frame_ir_push,@object           # @frame_ir_push
    .globl	frame_ir_push
frame_ir_push:
    .asciz	"    .asmx_stack_copy __asmx_stack_#0, #s\n"
    .size	frame_ir_push, 42

    .type	frame_ir_pop,@object            # @frame_ir_pop
    .globl	frame_ir_pop
frame_ir_pop:
    .asciz	"    .asmx_stack_copy #s, __asmx_stack_#0\n"
    .size	frame_ir_pop, 42

    .type	frame_ir_kill,@object           # @frame_ir_kill
    .globl	frame_ir_kill
frame_ir_kill:
    .asciz	"    .asmx_kill __asmx_stack_#0\n"
    .size	frame_ir_kill, 32

    .type	frame_ir_kill_result,@object    # @frame_ir_kill_result
    .globl	frame_ir_kill_result
frame_ir_kill_result:
    .asciz	"    .asmx_kill #s\n"
    .size	frame_ir_kill_result, 19

    .type	frame_ir_signed,@object         # @frame_ir_signed
    .globl	frame_ir_signed
frame_ir_signed:
    .asciz	"    mov32s #s, #s\n"
    .size	frame_ir_signed, 19

    .type	frame_ir_fp_copy,@object        # @frame_ir_fp_copy
    .globl	frame_ir_fp_copy
frame_ir_fp_copy:
    .asciz	"    mov #s, __asmx_call_result\n"
    .size	frame_ir_fp_copy, 32

    .type	frame_ir_fp_temp,@object        # @frame_ir_fp_temp
    .globl	frame_ir_fp_temp
frame_ir_fp_temp:
    .asciz	"__asmx_call_result"
    .size	frame_ir_fp_temp, 19

    .type	frame_ir_vector_temp,@object    # @frame_ir_vector_temp
    .globl	frame_ir_vector_temp
frame_ir_vector_temp:
    .asciz	"__asmx_call_vector"
    .size	frame_ir_vector_temp, 19

    .type	frame_ir_vector_copy,@object    # @frame_ir_vector_copy
    .globl	frame_ir_vector_copy
frame_ir_vector_copy:
    .asciz	"    mov __asmx_v_#s_#0, __asmx_v___asmx_call_vector_#0\n"
    .size	frame_ir_vector_copy, 56

    .type	frame_arm_fp_upper,@object      # @frame_arm_fp_upper
    .globl	frame_arm_fp_upper
frame_arm_fp_upper:
    .asciz	"    .asmx_kill __asmx_v_#s_1\n"
    .size	frame_arm_fp_upper, 30

    .type	frame_ir_rv_unbox,@object       # @frame_ir_rv_unbox
    .globl	frame_ir_rv_unbox
frame_ir_rv_unbox:
    .asciz	"    lshr __asmx_call_top, #b, 32\n    eq __asmx_call_boxed, __asmx_call_top, 0xffffffff\n    select __asmx_call_fp_#0, __asmx_call_boxed, #b, 0x7fc00000\n"
    .size	frame_ir_rv_unbox, 152

    .type	frame_ir_rv_argument,@object    # @frame_ir_rv_argument
    .globl	frame_ir_rv_argument
frame_ir_rv_argument:
    .asciz	", __asmx_call_fp_#0"
    .size	frame_ir_rv_argument, 20

    .type	frame_x86_fp_clobbers,@object   # @frame_x86_fp_clobbers
    .globl	frame_x86_fp_clobbers
frame_x86_fp_clobbers:
    .asciz	"    .asmx_kill #s_f32\n    .asmx_kill #s_mid\n    .asmx_kill #s_lo\n    .asmx_kill __asmx_v_#s_1\n    .asmx_kill __asmx_v_#s_2\n    .asmx_kill __asmx_v_#s_3\n"
    .size	frame_x86_fp_clobbers, 153

    .type	frame_arm_fp_clobbers,@object   # @frame_arm_fp_clobbers
    .globl	frame_arm_fp_clobbers
frame_arm_fp_clobbers:
    .asciz	"    .asmx_kill v0\n    .asmx_kill v1\n    .asmx_kill v2\n    .asmx_kill v3\n    .asmx_kill v4\n    .asmx_kill v5\n    .asmx_kill v6\n    .asmx_kill v7\n    .asmx_kill v16\n    .asmx_kill v17\n    .asmx_kill v18\n    .asmx_kill v19\n    .asmx_kill v20\n    .asmx_kill v21\n    .asmx_kill v22\n    .asmx_kill v23\n    .asmx_kill v24\n    .asmx_kill v25\n    .asmx_kill v26\n    .asmx_kill v27\n    .asmx_kill v28\n    .asmx_kill v29\n    .asmx_kill v30\n    .asmx_kill v31\n"
    .size	frame_arm_fp_clobbers, 449

    .type	frame_rv_fp_clobbers,@object    # @frame_rv_fp_clobbers
    .globl	frame_rv_fp_clobbers
frame_rv_fp_clobbers:
    .asciz	"    .asmx_kill freg0\n    .asmx_kill freg1\n    .asmx_kill freg2\n    .asmx_kill freg3\n    .asmx_kill freg4\n    .asmx_kill freg5\n    .asmx_kill freg6\n    .asmx_kill freg7\n    .asmx_kill freg10\n    .asmx_kill freg11\n    .asmx_kill freg12\n    .asmx_kill freg13\n    .asmx_kill freg14\n    .asmx_kill freg15\n    .asmx_kill freg16\n    .asmx_kill freg17\n    .asmx_kill freg28\n    .asmx_kill freg29\n    .asmx_kill freg30\n    .asmx_kill freg31\n"
    .size	frame_rv_fp_clobbers, 433

    .type	frame_x86_clobbers,@object      # @frame_x86_clobbers
    .globl	frame_x86_clobbers
frame_x86_clobbers:
    .asciz	"\n    .asmx_kill rcx\n    .asmx_kill rdx\n    .asmx_kill rdi\n    .asmx_kill rsi\n    .asmx_kill r8\n    .asmx_kill r9\n    .asmx_kill r10\n    .asmx_kill r11\n"
    .size	frame_x86_clobbers, 152

    .type	frame_arm_clobbers,@object      # @frame_arm_clobbers
    .globl	frame_arm_clobbers
frame_arm_clobbers:
    .asciz	"\n    .asmx_kill x1\n    .asmx_kill x2\n    .asmx_kill x3\n    .asmx_kill x4\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x8\n    .asmx_kill x9\n    .asmx_kill x10\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill __asmx_a64_n\n    .asmx_kill __asmx_a64_z\n    .asmx_kill __asmx_a64_c\n    .asmx_kill __asmx_a64_v\n\n"
    .size	frame_arm_clobbers, 429

    .type	frame_rv_clobbers,@object       # @frame_rv_clobbers
    .globl	frame_rv_clobbers
frame_rv_clobbers:
    .asciz	"\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill x28\n    .asmx_kill x29\n    .asmx_kill x30\n    .asmx_kill x31\n"
    .size	frame_rv_clobbers, 265

    .section	".note.GNU-stack","",@progbits
