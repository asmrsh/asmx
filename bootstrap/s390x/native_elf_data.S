    .file	"<stdin>"
    .text
    .globl	asmx_native_data_section        # -- Begin function asmx_native_data_section
    .p2align	1
    .type	asmx_native_data_section,@function
asmx_native_data_section:               # @asmx_native_data_section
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
    cli	0(%r2), 46
    jlh	.LBB0_7
# %bb.1:                                # %next.11.preheader
    lgr	%r13, %r2
    lgrl	%r12, native_data_sections@GOT
    la	%r10, 9(%r12)
    j	.LBB0_3
.LBB0_2:                                # %bb.advance
                                        #   in Loop: Header=BB0_3 Depth=1
    cli	0(%r10), 0
    la	%r0, 9(%r10)
    lgr	%r12, %r10
    lgr	%r10, %r0
    je	.LBB0_7
.LBB0_3:                                # %next.11
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    brasl	%r14, strlen@PLT
    lgr	%r11, %r2
    lgr	%r2, %r13
    lgr	%r3, %r12
    lgr	%r4, %r11
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB0_2
# %bb.4:                                # %next.23
                                        #   in Loop: Header=BB0_3 Depth=1
    llc	%r0, 0(%r11,%r13)
    lghi	%r2, 1
    cije	%r0, 0, .LBB0_6
# %bb.5:                                # %next.23
                                        #   in Loop: Header=BB0_3 Depth=1
    cijlh	%r0, 46, .LBB0_2
.LBB0_6:                                # %common.ret
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.LBB0_7:
    lghi	%r2, 0
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_native_data_section, .Lfunc_end0-asmx_native_data_section
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_data_line           # -- Begin function asmx_native_data_line
    .p2align	1
    .type	asmx_native_data_line,@function
asmx_native_data_line:                  # @asmx_native_data_line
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
    lgr	%r11, %r2
    lrvg	%r13, 0(%r2)
    lgrl	%r0, native_data_section_directive@GOT
    lgr	%r12, %r4
    lgr	%r10, %r3
    lgr	%r2, %r13
    lgr	%r3, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_3
# %bb.1:                                # %next.52
    clgijhe	%r10, 2, .LBB1_9
.LBB1_2:                                # %bb.invalid
    lghi	%r2, -1
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB1_3:                                # %bb.direct_section
    cli	0(%r13), 46
    jlh	.LBB1_16
# %bb.4:                                # %next.11.i27.preheader
    lgrl	%r9, native_data_sections@GOT
    la	%r7, 9(%r9)
    j	.LBB1_6
.LBB1_5:                                # %bb.advance.i33
                                        #   in Loop: Header=BB1_6 Depth=1
    cli	0(%r7), 0
    la	%r0, 9(%r7)
    lgr	%r9, %r7
    lgr	%r7, %r0
    je	.LBB1_16
.LBB1_6:                                # %next.11.i27
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    brasl	%r14, strlen@PLT
    lgr	%r8, %r2
    lgr	%r2, %r13
    lgr	%r3, %r9
    lgr	%r4, %r8
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB1_5
# %bb.7:                                # %next.23.i39
                                        #   in Loop: Header=BB1_6 Depth=1
    llc	%r0, 0(%r8,%r13)
    cije	%r0, 0, .LBB1_15
# %bb.8:                                # %next.23.i39
                                        #   in Loop: Header=BB1_6 Depth=1
    cijlh	%r0, 46, .LBB1_5
    j	.LBB1_15
.LBB1_9:                                # %next.56
    lrvg	%r13, 8(%r11)
    cli	0(%r13), 46
    jlh	.LBB1_19
# %bb.10:                               # %next.11.i.preheader
    lgrl	%r11, native_data_sections@GOT
    la	%r9, 9(%r11)
    j	.LBB1_12
.LBB1_11:                               # %bb.advance.i
                                        #   in Loop: Header=BB1_12 Depth=1
    cli	0(%r9), 0
    la	%r0, 9(%r9)
    lgr	%r11, %r9
    lgr	%r9, %r0
    je	.LBB1_19
.LBB1_12:                               # %next.11.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    lgr	%r10, %r2
    lgr	%r2, %r13
    lgr	%r3, %r11
    lgr	%r4, %r10
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB1_11
# %bb.13:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    llc	%r0, 0(%r10,%r13)
    cije	%r0, 0, .LBB1_15
# %bb.14:                               # %next.23.i
                                        #   in Loop: Header=BB1_12 Depth=1
    cijlh	%r0, 46, .LBB1_11
.LBB1_15:                               # %common.ret.loopexit63
    lghi	%r2, 1
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB1_16:                               # %next.86
    cgije	%r12, 0, .LBB1_22
# %bb.17:                               # %next.88
    lgrl	%r3, native_data_text_section@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 2
    je	.LBB1_23
.LBB1_18:                               # %common.ret
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB1_19:                               # %next.63
    cgije	%r12, 0, .LBB1_22
# %bb.20:                               # %next.65
    lgrl	%r3, native_data_stack@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 2
    jlh	.LBB1_18
# %bb.21:                               # %next.73
    lgrl	%r3, native_data_stack_quoted@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    ltgr	%r0, %r2
    lghi	%r2, 2
    jlh	.LBB1_18
    j	.LBB1_2
.LBB1_22:
    lghi	%r2, 0
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.LBB1_23:                               # %next.96
    cgijlh	%r10, 2, .LBB1_25
# %bb.24:                               # %next.100
    lrvg	%r1, 8(%r11)
    cli	0(%r1), 58
    lghi	%r2, 1
    je	.LBB1_18
.LBB1_25:                               # %next.113.preheader
    lgrl	%r12, native_data_directives@GOT
.LBB1_26:                               # %next.113
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_15
# %bb.27:                               # %next.120
                                        #   in Loop: Header=BB1_26 Depth=1
    lgr	%r2, %r12
    brasl	%r14, strlen@PLT
    la	%r1, 0(%r2,%r12)
    cli	1(%r1), 0
    la	%r12, 1(%r2,%r12)
    jlh	.LBB1_26
    j	.LBB1_2
.Lfunc_end1:
    .size	asmx_native_data_line, .Lfunc_end1-asmx_native_data_line
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_data_address         # -- Begin function asmx_lower_data_address
    .p2align	1
    .type	asmx_lower_data_address,@function
asmx_lower_data_address:                # @asmx_lower_data_address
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
    lghi	%r13, 0
    cgijlh	%r5, 4, .LBB2_15
# %bb.1:                                # %next.141
    lgr	%r10, %r4
    lgr	%r9, %r2
    lgr	%r11, %r3
    cgijlh	%r6, 2, .LBB2_3
# %bb.2:
    lgrl	%r3, native_data_a64_adr@GOT
    j	.LBB2_4
.LBB2_3:                                # %next.141
    lgrl	%r3, native_data_rv_adr@GOT
.LBB2_4:                                # %next.141
    lrvg	%r2, 0(%r10)
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB2_15
# %bb.5:                                # %next.158
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB2_15
# %bb.6:                                # %next.166
    lrvg	%r12, 24(%r10)
    lgr	%r2, %r12
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB2_15
# %bb.7:                                # %next.173
    lrvg	%r2, 8(%r10)
    cgijlh	%r6, 2, .LBB2_9
# %bb.8:                                # %bb.a64
    lghi	%r3, 120
    lgr	%r4, %r11
    brasl	%r14, asmx_arm_register@PLT
    j	.LBB2_10
.LBB2_9:                                # %next.177
    brasl	%r14, asmx_rv_register@PLT
.LBB2_10:                               # %bb.output
    cgije	%r2, 0, .LBB2_15
# %bb.11:                               # %next.188
    lgr	%r1, %r9
    cli	0(%r2), 48
    jlh	.LBB2_13
# %bb.12:                               # %bb.skip
    mvi	0(%r1), 0
    j	.LBB2_14
.LBB2_13:                               # %next.194
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r5, %r2
    srl	%r5, 16
    srlg	%r14, %r2, 32
    srlg	%r3, %r2, 40
    srlg	%r13, %r2, 48
    srlg	%r10, %r2, 56
    stc	%r2, 8(%r11)
    srl	%r2, 24
    stc	%r10, 15(%r11)
    stc	%r13, 14(%r11)
    stc	%r3, 13(%r11)
    lgrl	%r3, native_data_address@GOT
    stc	%r14, 12(%r11)
    stc	%r2, 11(%r11)
    stc	%r5, 10(%r11)
    stc	%r0, 9(%r11)
    lgr	%r2, %r1
    lgr	%r4, %r11
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
.LBB2_14:                               # %common.ret
    lghi	%r13, 1
.LBB2_15:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_lower_data_address, .Lfunc_end2-asmx_lower_data_address
    .cfi_endproc
                                        # -- End function
    .globl	native_data_character           # -- Begin function native_data_character
    .p2align	1
    .type	native_data_character,@function
native_data_character:                  # @native_data_character
# %bb.0:                                # %entry
    sllg	%r1, %r3, 3
    lrvg	%r1, 0(%r2,%r1)
    llgc	%r2, 0(%r1)
    br	%r14
.Lfunc_end3:
    .size	native_data_character, .Lfunc_end3-native_data_character
                                        # -- End function
    .globl	asmx_arm_page_begin             # -- Begin function asmx_arm_page_begin
    .p2align	1
    .type	asmx_arm_page_begin,@function
asmx_arm_page_begin:                    # @asmx_arm_page_begin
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
    lgr	%r12, %r5
    lgr	%r11, %r3
    lgr	%r9, %r2
    lghi	%r13, 0
    cgije	%r3, 7, .LBB4_2
# %bb.1:                                # %entry
    cgijlh	%r11, 4, .LBB4_14
.LBB4_2:                                # %next.236
    lgr	%r10, %r4
    lrvg	%r2, 0(%r9)
    lgrl	%r3, native_data_adrp@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_14
# %bb.3:                                # %next.246
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB4_14
# %bb.4:                                # %next.254
    lrvg	%r2, 8(%r9)
    lghi	%r3, 120
    lgr	%r4, %r12
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB4_14
# %bb.5:                                # %next.264
    cli	0(%r2), 48
    je	.LBB4_14
# %bb.6:                                # %next.270
    lrvg	%r8, 24(%r9)
    cgijlh	%r11, 7, .LBB4_11
# %bb.7:                                # %next.272
    cli	0(%r8), 58
    jlh	.LBB4_14
# %bb.8:                                # %next.280
    lgr	%r7, %r2
    lrvg	%r2, 32(%r9)
    lgrl	%r3, native_data_got@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_14
# %bb.9:                                # %next.290
    lghi	%r3, 5
    lgr	%r2, %r9
    brasl	%r14, native_data_character@PLT
    cgijlh	%r2, 58, .LBB4_14
# %bb.10:                               # %next.298
    lrvg	%r8, 48(%r9)
    j	.LBB4_12
.LBB4_11:
    lgr	%r7, %r2
.LBB4_12:                               # %bb.save_symbol
    lgr	%r2, %r8
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB4_14
# %bb.13:                               # %next.307
    cghi	%r11, 7
    ipm	%r13
    afi	%r13, -268435456
    srl	%r13, 31
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    la	%r4, 1(%r2)
    lgr	%r2, %r10
    lgr	%r3, %r8
    brasl	%r14, memcpy@PLT
    stc	%r13, 40(%r12)
    lgr	%r13, %r7
.LBB4_14:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end4:
    .size	asmx_arm_page_begin, .Lfunc_end4-asmx_arm_page_begin
    .cfi_endproc
                                        # -- End function
    .globl	native_data_lo_address          # -- Begin function native_data_lo_address
    .p2align	1
    .type	native_data_lo_address,@function
native_data_lo_address:                 # @native_data_lo_address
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
    lgr	%r13, %r2
    sllg	%r10, %r3, 3
    lrvg	%r2, 0(%r2,%r10)
    lghi	%r3, 120
    lgr	%r12, %r5
    lgr	%r11, %r4
    lgr	%r4, %r6
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB5_10
# %bb.1:                                # %next.343
    lgr	%r3, %r2
    lgr	%r2, %r11
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_10
# %bb.2:                                # %next.350
    lrvg	%r1, 8(%r10,%r13)
    cli	0(%r1), 44
    jlh	.LBB5_10
# %bb.3:                                # %next.361
    lrvg	%r1, 16(%r10,%r13)
    cli	0(%r1), 58
    jlh	.LBB5_10
# %bb.4:                                # %next.372
    cli	40(%r6), 0
    lrvg	%r2, 24(%r13,%r10)
    jlh	.LBB5_6
# %bb.5:
    lgrl	%r3, native_data_lo12@GOT
    j	.LBB5_7
.LBB5_6:                                # %next.372
    lgrl	%r3, native_data_got_lo12@GOT
.LBB5_7:                                # %next.372
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB5_10
# %bb.8:                                # %next.392
    lrvg	%r1, 32(%r10,%r13)
    cli	0(%r1), 58
    jlh	.LBB5_10
# %bb.9:                                # %next.403
    lrvg	%r2, 40(%r13,%r10)
    lgr	%r3, %r12
    lmg	%r10, %r15, 240(%r15)
    jg	asmx_streq@PLT
.LBB5_10:                               # %common.ret
    lghi	%r2, 0
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end5:
    .size	native_data_lo_address, .Lfunc_end5-native_data_lo_address
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_page_pair              # -- Begin function asmx_arm_page_pair
    .p2align	1
    .type	asmx_arm_page_pair,@function
asmx_arm_page_pair:                     # @asmx_arm_page_pair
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r9, %r4
    lgr	%r13, %r3
    lg	%r12, 336(%r15)
    cli	40(%r3), 0
    lrvg	%r8, 0(%r4)
    je	.LBB6_10
# %bb.1:                                # %bb.got_load
    lghi	%r11, 0
    cgijlh	%r5, 11, .LBB6_37
# %bb.2:                                # %next.493
    lgr	%r10, %r2
    lgrl	%r3, native_data_ldr@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_37
# %bb.3:                                # %next.501
    lghi	%r3, 4
    lgr	%r2, %r9
    lgr	%r7, %r6
    lgr	%r4, %r6
    lgr	%r5, %r12
    lgr	%r6, %r13
    brasl	%r14, native_data_lo_address@PLT
    cgije	%r2, 0, .LBB6_37
# %bb.4:                                # %next.513
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB6_37
# %bb.5:                                # %next.521
    lrvg	%r1, 24(%r9)
    cli	0(%r1), 91
    jlh	.LBB6_37
# %bb.6:                                # %next.529
    lrvg	%r1, 80(%r9)
    cli	0(%r1), 93
    jlh	.LBB6_37
# %bb.7:                                # %next.537
    lrvg	%r2, 8(%r9)
    lghi	%r3, 120
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB6_37
# %bb.8:                                # %next.547
    lgr	%r8, %r2
    cli	0(%r2), 48
    je	.LBB6_37
# %bb.9:                                # %next.553
    lgr	%r9, %r7
    j	.LBB6_16
.LBB6_10:                               # %next.428
    lgr	%r11, %r5
    lgr	%r10, %r2
    lgrl	%r3, native_data_a64_add@GOT
    lgr	%r2, %r8
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB6_20
# %bb.11:                               # %next.436
    cghi	%r11, 9
    lghi	%r11, 0
    jlh	.LBB6_37
# %bb.12:                               # %next.440
    lghi	%r3, 3
    lgr	%r2, %r9
    lgr	%r7, %r6
    lgr	%r4, %r6
    lgr	%r5, %r12
    lgr	%r6, %r13
    brasl	%r14, native_data_lo_address@PLT
    cgije	%r2, 0, .LBB6_37
# %bb.13:                               # %next.452
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB6_37
# %bb.14:                               # %next.460
    lrvg	%r2, 8(%r9)
    lghi	%r3, 120
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB6_37
# %bb.15:                               # %next.470
    lgr	%r8, %r2
    lgr	%r9, %r7
    cli	0(%r2), 48
    je	.LBB6_19
.LBB6_16:                               # %next.476
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r8, 8(%r13)
    lr	%r14, %r8
    srl	%r14, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    lgrl	%r3, native_data_address@GOT
    stc	%r2, 12(%r13)
    stc	%r14, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lgr	%r2, %r10
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
.LBB6_17:                               # %next.727
    lgr	%r10, %r2
.LBB6_18:                               # %next.727
    lgr	%r2, %r9
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    lghi	%r11, 1
    cgijlh	%r2, 0, .LBB6_37
.LBB6_19:                               # %bb.kill_page
    lgrl	%r3, native_data_page_kill@GOT
    lgr	%r2, %r10
    lgr	%r4, %r13
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    lghi	%r11, 1
    j	.LBB6_37
.LBB6_20:                               # %bb.transfer
    cghi	%r11, 11
    lghi	%r11, 0
    jlh	.LBB6_37
# %bb.21:                               # %next.575.preheader
    lgrl	%r7, native_data_a64_memory@GOT
.LBB6_22:                               # %next.575
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r8
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB6_24
# %bb.23:                               # %next.582
                                        #   in Loop: Header=BB6_22 Depth=1
    cli	8(%r7), 0
    la	%r7, 8(%r7)
    jlh	.LBB6_22
    j	.LBB6_37
.LBB6_24:                               # %bb.read_transfer
    llgc	%r8, 6(%r7)
    lghi	%r3, 4
    lgr	%r2, %r9
    lgr	%r7, %r6
    lgr	%r4, %r6
    lgr	%r5, %r12
    lgr	%r6, %r13
    brasl	%r14, native_data_lo_address@PLT
    cgije	%r2, 0, .LBB6_37
# %bb.25:                               # %next.602
    lrvg	%r1, 16(%r9)
    cli	0(%r1), 44
    jlh	.LBB6_37
# %bb.26:                               # %next.610
    lghi	%r3, 3
    lgr	%r2, %r9
    brasl	%r14, native_data_character@PLT
    cgijlh	%r2, 91, .LBB6_37
# %bb.27:                               # %next.618
    lghi	%r3, 10
    lgr	%r2, %r9
    brasl	%r14, native_data_character@PLT
    cgijlh	%r2, 93, .LBB6_37
# %bb.28:                               # %next.626
    lrvg	%r2, 8(%r9)
    lb	%r0, 0(%r2)
    risbg	%r3, %r8, 61, 191, 0
    lr	%r1, %r0
    ahi	%r1, -119
    llcr	%r1, %r1
    cijhe	%r1, 2, .LBB6_30
# %bb.29:                               # %bb.integer_transfer
    stg	%r3, 160(%r15)                  # 8-byte Spill
    stg	%r8, 168(%r15)                  # 8-byte Spill
    llgcr	%r3, %r0
    llcr	%r0, %r0
    chi	%r0, 119
    ipm	%r6
    afi	%r6, -268435456
    srl	%r6, 31
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    lgr	%r8, %r2
    lgr	%r9, %r7
    j	.LBB6_34
.LBB6_30:                               # %next.639
    cgijlh	%r3, 0, .LBB6_37
# %bb.31:                               # %next.641
    lgr	%r9, %r7
    stg	%r3, 160(%r15)                  # 8-byte Spill
    stg	%r8, 168(%r15)                  # 8-byte Spill
    llcr	%r0, %r0
    chi	%r0, 115
    ipm	%r6
    lghi	%r3, 4
    je	.LBB6_33
# %bb.32:                               # %next.641
    lghi	%r3, 5
.LBB6_33:                               # %next.641
    afi	%r6, -268435456
    srl	%r6, 31
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_float_register@PLT
    lgr	%r8, %r2
.LBB6_34:                               # %bb.native_width
    cgije	%r8, 0, .LBB6_37
# %bb.35:                               # %next.661
    llc	%r7, 0(%r8)
    cijlh	%r7, 48, .LBB6_38
# %bb.36:                               # %next.661
    lg	%r0, 168(%r15)                  # 8-byte Reload
    risbg	%r0, %r0, 60, 188, 0
    jlh	.LBB6_38
.LBB6_37:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB6_38:                               # %next.672
    cije	%r6, 0, .LBB6_40
# %bb.39:
    lgrl	%r6, native_data_width32@GOT
    j	.LBB6_41
.LBB6_40:                               # %next.672
    lgrl	%r6, native_data_width64@GOT
.LBB6_41:                               # %next.672
    lg	%r0, 160(%r15)                  # 8-byte Reload
    cgijh	%r0, 3, .LBB6_37
# %bb.42:                               # %next.672
    sllg	%r1, %r0, 2
    larl	%r2, .LJTI6_0
    agf	%r2, 0(%r1,%r2)
    br	%r2
.LBB6_43:                               # %bb.byte
    lgrl	%r6, native_data_width8@GOT
    j	.LBB6_46
.LBB6_44:                               # %bb.half
    lgrl	%r6, native_data_width16@GOT
    j	.LBB6_46
.LBB6_45:                               # %bb.signed
    lgrl	%r6, native_data_signed32@GOT
.LBB6_46:                               # %bb.emit
    lgrl	%r3, native_data_address_temp@GOT
    lgr	%r2, %r10
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 8(%r13)
    lr	%r12, %r8
    srl	%r12, 24
    stc	%r14, 15(%r13)
    stc	%r5, 14(%r13)
    stc	%r4, 13(%r13)
    stc	%r3, 12(%r13)
    stc	%r12, 11(%r13)
    stc	%r1, 10(%r13)
    lg	%r1, 168(%r15)                  # 8-byte Reload
    tmll	%r1, 8
    stc	%r0, 9(%r13)
    jne	.LBB6_48
# %bb.47:
    lgrl	%r3, native_data_page_load@GOT
    j	.LBB6_49
.LBB6_48:                               # %bb.emit
    lgrl	%r3, native_data_page_store@GOT
.LBB6_49:                               # %bb.emit
    lgr	%r4, %r13
    lgr	%r5, %r6
    brasl	%r14, asmx_render@PLT
    cijlh	%r7, 118, .LBB6_52
# %bb.50:                               # %bb.emit
    lg	%r0, 168(%r15)                  # 8-byte Reload
    risbg	%r0, %r0, 60, 188, 0
    jlh	.LBB6_52
# %bb.51:                               # %next.717
    lghi	%r5, 2
    lgr	%r3, %r13
    lgr	%r4, %r8
    brasl	%r14, asmx_arm_vector_low@PLT
    j	.LBB6_17
.LBB6_52:                               # %bb.join
    lgr	%r10, %r2
    lg	%r0, 168(%r15)                  # 8-byte Reload
    tmll	%r0, 8
    je	.LBB6_18
    j	.LBB6_19
.Lfunc_end6:
    .size	asmx_arm_page_pair, .Lfunc_end6-asmx_arm_page_pair
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_46-.LJTI6_0
    .long	.LBB6_43-.LJTI6_0
    .long	.LBB6_44-.LJTI6_0
    .long	.LBB6_45-.LJTI6_0
                                        # -- End function
    .text
    .globl	asmx_lower_arm_address          # -- Begin function asmx_lower_arm_address
    .p2align	1
    .type	asmx_lower_arm_address,@function
asmx_lower_arm_address:                 # @asmx_lower_arm_address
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r12, %r4
    lgr	%r13, %r3
    la	%r4, 256(%r3)
    lgr	%r10, %r5
    lgr	%r11, %r2
    lgr	%r2, %r12
    lgr	%r3, %r5
    lgr	%r5, %r13
    brasl	%r14, asmx_arm_page_begin@PLT
    cgije	%r2, 0, .LBB7_4
# %bb.1:                                # %next.764
    lgr	%r9, %r2
    llgc	%r5, 40(%r13)
    la	%r4, 256(%r13)
    lgr	%r2, %r6
    lgr	%r3, %r9
    brasl	%r14, asmx_remember_address@PLT
    cgije	%r2, 0, .LBB7_25
# %bb.2:                                # %next.777
    lgrl	%r3, native_data_page_kill@GOT
    lgr	%r2, %r11
    lgr	%r4, %r13
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
.LBB7_3:                                # %common.ret
    lghi	%r9, 1
    j	.LBB7_26
.LBB7_4:                                # %bb.maybe_low
    llc	%r0, 71(%r6)
    llc	%r1, 70(%r6)
    llc	%r2, 69(%r6)
    llc	%r3, 64(%r6)
    llc	%r4, 65(%r6)
    llc	%r5, 66(%r6)
    llc	%r14, 67(%r6)
    llc	%r9, 68(%r6)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r9
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    lghi	%r9, 0
    je	.LBB7_26
# %bb.5:                                # %next.792
    lgr	%r0, %r10
    oill	%r0, 2
    cgijlh	%r0, 11, .LBB7_17
# %bb.6:                                # %next.801
    lghi	%r1, 32
    cgije	%r10, 11, .LBB7_8
# %bb.7:                                # %next.801
    lghi	%r1, 24
.LBB7_8:                                # %next.801
    lrvg	%r2, 0(%r12,%r1)
    lghi	%r3, 120
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB7_25
# %bb.9:                                # %next.814
    lgr	%r9, %r2
    lgr	%r2, %r6
    lgr	%r3, %r9
    brasl	%r14, asmx_address_register@PLT
    cgije	%r2, 0, .LBB7_25
# %bb.10:                               # %next.821
    lgr	%r8, %r2
    lrvg	%r2, 8(%r12)
    cli	0(%r2), 119
    lrvg	%r1, 0(%r8)
    lghi	%r3, 119
    je	.LBB7_12
# %bb.11:                               # %next.821
    lghi	%r3, 120
.LBB7_12:                               # %next.821
    lrvg	%r0, 16(%r1)
    stg	%r0, 168(%r15)                  # 8-byte Spill
    lb	%r7, 32(%r1)
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB7_15
# %bb.13:                               # %next.844
    lgr	%r3, %r2
    lgr	%r2, %r6
    brasl	%r14, asmx_address_register@PLT
    cgije	%r2, 0, .LBB7_15
# %bb.14:                               # %next.844
    cgrjlh	%r2, %r8, .LBB7_25
.LBB7_15:                               # %bb.apply
    stc	%r7, 40(%r13)
    mvc	160(8,%r15), 168(%r15)          # 8-byte Folded Reload
    lgr	%r2, %r11
    lgr	%r3, %r13
    lgr	%r4, %r12
    lgr	%r5, %r10
    lgr	%r6, %r9
    brasl	%r14, asmx_arm_page_pair@PLT
    cgije	%r2, 0, .LBB7_25
# %bb.16:                               # %next.877
    lgr	%r2, %r8
    brasl	%r14, asmx_discard_address@PLT
    j	.LBB7_3
.LBB7_17:                               # %bb.ordinary_alu
    clgijl	%r10, 4, .LBB7_25
# %bb.18:                               # %next.884
    lrvg	%r11, 0(%r12)
    lgrl	%r10, native_data_page_safe@GOT
.LBB7_19:                               # %next.891
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB7_21
# %bb.20:                               # %bb.look_alu
                                        #   in Loop: Header=BB7_19 Depth=1
    cli	4(%r10), 0
    la	%r10, 4(%r10)
    jlh	.LBB7_19
    j	.LBB7_25
.LBB7_21:                               # %bb.checked_alu
    lrvg	%r2, 8(%r12)
    cli	0(%r2), 119
    lghi	%r3, 119
    je	.LBB7_23
# %bb.22:                               # %bb.checked_alu
    lghi	%r3, 120
.LBB7_23:                               # %bb.checked_alu
    lgr	%r4, %r13
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB7_25
# %bb.24:                               # %next.917
    lgr	%r3, %r2
    lgr	%r2, %r6
    brasl	%r14, asmx_address_register@PLT
    cgije	%r2, 0, .LBB7_26
.LBB7_25:                               # %bb.invalid
    lghi	%r9, -1
.LBB7_26:                               # %common.ret
    lgr	%r2, %r9
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end7:
    .size	asmx_lower_arm_address, .Lfunc_end7-asmx_lower_arm_address
    .cfi_endproc
                                        # -- End function
    .globl	native_data_text                # -- Begin function native_data_text
    .p2align	1
    .type	native_data_text,@function
native_data_text:                       # @native_data_text
# %bb.0:                                # %entry
    stmg	%r14, %r15, 112(%r15)
    aghi	%r15, -160
    lgr	%r0, %r2
    lgr	%r2, %r3
    lgr	%r3, %r0
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lmg	%r14, %r15, 272(%r15)
    br	%r14
.Lfunc_end8:
    .size	native_data_text, .Lfunc_end8-native_data_text
                                        # -- End function
    .globl	native_external_data            # -- Begin function native_external_data
    .p2align	1
    .type	native_external_data,@function
native_external_data:                   # @native_external_data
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
    stg	%r2, 176(%r15)                  # 8-byte Spill
    lrvg	%r10, 56(%r2)
    cgije	%r10, 0, .LBB9_10
# %bb.1:                                # %next.952.lr.ph
    lgr	%r12, %r4
    lgr	%r11, %r4
    aghi	%r11, 8192
    lrvg	%r0, 0(%r3)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    la	%r6, 120(%r3)
    la	%r0, 104(%r3)
    stg	%r0, 168(%r15)                  # 8-byte Spill
    lghi	%r8, 0
.LBB9_2:                                # %next.952
                                        # =>This Inner Loop Header: Depth=1
    lrvg	%r7, 8(%r10)
    lgr	%r2, %r7
    lg	%r3, 176(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_get_native_signature@PLT
    cgijlh	%r2, 0, .LBB9_11
# %bb.3:                                # %next.961
                                        #   in Loop: Header=BB9_2 Depth=1
    lrvg	%r13, 16(%r10)
    lghi	%r9, -1
    lghi	%r3, -1
    cgije	%r13, 0, .LBB9_5
# %bb.4:                                # %next.961
                                        #   in Loop: Header=BB9_2 Depth=1
    lghi	%r3, -2
.LBB9_5:                                # %next.961
                                        #   in Loop: Header=BB9_2 Depth=1
    lghi	%r4, 1
    lgr	%r2, %r7
    lg	%r5, 168(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_reference_function@PLT
    cije	%r2, 0, .LBB9_12
# %bb.6:                                # %next.980
                                        #   in Loop: Header=BB9_2 Depth=1
    lgrl	%r3, native_section_external@GOT
    cgije	%r13, 0, .LBB9_8
# %bb.7:                                # %next.980
                                        #   in Loop: Header=BB9_2 Depth=1
    lgrl	%r3, native_thread_external@GOT
.LBB9_8:                                # %next.980
                                        #   in Loop: Header=BB9_2 Depth=1
    lgr	%r2, %r12
    lgr	%r4, %r11
    lgr	%r5, %r7
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r12
    lg	%r3, 160(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB9_12
# %bb.9:                                # %next.1002
                                        #   in Loop: Header=BB9_2 Depth=1
    lrvg	%r10, 0(%r10)
    ogr	%r8, %r13
    lgr	%r9, %r8
    cgijlh	%r10, 0, .LBB9_2
    j	.LBB9_12
.LBB9_10:
    lghi	%r9, 0
    j	.LBB9_12
.LBB9_11:
    lghi	%r9, -1
.LBB9_12:                               # %common.ret
    lgr	%r2, %r9
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end9:
    .size	native_external_data, .Lfunc_end9-native_external_data
    .cfi_endproc
                                        # -- End function
    .globl	native_data_blob                # -- Begin function native_data_blob
    .p2align	1
    .type	native_data_blob,@function
native_data_blob:                       # @native_data_blob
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
    aghi	%r15, -248
    .cfi_def_cfa_offset 408
    tm	16(%r4), 1
    lgr	%r0, %r5
    stg	%r3, 184(%r15)                  # 8-byte Spill
    lgr	%r10, %r2
    jne	.LBB10_2
# %bb.1:
    lgrl	%r1, native_section_const@GOT
    j	.LBB10_3
.LBB10_2:                               # %entry
    lgrl	%r1, native_section_global@GOT
.LBB10_3:                               # %entry
    lb	%r13, 44(%r4)
    lb	%r7, 45(%r4)
    llgc	%r12, 46(%r4)
    lgb	%r14, 47(%r4)
    tm	17(%r4), 4
    l	%r2, 40(%r4)
    jne	.LBB10_5
# %bb.4:
    lgrl	%r5, native_section_public@GOT
    j	.LBB10_6
.LBB10_5:                               # %entry
    lgrl	%r5, native_thread_local@GOT
.LBB10_6:                               # %entry
    lrv	%r3, 40(%r4)
    st	%r3, 164(%r15)                  # 4-byte Spill
    lb	%r3, 15(%r4)
    stg	%r3, 224(%r15)                  # 8-byte Spill
    lb	%r3, 14(%r4)
    stg	%r3, 232(%r15)                  # 8-byte Spill
    lb	%r3, 13(%r4)
    stg	%r3, 216(%r15)                  # 8-byte Spill
    lb	%r3, 12(%r4)
    stg	%r3, 208(%r15)                  # 8-byte Spill
    lb	%r3, 11(%r4)
    stg	%r3, 200(%r15)                  # 8-byte Spill
    lb	%r3, 10(%r4)
    stg	%r3, 192(%r15)                  # 8-byte Spill
    lb	%r11, 9(%r4)
    lb	%r8, 8(%r4)
    lrvg	%r3, 32(%r4)
    stg	%r3, 168(%r15)                  # 8-byte Spill
    lrvg	%r9, 64(%r4)
    srlg	%r3, %r0, 56
    stcy	%r3, 8199(%r6)
    srlg	%r3, %r0, 48
    stcy	%r3, 8198(%r6)
    srlg	%r3, %r0, 40
    stcy	%r3, 8197(%r6)
    srlg	%r3, %r0, 32
    stcy	%r3, 8196(%r6)
    lr	%r3, %r0
    lr	%r4, %r0
    stcy	%r0, 8192(%r6)
    srl	%r0, 24
    stcy	%r0, 8195(%r6)
    srl	%r3, 8
    srl	%r4, 16
    stcy	%r4, 8194(%r6)
    stcy	%r3, 8193(%r6)
    stcy	%r7, 8205(%r6)
    stcy	%r13, 8204(%r6)
    sty	%r2, 8200(%r6)
    stcy	%r12, 8206(%r6)
    stg	%r14, 176(%r15)                 # 8-byte Spill
    stcy	%r14, 8207(%r6)
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r2, %r1
    srl	%r2, 16
    srlg	%r3, %r1, 56
    stcy	%r3, 8215(%r6)
    srlg	%r3, %r1, 48
    stcy	%r3, 8214(%r6)
    srlg	%r3, %r1, 40
    stcy	%r3, 8213(%r6)
    srlg	%r3, %r1, 32
    stcy	%r1, 8208(%r6)
    srl	%r1, 24
    stcy	%r3, 8212(%r6)
    lgrl	%r3, native_section_header@GOT
    stcy	%r1, 8211(%r6)
    stcy	%r2, 8210(%r6)
    lay	%r4, 8192(%r6)
    stcy	%r0, 8209(%r6)
    lgr	%r2, %r6
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r6
    stg	%r10, 240(%r15)                 # 8-byte Spill
    lgr	%r3, %r10
    brasl	%r14, fputs@PLT
    lghi	%r10, 1
    cije	%r2, -1, .LBB10_14
# %bb.7:                                # %next.1066
    llgcr	%r0, %r8
    rosbg	%r0, %r11, 48, 55, 8
    lg	%r1, 192(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 40, 47, 16
    lg	%r1, 200(%r15)                  # 8-byte Reload
    rosbg	%r0, %r1, 32, 39, 24
    lg	%r1, 208(%r15)                  # 8-byte Reload
    risbg	%r1, %r1, 24, 159, 32
    lr	%r1, %r0
    lg	%r0, 216(%r15)                  # 8-byte Reload
    rosbg	%r1, %r0, 16, 23, 40
    lg	%r0, 224(%r15)                  # 8-byte Reload
    sllg	%r0, %r0, 56
    lg	%r2, 232(%r15)                  # 8-byte Reload
    rosbg	%r0, %r2, 8, 15, 48
    ogr	%r0, %r1
    cgijlh	%r0, 8, .LBB10_9
# %bb.8:                                # %bb.zero
    lgrl	%r2, native_section_zero@GOT
    lg	%r3, 240(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    cijlh	%r2, -1, .LBB10_10
    j	.LBB10_14
.LBB10_9:                               # %next.1070
    risbg	%r0, %r13, 24, 159, 32
    rosbg	%r0, %r7, 16, 23, 40
    sllg	%r4, %r12, 48
    l	%r1, 164(%r15)                  # 4-byte Reload
    lr	%r0, %r1
    lg	%r1, 176(%r15)                  # 8-byte Reload
    rosbg	%r4, %r1, 0, 7, 56
    ogr	%r4, %r0
    lg	%r3, 168(%r15)                  # 8-byte Reload
    ag	%r3, 184(%r15)                  # 8-byte Folded Reload
    lg	%r2, 240(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_emit_native_hex@PLT
    cgijlh	%r2, 0, .LBB10_14
.LBB10_10:                              # %bb.align
    clgijh	%r9, 1, .LBB10_12
# %bb.11:                               # %bb.align
    lghi	%r9, 1
.LBB10_12:                              # %bb.align
    lay	%r0, -1(%r9)
    ngr	%r0, %r9
    jl	.LBB10_14
# %bb.13:                               # %next.1102
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stcy	%r9, 8192(%r6)
    srl	%r9, 24
    stcy	%r5, 8199(%r6)
    stcy	%r4, 8198(%r6)
    stcy	%r3, 8197(%r6)
    stcy	%r2, 8196(%r6)
    stcy	%r9, 8195(%r6)
    lgrl	%r3, native_section_align@GOT
    stcy	%r1, 8194(%r6)
    lay	%r4, 8192(%r6)
    lghi	%r5, 0
    stcy	%r0, 8193(%r6)
    lgr	%r2, %r6
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r6
    lg	%r3, 240(%r15)                  # 8-byte Reload
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r10, %r0, 63, 191, 33
.LBB10_14:                              # %common.ret
    lgr	%r2, %r10
    lmg	%r7, %r15, 304(%r15)
    br	%r14
.Lfunc_end10:
    .size	native_data_blob, .Lfunc_end10-native_data_blob
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_native_hex            # -- Begin function asmx_emit_native_hex
    .p2align	1
    .type	asmx_emit_native_hex,@function
asmx_emit_native_hex:                   # @asmx_emit_native_hex
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    aghi	%r15, -160
    lgr	%r13, %r2
    cgije	%r4, 0, .LBB11_9
# %bb.1:                                # %next.1128
    lgr	%r12, %r4
    lgr	%r11, %r5
    lgr	%r10, %r3
    lgrl	%r2, native_section_open@GOT
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    lghi	%r9, 1
    cije	%r2, -1, .LBB11_11
# %bb.2:                                # %bb.byte.preheader
    lgrl	%r7, native_section_hex@GOT
    lghi	%r6, 0
    lgr	%r1, %r11
    j	.LBB11_4
.LBB11_3:                               # %bb.byte.backedge
                                        #   in Loop: Header=BB11_4 Depth=1
    la	%r6, 1(%r6)
.LBB11_4:                               # %bb.byte
                                        # =>This Inner Loop Header: Depth=1
    llgc	%r0, 0(%r6,%r10)
    srlg	%r2, %r0, 4
    risbg	%r3, %r0, 60, 191, 0
    lb	%r0, 0(%r7,%r2)
    lb	%r2, 0(%r7,%r3)
    mvi	0(%r1), 92
    stc	%r0, 1(%r1)
    stc	%r2, 2(%r1)
    la	%r1, 3(%r1)
    lgr	%r2, %r1
    sgr	%r2, %r11
    la	%r8, 1(%r6)
    clgijh	%r2, 239, .LBB11_6
# %bb.5:                                # %bb.byte
                                        #   in Loop: Header=BB11_4 Depth=1
    clgrjl	%r8, %r12, .LBB11_3
.LBB11_6:                               # %bb.flush
                                        #   in Loop: Header=BB11_4 Depth=1
    mvi	0(%r1), 0
    lgr	%r2, %r11
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB11_11
# %bb.7:                                # %next.1184
                                        #   in Loop: Header=BB11_4 Depth=1
    lgr	%r1, %r11
    clgrjl	%r8, %r12, .LBB11_3
# %bb.8:
    lgrl	%r2, native_section_close@GOT
    j	.LBB11_10
.LBB11_9:
    lgrl	%r2, native_section_zero@GOT
.LBB11_10:                              # %bb.finish
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r9, %r0, 63, 191, 33
.LBB11_11:                              # %bb.done
    lgr	%r2, %r9
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end11:
    .size	asmx_emit_native_hex, .Lfunc_end11-asmx_emit_native_hex
                                        # -- End function
    .globl	native_data_symbol              # -- Begin function native_data_symbol
    .p2align	1
    .type	native_data_symbol,@function
native_data_symbol:                     # @native_data_symbol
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
    lg	%r1, 368(%r15)
    lgr	%r10, %r5
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r7, %r2
    llgc	%r8, 8241(%r1)
    lb	%r13, 8240(%r1)
    lghi	%r3, 0
    lghi	%r4, 4
    lghi	%r9, 0
    lgr	%r5, %r8
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB12_22
# %bb.1:                                # %next.1219
    lgr	%r4, %r2
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_elf_string@PLT
    cgije	%r2, 0, .LBB12_21
# %bb.2:                                # %next.1228
    lgr	%r12, %r2
    tmll	%r13, 255
    je	.LBB12_4
# %bb.3:                                # %bb.elf64
    lb	%r11, 4(%r7)
    lb	%r13, 5(%r7)
    lghi	%r3, 8
    lghi	%r4, 8
    lgr	%r2, %r7
    lgr	%r5, %r8
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 16
    lghi	%r4, 8
    j	.LBB12_5
.LBB12_4:                               # %next.1230
    lb	%r11, 12(%r7)
    lb	%r13, 13(%r7)
    lghi	%r3, 4
    lghi	%r4, 4
    lgr	%r2, %r7
    lgr	%r5, %r8
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 8
    lghi	%r4, 4
.LBB12_5:                               # %bb.metadata
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lgr	%r2, %r7
    lgr	%r5, %r8
    brasl	%r14, asmx_elf_word@PLT
    risbg	%r7, %r11, 60, 191, 60
    risbg	%r1, %r11, 60, 191, 0
    tmll	%r11, 15
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    cghi	%r1, 6
    ipm	%r3
    afi	%r3, -268435456
    rosbg	%r0, %r3, 63, 63, 33
    cli	0(%r12), 36
    jlh	.LBB12_8
# %bb.6:                                # %bb.metadata
    cgijlh	%r7, 0, .LBB12_8
# %bb.7:                                # %bb.metadata
    cijlh	%r0, 0, .LBB12_22
.LBB12_8:                               # %next.1291
    llc	%r8, 17(%r10)
    cghi	%r1, 2
    ipm	%r1
    tmll	%r8, 4
    jne	.LBB12_10
# %bb.9:
    risbg	%r0, %r1, 63, 191, 36
.LBB12_10:                              # %next.1291
    llcr	%r1, %r11
    cijh	%r1, 47, .LBB12_21
# %bb.11:                               # %next.1291
    cije	%r0, 0, .LBB12_21
# %bb.12:                               # %next.1313
    lr	%r0, %r13
    oill	%r0, 2
    tmll	%r0, 3
    jnh	.LBB12_21
# %bb.13:                               # %next.1324
    lrvg	%r0, 40(%r10)
    slg	%r0, 192(%r15)                  # 8-byte Folded Reload
    jle	.LBB12_21
# %bb.14:                               # %next.1324
    clgrjh	%r2, %r0, .LBB12_21
# %bb.15:                               # %next.1339
    lgrl	%r3, native_section_reserved@GOT
    lghi	%r4, 10
    lgr	%r10, %r2
    lgr	%r2, %r12
    brasl	%r14, strncmp@PLT
    lghi	%r9, 1
    cije	%r2, 0, .LBB12_22
# %bb.16:                               # %next.1348
    lgr	%r11, %r6
    lg	%r1, 360(%r15)
    tmll	%r8, 4
    lghi	%r3, -1
    je	.LBB12_18
# %bb.17:                               # %next.1348
    lghi	%r3, -2
.LBB12_18:                              # %next.1348
    la	%r5, 104(%r1)
    la	%r6, 120(%r1)
    lghi	%r4, 1
    lgr	%r2, %r12
    brasl	%r14, asmx_reference_function@PLT
    cije	%r2, 0, .LBB12_22
# %bb.19:                               # %next.1366
    lgr	%r6, %r11
    lgrl	%r0, native_section_public@GOT
    cgijlh	%r7, 2, .LBB12_23
# %bb.20:
    lgrl	%r1, native_section_weak@GOT
    j	.LBB12_24
.LBB12_21:
    lghi	%r9, 1
.LBB12_22:                              # %common.ret
    lgr	%r2, %r9
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.LBB12_23:                              # %next.1366
    lgr	%r1, %r0
.LBB12_24:                              # %next.1366
    nilf	%r13, 3
    cgijlh	%r7, 0, .LBB12_26
# %bb.25:
    lgrl	%r1, native_section_local@GOT
    lgr	%r3, %r0
    j	.LBB12_27
.LBB12_26:                              # %next.1366
    lgrl	%r3, native_section_hidden@GOT
.LBB12_27:                              # %next.1366
    lgr	%r2, %r0
    cijlh	%r13, 2, .LBB12_29
# %bb.28:                               # %next.1366
    lgr	%r2, %r3
.LBB12_29:                              # %next.1366
    tmll	%r8, 4
    je	.LBB12_31
# %bb.30:                               # %next.1366
    lgrl	%r0, native_thread_alias@GOT
.LBB12_31:                              # %next.1366
    mvc	160(8,%r15), 192(%r15)          # 8-byte Folded Reload
    stg	%r0, 184(%r15)
    stg	%r2, 176(%r15)
    stg	%r1, 168(%r15)
    lg	%r2, 360(%r15)
    lg	%r3, 368(%r15)
    lgr	%r4, %r12
    lgr	%r5, %r10
    brasl	%r14, native_data_alias@PLT
    lmg	%r6, %r15, 248(%r15)
    br	%r14
.Lfunc_end12:
    .size	native_data_symbol, .Lfunc_end12-native_data_symbol
    .cfi_endproc
                                        # -- End function
    .globl	native_data_alias               # -- Begin function native_data_alias
    .p2align	1
    .type	native_data_alias,@function
native_data_alias:                      # @native_data_alias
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
    lgr	%r0, %r4
    lgr	%r13, %r3
    lgr	%r12, %r2
    lg	%r11, 320(%r15)
    lg	%r1, 344(%r15)
    lg	%r2, 336(%r15)
    lg	%r3, 328(%r15)
    lr	%r4, %r5
    srl	%r4, 8
    lr	%r14, %r5
    srl	%r14, 16
    srlg	%r10, %r5, 32
    srlg	%r9, %r5, 40
    srlg	%r8, %r5, 48
    srlg	%r7, %r5, 56
    stcy	%r5, 8192(%r13)
    srl	%r5, 24
    stcy	%r7, 8199(%r13)
    stcy	%r8, 8198(%r13)
    stcy	%r9, 8197(%r13)
    stcy	%r10, 8196(%r13)
    stcy	%r5, 8195(%r13)
    stcy	%r14, 8194(%r13)
    stcy	%r4, 8193(%r13)
    lr	%r4, %r3
    srl	%r4, 8
    lr	%r5, %r3
    srl	%r5, 16
    srlg	%r14, %r3, 32
    srlg	%r10, %r3, 40
    srlg	%r9, %r3, 48
    srlg	%r8, %r3, 56
    stcy	%r3, 8200(%r13)
    srl	%r3, 24
    stcy	%r8, 8207(%r13)
    stcy	%r9, 8206(%r13)
    stcy	%r10, 8205(%r13)
    stcy	%r14, 8204(%r13)
    stcy	%r3, 8203(%r13)
    stcy	%r5, 8202(%r13)
    stcy	%r4, 8201(%r13)
    lr	%r3, %r2
    srl	%r3, 8
    lr	%r4, %r2
    srl	%r4, 16
    srlg	%r5, %r2, 32
    srlg	%r14, %r2, 40
    srlg	%r10, %r2, 48
    srlg	%r9, %r2, 56
    stcy	%r2, 8208(%r13)
    srl	%r2, 24
    stcy	%r9, 8215(%r13)
    stcy	%r10, 8214(%r13)
    stcy	%r14, 8213(%r13)
    stcy	%r5, 8212(%r13)
    stcy	%r2, 8211(%r13)
    stcy	%r4, 8210(%r13)
    stcy	%r3, 8209(%r13)
    lr	%r2, %r1
    srl	%r2, 8
    lr	%r4, %r1
    srl	%r4, 16
    srlg	%r3, %r1, 32
    srlg	%r5, %r1, 40
    srlg	%r14, %r1, 48
    srlg	%r10, %r1, 56
    stcy	%r1, 8216(%r13)
    srl	%r1, 24
    stcy	%r10, 8223(%r13)
    stcy	%r14, 8222(%r13)
    stcy	%r5, 8221(%r13)
    stcy	%r3, 8220(%r13)
    lgrl	%r3, native_alias_head@GOT
    stcy	%r1, 8219(%r13)
    stcy	%r4, 8218(%r13)
    lay	%r4, 8192(%r13)
    stcy	%r2, 8217(%r13)
    lgr	%r2, %r13
    lgr	%r5, %r0
    brasl	%r14, asmx_render@PLT
    lr	%r0, %r6
    srl	%r0, 8
    lr	%r1, %r6
    srl	%r1, 16
    lr	%r3, %r6
    srl	%r3, 24
    srlg	%r4, %r6, 32
    srlg	%r5, %r6, 40
    srlg	%r14, %r6, 48
    srlg	%r10, %r6, 56
    stcy	%r10, 8207(%r13)
    stcy	%r14, 8206(%r13)
    stcy	%r5, 8205(%r13)
    stcy	%r4, 8204(%r13)
    stcy	%r3, 8203(%r13)
    stcy	%r1, 8202(%r13)
    stcy	%r0, 8201(%r13)
    stcy	%r6, 8200(%r13)
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    lr	%r3, %r11
    srl	%r3, 24
    srlg	%r4, %r11, 32
    srlg	%r5, %r11, 40
    srlg	%r14, %r11, 48
    srlg	%r10, %r11, 56
    stcy	%r10, 8223(%r13)
    stcy	%r14, 8222(%r13)
    stcy	%r5, 8221(%r13)
    stcy	%r4, 8220(%r13)
    stcy	%r3, 8219(%r13)
    stcy	%r1, 8218(%r13)
    lgrl	%r3, native_alias_tail@GOT
    stcy	%r0, 8217(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    stcy	%r11, 8216(%r13)
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 0(%r12)
    lgr	%r2, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r2, %r0, 63, 191, 33
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end13:
    .size	native_data_alias, .Lfunc_end13-native_data_alias
    .cfi_endproc
                                        # -- End function
    .globl	native_data_symbols             # -- Begin function native_data_symbols
    .p2align	1
    .type	native_data_symbols,@function
native_data_symbols:                    # @native_data_symbols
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
    aghi	%r15, -232
    .cfi_def_cfa_offset 392
    lg	%r1, 408(%r15)
    llc	%r10, 8240(%r1)
    lgr	%r12, %r5
    stg	%r4, 224(%r15)                  # 8-byte Spill
    stg	%r3, 208(%r15)                  # 8-byte Spill
    stg	%r2, 216(%r15)                  # 8-byte Spill
    lghi	%r11, 16
    cije	%r10, 0, .LBB14_2
# %bb.1:                                # %entry
    lghi	%r11, 24
.LBB14_2:                               # %entry
    lrvg	%r0, 72(%r6)
    lghi	%r13, 1
    cgrjlh	%r0, %r11, .LBB14_24
# %bb.3:                                # %next.1495
    llgc	%r8, 8241(%r1)
    lrvg	%r7, 32(%r6)
    lrvg	%r5, 48(%r6)
    lrvg	%r9, 40(%r6)
    lg	%r2, 216(%r15)                  # 8-byte Reload
    lg	%r3, 208(%r15)                  # 8-byte Reload
    lg	%r4, 224(%r15)                  # 8-byte Reload
    lgr	%r6, %r12
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB14_24
# %bb.4:                                # %next.1520
    lrvg	%r0, 8(%r12)
    cgijlh	%r0, 3, .LBB14_24
# %bb.5:                                # %next.1526
    lghi	%r6, 14
    cije	%r10, 0, .LBB14_7
# %bb.6:                                # %next.1526
    lghi	%r6, 6
.LBB14_7:                               # %next.1526
    cgije	%r9, 0, .LBB14_23
# %bb.8:                                # %next.1542.lr.ph
    lrvg	%r0, 32(%r12)
    stg	%r0, 192(%r15)                  # 8-byte Spill
    mvghi	176(%r15), 12                   # 8-byte Folded Spill
    cije	%r10, 0, .LBB14_10
# %bb.9:                                # %next.1542.lr.ph
    mvghi	176(%r15), 4                    # 8-byte Folded Spill
.LBB14_10:                              # %next.1542.lr.ph
    lrvg	%r0, 40(%r12)
    stg	%r0, 184(%r15)                  # 8-byte Spill
    lg	%r1, 224(%r15)                  # 8-byte Reload
    lrvg	%r0, 56(%r1)
    stg	%r0, 200(%r15)                  # 8-byte Spill
    lg	%r1, 216(%r15)                  # 8-byte Reload
    la	%r7, 0(%r1,%r7)
    lg	%r0, 192(%r15)                  # 8-byte Reload
    agr	%r0, %r1
    stg	%r0, 192(%r15)                  # 8-byte Spill
    j	.LBB14_12
.LBB14_11:                              # %bb.advance
                                        #   in Loop: Header=BB14_12 Depth=1
    agr	%r7, %r11
    cgije	%r9, 0, .LBB14_23
.LBB14_12:                              # %next.1542
                                        # =>This Inner Loop Header: Depth=1
    slgr	%r9, %r11
    jle	.LBB14_24
# %bb.13:                               # %next.1550
                                        #   in Loop: Header=BB14_12 Depth=1
    lghi	%r4, 2
    lgr	%r2, %r7
    lgr	%r3, %r6
    lgr	%r5, %r8
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB14_18
# %bb.14:                               # %next.1560
                                        #   in Loop: Header=BB14_12 Depth=1
    lgr	%r10, %r2
    clg	%r2, 200(%r15)                  # 8-byte Folded Reload
    jhe	.LBB14_11
# %bb.15:                               # %next.1565
                                        #   in Loop: Header=BB14_12 Depth=1
    lgr	%r1, %r10
    lg	%r0, 392(%r15)
    agr	%r1, %r0
    cli	0(%r1), 0
    je	.LBB14_11
# %bb.16:                               # %next.1570
                                        #   in Loop: Header=BB14_12 Depth=1
    lgr	%r13, %r6
    lg	%r2, 216(%r15)                  # 8-byte Reload
    lg	%r3, 208(%r15)                  # 8-byte Reload
    lg	%r4, 224(%r15)                  # 8-byte Reload
    lgr	%r5, %r10
    lgr	%r6, %r12
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB14_25
# %bb.17:                               # %next.1583
                                        #   in Loop: Header=BB14_12 Depth=1
    lg	%r1, 408(%r15)
    stg	%r1, 168(%r15)
    lg	%r1, 400(%r15)
    stg	%r1, 160(%r15)
    lgr	%r2, %r7
    lg	%r3, 192(%r15)                  # 8-byte Reload
    lg	%r4, 184(%r15)                  # 8-byte Reload
    lgr	%r5, %r12
    lgr	%r6, %r10
    brasl	%r14, native_data_symbol@PLT
    lgr	%r6, %r13
    lghi	%r13, 1
    cgije	%r2, 0, .LBB14_11
    j	.LBB14_24
.LBB14_18:                              # %bb.undefined
                                        #   in Loop: Header=BB14_12 Depth=1
    lg	%r1, 176(%r15)                  # 8-byte Reload
    llc	%r0, 0(%r7,%r1)
    nilf	%r0, 15
    cijlh	%r0, 6, .LBB14_11
# %bb.19:                               # %next.1611
                                        #   in Loop: Header=BB14_12 Depth=1
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r7
    lgr	%r5, %r8
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB14_24
# %bb.20:                               # %next.1620
                                        #   in Loop: Header=BB14_12 Depth=1
    lgr	%r4, %r2
    lg	%r2, 192(%r15)                  # 8-byte Reload
    lg	%r3, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_elf_string@PLT
    cgije	%r2, 0, .LBB14_24
# %bb.21:                               # %next.1629
                                        #   in Loop: Header=BB14_12 Depth=1
    lg	%r1, 400(%r15)
    lrvg	%r3, 144(%r1)
    brasl	%r14, asmx_find_native_external_data@PLT
    cgije	%r2, 0, .LBB14_11
# %bb.22:                               # %next.1638
                                        #   in Loop: Header=BB14_12 Depth=1
    llihh	%r0, 256
    stg	%r0, 16(%r2)
    j	.LBB14_11
.LBB14_23:
    lghi	%r13, 0
.LBB14_24:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 280(%r15)
    br	%r14
.LBB14_25:
    lghi	%r13, 1
    j	.LBB14_24
.Lfunc_end14:
    .size	native_data_symbols, .Lfunc_end14-native_data_symbols
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_native_elf_data       # -- Begin function asmx_emit_native_elf_data
    .p2align	1
    .type	asmx_emit_native_elf_data,@function
asmx_emit_native_elf_data:              # @asmx_emit_native_elf_data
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
    lgr	%r8, %r4
    lrvg	%r0, 0(%r4)
    lgr	%r10, %r6
    cghi	%r0, 2
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    stcy	%r0, 8240(%r6)
    lrvg	%r0, 8(%r4)
    cghi	%r0, 2
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    stcy	%r0, 8241(%r6)
    lrvg	%r0, 64(%r4)
    lrvg	%r9, 56(%r4)
    lgr	%r13, %r5
    lay	%r6, 8248(%r6)
    stg	%r2, 248(%r15)                  # 8-byte Spill
    stg	%r3, 240(%r15)                  # 8-byte Spill
    lgr	%r5, %r0
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB15_23
# %bb.1:                                # %next.1685
    stg	%r13, 200(%r15)                 # 8-byte Spill
    lrvg	%r12, 8280(%r10)
    lrvg	%r0, 8288(%r10)
    stg	%r0, 232(%r15)                  # 8-byte Spill
    lghi	%r3, 1
    lghi	%r11, 1
    lgr	%r2, %r9
    brasl	%r14, calloc@PLT
    cgije	%r2, 0, .LBB15_55
# %bb.2:                                # %bb.sections.preheader
    lgr	%r7, %r2
    mvghi	192(%r15), 0                    # 8-byte Folded Spill
    lghi	%r13, 0
    clgijl	%r9, 2, .LBB15_46
# %bb.3:                                # %next.1703.lr.ph
    stg	%r7, 216(%r15)                  # 8-byte Spill
    ag	%r12, 248(%r15)                 # 8-byte Folded Reload
    lghi	%r7, 1
    mvghi	192(%r15), 0                    # 8-byte Folded Spill
    mvghi	208(%r15), 0                    # 8-byte Folded Spill
    stg	%r9, 224(%r15)                  # 8-byte Spill
    lg	%r13, 240(%r15)                 # 8-byte Reload
    j	.LBB15_7
.LBB15_4:                               #   in Loop: Header=BB15_7 Depth=1
    lghi	%r11, 1
    lg	%r9, 224(%r15)                  # 8-byte Reload
.LBB15_5:                               # %bb.next_section
                                        #   in Loop: Header=BB15_7 Depth=1
    lg	%r13, 240(%r15)                 # 8-byte Reload
.LBB15_6:                               # %bb.next_section
                                        #   in Loop: Header=BB15_7 Depth=1
    la	%r7, 1(%r7)
    cgrje	%r7, %r9, .LBB15_25
.LBB15_7:                               # %next.1703
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB15_14 Depth 2
    lay	%r6, 8248(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    lgr	%r4, %r8
    lgr	%r5, %r7
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB15_24
# %bb.8:                                # %next.1716
                                        #   in Loop: Header=BB15_7 Depth=1
    lrvg	%r0, 8256(%r10)
    cgije	%r0, 8, .LBB15_10
# %bb.9:                                # %next.1716
                                        #   in Loop: Header=BB15_7 Depth=1
    cgijlh	%r0, 1, .LBB15_6
.LBB15_10:                              # %next.1727
                                        #   in Loop: Header=BB15_7 Depth=1
    lay	%r1, 8248(%r10)
    lrvg	%r4, 0(%r1)
    lgr	%r2, %r12
    lg	%r3, 232(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_elf_string@PLT
    cgije	%r2, 0, .LBB15_24
# %bb.11:                               # %next.1738
                                        #   in Loop: Header=BB15_7 Depth=1
    lgr	%r6, %r2
    cli	0(%r2), 46
    jlh	.LBB15_6
# %bb.12:                               # %next.11.i.preheader
                                        #   in Loop: Header=BB15_7 Depth=1
    lgrl	%r11, native_data_sections@GOT
    la	%r13, 9(%r11)
    j	.LBB15_14
.LBB15_13:                              # %bb.advance.i
                                        #   in Loop: Header=BB15_14 Depth=2
    cli	0(%r13), 0
    la	%r0, 9(%r13)
    lgr	%r11, %r13
    lgr	%r13, %r0
    je	.LBB15_4
.LBB15_14:                              # %next.11.i
                                        #   Parent Loop BB15_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    lgr	%r9, %r2
    lgr	%r2, %r6
    lgr	%r3, %r11
    lgr	%r4, %r9
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB15_13
# %bb.15:                               # %next.23.i
                                        #   in Loop: Header=BB15_14 Depth=2
    llc	%r0, 0(%r9,%r6)
    cije	%r0, 0, .LBB15_17
# %bb.16:                               # %next.23.i
                                        #   in Loop: Header=BB15_14 Depth=2
    cijlh	%r0, 46, .LBB15_13
.LBB15_17:                              # %next.1743
                                        #   in Loop: Header=BB15_7 Depth=1
    llc	%r0, 8264(%r10)
    tmll	%r0, 6
    jnl	.LBB15_56
# %bb.18:                               # %next.1751
                                        #   in Loop: Header=BB15_7 Depth=1
    lb	%r13, 8265(%r10)
    lghi	%r4, 12
    lgr	%r2, %r6
    lgrl	%r3, native_section_relro@GOT
    brasl	%r14, strncmp@PLT
    lhi	%r0, 2
    lghi	%r11, 1
    cije	%r2, 0, .LBB15_20
# %bb.19:                               # %next.1751
                                        #   in Loop: Header=BB15_7 Depth=1
    lhi	%r0, 1
.LBB15_20:                              # %next.1751
                                        #   in Loop: Header=BB15_7 Depth=1
    lr	%r1, %r13
    sll	%r1, 8
    tmll	%r1, 1024
    lg	%r9, 224(%r15)                  # 8-byte Reload
    je	.LBB15_22
# %bb.21:                               # %next.1751
                                        #   in Loop: Header=BB15_7 Depth=1
    lhi	%r0, 3
.LBB15_22:                              # %next.1751
                                        #   in Loop: Header=BB15_7 Depth=1
    risbg	%r1, %r13, 53, 181, 8
    lg	%r2, 208(%r15)                  # 8-byte Reload
    ogr	%r2, %r1
    stg	%r2, 208(%r15)                  # 8-byte Spill
    lg	%r1, 216(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r1,%r7)
    agsi	192(%r15), 1                    # 8-byte Folded Reload
    j	.LBB15_5
.LBB15_23:
    lghi	%r11, 1
    j	.LBB15_55
.LBB15_24:
    lg	%r7, 216(%r15)                  # 8-byte Reload
    lghi	%r2, 0
    j	.LBB15_54
.LBB15_25:                              # %bb.relocation_check
    cghsi	192(%r15), 0                    # 8-byte Folded Reload
    je	.LBB15_38
# %bb.26:                               # %next.1780
    lghi	%r3, 8
    lgr	%r2, %r9
    brasl	%r14, calloc@PLT
    lg	%r7, 216(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB15_44
# %bb.27:                               # %next.1791.lr.ph
    stg	%r2, 192(%r15)                  # 8-byte Spill
    lghi	%r11, 1
    lghi	%r12, 1
    j	.LBB15_30
.LBB15_28:                              # %next.1838
                                        #   in Loop: Header=BB15_30 Depth=1
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r2, %r12
    srl	%r2, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r12, 0(%r9,%r1)
    lr	%r13, %r12
    srl	%r13, 24
    stc	%r14, 7(%r9,%r1)
    stc	%r5, 6(%r9,%r1)
    stc	%r4, 5(%r9,%r1)
    stc	%r3, 4(%r9,%r1)
    stc	%r13, 3(%r9,%r1)
    stc	%r2, 2(%r9,%r1)
    stc	%r0, 1(%r9,%r1)
    lghi	%r11, 1
    lg	%r9, 224(%r15)                  # 8-byte Reload
    lg	%r13, 240(%r15)                 # 8-byte Reload
.LBB15_29:                              # %bb.next_relocation
                                        #   in Loop: Header=BB15_30 Depth=1
    la	%r12, 1(%r12)
    cgrje	%r9, %r12, .LBB15_57
.LBB15_30:                              # %next.1791
                                        # =>This Inner Loop Header: Depth=1
    lay	%r6, 8248(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    lgr	%r4, %r8
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB15_52
# %bb.31:                               # %next.1804
                                        #   in Loop: Header=BB15_30 Depth=1
    lrvg	%r0, 8256(%r10)
    cgije	%r0, 9, .LBB15_33
# %bb.32:                               # %next.1804
                                        #   in Loop: Header=BB15_30 Depth=1
    cgijlh	%r0, 4, .LBB15_29
.LBB15_33:                              # %next.1815
                                        #   in Loop: Header=BB15_30 Depth=1
    lrvg	%r1, 8304(%r10)
    clgrjhe	%r1, %r9, .LBB15_52
# %bb.34:                               # %next.1822
                                        #   in Loop: Header=BB15_30 Depth=1
    llc	%r0, 0(%r7,%r1)
    cije	%r0, 0, .LBB15_29
# %bb.35:                               # %next.1822
                                        #   in Loop: Header=BB15_30 Depth=1
    cije	%r0, 3, .LBB15_52
# %bb.36:                               # %next.1831
                                        #   in Loop: Header=BB15_30 Depth=1
    sllg	%r1, %r1, 3
    lg	%r9, 192(%r15)                  # 8-byte Reload
    llc	%r0, 7(%r9,%r1)
    llc	%r2, 6(%r9,%r1)
    llc	%r3, 5(%r9,%r1)
    llc	%r4, 0(%r9,%r1)
    llc	%r5, 1(%r9,%r1)
    llc	%r14, 2(%r9,%r1)
    llc	%r13, 3(%r9,%r1)
    llc	%r11, 4(%r9,%r1)
    or	%r5, %r4
    or	%r5, %r14
    or	%r5, %r13
    or	%r5, %r11
    or	%r5, %r3
    or	%r5, %r2
    or	%r5, %r0
    je	.LBB15_28
# %bb.37:
    lgr	%r2, %r9
    lghi	%r11, 1
    j	.LBB15_54
.LBB15_38:
    mvghi	192(%r15), 0                    # 8-byte Folded Spill
    lg	%r7, 216(%r15)                  # 8-byte Reload
.LBB15_39:                              # %next.1931.lr.ph
    lghi	%r11, 1
    lghi	%r12, 1
    j	.LBB15_41
.LBB15_40:                              # %bb.next_table
                                        #   in Loop: Header=BB15_41 Depth=1
    la	%r12, 1(%r12)
    cgrje	%r9, %r12, .LBB15_45
.LBB15_41:                              # %next.1931
                                        # =>This Inner Loop Header: Depth=1
    lay	%r6, 8328(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    lgr	%r4, %r8
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB15_52
# %bb.42:                               # %next.1944
                                        #   in Loop: Header=BB15_41 Depth=1
    lrvg	%r0, 8336(%r10)
    cgijlh	%r0, 2, .LBB15_40
# %bb.43:                               # %next.1950
                                        #   in Loop: Header=BB15_41 Depth=1
    stg	%r10, 176(%r15)
    mvc	168(8,%r15), 200(%r15)          # 8-byte Folded Reload
    lay	%r5, 8248(%r10)
    lay	%r6, 8328(%r10)
    stg	%r7, 160(%r15)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r13
    lgr	%r4, %r8
    brasl	%r14, native_data_symbols@PLT
    cgije	%r2, 0, .LBB15_40
    j	.LBB15_52
.LBB15_44:
    lghi	%r2, 0
    j	.LBB15_54
.LBB15_45:
    lg	%r13, 208(%r15)                 # 8-byte Reload
.LBB15_46:                              # %bb.externals
    lg	%r12, 200(%r15)                 # 8-byte Reload
    lrvg	%r2, 144(%r12)
    lgr	%r3, %r12
    lgr	%r4, %r10
    brasl	%r14, native_external_data@PLT
    lghi	%r11, 1
    cgijl	%r2, 0, .LBB15_52
# %bb.47:                               # %next.1984
    ogr	%r2, %r13
    lg	%r2, 192(%r15)                  # 8-byte Reload
    je	.LBB15_53
# %bb.48:                               # %next.1989
    lgr	%r13, %r2
    lrvg	%r1, 136(%r12)
    lrvg	%r2, 8(%r1)
    cgije	%r2, 0, .LBB15_50
# %bb.49:                               # %next.1995
    lgrl	%r3, native_thread_target@GOT
    brasl	%r14, strstr@PLT
    cgije	%r2, 0, .LBB15_51
.LBB15_50:                              # %bb.tls_declaration
    lrvg	%r3, 0(%r12)
    lgrl	%r2, native_thread_intrinsic@GOT
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r11, %r0, 63, 191, 33
.LBB15_51:                              # %common.ret.sink.split
    lgr	%r2, %r13
    j	.LBB15_54
.LBB15_52:
    lg	%r2, 192(%r15)                  # 8-byte Reload
    j	.LBB15_54
.LBB15_53:
    lghi	%r11, 0
.LBB15_54:                              # %common.ret.sink.split
    brasl	%r14, free@PLT
    lgr	%r2, %r7
    brasl	%r14, free@PLT
.LBB15_55:                              # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 304(%r15)
    br	%r14
.LBB15_56:
    lg	%r7, 216(%r15)                  # 8-byte Reload
    lghi	%r2, 0
    lghi	%r11, 1
    j	.LBB15_54
.LBB15_57:                              # %bb.emit
    lg	%r1, 200(%r15)                  # 8-byte Reload
    lrvg	%r12, 0(%r1)
    lg	%r1, 192(%r15)                  # 8-byte Reload
    la	%r11, 8(%r1)
    lghi	%r9, 1
    j	.LBB15_60
.LBB15_58:                              # %next.1888
                                        #   in Loop: Header=BB15_60 Depth=1
    lay	%r4, 8248(%r10)
    lgr	%r2, %r12
    lg	%r3, 248(%r15)                  # 8-byte Reload
    lgr	%r5, %r9
    lgr	%r6, %r10
    brasl	%r14, native_data_blob@PLT
    cgijlh	%r2, 0, .LBB15_66
.LBB15_59:                              # %bb.next_blob
                                        #   in Loop: Header=BB15_60 Depth=1
    la	%r9, 1(%r9)
    cg	%r9, 224(%r15)                  # 8-byte Folded Reload
    la	%r11, 8(%r11)
    je	.LBB15_67
.LBB15_60:                              # %next.1851
                                        # =>This Inner Loop Header: Depth=1
    llc	%r13, 0(%r9,%r7)
    cije	%r13, 0, .LBB15_59
# %bb.61:                               # %next.1856
                                        #   in Loop: Header=BB15_60 Depth=1
    lay	%r6, 8248(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lg	%r3, 240(%r15)                  # 8-byte Reload
    lgr	%r4, %r8
    lgr	%r5, %r9
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB15_66
# %bb.62:                               # %next.1869
                                        #   in Loop: Header=BB15_60 Depth=1
    lghi	%r0, -2
    cije	%r13, 2, .LBB15_64
# %bb.63:                               # %next.1869
                                        #   in Loop: Header=BB15_60 Depth=1
    lghi	%r0, -1
.LBB15_64:                              # %next.1869
                                        #   in Loop: Header=BB15_60 Depth=1
    llc	%r2, 8264(%r10)
    llgc	%r1, 8269(%r10)
    llgc	%r3, 8268(%r10)
    llgc	%r4, 8270(%r10)
    lgb	%r5, 8271(%r10)
    sllg	%r1, %r1, 40
    lr	%r1, %r2
    sllg	%r2, %r4, 48
    rosbg	%r2, %r5, 0, 7, 56
    rosbg	%r1, %r3, 0, 31, 32
    ogr	%r1, %r2
    ngr	%r1, %r0
    stcy	%r1, 8264(%r10)
    lrvg	%r0, 0(%r11)
    lg	%r3, 240(%r15)                  # 8-byte Reload
    cgije	%r0, 0, .LBB15_58
# %bb.65:                               # %bb.emit_relocated
                                        #   in Loop: Header=BB15_60 Depth=1
    risbg	%r1, %r1, 63, 191, 0
    stg	%r1, 184(%r15)
    stg	%r10, 176(%r15)
    mvc	168(8,%r15), 200(%r15)          # 8-byte Folded Reload
    stg	%r0, 160(%r15)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r4, %r8
    lgr	%r5, %r7
    lgr	%r6, %r9
    brasl	%r14, asmx_emit_native_relocated@PLT
    cgije	%r2, 0, .LBB15_59
.LBB15_66:
    lg	%r2, 192(%r15)                  # 8-byte Reload
    lghi	%r11, 1
    j	.LBB15_54
.LBB15_67:
    lg	%r9, 224(%r15)                  # 8-byte Reload
    lg	%r13, 240(%r15)                 # 8-byte Reload
    j	.LBB15_39
.Lfunc_end15:
    .size	asmx_emit_native_elf_data, .Lfunc_end15-asmx_emit_native_elf_data
    .cfi_endproc
                                        # -- End function
    .type	native_data_sections,@object    # @native_data_sections
    .section	.rodata,"a",@progbits
    .globl	native_data_sections
native_data_sections:
    .asciz	".data\000\000\000\000.bss\000\000\000\000\000.rodata\000\000.sdata\000\000\000.sbss\000\000\000\000.srodata\000.tdata\000\000\000.tbss\000\000\000\000"
    .size	native_data_sections, 73

    .type	native_section_header,@object   # @native_section_header
    .globl	native_section_header
native_section_header:
    .asciz	"@asmx.data.#0 = private #s#c [#1 x i8] "
    .size	native_section_header, 40

    .type	native_section_global,@object   # @native_section_global
    .globl	native_section_global
native_section_global:
    .asciz	"global"
    .size	native_section_global, 7

    .type	native_section_const,@object    # @native_section_const
    .globl	native_section_const
native_section_const:
    .asciz	"constant"
    .size	native_section_const, 9

    .type	native_section_open,@object     # @native_section_open
    .globl	native_section_open
native_section_open:
    .asciz	"c\""
    .size	native_section_open, 3

    .type	native_section_close,@object    # @native_section_close
    .globl	native_section_close
native_section_close:
    .asciz	"\""
    .size	native_section_close, 2

    .type	native_section_zero,@object     # @native_section_zero
    .globl	native_section_zero
native_section_zero:
    .asciz	"zeroinitializer"
    .size	native_section_zero, 16

    .type	native_section_align,@object    # @native_section_align
    .globl	native_section_align
native_section_align:
    .asciz	", align #0\n"
    .size	native_section_align, 12

    .type	native_section_hex,@object      # @native_section_hex
    .globl	native_section_hex
native_section_hex:
    .ascii	"0123456789ABCDEF"
    .size	native_section_hex, 16

    .type	native_section_public,@object   # @native_section_public
    .globl	native_section_public
native_section_public:
    .space	1
    .size	native_section_public, 1

    .type	native_section_local,@object    # @native_section_local
    .globl	native_section_local
native_section_local:
    .asciz	"private"
    .size	native_section_local, 8

    .type	native_section_weak,@object     # @native_section_weak
    .globl	native_section_weak
native_section_weak:
    .asciz	"weak"
    .size	native_section_weak, 5

    .type	native_section_hidden,@object   # @native_section_hidden
    .globl	native_section_hidden
native_section_hidden:
    .asciz	" hidden"
    .size	native_section_hidden, 8

    .type	native_section_reserved,@object # @native_section_reserved
    .globl	native_section_reserved
native_section_reserved:
    .asciz	"asmx.data."
    .size	native_section_reserved, 11

    .type	native_section_relro,@object    # @native_section_relro
    .globl	native_section_relro
native_section_relro:
    .asciz	".data.rel.ro"
    .size	native_section_relro, 13

    .type	native_thread_local,@object     # @native_thread_local
    .globl	native_thread_local
native_thread_local:
    .asciz	"thread_local "
    .size	native_thread_local, 14

    .type	native_thread_alias,@object     # @native_thread_alias
    .globl	native_thread_alias
native_thread_alias:
    .asciz	" thread_local"
    .size	native_thread_alias, 14

    .type	native_thread_intrinsic,@object # @native_thread_intrinsic
    .globl	native_thread_intrinsic
native_thread_intrinsic:
    .asciz	"declare ptr @llvm.threadlocal.address.p0(ptr)\n"
    .size	native_thread_intrinsic, 47

    .type	native_thread_target,@object    # @native_thread_target
    .globl	native_thread_target
native_thread_target:
    .asciz	"-linux-"
    .size	native_thread_target, 8

    .type	native_alias_head,@object       # @native_alias_head
    .globl	native_alias_head
native_alias_head:
    .asciz	"@#s = #b#c#d alias [#0 x i8], ptr getelementptr (i8, ptr @asmx.data."
    .size	native_alias_head, 69

    .type	native_alias_tail,@object       # @native_alias_tail
    .globl	native_alias_tail
native_alias_tail:
    .asciz	"#1, i64 #3)\n"
    .size	native_alias_tail, 13

    .type	native_section_external,@object # @native_section_external
    .globl	native_section_external
native_section_external:
    .asciz	"@#s = external global i8\n"
    .size	native_section_external, 26

    .type	native_thread_external,@object  # @native_thread_external
    .globl	native_thread_external
native_thread_external:
    .asciz	"@#s = external thread_local global i8\n"
    .size	native_thread_external, 39

    .type	native_data_text_section,@object # @native_data_text_section
    .globl	native_data_text_section
native_data_text_section:
    .asciz	".text"
    .size	native_data_text_section, 6

    .type	native_data_section_directive,@object # @native_data_section_directive
    .globl	native_data_section_directive
native_data_section_directive:
    .asciz	".section"
    .size	native_data_section_directive, 9

    .type	native_data_stack,@object       # @native_data_stack
    .globl	native_data_stack
native_data_stack:
    .asciz	".note.GNU-stack"
    .size	native_data_stack, 16

    .type	native_data_stack_quoted,@object # @native_data_stack_quoted
    .globl	native_data_stack_quoted
native_data_stack_quoted:
    .asciz	"\".note.GNU-stack\""
    .size	native_data_stack_quoted, 18

    .type	native_data_a64_adr,@object     # @native_data_a64_adr
    .globl	native_data_a64_adr
native_data_a64_adr:
    .asciz	"adr"
    .size	native_data_a64_adr, 4

    .type	native_data_rv_adr,@object      # @native_data_rv_adr
    .globl	native_data_rv_adr
native_data_rv_adr:
    .asciz	"lla"
    .size	native_data_rv_adr, 4

    .type	native_data_address,@object     # @native_data_address
    .globl	native_data_address
native_data_address:
    .asciz	"    addr #b, #s\n"
    .size	native_data_address, 17

    .type	native_data_adrp,@object        # @native_data_adrp
    .globl	native_data_adrp
native_data_adrp:
    .asciz	"adrp"
    .size	native_data_adrp, 5

    .type	native_data_a64_add,@object     # @native_data_a64_add
    .globl	native_data_a64_add
native_data_a64_add:
    .asciz	"add"
    .size	native_data_a64_add, 4

    .type	native_data_lo12,@object        # @native_data_lo12
    .globl	native_data_lo12
native_data_lo12:
    .asciz	"lo12"
    .size	native_data_lo12, 5

    .type	native_data_got,@object         # @native_data_got
    .globl	native_data_got
native_data_got:
    .asciz	"got"
    .size	native_data_got, 4

    .type	native_data_got_lo12,@object    # @native_data_got_lo12
    .globl	native_data_got_lo12
native_data_got_lo12:
    .asciz	"got_lo12"
    .size	native_data_got_lo12, 9

    .type	native_data_ldr,@object         # @native_data_ldr
    .globl	native_data_ldr
native_data_ldr:
    .asciz	"ldr"
    .size	native_data_ldr, 4

    .type	native_data_page_safe,@object   # @native_data_page_safe
    .globl	native_data_page_safe
native_data_page_safe:
    .asciz	"add\000sub\000and\000orr\000eor\000mov\000mul\000lsl\000lsr\000asr\000"
    .size	native_data_page_safe, 41

    .type	native_data_a64_memory,@object  # @native_data_a64_memory
    .globl	native_data_a64_memory
native_data_a64_memory:
    .asciz	"ldr\000\000\000\000\000ldrb\000\000\001\000ldrh\000\000\002\000ldrsw\000\003\000str\000\000\000\b\000strb\000\000\t\000strh\000\000\n\000"
    .size	native_data_a64_memory, 57

    .type	native_data_address_temp,@object # @native_data_address_temp
    .globl	native_data_address_temp
native_data_address_temp:
    .asciz	"    addr __asmx_page_address, #s\n"
    .size	native_data_address_temp, 34

    .type	native_data_page_kill,@object   # @native_data_page_kill
    .globl	native_data_page_kill
native_data_page_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	native_data_page_kill, 19

    .type	native_data_page_load,@object   # @native_data_page_load
    .globl	native_data_page_load
native_data_page_load:
    .asciz	"    load#s #b, __asmx_page_address, 0\n"
    .size	native_data_page_load, 39

    .type	native_data_page_store,@object  # @native_data_page_store
    .globl	native_data_page_store
native_data_page_store:
    .asciz	"    store#s __asmx_page_address, 0, #b\n"
    .size	native_data_page_store, 40

    .type	native_data_width8,@object      # @native_data_width8
    .globl	native_data_width8
native_data_width8:
    .asciz	"8"
    .size	native_data_width8, 2

    .type	native_data_width16,@object     # @native_data_width16
    .globl	native_data_width16
native_data_width16:
    .asciz	"16"
    .size	native_data_width16, 3

    .type	native_data_width32,@object     # @native_data_width32
    .globl	native_data_width32
native_data_width32:
    .asciz	"32"
    .size	native_data_width32, 3

    .type	native_data_signed32,@object    # @native_data_signed32
    .globl	native_data_signed32
native_data_signed32:
    .asciz	"32s"
    .size	native_data_signed32, 4

    .type	native_data_width64,@object     # @native_data_width64
    .globl	native_data_width64
native_data_width64:
    .asciz	"64"
    .size	native_data_width64, 3

    .type	native_data_directives,@object  # @native_data_directives
    .globl	native_data_directives
native_data_directives:
    .asciz	".globl\000.global\000.local\000.hidden\000.weak\000.type\000.size\000.p2align\000.balign\000.align\000.byte\000.value\000.short\000.hword\000.word\000.long\000.quad\000.xword\000.dword\000.gpdword\000.2byte\000.4byte\000.8byte\000.zero\000.space\000.skip\000.ascii\000.asciz\000.string\000.ident\000.addrsig\000.addrsig_sym\000"
    .size	native_data_directives, 232

    .section	".note.GNU-stack","",@progbits
