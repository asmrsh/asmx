    .file	"<stdin>"
    .text
    .globl	scalar_instruction              # -- Begin function scalar_instruction
    .p2align	1
    .type	scalar_instruction,@function
scalar_instruction:                     # @scalar_instruction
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
    lgrl	%r8, scalar_operations@GOT
    lgrl	%r10, scalar_narrow@GOT
    lgrl	%r9, scalar_narrow_signed@GOT
    lgr	%r13, %r3
    lgr	%r11, %r2
    lghi	%r6, 0
    lgr	%r12, %r8
    j	.LBB0_2
.LBB0_1:                                # %bb.next
                                        #   in Loop: Header=BB0_2 Depth=1
    cli	8(%r12), 0
    la	%r8, 8(%r12)
    la	%r6, 1(%r6)
    lgr	%r12, %r8
    je	.LBB0_11
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_9
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    clgijh	%r6, 8, .LBB0_1
# %bb.4:                                # %next.17
                                        #   in Loop: Header=BB0_2 Depth=1
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    lgr	%r7, %r2
    lgr	%r2, %r11
    lgr	%r3, %r8
    lgr	%r4, %r7
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB0_1
# %bb.5:                                # %next.29
                                        #   in Loop: Header=BB0_2 Depth=1
    agr	%r7, %r11
    lgr	%r2, %r7
    lgr	%r3, %r10
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_19
# %bb.6:                                # %next.40
                                        #   in Loop: Header=BB0_2 Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_1
# %bb.7:                                # %bb.narrow_signed
    lghi	%r10, 769
    clgijh	%r6, 5, .LBB0_10
# %bb.8:                                # %bb.narrow_signed
    lghi	%r10, 768
    j	.LBB0_10
.LBB0_9:                                # %bb.plain
    clgfi	%r6, 5
    ipm	%r0
    risbg	%r0, %r0, 63, 191, 35
    clgfi	%r6, 8
    ipm	%r1
    risbg	%r10, %r1, 63, 191, 35
    agr	%r10, %r0
.LBB0_10:                               # %bb.found
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r2, %r12, 32
    srlg	%r3, %r12, 40
    srlg	%r4, %r12, 48
    srlg	%r5, %r12, 56
    stc	%r12, 0(%r13)
    srl	%r12, 24
    stc	%r5, 7(%r13)
    stc	%r4, 6(%r13)
    stc	%r3, 5(%r13)
    stc	%r2, 4(%r13)
    stc	%r12, 3(%r13)
    stc	%r1, 2(%r13)
    stc	%r0, 1(%r13)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r10, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 8(%r13)
    srl	%r10, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    stc	%r2, 12(%r13)
    stc	%r10, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    lghi	%r2, 1
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB0_11:                               # %next.72.preheader
    lgrl	%r12, scalar_wide_arithmetic@GOT
    lghi	%r10, 3
.LBB0_12:                               # %next.72
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_10
# %bb.13:                               # %next.79
                                        #   in Loop: Header=BB0_12 Depth=1
    cli	8(%r12), 0
    la	%r12, 8(%r12)
    la	%r10, 1(%r10)
    jlh	.LBB0_12
# %bb.14:                               # %next.88.preheader
    lgrl	%r12, scalar_memory_operations@GOT
.LBB0_15:                               # %next.88
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_18
# %bb.16:                               # %next.95
                                        #   in Loop: Header=BB0_15 Depth=1
    cli	9(%r12), 0
    la	%r12, 9(%r12)
    jlh	.LBB0_15
# %bb.17:
    lghi	%r2, 0
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB0_18:                               # %bb.memory_found
    llgc	%r10, 8(%r12)
    j	.LBB0_10
.LBB0_19:                               # %bb.narrow_unsigned
    lghi	%r10, 257
    clgijh	%r6, 5, .LBB0_10
# %bb.20:                               # %bb.narrow_unsigned
    lghi	%r10, 256
    j	.LBB0_10
.Lfunc_end0:
    .size	scalar_instruction, .Lfunc_end0-scalar_instruction
    .cfi_endproc
                                        # -- End function
    .globl	scalar_has_wide_words           # -- Begin function scalar_has_wide_words
    .p2align	1
    .type	scalar_has_wide_words,@function
scalar_has_wide_words:                  # @scalar_has_wide_words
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
    lghi	%r13, 0
    cgije	%r2, 0, .LBB1_6
# %bb.1:                                # %bb.next.preheader
    lgr	%r12, %r2
    lgrl	%r11, scalar_wide_targets@GOT
    j	.LBB1_3
.LBB1_2:                                # %bb.advance
                                        #   in Loop: Header=BB1_3 Depth=1
    la	%r1, 0(%r10,%r11)
    cli	1(%r1), 0
    la	%r11, 1(%r10,%r11)
    je	.LBB1_6
.LBB1_3:                                # %next.115
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    lgr	%r10, %r2
    lgr	%r2, %r12
    lgr	%r3, %r11
    lgr	%r4, %r10
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB1_2
# %bb.4:                                # %next.127
                                        #   in Loop: Header=BB1_3 Depth=1
    lgr	%r1, %r12
    agr	%r1, %r10
    cli	0(%r1), 45
    jlh	.LBB1_2
# %bb.5:
    lghi	%r13, 1
.LBB1_6:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end1:
    .size	scalar_has_wide_words, .Lfunc_end1-scalar_has_wide_words
    .cfi_endproc
                                        # -- End function
    .globl	scalar_soft_divide              # -- Begin function scalar_soft_divide
    .p2align	1
    .type	scalar_soft_divide,@function
scalar_soft_divide:                     # @scalar_soft_divide
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r12, %r4
    tmll	%r4, 1
    lgr	%r13, %r3
    jne	.LBB2_2
# %bb.1:
    lgrl	%r3, ir_div_signed_inputs@GOT
    j	.LBB2_3
.LBB2_2:                                # %entry
    lgrl	%r3, ir_div_unsigned_inputs@GOT
.LBB2_3:                                # %entry
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, ir_div_software@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, ir_div_soft_magnitude@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    clgijle	%r12, 4, .LBB2_5
# %bb.4:
    lgrl	%r3, ir_div_soft_remainder@GOT
    j	.LBB2_6
.LBB2_5:                                # %entry
    lgrl	%r3, ir_div_soft_quotient@GOT
.LBB2_6:                                # %entry
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    tmll	%r12, 1
    jne	.LBB2_9
# %bb.7:                                # %bb.apply_sign
    clgijle	%r12, 4, .LBB2_10
# %bb.8:
    lgrl	%r3, ir_div_soft_rem_sign@GOT
    j	.LBB2_11
.LBB2_9:                                # %next.196
    lgrl	%r3, ir_div_soft_result@GOT
    j	.LBB2_12
.LBB2_10:                               # %bb.apply_sign
    lgrl	%r3, ir_div_soft_quot_sign@GOT
.LBB2_11:                               # %bb.apply_sign
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, ir_div_soft_sign_result@GOT
.LBB2_12:                               # %next.196
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r12, %r15, 256(%r15)
    jg	asmx_render@PLT
.Lfunc_end2:
    .size	scalar_soft_divide, .Lfunc_end2-scalar_soft_divide
    .cfi_endproc
                                        # -- End function
    .globl	scalar_soft_mulhi               # -- Begin function scalar_soft_mulhi
    .p2align	1
    .type	scalar_soft_mulhi,@function
scalar_soft_mulhi:                      # @scalar_soft_mulhi
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r0, ir_mulhi_software@GOT
    lghi	%r5, 0
    lgr	%r12, %r4
    lgr	%r13, %r3
    lgr	%r3, %r0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cgijlh	%r12, 7, .LBB3_2
# %bb.1:
    lgrl	%r3, ir_mulhi_lzero@GOT
    j	.LBB3_3
.LBB3_2:                                # %entry
    lgrl	%r3, ir_mulhi_lsign@GOT
.LBB3_3:                                # %entry
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    cgijlh	%r12, 8, .LBB3_5
# %bb.4:
    lgrl	%r3, ir_mulhi_rsign@GOT
    j	.LBB3_6
.LBB3_5:                                # %entry
    lgrl	%r3, ir_mulhi_rzero@GOT
.LBB3_6:                                # %entry
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, ir_mulhi_result@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    lmg	%r12, %r15, 256(%r15)
    jg	asmx_render@PLT
.Lfunc_end3:
    .size	scalar_soft_mulhi, .Lfunc_end3-scalar_soft_mulhi
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_scalar                # -- Begin function asmx_emit_scalar
    .p2align	1
    .type	asmx_emit_scalar,@function
asmx_emit_scalar:                       # @asmx_emit_scalar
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
    aghi	%r15, -312
    .cfi_def_cfa_offset 472
    lhi	%r13, 1
    clgijl	%r3, 4, .LBB4_41
# %bb.1:                                # %next.297
    lrvg	%r1, 16(%r2)
    cli	0(%r1), 44
    jlh	.LBB4_41
# %bb.2:                                # %next.305
    lrvg	%r10, 8(%r4)
    la	%r11, 96(%r5)
    la	%r12, 128(%r5)
    cgije	%r3, 4, .LBB4_23
# %bb.3:                                # %next.305
    la	%r8, 32(%r5)
    cgije	%r3, 8, .LBB4_16
# %bb.4:                                # %next.305
    cgijlh	%r3, 6, .LBB4_41
# %bb.5:                                # %bb.binary
    lrvg	%r1, 32(%r2)
    cli	0(%r1), 44
    jlh	.LBB4_41
# %bb.6:                                # %next.323
    stg	%r4, 304(%r15)                  # 8-byte Spill
    stg	%r2, 296(%r15)                  # 8-byte Spill
    lrvg	%r2, 0(%r2)
    stg	%r5, 160(%r15)                  # 8-byte Spill
    la	%r3, 96(%r5)
    brasl	%r14, scalar_instruction@PLT
    cgije	%r2, 0, .LBB4_41
# %bb.7:                                # %next.332
    stg	%r12, 288(%r15)                 # 8-byte Spill
    stg	%r11, 280(%r15)                 # 8-byte Spill
    stg	%r10, 272(%r15)                 # 8-byte Spill
    stg	%r8, 248(%r15)                  # 8-byte Spill
    lg	%r3, 160(%r15)                  # 8-byte Reload
    llgc	%r0, 104(%r3)
    stg	%r0, 264(%r15)                  # 8-byte Spill
    tmll	%r0, 64
    lghi	%r1, 24
    je	.LBB4_9
# %bb.8:                                # %next.332
    lghi	%r1, 8
.LBB4_9:                                # %next.332
    llgc	%r0, 105(%r3)
    stg	%r0, 240(%r15)                  # 8-byte Spill
    llgc	%r0, 106(%r3)
    stg	%r0, 200(%r15)                  # 8-byte Spill
    llgc	%r0, 107(%r3)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    llgc	%r0, 108(%r3)
    stg	%r0, 216(%r15)                  # 8-byte Spill
    llgc	%r0, 109(%r3)
    stg	%r0, 232(%r15)                  # 8-byte Spill
    llgc	%r0, 110(%r3)
    stg	%r0, 224(%r15)                  # 8-byte Spill
    lgb	%r0, 111(%r3)
    stg	%r0, 256(%r15)                  # 8-byte Spill
    lb	%r0, 103(%r3)
    st	%r0, 192(%r15)                  # 4-byte Spill
    lb	%r0, 102(%r3)
    st	%r0, 196(%r15)                  # 4-byte Spill
    lb	%r9, 101(%r3)
    lb	%r11, 100(%r3)
    lb	%r10, 99(%r3)
    lb	%r12, 98(%r3)
    lb	%r8, 97(%r3)
    lg	%r2, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 0(%r2,%r1)
    lb	%r7, 96(%r3)
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_41
# %bb.10:                               # %next.354
    st	%r9, 168(%r15)                  # 4-byte Spill
    st	%r11, 172(%r15)                 # 4-byte Spill
    st	%r10, 176(%r15)                 # 4-byte Spill
    st	%r12, 180(%r15)                 # 4-byte Spill
    st	%r8, 184(%r15)                  # 4-byte Spill
    st	%r7, 188(%r15)                  # 4-byte Spill
    lg	%r9, 256(%r15)                  # 8-byte Reload
    lg	%r7, 264(%r15)                  # 8-byte Reload
    tmll	%r7, 64
    lghi	%r1, 40
    je	.LBB4_12
# %bb.11:                               # %next.354
    lghi	%r1, 24
.LBB4_12:                               # %next.354
    lg	%r2, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 0(%r2,%r1)
    lg	%r1, 160(%r15)                  # 8-byte Reload
    la	%r3, 32(%r1)
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    lg	%r10, 272(%r15)                 # 8-byte Reload
    lg	%r11, 280(%r15)                 # 8-byte Reload
    lg	%r12, 288(%r15)                 # 8-byte Reload
    cijlh	%r2, 0, .LBB4_41
# %bb.13:                               # %next.368
    lgr	%r8, %r9
    lg	%r1, 304(%r15)                  # 8-byte Reload
    lb	%r0, 20(%r1)
    lb	%r2, 21(%r1)
    lrv	%r5, 16(%r1)
    risbg	%r14, %r0, 24, 159, 32
    llgc	%r3, 22(%r1)
    lgb	%r4, 23(%r1)
    rosbg	%r14, %r2, 16, 23, 40
    lr	%r14, %r5
    sllg	%r9, %r3, 48
    rosbg	%r9, %r4, 0, 7, 56
    ogr	%r9, %r14
    la	%r5, 1(%r9)
    srlg	%r14, %r5, 56
    stc	%r14, 23(%r1)
    srlg	%r14, %r5, 48
    stc	%r14, 22(%r1)
    srlg	%r14, %r5, 40
    stc	%r14, 21(%r1)
    srlg	%r14, %r5, 32
    stc	%r14, 20(%r1)
    l	%r14, 16(%r1)
    stc	%r5, 16(%r1)
    srl	%r5, 24
    stc	%r5, 19(%r1)
    la	%r5, 1(%r9)
    srl	%r5, 16
    stc	%r5, 18(%r1)
    la	%r5, 1(%r9)
    srl	%r5, 8
    stc	%r5, 17(%r1)
    lg	%r1, 160(%r15)                  # 8-byte Reload
    stc	%r4, 103(%r1)
    stc	%r3, 102(%r1)
    stc	%r2, 101(%r1)
    stc	%r0, 100(%r1)
    st	%r14, 96(%r1)
    srlg	%r0, %r1, 56
    stc	%r0, 111(%r1)
    srlg	%r0, %r1, 48
    stc	%r0, 110(%r1)
    srlg	%r0, %r1, 40
    stc	%r0, 109(%r1)
    srlg	%r0, %r1, 32
    stc	%r0, 108(%r1)
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r2, %r1
    srl	%r2, 24
    stc	%r2, 107(%r1)
    lr	%r2, %r1
    srl	%r2, 16
    stc	%r2, 106(%r1)
    stc	%r0, 105(%r1)
    stc	%r1, 104(%r1)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    srlg	%r0, %r2, 56
    stc	%r0, 119(%r1)
    srlg	%r0, %r2, 48
    stc	%r0, 118(%r1)
    srlg	%r0, %r2, 40
    stc	%r0, 117(%r1)
    srlg	%r0, %r2, 32
    stc	%r0, 116(%r1)
    la	%r0, 32(%r1)
    srl	%r0, 24
    stc	%r0, 115(%r1)
    la	%r0, 32(%r1)
    srl	%r0, 16
    stc	%r0, 114(%r1)
    la	%r0, 32(%r1)
    srl	%r0, 8
    stc	%r0, 113(%r1)
    stc	%r2, 112(%r1)
    l	%r0, 192(%r15)                  # 4-byte Reload
    stc	%r0, 127(%r1)
    l	%r0, 196(%r15)                  # 4-byte Reload
    stc	%r0, 126(%r1)
    l	%r0, 168(%r15)                  # 4-byte Reload
    stc	%r0, 125(%r1)
    l	%r0, 172(%r15)                  # 4-byte Reload
    stc	%r0, 124(%r1)
    l	%r0, 176(%r15)                  # 4-byte Reload
    stc	%r0, 123(%r1)
    l	%r0, 180(%r15)                  # 4-byte Reload
    stc	%r0, 122(%r1)
    l	%r0, 184(%r15)                  # 4-byte Reload
    stc	%r0, 121(%r1)
    tmll	%r7, 80
    l	%r0, 188(%r15)                  # 4-byte Reload
    stc	%r0, 120(%r1)
    je	.LBB4_42
# %bb.14:                               # %bb.address
    stg	%r9, 256(%r15)                  # 8-byte Spill
    lgrl	%r3, ir_scalar_address@GOT
    la	%r2, 128(%r1)
    la	%r4, 96(%r1)
    lghi	%r5, 0
    brasl	%r14, asmx_render@PLT
    risbg	%r8, %r7, 60, 191, 0
    tmll	%r7, 64
    jne	.LBB4_50
# %bb.15:                               # %next.602
    risbg	%r5, %r7, 58, 186, 0
    lgr	%r3, %r11
    lgr	%r4, %r8
    lgr	%r9, %r6
    lg	%r6, 256(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_render_load@PLT
    lgr	%r6, %r9
    j	.LBB4_37
.LBB4_16:                               # %bb.selection
    lgr	%r9, %r5
    stg	%r4, 304(%r15)                  # 8-byte Spill
    stg	%r2, 296(%r15)                  # 8-byte Spill
    lrvg	%r2, 0(%r2)
    lgrl	%r3, scalar_select@GOT
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_41
# %bb.17:                               # %next.756
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 32(%r1)
    cli	0(%r2), 44
    lg	%r4, 304(%r15)                  # 8-byte Reload
    jlh	.LBB4_41
# %bb.18:                               # %next.764
    lrvg	%r2, 48(%r1)
    cli	0(%r2), 44
    jlh	.LBB4_41
# %bb.19:                               # %next.772
    lrvg	%r2, 24(%r1)
    lgr	%r3, %r9
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_41
# %bb.20:                               # %next.785
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 40(%r1)
    la	%r3, 32(%r9)
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_41
# %bb.21:                               # %next.798
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 56(%r1)
    la	%r3, 64(%r9)
    la	%r7, 64(%r9)
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_41
# %bb.22:                               # %next.813
    lg	%r2, 304(%r15)                  # 8-byte Reload
    lb	%r4, 20(%r2)
    lb	%r1, 21(%r2)
    lrv	%r14, 16(%r2)
    stg	%r12, 288(%r15)                 # 8-byte Spill
    risbg	%r12, %r4, 24, 159, 32
    llgc	%r3, 22(%r2)
    lgb	%r5, 23(%r2)
    rosbg	%r12, %r1, 16, 23, 40
    mvc	160(4,%r15), 16(%r2)            # 4-byte Folded Spill
    lr	%r12, %r14
    sllg	%r14, %r3, 48
    rosbg	%r14, %r5, 0, 7, 56
    ogr	%r14, %r12
    la	%r14, 1(%r14)
    srlg	%r12, %r14, 56
    stc	%r12, 23(%r2)
    srlg	%r12, %r14, 48
    stc	%r12, 22(%r2)
    srlg	%r12, %r14, 40
    stc	%r12, 21(%r2)
    srlg	%r12, %r14, 32
    stc	%r12, 20(%r2)
    lr	%r12, %r14
    lgr	%r0, %r11
    lr	%r11, %r14
    stc	%r14, 16(%r2)
    srl	%r14, 24
    stc	%r14, 19(%r2)
    srl	%r11, 16
    stc	%r11, 18(%r2)
    lgr	%r11, %r0
    srl	%r12, 8
    stc	%r12, 17(%r2)
    lg	%r12, 288(%r15)                 # 8-byte Reload
    stc	%r5, 103(%r9)
    stc	%r3, 102(%r9)
    stc	%r1, 101(%r9)
    stc	%r4, 100(%r9)
    mvc	96(4,%r9), 160(%r15)            # 4-byte Folded Reload
    srlg	%r0, %r9, 56
    stc	%r0, 111(%r9)
    srlg	%r0, %r9, 48
    stc	%r0, 110(%r9)
    srlg	%r0, %r9, 40
    stc	%r0, 109(%r9)
    srlg	%r0, %r9, 32
    stc	%r0, 108(%r9)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 24
    stc	%r1, 107(%r9)
    lr	%r1, %r9
    srl	%r1, 16
    stc	%r1, 106(%r9)
    stc	%r0, 105(%r9)
    stc	%r9, 104(%r9)
    srlg	%r0, %r8, 56
    stc	%r0, 119(%r9)
    srlg	%r0, %r8, 48
    stc	%r0, 118(%r9)
    srlg	%r0, %r8, 40
    stc	%r0, 117(%r9)
    srlg	%r0, %r8, 32
    stc	%r0, 116(%r9)
    la	%r0, 32(%r9)
    srl	%r0, 24
    stc	%r0, 115(%r9)
    la	%r0, 32(%r9)
    srl	%r0, 16
    stc	%r0, 114(%r9)
    la	%r0, 32(%r9)
    srl	%r0, 8
    stc	%r0, 113(%r9)
    stc	%r8, 112(%r9)
    la	%r0, 64(%r9)
    srlg	%r1, %r7, 56
    stc	%r1, 127(%r9)
    srlg	%r1, %r7, 48
    stc	%r1, 126(%r9)
    srlg	%r1, %r7, 40
    stc	%r1, 125(%r9)
    srlg	%r1, %r7, 32
    stc	%r1, 124(%r9)
    la	%r1, 64(%r9)
    srl	%r1, 24
    stc	%r1, 123(%r9)
    la	%r1, 64(%r9)
    srl	%r1, 16
    stc	%r1, 122(%r9)
    lgrl	%r3, ir_scalar_select@GOT
    srl	%r0, 8
    stc	%r0, 121(%r9)
    lghi	%r5, 0
    stc	%r7, 120(%r9)
    j	.LBB4_34
.LBB4_23:                               # %bb.move
    lgr	%r9, %r5
    stg	%r4, 304(%r15)                  # 8-byte Spill
    stg	%r2, 296(%r15)                  # 8-byte Spill
    lrvg	%r7, 0(%r2)
    lgrl	%r3, scalar_move@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_27
# %bb.24:                               # %bb.direct_move
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 24(%r1)
    lgr	%r3, %r9
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_41
# %bb.25:                               # %next.722
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r8, 8(%r1)
    lgr	%r2, %r8
    lg	%r3, 304(%r15)                  # 8-byte Reload
    lgr	%r4, %r6
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB4_41
# %bb.26:                               # %next.733
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    srlg	%r2, %r9, 32
    srlg	%r3, %r9, 40
    srlg	%r4, %r9, 48
    srlg	%r5, %r9, 56
    stc	%r9, 104(%r9)
    lr	%r14, %r9
    srl	%r14, 24
    stc	%r5, 111(%r9)
    stc	%r4, 110(%r9)
    stc	%r3, 109(%r9)
    lgrl	%r3, ir_scalar_move@GOT
    stc	%r2, 108(%r9)
    stc	%r14, 107(%r9)
    stc	%r1, 106(%r9)
    stc	%r0, 105(%r9)
    lgr	%r2, %r12
    j	.LBB4_39
.LBB4_27:                               # %next.651
    lgrl	%r3, scalar_move32@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    ltgr	%r8, %r2
    jlh	.LBB4_29
# %bb.28:                               # %next.659
    lgrl	%r3, scalar_move32s@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB4_41
.LBB4_29:                               # %bb.narrow_move
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 24(%r1)
    lgr	%r3, %r9
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_41
# %bb.30:                               # %next.680
    stg	%r11, 280(%r15)                 # 8-byte Spill
    stg	%r12, 288(%r15)                 # 8-byte Spill
    stg	%r10, 272(%r15)                 # 8-byte Spill
    lg	%r2, 304(%r15)                  # 8-byte Reload
    lb	%r0, 20(%r2)
    stg	%r0, 160(%r15)                  # 8-byte Spill
    lb	%r1, 21(%r2)
    stg	%r1, 264(%r15)                  # 8-byte Spill
    lrv	%r5, 16(%r2)
    risbg	%r14, %r0, 24, 159, 32
    llgc	%r3, 22(%r2)
    lgb	%r4, 23(%r2)
    rosbg	%r14, %r1, 16, 23, 40
    lr	%r14, %r5
    sllg	%r5, %r3, 48
    rosbg	%r5, %r4, 0, 7, 56
    ogr	%r5, %r14
    la	%r5, 1(%r5)
    l	%r14, 16(%r2)
    lr	%r7, %r5
    srl	%r7, 8
    lr	%r12, %r5
    srl	%r12, 16
    srlg	%r1, %r5, 32
    srlg	%r11, %r5, 40
    srlg	%r10, %r5, 48
    srlg	%r0, %r5, 56
    stc	%r5, 16(%r2)
    srl	%r5, 24
    stc	%r0, 23(%r2)
    stc	%r10, 22(%r2)
    stc	%r11, 21(%r2)
    stc	%r1, 20(%r2)
    stc	%r5, 19(%r2)
    stc	%r12, 18(%r2)
    stc	%r7, 17(%r2)
    stc	%r4, 103(%r9)
    stc	%r3, 102(%r9)
    lg	%r0, 264(%r15)                  # 8-byte Reload
    stc	%r0, 101(%r9)
    lg	%r0, 160(%r15)                  # 8-byte Reload
    stc	%r0, 100(%r9)
    st	%r14, 96(%r9)
    lr	%r0, %r9
    srl	%r0, 8
    lr	%r1, %r9
    srl	%r1, 16
    lr	%r2, %r9
    srl	%r2, 24
    srlg	%r3, %r9, 32
    srlg	%r4, %r9, 40
    srlg	%r5, %r9, 48
    srlg	%r14, %r9, 56
    stc	%r14, 111(%r9)
    stc	%r5, 110(%r9)
    stc	%r4, 109(%r9)
    stc	%r3, 108(%r9)
    stc	%r2, 107(%r9)
    stc	%r1, 106(%r9)
    stc	%r0, 105(%r9)
    stc	%r9, 104(%r9)
    cgijlh	%r8, 0, .LBB4_32
# %bb.31:
    lgrl	%r5, ir_sign_extend@GOT
    j	.LBB4_33
.LBB4_32:                               # %next.680
    lgrl	%r5, ir_zero_extend@GOT
.LBB4_33:                               # %next.680
    lg	%r10, 272(%r15)                 # 8-byte Reload
    lg	%r12, 288(%r15)                 # 8-byte Reload
    lg	%r11, 280(%r15)                 # 8-byte Reload
    lgrl	%r3, ir_narrow_move@GOT
.LBB4_34:                               # %bb.assign
    lgr	%r2, %r12
.LBB4_35:                               # %bb.assign
    lgr	%r4, %r11
.LBB4_36:                               # %bb.assign
    brasl	%r14, asmx_render@PLT
.LBB4_37:                               # %bb.assign
    lgr	%r9, %r2
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r8, 8(%r1)
    lgr	%r2, %r8
    lg	%r3, 304(%r15)                  # 8-byte Reload
    lgr	%r4, %r6
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB4_41
# %bb.38:                               # %next.852
    lgrl	%r3, ir_scalar_assign@GOT
    lgr	%r2, %r9
.LBB4_39:                               # %bb.write
    lgr	%r4, %r11
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
.LBB4_40:                               # %bb.write
    lgr	%r2, %r12
    lgr	%r3, %r10
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r13
    afi	%r13, -268435456
    srl	%r13, 31
.LBB4_41:                               # %common.ret
    llgfr	%r2, %r13
    lmg	%r6, %r15, 360(%r15)
    br	%r14
.LBB4_42:                               # %next.391
    lg	%r9, 240(%r15)                  # 8-byte Reload
    tmll	%r9, 1
    jne	.LBB4_52
# %bb.43:                               # %next.395
    sllg	%r0, %r9, 8
    lg	%r1, 200(%r15)                  # 8-byte Reload
    sllg	%r1, %r1, 16
    ogr	%r0, %r7
    lg	%r2, 208(%r15)                  # 8-byte Reload
    rosbg	%r1, %r2, 0, 39, 24
    ogr	%r1, %r0
    lg	%r0, 216(%r15)                  # 8-byte Reload
    sllg	%r0, %r0, 32
    lg	%r2, 232(%r15)                  # 8-byte Reload
    rosbg	%r0, %r2, 0, 23, 40
    lg	%r2, 224(%r15)                  # 8-byte Reload
    sllg	%r9, %r2, 48
    lr	%r0, %r1
    rosbg	%r9, %r8, 0, 7, 56
    lg	%r2, 472(%r15)
    ogr	%r9, %r0
    clgijle	%r9, 6, .LBB4_54
# %bb.44:                               # %bb.mulhi
    brasl	%r14, scalar_has_wide_words@PLT
    cgije	%r2, 0, .LBB4_65
# %bb.45:                               # %next.505
    lgrl	%r7, ir_zero_extend@GOT
    lgrl	%r8, ir_sign_extend@GOT
    lgr	%r5, %r7
    cgije	%r9, 7, .LBB4_47
# %bb.46:                               # %next.505
    lgr	%r5, %r8
.LBB4_47:                               # %next.505
    lgrl	%r3, ir_mulhi_left@GOT
    lgr	%r2, %r12
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    cgije	%r9, 8, .LBB4_49
# %bb.48:                               # %next.505
    lgr	%r8, %r7
.LBB4_49:                               # %next.505
    lgrl	%r3, ir_mulhi_right@GOT
    lgr	%r4, %r11
    lgr	%r5, %r8
    j	.LBB4_36
.LBB4_50:                               # %bb.write_memory
    stg	%r2, 264(%r15)                  # 8-byte Spill
    lg	%r1, 296(%r15)                  # 8-byte Reload
    lrvg	%r2, 40(%r1)
    lg	%r1, 160(%r15)                  # 8-byte Reload
    la	%r7, 64(%r1)
    lgr	%r3, %r7
    lg	%r4, 304(%r15)                  # 8-byte Reload
    lgr	%r5, %r6
    brasl	%r14, asmx_read_operand@PLT
    cijlh	%r2, 0, .LBB4_41
# %bb.51:                               # %next.630
    lg	%r2, 264(%r15)                  # 8-byte Reload
    lgr	%r3, %r11
    lgr	%r4, %r8
    lg	%r5, 256(%r15)                  # 8-byte Reload
    lgr	%r6, %r7
    brasl	%r14, asmx_render_store@PLT
    j	.LBB4_40
.LBB4_52:                               # %bb.narrow_alu
    lgrl	%r3, ir_narrow_inputs@GOT
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    tmll	%r7, 1
    jne	.LBB4_58
# %bb.53:
    lgrl	%r3, ir_narrow_plain@GOT
    j	.LBB4_59
.LBB4_54:                               # %next.399
    clgijle	%r9, 2, .LBB4_62
# %bb.55:                               # %bb.divide
    lgrl	%r3, ir_div_zero@GOT
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    lgr	%r8, %r2
    lg	%r2, 472(%r15)
    brasl	%r14, scalar_has_wide_words@PLT
    cgije	%r2, 0, .LBB4_66
# %bb.56:                               # %next.429
    tmll	%r7, 1
    jne	.LBB4_70
# %bb.57:
    lgrl	%r3, ir_div_signed@GOT
    j	.LBB4_71
.LBB4_58:                               # %bb.narrow_alu
    lgrl	%r3, ir_narrow_shift@GOT
.LBB4_59:                               # %bb.narrow_alu
    lghi	%r5, 0
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    tmll	%r9, 2
    jne	.LBB4_61
# %bb.60:
    lgrl	%r5, ir_zero_extend@GOT
    lgrl	%r3, ir_narrow_extend@GOT
    j	.LBB4_35
.LBB4_61:                               # %bb.narrow_alu
    lgrl	%r5, ir_sign_extend@GOT
    lgrl	%r3, ir_narrow_extend@GOT
    j	.LBB4_35
.LBB4_62:                               # %next.403
    cgije	%r9, 0, .LBB4_68
# %bb.63:                               # %next.403
    cgijlh	%r9, 2, .LBB4_69
# %bb.64:                               # %bb.compare
    lgrl	%r3, ir_compare@GOT
    lghi	%r5, 0
    j	.LBB4_34
.LBB4_65:                               # %bb.soft_mulhi
    lgr	%r2, %r12
    lgr	%r3, %r11
    lgr	%r4, %r9
    brasl	%r14, scalar_soft_mulhi@PLT
    j	.LBB4_37
.LBB4_66:                               # %bb.soft_divide
    lgr	%r2, %r8
    lgr	%r8, %r11
    lgr	%r3, %r11
    lgr	%r4, %r9
    brasl	%r14, scalar_soft_divide@PLT
    clgijle	%r9, 4, .LBB4_77
# %bb.67:
    lgrl	%r3, ir_div_remainder@GOT
    j	.LBB4_78
.LBB4_68:
    lgrl	%r3, ir_scalar@GOT
    lghi	%r5, 0
    j	.LBB4_34
.LBB4_69:                               # %next.403
    lgrl	%r3, ir_shift@GOT
    lghi	%r5, 0
    j	.LBB4_34
.LBB4_70:                               # %next.429
    lgrl	%r3, ir_div_unsigned@GOT
.LBB4_71:                               # %next.429
    lghi	%r5, 0
    lgr	%r2, %r8
    lg	%r11, 280(%r15)                 # 8-byte Reload
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, ir_div_operation@GOT
    lghi	%r5, 0
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    cgijlh	%r9, 4, .LBB4_73
# %bb.72:
    lgrl	%r3, ir_div_negate@GOT
    j	.LBB4_74
.LBB4_73:                               # %next.429
    lgrl	%r3, ir_div_word@GOT
.LBB4_74:                               # %next.429
    clgijle	%r9, 4, .LBB4_76
# %bb.75:
    lgrl	%r3, ir_div_remainder@GOT
.LBB4_76:                               # %next.429
    lghi	%r5, 0
    lg	%r11, 280(%r15)                 # 8-byte Reload
    j	.LBB4_35
.LBB4_77:                               # %bb.soft_divide
    lgrl	%r3, ir_div_word@GOT
.LBB4_78:                               # %bb.soft_divide
    lghi	%r5, 0
    lgr	%r11, %r8
    lgr	%r4, %r8
    j	.LBB4_36
.Lfunc_end4:
    .size	asmx_emit_scalar, .Lfunc_end4-asmx_emit_scalar
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_address               # -- Begin function asmx_emit_address
    .p2align	1
    .type	asmx_emit_address,@function
asmx_emit_address:                      # @asmx_emit_address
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
    lgr	%r0, %r3
    oill	%r0, 2
    lhi	%r8, 1
    cgijlh	%r0, 6, .LBB5_20
# %bb.1:                                # %next.887
    lrvg	%r1, 16(%r2)
    cli	0(%r1), 44
    jlh	.LBB5_20
# %bb.2:                                # %next.895
    lgr	%r13, %r4
    lgr	%r7, %r3
    lgr	%r10, %r5
    lgr	%r9, %r2
    lrvg	%r12, 24(%r2)
    lg	%r11, 320(%r15)
    la	%r3, 104(%r4)
    lgr	%r2, %r12
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB5_12
# %bb.3:                                # %bb.known
    lrvg	%r1, 0(%r2)
    lrv	%r1, -8(%r1)
    chi	%r1, -2
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r0, %r0, 63, 191, 33
    cgrjlh	%r11, %r0, .LBB5_20
# %bb.4:                                # %next.932
    lgr	%r3, %r10
    lghi	%r0, 0
    cgijlh	%r7, 6, .LBB5_15
# %bb.5:                                # %next.934
    llgfr	%r0, %r1
    clgfi	%r0, 4294967294
    jl	.LBB5_20
# %bb.6:                                # %next.938
    lgr	%r1, %r9
    lrvg	%r2, 32(%r9)
    llc	%r7, 0(%r2)
    cije	%r7, 45, .LBB5_8
# %bb.7:                                # %next.938
    cijlh	%r7, 43, .LBB5_20
.LBB5_8:                                # %next.951
    cli	1(%r2), 0
    jlh	.LBB5_20
# %bb.9:                                # %next.955
    lrvg	%r2, 40(%r1)
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB5_20
# %bb.10:                               # %next.964
    lgr	%r3, %r10
    lrvg	%r0, 0(%r10)
    cijlh	%r7, 45, .LBB5_15
# %bb.11:
    lcgr	%r0, %r0
    j	.LBB5_15
.LBB5_12:                               # %next.906
    cgije	%r7, 6, .LBB5_20
# %bb.13:                               # %next.906
    cgijlh	%r11, 0, .LBB5_20
# %bb.14:                               # %next.910
    la	%r3, 112(%r13)
    lgr	%r2, %r12
    brasl	%r14, asmx_find_contract@PLT
    lghi	%r0, 0
    lgr	%r3, %r10
    cgije	%r2, 0, .LBB5_20
.LBB5_15:                               # %bb.emit
    lb	%r1, 20(%r13)
    lb	%r2, 21(%r13)
    lrv	%r10, 16(%r13)
    risbg	%r7, %r1, 24, 159, 32
    llgc	%r4, 22(%r13)
    lgb	%r14, 23(%r13)
    rosbg	%r7, %r2, 16, 23, 40
    l	%r5, 16(%r13)
    lr	%r7, %r10
    sllg	%r10, %r4, 48
    rosbg	%r10, %r14, 0, 7, 56
    ogr	%r10, %r7
    la	%r10, 1(%r10)
    srlg	%r7, %r10, 56
    stc	%r7, 23(%r13)
    srlg	%r7, %r10, 48
    stc	%r7, 22(%r13)
    srlg	%r7, %r10, 40
    stc	%r7, 21(%r13)
    srlg	%r7, %r10, 32
    stc	%r7, 20(%r13)
    lr	%r7, %r10
    lr	%r11, %r10
    stc	%r10, 16(%r13)
    srl	%r10, 24
    stc	%r10, 19(%r13)
    srl	%r11, 16
    stc	%r11, 18(%r13)
    srl	%r7, 8
    stc	%r7, 17(%r13)
    stc	%r14, 103(%r3)
    stc	%r4, 102(%r3)
    stc	%r2, 101(%r3)
    stc	%r1, 100(%r3)
    st	%r5, 96(%r3)
    srlg	%r1, %r0, 56
    stc	%r1, 111(%r3)
    srlg	%r1, %r0, 48
    stc	%r1, 110(%r3)
    srlg	%r1, %r0, 40
    stc	%r1, 109(%r3)
    srlg	%r1, %r0, 32
    stc	%r1, 108(%r3)
    lr	%r1, %r0
    lr	%r2, %r0
    stc	%r0, 104(%r3)
                                        # kill: def $r0l killed $r0l killed $r0d
    srl	%r0, 24
    stc	%r0, 107(%r3)
    srl	%r2, 16
    stc	%r2, 106(%r3)
    srl	%r1, 8
    stc	%r1, 105(%r3)
    ltg	%r0, 320(%r15)
    la	%r10, 96(%r3)
    la	%r11, 128(%r3)
    jlh	.LBB5_17
# %bb.16:
    lgrl	%r3, ir_symbol_address@GOT
    j	.LBB5_18
.LBB5_17:                               # %bb.emit
    lgrl	%r3, ir_tls_address@GOT
.LBB5_18:                               # %bb.emit
    lgr	%r2, %r11
    lgr	%r4, %r10
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lrvg	%r12, 8(%r9)
    lgr	%r9, %r2
    lgr	%r2, %r12
    lgr	%r3, %r13
    lgr	%r4, %r6
    brasl	%r14, asmx_write_register@PLT
    cgije	%r2, 0, .LBB5_20
# %bb.19:                               # %next.1015
    lgrl	%r3, ir_scalar_assign@GOT
    lgr	%r2, %r9
    lgr	%r4, %r10
    lgr	%r5, %r12
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 8(%r13)
    lgr	%r2, %r11
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r8
    afi	%r8, -268435456
    srl	%r8, 31
.LBB5_20:                               # %common.ret
    llgfr	%r2, %r8
    lmg	%r7, %r15, 216(%r15)
    br	%r14
.Lfunc_end5:
    .size	asmx_emit_address, .Lfunc_end5-asmx_emit_address
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_scalar_return         # -- Begin function asmx_emit_scalar_return
    .p2align	1
    .type	asmx_emit_scalar_return,@function
asmx_emit_scalar_return:                # @asmx_emit_scalar_return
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
    lrvg	%r13, 8(%r5)
    cgijlh	%r4, 6, .LBB6_4
# %bb.1:                                # %bb.void_value
    lhi	%r9, 1
    cgijlh	%r3, 1, .LBB6_6
# %bb.2:
    lgrl	%r2, ir_return_void@GOT
.LBB6_3:                                # %bb.write_return
    lgr	%r3, %r13
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r9
    afi	%r9, -268435456
    srl	%r9, 31
    j	.LBB6_6
.LBB6_4:                                # %next.1049
    lhi	%r9, 1
    cgijlh	%r3, 2, .LBB6_6
# %bb.5:                                # %next.1053
    lgr	%r12, %r4
    lg	%r0, 328(%r15)
    lrvg	%r2, 8(%r2)
    lgr	%r3, %r6
    lgr	%r11, %r5
    lgr	%r4, %r5
    lgr	%r5, %r0
    brasl	%r14, asmx_read_operand@PLT
    cije	%r2, 0, .LBB6_7
.LBB6_6:                                # %common.ret
    llgfr	%r2, %r9
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB6_7:                                # %next.1066
    lrvg	%r1, 16(%r11)
    la	%r0, 1(%r1)
    la	%r2, 1(%r1)
    srl	%r2, 8
    la	%r3, 1(%r1)
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r10, %r0, 56
    stc	%r0, 16(%r11)
    srl	%r0, 24
    stc	%r10, 23(%r11)
    stc	%r14, 22(%r11)
    stc	%r5, 21(%r11)
    stc	%r4, 20(%r11)
    stc	%r0, 19(%r11)
    stc	%r3, 18(%r11)
    stc	%r2, 17(%r11)
    la	%r11, 96(%r6)
    la	%r8, 128(%r6)
    la	%r2, 128(%r6)
    la	%r3, 96(%r6)
    mvghi	160(%r15), 1
    lgr	%r4, %r12
    lgr	%r5, %r6
    lgr	%r6, %r1
    brasl	%r14, asmx_render_cast@PLT
    cgije	%r2, 0, .LBB6_6
# %bb.8:                                # %next.1091
    lgr	%r10, %r2
    lgr	%r2, %r12
    brasl	%r14, asmx_llvm_type@PLT
    lgrl	%r3, ir_return_value@GOT
    lgr	%r5, %r2
    lgr	%r2, %r10
    lgr	%r4, %r11
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r8
    j	.LBB6_3
.Lfunc_end6:
    .size	asmx_emit_scalar_return, .Lfunc_end6-asmx_emit_scalar_return
    .cfi_endproc
                                        # -- End function
    .type	scalar_operations,@object       # @scalar_operations
    .section	.rodata,"a",@progbits
    .globl	scalar_operations
scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"
    .size	scalar_operations, 153

    .type	scalar_memory_operations,@object # @scalar_memory_operations
    .globl	scalar_memory_operations
scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"
    .size	scalar_memory_operations, 100

    .type	scalar_narrow,@object           # @scalar_narrow
    .globl	scalar_narrow
scalar_narrow:
    .asciz	"32"
    .size	scalar_narrow, 3

    .type	scalar_narrow_signed,@object    # @scalar_narrow_signed
    .globl	scalar_narrow_signed
scalar_narrow_signed:
    .asciz	"32s"
    .size	scalar_narrow_signed, 4

    .type	scalar_wide_arithmetic,@object  # @scalar_wide_arithmetic
    .globl	scalar_wide_arithmetic
scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"
    .size	scalar_wide_arithmetic, 57

    .type	scalar_wide_targets,@object     # @scalar_wide_targets
    .globl	scalar_wide_targets
scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"
    .size	scalar_wide_targets, 97

    .type	ir_zero_extend,@object          # @ir_zero_extend
    .globl	ir_zero_extend
ir_zero_extend:
    .asciz	"zext"
    .size	ir_zero_extend, 5

    .type	ir_sign_extend,@object          # @ir_sign_extend
    .globl	ir_sign_extend
ir_sign_extend:
    .asciz	"sext"
    .size	ir_sign_extend, 5

    .type	ir_scalar,@object               # @ir_scalar
    .globl	ir_scalar
ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"
    .size	ir_scalar, 25

    .type	ir_shift,@object                # @ir_shift
    .globl	ir_shift
ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"
    .size	ir_shift, 53

    .type	ir_compare,@object              # @ir_compare
    .globl	ir_compare
ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"
    .size	ir_compare, 61

    .type	ir_narrow_inputs,@object        # @ir_narrow_inputs
    .globl	ir_narrow_inputs
ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"
    .size	ir_narrow_inputs, 68

    .type	ir_narrow_plain,@object         # @ir_narrow_plain
    .globl	ir_narrow_plain
ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"
    .size	ir_narrow_plain, 43

    .type	ir_narrow_shift,@object         # @ir_narrow_shift
    .globl	ir_narrow_shift
ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"
    .size	ir_narrow_shift, 81

    .type	ir_narrow_extend,@object        # @ir_narrow_extend
    .globl	ir_narrow_extend
ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"
    .size	ir_narrow_extend, 36

    .type	ir_scalar_address,@object       # @ir_scalar_address
    .globl	ir_scalar_address
ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"
    .size	ir_scalar_address, 70

    .type	ir_scalar_assign,@object        # @ir_scalar_assign
    .globl	ir_scalar_assign
ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	ir_scalar_assign, 30

    .type	ir_div_zero,@object             # @ir_div_zero
    .globl	ir_div_zero
ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"
    .size	ir_div_zero, 35

    .type	ir_div_signed,@object           # @ir_div_signed
    .globl	ir_div_signed
ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"
    .size	ir_div_signed, 138

    .type	ir_div_unsigned,@object         # @ir_div_unsigned
    .globl	ir_div_unsigned
ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"
    .size	ir_div_unsigned, 54

    .type	ir_div_operation,@object        # @ir_div_operation
    .globl	ir_div_operation
ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"
    .size	ir_div_operation, 39

    .type	ir_div_negate,@object           # @ir_div_negate
    .globl	ir_div_negate
ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"
    .size	ir_div_negate, 172

    .type	ir_div_word,@object             # @ir_div_word
    .globl	ir_div_word
ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"
    .size	ir_div_word, 57

    .type	ir_div_remainder,@object        # @ir_div_remainder
    .globl	ir_div_remainder
ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"
    .size	ir_div_remainder, 57

    .type	ir_mulhi_left,@object           # @ir_mulhi_left
    .globl	ir_mulhi_left
ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"
    .size	ir_mulhi_left, 35

    .type	ir_mulhi_right,@object          # @ir_mulhi_right
    .globl	ir_mulhi_right
ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"
    .size	ir_mulhi_right, 165

    .type	ir_div_unsigned_inputs,@object  # @ir_div_unsigned_inputs
    .globl	ir_div_unsigned_inputs
ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"
    .size	ir_div_unsigned_inputs, 62

    .type	ir_div_signed_inputs,@object    # @ir_div_signed_inputs
    .globl	ir_div_signed_inputs
ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"
    .size	ir_div_signed_inputs, 224

    .type	ir_div_software,@object         # @ir_div_software
    .globl	ir_div_software
ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"
    .size	ir_div_software, 968

    .type	ir_div_soft_quot_sign,@object   # @ir_div_soft_quot_sign
    .globl	ir_div_soft_quot_sign
ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"
    .size	ir_div_soft_quot_sign, 51

    .type	ir_div_soft_rem_sign,@object    # @ir_div_soft_rem_sign
    .globl	ir_div_soft_rem_sign
ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"
    .size	ir_div_soft_rem_sign, 43

    .type	ir_div_soft_quotient,@object    # @ir_div_soft_quotient
    .globl	ir_div_soft_quotient
ir_div_soft_quotient:
    .asciz	"%quot_out.#0"
    .size	ir_div_soft_quotient, 13

    .type	ir_div_soft_remainder,@object   # @ir_div_soft_remainder
    .globl	ir_div_soft_remainder
ir_div_soft_remainder:
    .asciz	"%rem_out.#0"
    .size	ir_div_soft_remainder, 12

    .type	ir_div_soft_sign_result,@object # @ir_div_soft_sign_result
    .globl	ir_div_soft_sign_result
ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"
    .size	ir_div_soft_sign_result, 115

    .type	ir_div_soft_result,@object      # @ir_div_soft_result
    .globl	ir_div_soft_result
ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"
    .size	ir_div_soft_result, 45

    .type	ir_div_soft_magnitude,@object   # @ir_div_soft_magnitude
    .globl	ir_div_soft_magnitude
ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "
    .size	ir_div_soft_magnitude, 33

    .type	ir_mulhi_software,@object       # @ir_mulhi_software
    .globl	ir_mulhi_software
ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"
    .size	ir_mulhi_software, 658

    .type	ir_mulhi_lsign,@object          # @ir_mulhi_lsign
    .globl	ir_mulhi_lsign
ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"
    .size	ir_mulhi_lsign, 82

    .type	ir_mulhi_lzero,@object          # @ir_mulhi_lzero
    .globl	ir_mulhi_lzero
ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_lzero, 35

    .type	ir_mulhi_rsign,@object          # @ir_mulhi_rsign
    .globl	ir_mulhi_rsign
ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"
    .size	ir_mulhi_rsign, 82

    .type	ir_mulhi_rzero,@object          # @ir_mulhi_rzero
    .globl	ir_mulhi_rzero
ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_rzero, 35

    .type	ir_mulhi_result,@object         # @ir_mulhi_result
    .globl	ir_mulhi_result
ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"
    .size	ir_mulhi_result, 116

    .type	scalar_move,@object             # @scalar_move
    .globl	scalar_move
scalar_move:
    .asciz	"mov"
    .size	scalar_move, 4

    .type	scalar_move32,@object           # @scalar_move32
    .globl	scalar_move32
scalar_move32:
    .asciz	"mov32"
    .size	scalar_move32, 6

    .type	scalar_move32s,@object          # @scalar_move32s
    .globl	scalar_move32s
scalar_move32s:
    .asciz	"mov32s"
    .size	scalar_move32s, 7

    .type	scalar_select,@object           # @scalar_select
    .globl	scalar_select
scalar_select:
    .asciz	"select"
    .size	scalar_select, 7

    .type	ir_scalar_move,@object          # @ir_scalar_move
    .globl	ir_scalar_move
ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"
    .size	ir_scalar_move, 27

    .type	ir_narrow_move,@object          # @ir_narrow_move
    .globl	ir_narrow_move
ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"
    .size	ir_narrow_move, 67

    .type	ir_scalar_select,@object        # @ir_scalar_select
    .globl	ir_scalar_select
ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"
    .size	ir_scalar_select, 77

    .type	ir_symbol_address,@object       # @ir_symbol_address
    .globl	ir_symbol_address
ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_symbol_address, 69

    .type	ir_tls_address,@object          # @ir_tls_address
    .globl	ir_tls_address
ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_tls_address, 132

    .type	ir_return_value,@object         # @ir_return_value
    .globl	ir_return_value
ir_return_value:
    .asciz	"  ret #s %out.#0\n"
    .size	ir_return_value, 18

    .type	ir_return_void,@object          # @ir_return_void
    .globl	ir_return_void
ir_return_void:
    .asciz	"  ret void\n"
    .size	ir_return_void, 12

    .section	".note.GNU-stack","",@progbits
