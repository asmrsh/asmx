    .file	"<stdin>"
    .text
    .globl	asmx_streq                      # -- Begin function asmx_streq
    .p2align	1
    .type	asmx_streq,@function
asmx_streq:                             # @asmx_streq
# %bb.0:                                # %entry
    llc	%r4, 0(%r2)
    llc	%r0, 0(%r3)
    cr	%r4, %r0
    lghi	%r0, 0
    jlh	.LBB0_10
# %bb.1:                                # %next.10.preheader
    lghi	%r1, 0
.LBB0_2:                                # %next.10
                                        # =>This Inner Loop Header: Depth=1
    tmll	%r4, 255
    lghi	%r0, 1
    je	.LBB0_10
# %bb.3:                                # %next.12
                                        #   in Loop: Header=BB0_2 Depth=1
    llc	%r4, 1(%r1,%r2)
    llc	%r5, 1(%r1,%r3)
    crjlh	%r4, %r5, .LBB0_11
# %bb.4:                                # %next.10.1
                                        #   in Loop: Header=BB0_2 Depth=1
    cije	%r4, 0, .LBB0_10
# %bb.5:                                # %next.12.1
                                        #   in Loop: Header=BB0_2 Depth=1
    llc	%r4, 2(%r1,%r2)
    llc	%r5, 2(%r1,%r3)
    crjlh	%r4, %r5, .LBB0_11
# %bb.6:                                # %next.10.2
                                        #   in Loop: Header=BB0_2 Depth=1
    cije	%r4, 0, .LBB0_10
# %bb.7:                                # %next.12.2
                                        #   in Loop: Header=BB0_2 Depth=1
    llc	%r4, 3(%r1,%r2)
    llc	%r5, 3(%r1,%r3)
    crjlh	%r4, %r5, .LBB0_11
# %bb.8:                                # %next.10.3
                                        #   in Loop: Header=BB0_2 Depth=1
    cije	%r4, 0, .LBB0_10
# %bb.9:                                # %next.12.3
                                        #   in Loop: Header=BB0_2 Depth=1
    llc	%r4, 4(%r1,%r2)
    llc	%r0, 4(%r1,%r3)
    la	%r1, 4(%r1)
    cr	%r4, %r0
    lghi	%r0, 0
    je	.LBB0_2
.LBB0_10:                               # %common.ret
    lgr	%r2, %r0
    br	%r14
.LBB0_11:
    lghi	%r2, 0
    br	%r14
.Lfunc_end0:
    .size	asmx_streq, .Lfunc_end0-asmx_streq
                                        # -- End function
    .globl	asmx_x86_register               # -- Begin function asmx_x86_register
    .p2align	1
    .type	asmx_x86_register,@function
asmx_x86_register:                      # @asmx_x86_register
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    cli	0(%r2), 37
    lghi	%r1, 0
    jlh	.LBB1_20
# %bb.1:                                # %next.26
    lghi	%r0, 10
    cgije	%r3, 50, .LBB1_3
# %bb.2:                                # %next.26
    lghi	%r0, 15
.LBB1_3:                                # %next.26
    lghi	%r1, 5
    cgije	%r3, 52, .LBB1_5
# %bb.4:                                # %next.26
    lgr	%r1, %r0
.LBB1_5:                                # %next.26
    lb	%r0, 1(%r2)
    cghi	%r3, 56
    lghi	%r3, 0
    je	.LBB1_7
# %bb.6:                                # %next.26
    lgr	%r3, %r1
.LBB1_7:                                # %next.26
    lgrl	%r1, x86_registers@GOT
    la	%r4, 0(%r1,%r3)
    llcr	%r5, %r0
    j	.LBB1_9
.LBB1_8:                                # %next.59
                                        #   in Loop: Header=BB1_9 Depth=1
    cli	20(%r1), 0
    la	%r1, 20(%r1)
    la	%r4, 20(%r4)
    je	.LBB1_19
.LBB1_9:                                # %next.33
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_11 Depth 2
    llc	%r14, 0(%r3,%r1)
    crjlh	%r5, %r14, .LBB1_8
# %bb.10:                               # %next.10.i.preheader
                                        #   in Loop: Header=BB1_9 Depth=1
    lghi	%r14, 0
    lr	%r13, %r0
.LBB1_11:                               # %next.10.i
                                        #   Parent Loop BB1_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    tmll	%r13, 255
    je	.LBB1_20
# %bb.12:                               # %next.12.i
                                        #   in Loop: Header=BB1_11 Depth=2
    llc	%r13, 2(%r14,%r2)
    llc	%r12, 1(%r14,%r4)
    crjlh	%r13, %r12, .LBB1_8
# %bb.13:                               # %next.10.i.1
                                        #   in Loop: Header=BB1_11 Depth=2
    cije	%r13, 0, .LBB1_20
# %bb.14:                               # %next.12.i.1
                                        #   in Loop: Header=BB1_11 Depth=2
    llc	%r13, 3(%r14,%r2)
    llc	%r12, 2(%r14,%r4)
    crjlh	%r13, %r12, .LBB1_8
# %bb.15:                               # %next.10.i.2
                                        #   in Loop: Header=BB1_11 Depth=2
    cije	%r13, 0, .LBB1_20
# %bb.16:                               # %next.12.i.2
                                        #   in Loop: Header=BB1_11 Depth=2
    llc	%r13, 4(%r14,%r2)
    llc	%r12, 3(%r14,%r4)
    crjlh	%r13, %r12, .LBB1_8
# %bb.17:                               # %next.10.i.3
                                        #   in Loop: Header=BB1_11 Depth=2
    cije	%r13, 0, .LBB1_20
# %bb.18:                               # %next.12.i.3
                                        #   in Loop: Header=BB1_11 Depth=2
    llc	%r13, 5(%r14,%r2)
    llc	%r12, 4(%r14,%r4)
    la	%r14, 4(%r14)
    crje	%r13, %r12, .LBB1_11
    j	.LBB1_8
.LBB1_19:
    lghi	%r1, 0
.LBB1_20:                               # %common.ret
    lgr	%r2, %r1
    lmg	%r12, %r15, 96(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_x86_register, .Lfunc_end1-asmx_x86_register
                                        # -- End function
    .globl	asmx_x86_preserved_index        # -- Begin function asmx_x86_preserved_index
    .p2align	1
    .type	asmx_x86_preserved_index,@function
asmx_x86_preserved_index:               # @asmx_x86_preserved_index
# %bb.0:                                # %entry
    larl	%r1, x86_registers@GOT
    sg	%r2, 0(%r1)
    aghi	%r2, -180
    lghi	%r0, -1
    clgijh	%r2, 100, .LBB2_2
# %bb.1:                                # %entry
    lgr	%r1, %r2
    llihf	%r2, 3435973836
    oilf	%r2, 3435973837
    mlgr	%r0, %r2
    srlg	%r0, %r0, 4
.LBB2_2:                                # %entry
    lgr	%r2, %r0
    br	%r14
.Lfunc_end2:
    .size	asmx_x86_preserved_index, .Lfunc_end2-asmx_x86_preserved_index
                                        # -- End function
    .globl	asmx_lower_x86                  # -- Begin function asmx_lower_x86
    .p2align	1
    .type	asmx_lower_x86,@function
asmx_lower_x86:                         # @asmx_lower_x86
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
    lrvg	%r1, 0(%r4)
    lghi	%r13, 0
    cgije	%r5, 1, .LBB3_15
# %bb.1:                                # %entry
    cgijlh	%r5, 4, .LBB3_55
# %bb.2:                                # %next.94
    lrvg	%r5, 16(%r4)
    cli	0(%r5), 44
    jlh	.LBB3_55
# %bb.3:                                # %bb.opcode.preheader
    lb	%r0, 0(%r1)
    lgrl	%r10, x86_opcodes@GOT
    lhi	%r14, 109
    llcr	%r5, %r0
    j	.LBB3_5
.LBB3_4:                                # %next.114
                                        #   in Loop: Header=BB3_5 Depth=1
    llc	%r14, 20(%r10)
    la	%r10, 20(%r10)
    cije	%r14, 0, .LBB3_55
.LBB3_5:                                # %next.107
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_7 Depth 2
    llcr	%r14, %r14
    crjlh	%r5, %r14, .LBB3_4
# %bb.6:                                # %next.10.i.preheader
                                        #   in Loop: Header=BB3_5 Depth=1
    lghi	%r14, 0
    lr	%r12, %r0
.LBB3_7:                                # %next.10.i
                                        #   Parent Loop BB3_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    tmll	%r12, 255
    je	.LBB3_34
# %bb.8:                                # %next.12.i
                                        #   in Loop: Header=BB3_7 Depth=2
    llc	%r12, 1(%r14,%r1)
    llc	%r11, 1(%r14,%r10)
    crjlh	%r12, %r11, .LBB3_4
# %bb.9:                                # %next.10.i.1
                                        #   in Loop: Header=BB3_7 Depth=2
    cije	%r12, 0, .LBB3_34
# %bb.10:                               # %next.12.i.1
                                        #   in Loop: Header=BB3_7 Depth=2
    llc	%r12, 2(%r14,%r1)
    llc	%r11, 2(%r14,%r10)
    crjlh	%r12, %r11, .LBB3_4
# %bb.11:                               # %next.10.i.2
                                        #   in Loop: Header=BB3_7 Depth=2
    cije	%r12, 0, .LBB3_34
# %bb.12:                               # %next.12.i.2
                                        #   in Loop: Header=BB3_7 Depth=2
    llc	%r12, 3(%r14,%r1)
    llc	%r11, 3(%r14,%r10)
    crjlh	%r12, %r11, .LBB3_4
# %bb.13:                               # %next.10.i.3
                                        #   in Loop: Header=BB3_7 Depth=2
    cije	%r12, 0, .LBB3_34
# %bb.14:                               # %next.12.i.3
                                        #   in Loop: Header=BB3_7 Depth=2
    llc	%r12, 4(%r14,%r1)
    llc	%r11, 4(%r14,%r10)
    la	%r14, 4(%r14)
    crje	%r12, %r11, .LBB3_7
    j	.LBB3_4
.LBB3_15:                               # %bb.single_instruction
    cli	0(%r1), 114
    jlh	.LBB3_55
# %bb.16:                               # %next.10.i69.preheader
    lgrl	%r0, return_text@GOT
    lgrl	%r4, x86_ret@GOT
    lhi	%r14, 114
    lghi	%r5, 0
    lghi	%r12, 2
.LBB3_17:                               # %next.10.i69
                                        # =>This Inner Loop Header: Depth=1
    tmll	%r14, 255
    je	.LBB3_53
# %bb.18:                               # %next.12.i74
                                        #   in Loop: Header=BB3_17 Depth=1
    llc	%r14, 1(%r5,%r1)
    llc	%r13, 1(%r4,%r5)
    crjlh	%r14, %r13, .LBB3_25
# %bb.19:                               # %next.10.i69.1
                                        #   in Loop: Header=BB3_17 Depth=1
    cije	%r14, 0, .LBB3_53
# %bb.20:                               # %next.12.i74.1
                                        #   in Loop: Header=BB3_17 Depth=1
    llc	%r14, 2(%r5,%r1)
    llc	%r13, 2(%r4,%r5)
    crjlh	%r14, %r13, .LBB3_25
# %bb.21:                               # %next.10.i69.2
                                        #   in Loop: Header=BB3_17 Depth=1
    cije	%r14, 0, .LBB3_53
# %bb.22:                               # %next.12.i74.2
                                        #   in Loop: Header=BB3_17 Depth=1
    llc	%r14, 3(%r5,%r1)
    llc	%r13, 3(%r4,%r5)
    crjlh	%r14, %r13, .LBB3_25
# %bb.23:                               # %next.10.i69.3
                                        #   in Loop: Header=BB3_17 Depth=1
    cije	%r14, 0, .LBB3_53
# %bb.24:                               # %next.12.i74.3
                                        #   in Loop: Header=BB3_17 Depth=1
    llc	%r14, 4(%r5,%r1)
    llc	%r13, 4(%r4,%r5)
    la	%r5, 4(%r5)
    crje	%r14, %r13, .LBB3_17
.LBB3_25:                               # %next.10.i90.preheader
    lgrl	%r4, x86_retq@GOT
    lhi	%r14, 114
    lghi	%r5, 0
.LBB3_26:                               # %next.10.i90
                                        # =>This Inner Loop Header: Depth=1
    tmll	%r14, 255
    je	.LBB3_53
# %bb.27:                               # %next.12.i95
                                        #   in Loop: Header=BB3_26 Depth=1
    llc	%r14, 1(%r5,%r1)
    llc	%r13, 1(%r4,%r5)
    cr	%r14, %r13
    lghi	%r13, 0
    jlh	.LBB3_55
# %bb.28:                               # %next.10.i90.1
                                        #   in Loop: Header=BB3_26 Depth=1
    cije	%r14, 0, .LBB3_53
# %bb.29:                               # %next.12.i95.1
                                        #   in Loop: Header=BB3_26 Depth=1
    llc	%r14, 2(%r5,%r1)
    llc	%r11, 2(%r4,%r5)
    crjlh	%r14, %r11, .LBB3_55
# %bb.30:                               # %next.10.i90.2
                                        #   in Loop: Header=BB3_26 Depth=1
    cije	%r14, 0, .LBB3_53
# %bb.31:                               # %next.12.i95.2
                                        #   in Loop: Header=BB3_26 Depth=1
    llc	%r14, 3(%r5,%r1)
    llc	%r11, 3(%r4,%r5)
    crjlh	%r14, %r11, .LBB3_55
# %bb.32:                               # %next.10.i90.3
                                        #   in Loop: Header=BB3_26 Depth=1
    cije	%r14, 0, .LBB3_53
# %bb.33:                               # %next.12.i95.3
                                        #   in Loop: Header=BB3_26 Depth=1
    llc	%r14, 4(%r5,%r1)
    llc	%r11, 4(%r4,%r5)
    la	%r5, 4(%r5)
    crje	%r14, %r11, .LBB3_26
    j	.LBB3_55
.LBB3_34:                               # %bb.operands
    lrvg	%r1, 24(%r4)
    cli	0(%r1), 37
    lghi	%r13, 0
    jlh	.LBB3_55
# %bb.35:                               # %next.26.i
    llgc	%r11, 16(%r10)
    lghi	%r0, 10
    cije	%r11, 50, .LBB3_37
# %bb.36:                               # %next.26.i
    lghi	%r0, 15
.LBB3_37:                               # %next.26.i
    lghi	%r14, 5
    cije	%r11, 52, .LBB3_39
# %bb.38:                               # %next.26.i
    lgr	%r14, %r0
.LBB3_39:                               # %next.26.i
    lb	%r0, 1(%r1)
    lghi	%r5, 0
    cije	%r11, 56, .LBB3_41
# %bb.40:                               # %next.26.i
    lgr	%r5, %r14
.LBB3_41:                               # %next.26.i
    lgrl	%r9, x86_registers@GOT
    lb	%r8, 17(%r10)
    la	%r14, 0(%r9,%r5)
    llcr	%r12, %r0
    j	.LBB3_43
.LBB3_42:                               # %next.59.i
                                        #   in Loop: Header=BB3_43 Depth=1
    cli	20(%r9), 0
    la	%r9, 20(%r9)
    la	%r14, 20(%r14)
    lghi	%r13, 0
    je	.LBB3_55
.LBB3_43:                               # %next.33.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_45 Depth 2
    llc	%r13, 0(%r5,%r9)
    crjlh	%r12, %r13, .LBB3_42
# %bb.44:                               # %next.10.i.i.preheader
                                        #   in Loop: Header=BB3_43 Depth=1
    lghi	%r13, 0
    lr	%r7, %r0
.LBB3_45:                               # %next.10.i.i
                                        #   Parent Loop BB3_43 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    tmll	%r7, 255
    je	.LBB3_56
# %bb.46:                               # %next.12.i.i
                                        #   in Loop: Header=BB3_45 Depth=2
    llc	%r7, 2(%r13,%r1)
    llc	%r6, 1(%r13,%r14)
    crjlh	%r7, %r6, .LBB3_42
# %bb.47:                               # %next.10.i.i.1
                                        #   in Loop: Header=BB3_45 Depth=2
    cije	%r7, 0, .LBB3_56
# %bb.48:                               # %next.12.i.i.1
                                        #   in Loop: Header=BB3_45 Depth=2
    llc	%r7, 3(%r13,%r1)
    llc	%r6, 2(%r13,%r14)
    crjlh	%r7, %r6, .LBB3_42
# %bb.49:                               # %next.10.i.i.2
                                        #   in Loop: Header=BB3_45 Depth=2
    cije	%r7, 0, .LBB3_56
# %bb.50:                               # %next.12.i.i.2
                                        #   in Loop: Header=BB3_45 Depth=2
    llc	%r7, 4(%r13,%r1)
    llc	%r6, 3(%r13,%r14)
    crjlh	%r7, %r6, .LBB3_42
# %bb.51:                               # %next.10.i.i.3
                                        #   in Loop: Header=BB3_45 Depth=2
    cije	%r7, 0, .LBB3_56
# %bb.52:                               # %next.12.i.i.3
                                        #   in Loop: Header=BB3_45 Depth=2
    llc	%r7, 5(%r13,%r1)
    llc	%r6, 4(%r13,%r14)
    la	%r13, 4(%r13)
    crje	%r7, %r6, .LBB3_45
    j	.LBB3_42
.LBB3_53:
    lgr	%r4, %r3
.LBB3_54:                               # %common.ret.sink.split
    lghi	%r5, 0
    lgr	%r3, %r0
    brasl	%r14, asmx_render@PLT
    lgr	%r13, %r12
.LBB3_55:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB3_56:                               # %asmx_x86_register.exit
    lghi	%r13, 0
    cgije	%r9, 0, .LBB3_55
# %bb.57:                               # %next.129
    lrvg	%r1, 8(%r4)
    llc	%r0, 0(%r1)
    cijlh	%r0, 36, .LBB3_61
# %bb.58:                               # %bb.immediate_source
    la	%r12, 1(%r1)
    lgr	%r7, %r2
    lgr	%r2, %r12
    lgr	%r11, %r3
    brasl	%r14, asmx_literal@PLT
    lgr	%r3, %r11
    ltgr	%r0, %r2
    lgr	%r2, %r7
    je	.LBB3_55
.LBB3_59:                               # %bb.render
    la	%r0, 8(%r10)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r4, %r0
    srl	%r4, 16
    srlg	%r5, %r0, 32
    srlg	%r14, %r0, 40
    srlg	%r13, %r0, 48
    srlg	%r11, %r0, 56
    stc	%r0, 0(%r3)
    srl	%r0, 24
    stc	%r11, 7(%r3)
    stc	%r13, 6(%r3)
    stc	%r14, 5(%r3)
    stc	%r5, 4(%r3)
    stc	%r0, 3(%r3)
    stc	%r4, 2(%r3)
    stc	%r1, 1(%r3)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r4, %r9, 32
    srlg	%r5, %r9, 40
    srlg	%r14, %r9, 48
    srlg	%r13, %r9, 56
    stc	%r9, 8(%r3)
    srl	%r9, 24
    stc	%r13, 15(%r3)
    stc	%r14, 14(%r3)
    stc	%r5, 13(%r3)
    stc	%r4, 12(%r3)
    stc	%r9, 11(%r3)
    stc	%r1, 10(%r3)
    stc	%r0, 9(%r3)
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r4, %r12, 32
    srlg	%r5, %r12, 40
    srlg	%r14, %r12, 48
    srlg	%r13, %r12, 56
    stc	%r12, 16(%r3)
    srl	%r12, 24
    stc	%r13, 23(%r3)
    stc	%r14, 22(%r3)
    stc	%r5, 21(%r3)
    stc	%r4, 20(%r3)
    stc	%r12, 19(%r3)
    stc	%r1, 18(%r3)
    llcr	%r1, %r8
    stc	%r0, 17(%r3)
    lgr	%r4, %r3
    cijlh	%r1, 109, .LBB3_73
# %bb.60:
    lgrl	%r0, move_text@GOT
    j	.LBB3_74
.LBB3_61:                               # %next.137
    lgr	%r7, %r2
    llcr	%r6, %r8
    cijlh	%r6, 115, .LBB3_75
# %bb.62:                               # %bb.shift_source
    cijlh	%r0, 37, .LBB3_55
# %bb.63:                               # %next.171
    cli	1(%r1), 99
    jlh	.LBB3_55
# %bb.64:                               # %next.10.i48.preheader
    lgr	%r2, %r7
    lgrl	%r12, x86_rcx@GOT
    lgrl	%r4, x86_cl@GOT
    lhi	%r0, 99
    lghi	%r5, 0
    lhi	%r8, 115
.LBB3_65:                               # %next.10.i48
                                        # =>This Inner Loop Header: Depth=1
    tmll	%r0, 255
    je	.LBB3_59
# %bb.66:                               # %next.12.i53
                                        #   in Loop: Header=BB3_65 Depth=1
    llc	%r0, 2(%r5,%r1)
    llc	%r14, 1(%r4,%r5)
    crjlh	%r0, %r14, .LBB3_55
# %bb.67:                               # %next.10.i48.1
                                        #   in Loop: Header=BB3_65 Depth=1
    cije	%r0, 0, .LBB3_59
# %bb.68:                               # %next.12.i53.1
                                        #   in Loop: Header=BB3_65 Depth=1
    llc	%r0, 3(%r5,%r1)
    llc	%r14, 2(%r4,%r5)
    crjlh	%r0, %r14, .LBB3_55
# %bb.69:                               # %next.10.i48.2
                                        #   in Loop: Header=BB3_65 Depth=1
    cije	%r0, 0, .LBB3_59
# %bb.70:                               # %next.12.i53.2
                                        #   in Loop: Header=BB3_65 Depth=1
    llc	%r0, 4(%r5,%r1)
    llc	%r14, 3(%r4,%r5)
    crjlh	%r0, %r14, .LBB3_55
# %bb.71:                               # %next.10.i48.3
                                        #   in Loop: Header=BB3_65 Depth=1
    cije	%r0, 0, .LBB3_59
# %bb.72:                               # %next.12.i53.3
                                        #   in Loop: Header=BB3_65 Depth=1
    llc	%r0, 5(%r5,%r1)
    llc	%r14, 4(%r4,%r5)
    la	%r5, 4(%r5)
    crje	%r0, %r14, .LBB3_65
    j	.LBB3_55
.LBB3_73:                               # %bb.render
    lgrl	%r0, binary_text@GOT
.LBB3_74:                               # %bb.render
    lghi	%r12, 1
    j	.LBB3_54
.LBB3_75:                               # %next.141
    lgr	%r2, %r1
    lgr	%r12, %r3
    lgr	%r3, %r11
    brasl	%r14, asmx_x86_register@PLT
    cgije	%r2, 0, .LBB3_55
# %bb.76:                               # %next.148
    lgr	%r3, %r12
    lgr	%r12, %r2
    lgr	%r2, %r7
    cijlh	%r6, 122, .LBB3_59
# %bb.77:                               # %next.148
    cgrjlh	%r12, %r9, .LBB3_59
# %bb.78:                               # %bb.zero_source
    lgrl	%r10, x86_opcodes@GOT
    cijlh	%r11, 52, .LBB3_80
# %bb.79:                               # %bb.zero_source
    la	%r10, 20(%r10)
.LBB3_80:                               # %bb.zero_source
    lgrl	%r12, x86_zero@GOT
    lhi	%r8, 109
    j	.LBB3_59
.Lfunc_end3:
    .size	asmx_lower_x86, .Lfunc_end3-asmx_lower_x86
    .cfi_endproc
                                        # -- End function
    .type	x86_registers,@object           # @x86_registers
    .section	.rodata,"a",@progbits
    .globl	x86_registers
x86_registers:
    .asciz	"rax\000\000eax\000\000ax\000\000\000al\000\000\000rcx\000\000ecx\000\000cx\000\000\000cl\000\000\000rdx\000\000edx\000\000dx\000\000\000dl\000\000\000rdi\000\000edi\000\000di\000\000\000dil\000\000rsi\000\000esi\000\000si\000\000\000sil\000\000r8\000\000\000r8d\000\000r8w\000\000r8b\000\000r9\000\000\000r9d\000\000r9w\000\000r9b\000\000r10\000\000r10d\000r10w\000r10b\000r11\000\000r11d\000r11w\000r11b\000rbx\000\000ebx\000\000bx\000\000\000bl\000\000\000rbp\000\000ebp\000\000bp\000\000\000bpl\000\000r12\000\000r12d\000r12w\000r12b\000r13\000\000r13d\000r13w\000r13b\000r14\000\000r14d\000r14w\000r14b\000r15\000\000r15d\000r15w\000r15b\000"
    .size	x86_registers, 301

    .type	x86_opcodes,@object             # @x86_opcodes
    .globl	x86_opcodes
x86_opcodes:
    .asciz	"movq\000\000\000\000mov\000\000\000\000\0008m\000\000movl\000\000\000\000mov32\000\000\0004m\000\000movabsq\000mov\000\000\000\000\0008m\000\000addq\000\000\000\000add\000\000\000\000\0008b\000\000addl\000\000\000\000add32\000\000\0004b\000\000subq\000\000\000\000sub\000\000\000\000\0008b\000\000subl\000\000\000\000sub32\000\000\0004b\000\000imulq\000\000\000mul\000\000\000\000\0008b\000\000imull\000\000\000mul32\000\000\0004b\000\000xorq\000\000\000\000xor\000\000\000\000\0008z\000\000xorl\000\000\000\000xor32\000\000\0004z\000\000andq\000\000\000\000and\000\000\000\000\0008b\000\000andl\000\000\000\000and32\000\000\0004b\000\000orq\000\000\000\000\000or\000\000\000\000\000\0008b\000\000orl\000\000\000\000\000or32\000\000\000\0004b\000\000salq\000\000\000\000shl\000\000\000\000\0008s\000\000sall\000\000\000\000shl32\000\000\0004s\000\000shlq\000\000\000\000shl\000\000\000\000\0008s\000\000shll\000\000\000\000shl32\000\000\0004s\000\000shrq\000\000\000\000lshr\000\000\000\0008s\000\000shrl\000\000\000\000lshr32\000\0004s\000\000sarq\000\000\000\000ashr\000\000\000\0008s\000\000sarl\000\000\000\000ashr32\000\0004s\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_opcodes, 480

    .type	x86_cl,@object                  # @x86_cl
    .globl	x86_cl
x86_cl:
    .asciz	"cl"
    .size	x86_cl, 3

    .type	x86_rcx,@object                 # @x86_rcx
    .globl	x86_rcx
x86_rcx:
    .asciz	"rcx"
    .size	x86_rcx, 4

    .type	x86_zero,@object                # @x86_zero
    .globl	x86_zero
x86_zero:
    .asciz	"0"
    .size	x86_zero, 2

    .type	x86_ret,@object                 # @x86_ret
    .globl	x86_ret
x86_ret:
    .asciz	"ret"
    .size	x86_ret, 4

    .type	x86_retq,@object                # @x86_retq
    .globl	x86_retq
x86_retq:
    .asciz	"retq"
    .size	x86_retq, 5

    .type	return_text,@object             # @return_text
    .globl	return_text
return_text:
    .asciz	"    ret rax\n"
    .size	return_text, 13

    .type	move_text,@object               # @move_text
    .globl	move_text
move_text:
    .asciz	"    #a #b, #c\n"
    .size	move_text, 15

    .type	binary_text,@object             # @binary_text
    .globl	binary_text
binary_text:
    .asciz	"    #a #b, #b, #c\n"
    .size	binary_text, 19

    .section	".note.GNU-stack","",@progbits
