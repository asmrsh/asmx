    .file	"<stdin>"
    .text
    .globl	native_reloc_target             # -- Begin function native_reloc_target
    .p2align	1
    .type	native_reloc_target,@function
native_reloc_target:                    # @native_reloc_target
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
    lgr	%r13, %r2
    lrvg	%r1, 136(%r2)
    lrvg	%r10, 8(%r1)
    lghi	%r2, 1
    cgije	%r10, 0, .LBB0_9
# %bb.1:                                # %next.8
    lgr	%r11, %r4
    lgr	%r12, %r3
    lgrl	%r3, reloc_x32@GOT
    lgr	%r2, %r10
    brasl	%r14, strstr@PLT
    cgijlh	%r2, 0, .LBB0_3
# %bb.2:                                # %next.18
    lgrl	%r3, reloc_ilp32@GOT
    lgr	%r2, %r10
    brasl	%r14, strstr@PLT
    cgije	%r2, 0, .LBB0_10
.LBB0_3:                                # %bb.incompatible
    cgijlh	%r11, 0, .LBB0_5
# %bb.4:
    lgrl	%r1, reloc_wrong_target32_le@GOT
    lgrl	%r0, reloc_wrong_target@GOT
    cgijlh	%r12, 8, .LBB0_6
    j	.LBB0_7
.LBB0_5:                                # %bb.incompatible
    lgrl	%r1, reloc_wrong_target32_be@GOT
    lgrl	%r0, reloc_wrong_target_be@GOT
    cgije	%r12, 8, .LBB0_7
.LBB0_6:                                # %bb.incompatible
    lgr	%r0, %r1
.LBB0_7:                                # %bb.incompatible
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 152(%r13)
    srl	%r0, 24
    stc	%r14, 159(%r13)
    stc	%r5, 158(%r13)
    stc	%r4, 157(%r13)
    stc	%r3, 156(%r13)
    stc	%r0, 155(%r13)
    stc	%r2, 154(%r13)
    stc	%r1, 153(%r13)
.LBB0_8:
    lghi	%r2, 0
.LBB0_9:                                # %common.ret
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB0_10:                               # %next.26
    cgijlh	%r11, 0, .LBB0_12
# %bb.11:
    lgrl	%r0, reloc_targets32_le@GOT
    lgrl	%r9, reloc_targets64_le@GOT
    cgijlh	%r12, 8, .LBB0_13
    j	.LBB0_14
.LBB0_12:                               # %next.26
    lgrl	%r0, reloc_targets32_be@GOT
    lgrl	%r9, reloc_targets64_be@GOT
    cgije	%r12, 8, .LBB0_14
.LBB0_13:                               # %next.26
    lgr	%r9, %r0
.LBB0_14:                               # %next.26
    cli	0(%r9), 0
    jlh	.LBB0_19
.LBB0_15:                               # %next.75.preheader
    lgrl	%r9, reloc_other_targets@GOT
.LBB0_16:                               # %next.75
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    brasl	%r14, strlen@PLT
    lgr	%r8, %r2
    lgr	%r2, %r10
    lgr	%r3, %r9
    lgr	%r4, %r8
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB0_3
# %bb.17:                               # %next.87
                                        #   in Loop: Header=BB0_16 Depth=1
    la	%r1, 0(%r8,%r9)
    cli	1(%r1), 0
    la	%r9, 1(%r8,%r9)
    jlh	.LBB0_16
    j	.LBB0_8
.LBB0_18:                               # %bb.advance
                                        #   in Loop: Header=BB0_19 Depth=1
    la	%r1, 0(%r8,%r9)
    cli	1(%r1), 0
    la	%r9, 1(%r8,%r9)
    je	.LBB0_15
.LBB0_19:                               # %next.46
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    brasl	%r14, strlen@PLT
    lgr	%r8, %r2
    lgr	%r2, %r10
    lgr	%r3, %r9
    lgr	%r4, %r8
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB0_18
# %bb.20:                               # %next.58
                                        #   in Loop: Header=BB0_19 Depth=1
    lgr	%r1, %r10
    agr	%r1, %r8
    cli	0(%r1), 45
    jlh	.LBB0_18
# %bb.21:
    lghi	%r2, 1
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end0:
    .size	native_reloc_target, .Lfunc_end0-native_reloc_target
    .cfi_endproc
                                        # -- End function
    .globl	native_reloc_write              # -- Begin function native_reloc_write
    .p2align	1
    .type	native_reloc_write,@function
native_reloc_write:                     # @native_reloc_write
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
.Lfunc_end1:
    .size	native_reloc_write, .Lfunc_end1-native_reloc_write
                                        # -- End function
    .globl	native_reloc_symbol             # -- Begin function native_reloc_symbol
    .p2align	1
    .type	native_reloc_symbol,@function
native_reloc_symbol:                    # @native_reloc_symbol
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
    lg	%r12, 344(%r15)
    lghi	%r1, 4
    cgije	%r12, 8, .LBB2_2
# %bb.1:                                # %entry
    lghi	%r1, 12
.LBB2_2:                                # %entry
    llc	%r7, 0(%r2,%r1)
    nilf	%r7, 15
    lghi	%r13, 1
    cije	%r7, 6, .LBB2_24
# %bb.3:                                # %next.146
    lgr	%r9, %r3
    lgr	%r10, %r4
    stg	%r5, 160(%r15)                  # 8-byte Spill
    lg	%r11, 352(%r15)
    lghi	%r3, 6
    cgije	%r12, 8, .LBB2_5
# %bb.4:                                # %next.146
    lghi	%r3, 14
.LBB2_5:                                # %next.146
    lghi	%r4, 2
    lgr	%r8, %r2
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    clgrjhe	%r2, %r6, .LBB2_24
# %bb.6:                                # %next.161
    lg	%r6, 336(%r15)
    cijlh	%r7, 3, .LBB2_10
# %bb.7:                                # %bb.anonymous
    lg	%r1, 160(%r15)                  # 8-byte Reload
    llc	%r0, 0(%r1,%r2)
    cije	%r0, 0, .LBB2_24
# %bb.8:                                # %bb.anonymous
    cije	%r0, 3, .LBB2_24
# %bb.9:                                # %next.249
    lrvg	%r9, 24(%r6)
    la	%r13, 24(%r6)
    lgr	%r10, %r2
    lgr	%r2, %r8
    lgr	%r3, %r12
    lgr	%r4, %r12
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    la	%r12, 0(%r2,%r9)
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    lr	%r2, %r10
    srl	%r2, 24
    srlg	%r3, %r10, 32
    srlg	%r4, %r10, 40
    srlg	%r5, %r10, 48
    srlg	%r14, %r10, 56
    stc	%r14, 23(%r6)
    stc	%r5, 22(%r6)
    stc	%r4, 21(%r6)
    stc	%r3, 20(%r6)
    stc	%r2, 19(%r6)
    stc	%r1, 18(%r6)
    stc	%r0, 17(%r6)
    stc	%r10, 16(%r6)
    j	.LBB2_23
.LBB2_10:                               # %next.165
    lgr	%r6, %r2
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r8
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.11:                               # %next.174
    lgr	%r4, %r2
    lgr	%r2, %r9
    lgr	%r3, %r10
    brasl	%r14, asmx_elf_string@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.12:                               # %next.183
    lgr	%r12, %r2
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.13:                               # %next.188
    lg	%r1, 328(%r15)
    cgije	%r6, 0, .LBB2_17
# %bb.14:                               # %next.190
    lg	%r2, 160(%r15)                  # 8-byte Reload
    llc	%r0, 0(%r2,%r6)
    cije	%r0, 3, .LBB2_24
# %bb.15:                               # %next.190
    lg	%r10, 336(%r15)
    cijlh	%r0, 0, .LBB2_21
# %bb.16:                               # %next.195
    lrvg	%r3, 144(%r1)
    lgr	%r2, %r12
    j	.LBB2_19
.LBB2_17:                               # %bb.external
    lrvg	%r11, 144(%r1)
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_find_native_external_data@PLT
    lg	%r10, 336(%r15)
    cgijlh	%r2, 0, .LBB2_22
# %bb.18:                               # %next.217
    lgr	%r2, %r12
    lgr	%r3, %r11
.LBB2_19:                               # %next.195
    brasl	%r14, asmx_get_native_signature@PLT
    cgije	%r2, 0, .LBB2_24
# %bb.20:                               # %next.204
    llc	%r0, 31(%r10)
    llc	%r1, 30(%r10)
    llc	%r2, 29(%r10)
    llc	%r3, 24(%r10)
    llc	%r4, 25(%r10)
    llc	%r5, 26(%r10)
    llc	%r14, 27(%r10)
    llc	%r11, 28(%r10)
    or	%r4, %r3
    or	%r4, %r5
    or	%r4, %r14
    or	%r4, %r11
    or	%r4, %r2
    or	%r4, %r1
    or	%r4, %r0
    jl	.LBB2_24
    j	.LBB2_22
.LBB2_21:                               # %next.232
    cijh	%r7, 1, .LBB2_24
.LBB2_22:                               # %bb.named
    la	%r13, 8(%r10)
.LBB2_23:                               # %common.ret.sink.split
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
    lghi	%r13, 0
.LBB2_24:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.Lfunc_end2:
    .size	native_reloc_symbol, .Lfunc_end2-native_reloc_symbol
    .cfi_endproc
                                        # -- End function
    .globl	native_reloc_unpack             # -- Begin function native_reloc_unpack
    .p2align	1
    .type	native_reloc_unpack,@function
native_reloc_unpack:                    # @native_reloc_unpack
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
    aghi	%r15, -296
    .cfi_def_cfa_offset 456
    lg	%r13, 472(%r15)
    lrvg	%r10, 120(%r3)
    stg	%r6, 216(%r15)                  # 8-byte Spill
    stg	%r5, 280(%r15)                  # 8-byte Spill
    lgr	%r6, %r4
    cgijlh	%r13, 8, .LBB3_2
# %bb.1:
    lghi	%r0, 24
    llilf	%r1, 4294967295
    stg	%r1, 200(%r15)                  # 8-byte Spill
    mvghi	192(%r15), 32                   # 8-byte Folded Spill
    cgijlh	%r10, 0, .LBB3_3
    j	.LBB3_19
.LBB3_2:                                # %entry
    lghi	%r0, 16
    mvghi	200(%r15), 255                  # 8-byte Folded Spill
    mvghi	192(%r15), 8                    # 8-byte Folded Spill
    cgije	%r10, 0, .LBB3_19
.LBB3_3:                                # %next.339.lr.ph
    stg	%r0, 272(%r15)                  # 8-byte Spill
    lrvg	%r0, 192(%r3)
    lrvg	%r1, 272(%r3)
    lrvg	%r8, 112(%r3)
    lrvg	%r4, 32(%r3)
    lg	%r7, 456(%r15)
    lrvg	%r9, 200(%r3)
    agr	%r0, %r2
    stg	%r0, 264(%r15)                  # 8-byte Spill
    lrvg	%r0, 280(%r3)
    stg	%r0, 240(%r15)                  # 8-byte Spill
    agr	%r1, %r2
    stg	%r1, 256(%r15)                  # 8-byte Spill
    lrvg	%r0, 152(%r3)
    stg	%r0, 232(%r15)                  # 8-byte Spill
    lrvg	%r0, 88(%r3)
    stg	%r0, 208(%r15)                  # 8-byte Spill
    agr	%r8, %r2
    lrvg	%r0, 40(%r3)
    stg	%r0, 288(%r15)                  # 8-byte Spill
    agr	%r4, %r2
    stg	%r4, 248(%r15)                  # 8-byte Spill
    sllg	%r0, %r13, 1
    stg	%r0, 224(%r15)                  # 8-byte Spill
    lghi	%r11, 0
.LBB3_4:                                # %next.339
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r3, 0
    lgr	%r2, %r8
    lgr	%r4, %r13
    lg	%r5, 480(%r15)
    brasl	%r14, asmx_elf_word@PLT
    lg	%r0, 288(%r15)                  # 8-byte Reload
    slgr	%r0, %r2
    ipm	%r1
    clgrjl	%r2, %r11, .LBB3_20
# %bb.5:                                # %next.339
                                        #   in Loop: Header=BB3_4 Depth=1
    afi	%r1, -536870912
    srl	%r1, 31
    cijlh	%r1, 0, .LBB3_20
# %bb.6:                                # %next.339
                                        #   in Loop: Header=BB3_4 Depth=1
    clgrjl	%r0, %r13, .LBB3_20
# %bb.7:                                # %next.365
                                        #   in Loop: Header=BB3_4 Depth=1
    lgr	%r12, %r2
    ltg	%r0, 488(%r15)
    je	.LBB3_9
# %bb.8:                                # %bb.reversed_info
                                        #   in Loop: Header=BB3_4 Depth=1
    lghi	%r3, 8
    lghi	%r4, 4
    lghi	%r5, 0
    lgr	%r2, %r8
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 12
    lghi	%r4, 4
    lghi	%r5, 1
    lgr	%r11, %r2
    lgr	%r2, %r8
    brasl	%r14, asmx_elf_word@PLT
    j	.LBB3_10
.LBB3_9:                                # %next.367
                                        #   in Loop: Header=BB3_4 Depth=1
    lgr	%r2, %r8
    lgr	%r3, %r13
    lgr	%r4, %r13
    lg	%r5, 480(%r15)
    brasl	%r14, asmx_elf_word@PLT
    lg	%r1, 192(%r15)                  # 8-byte Reload
    srlg	%r11, %r2, 0(%r1)
    ng	%r2, 200(%r15)                  # 8-byte Folded Reload
.LBB3_10:                               # %bb.validate
                                        #   in Loop: Header=BB3_4 Depth=1
    lg	%r0, 464(%r15)
    lg	%r1, 272(%r15)                  # 8-byte Reload
    cgrjlh	%r2, %r0, .LBB3_20
# %bb.11:                               # %next.399
                                        #   in Loop: Header=BB3_4 Depth=1
    msgr	%r11, %r1
    clgrjle	%r9, %r11, .LBB3_20
# %bb.12:                               # %next.399
                                        #   in Loop: Header=BB3_4 Depth=1
    lgr	%r0, %r9
    sgr	%r0, %r11
    clgrjl	%r0, %r1, .LBB3_20
# %bb.13:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    cghsi	208(%r15), 9                    # 8-byte Folded Reload
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r12
    je	.LBB3_15
# %bb.14:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    lgr	%r2, %r8
    lg	%r3, 224(%r15)                  # 8-byte Reload
.LBB3_15:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    ag	%r11, 264(%r15)                 # 8-byte Folded Reload
    lgr	%r4, %r13
    lg	%r5, 480(%r15)
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r13, 8, .LBB3_17
# %bb.16:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    lgfr	%r2, %r2
.LBB3_17:                               # %next.415
                                        #   in Loop: Header=BB3_4 Depth=1
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    lr	%r3, %r12
    srl	%r3, 24
    srlg	%r4, %r12, 56
    stc	%r4, 7(%r7)
    srlg	%r4, %r12, 48
    stc	%r4, 6(%r7)
    srlg	%r4, %r12, 40
    stc	%r4, 5(%r7)
    srlg	%r4, %r12, 32
    stc	%r4, 4(%r7)
    stc	%r3, 3(%r7)
    stc	%r1, 2(%r7)
    stc	%r0, 1(%r7)
    stc	%r12, 0(%r7)
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 56
    stc	%r4, 31(%r7)
    srlg	%r4, %r2, 48
    stc	%r4, 30(%r7)
    srlg	%r4, %r2, 40
    stc	%r2, 24(%r7)
    srl	%r2, 24
    stc	%r4, 29(%r7)
    stc	%r3, 28(%r7)
    stc	%r2, 27(%r7)
    stc	%r1, 26(%r7)
    stc	%r0, 25(%r7)
    lg	%r0, 480(%r15)
    stg	%r0, 184(%r15)
    stg	%r13, 176(%r15)
    stg	%r7, 168(%r15)
    mvc	160(8,%r15), 216(%r15)          # 8-byte Folded Reload
    lgr	%r2, %r11
    lg	%r3, 256(%r15)                  # 8-byte Reload
    lg	%r4, 240(%r15)                  # 8-byte Reload
    lg	%r5, 280(%r15)                  # 8-byte Reload
    brasl	%r14, native_reloc_symbol@PLT
    cgijlh	%r2, 0, .LBB3_20
# %bb.18:                               # %next.468
                                        #   in Loop: Header=BB3_4 Depth=1
    agr	%r12, %r13
    lg	%r0, 232(%r15)                  # 8-byte Reload
    agr	%r8, %r0
    sgr	%r10, %r0
    la	%r7, 32(%r7)
    lgr	%r11, %r12
    jne	.LBB3_4
.LBB3_19:
    lghi	%r2, 0
    lmg	%r6, %r15, 344(%r15)
    br	%r14
.LBB3_20:
    lghi	%r2, 1
    lmg	%r6, %r15, 344(%r15)
    br	%r14
.Lfunc_end3:
    .size	native_reloc_unpack, .Lfunc_end3-native_reloc_unpack
    .cfi_endproc
                                        # -- End function
    .globl	native_reloc_list               # -- Begin function native_reloc_list
    .p2align	1
    .type	native_reloc_list,@function
native_reloc_list:                      # @native_reloc_list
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
    ltg	%r0, 344(%r15)
    lg	%r13, 336(%r15)
    lgr	%r10, %r6
    lgr	%r12, %r5
    stg	%r4, 168(%r15)                  # 8-byte Spill
    stg	%r3, 160(%r15)                  # 8-byte Spill
    lgr	%r9, %r2
    jlh	.LBB4_2
# %bb.1:
    lgrl	%r8, reloc_bytes_type@GOT
    j	.LBB4_3
.LBB4_2:                                # %entry
    lgrl	%r8, reloc_bytes_value@GOT
.LBB4_3:                                # %entry
    lghi	%r7, 0
    lgr	%r6, %r10
.LBB4_4:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    slgfi	%r6, 1
    lg	%r11, 168(%r15)                 # 8-byte Reload
    jle	.LBB4_6
# %bb.5:                                # %next.493
                                        #   in Loop: Header=BB4_4 Depth=1
    lrvg	%r11, 0(%r12)
.LBB4_6:                                # %bb.chunk
                                        #   in Loop: Header=BB4_4 Depth=1
    sgr	%r11, %r7
    lr	%r0, %r11
    srl	%r0, 8
    lr	%r1, %r11
    srl	%r1, 16
    srlg	%r2, %r11, 32
    srlg	%r3, %r11, 40
    srlg	%r4, %r11, 48
    srlg	%r5, %r11, 56
    stcy	%r11, 8192(%r13)
    lr	%r14, %r11
    srl	%r14, 24
    stcy	%r5, 8199(%r13)
    stcy	%r4, 8198(%r13)
    stcy	%r3, 8197(%r13)
    stcy	%r2, 8196(%r13)
    stcy	%r14, 8195(%r13)
    stcy	%r1, 8194(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    stcy	%r0, 8193(%r13)
    lgr	%r2, %r13
    lgr	%r3, %r8
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lgr	%r3, %r9
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    lghi	%r2, 1
    je	.LBB4_17
# %bb.7:                                # %next.525
                                        #   in Loop: Header=BB4_4 Depth=1
    ltg	%r0, 344(%r15)
    je	.LBB4_13
# %bb.8:                                # %next.527
                                        #   in Loop: Header=BB4_4 Depth=1
    ag	%r7, 160(%r15)                  # 8-byte Folded Reload
    lgr	%r2, %r9
    lgr	%r3, %r7
    lgr	%r4, %r11
    lgr	%r5, %r13
    brasl	%r14, asmx_emit_native_hex@PLT
    cgije	%r10, 0, .LBB4_17
# %bb.9:                                # %next.527
                                        #   in Loop: Header=BB4_4 Depth=1
    cgijlh	%r2, 0, .LBB4_17
# %bb.10:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_4 Depth=1
    lg	%r0, 24(%r12)
    stg	%r0, 8192(%r13)
    lh	%r0, 22(%r12)
    lh	%r1, 16(%r12)
    l	%r2, 18(%r12)
    sthy	%r0, 8206(%r13)
    sthy	%r1, 8200(%r13)
    sty	%r2, 8202(%r13)
    lrvg	%r5, 8(%r12)
    lgrl	%r3, reloc_pointer_section@GOT
    cgije	%r5, 0, .LBB4_12
# %bb.11:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_4 Depth=1
    lgrl	%r3, reloc_pointer_named@GOT
.LBB4_12:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_4 Depth=1
    lay	%r4, 8192(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    j	.LBB4_14
.LBB4_13:                               # %bb.pointer
                                        #   in Loop: Header=BB4_4 Depth=1
    lgrl	%r2, reloc_pointer_type@GOT
    cgije	%r10, 0, .LBB4_16
.LBB4_14:                               # %bb.advance
                                        #   in Loop: Header=BB4_4 Depth=1
    lgr	%r3, %r9
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    lghi	%r2, 1
    je	.LBB4_17
# %bb.15:                               # %next.585
                                        #   in Loop: Header=BB4_4 Depth=1
    lrvg	%r7, 0(%r12)
    lg	%r0, 352(%r15)
    agr	%r7, %r0
    la	%r12, 32(%r12)
    lgr	%r10, %r6
    j	.LBB4_4
.LBB4_16:
    lghi	%r2, 0
.LBB4_17:                               # %bb.done
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end4:
    .size	native_reloc_list, .Lfunc_end4-native_reloc_list
    .cfi_endproc
                                        # -- End function
    .globl	asmx_emit_native_relocated      # -- Begin function asmx_emit_native_relocated
    .p2align	1
    .type	asmx_emit_native_relocated,@function
asmx_emit_native_relocated:             # @asmx_emit_native_relocated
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
    lgr	%r7, %r4
    lrvg	%r1, 8(%r4)
    stg	%r6, 240(%r15)                  # 8-byte Spill
    lgr	%r10, %r5
    lgr	%r8, %r3
    stg	%r2, 248(%r15)                  # 8-byte Spill
    lrvg	%r12, 0(%r4)
    cghi	%r1, 2
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r9, %r0, 63, 191, 33
    cghi	%r12, 2
    lghi	%r13, 8
    je	.LBB5_2
# %bb.1:                                # %entry
    lghi	%r13, 4
.LBB5_2:                                # %entry
    lrvg	%r0, 24(%r7)
    lghi	%r6, 0
    jlh	.LBB5_7
# %bb.3:                                # %bb.wide_machine
    lghi	%r11, 1
    cgijh	%r0, 61, .LBB5_10
# %bb.4:                                # %bb.wide_machine
    aghi	%r0, -8
    clgijh	%r0, 35, .LBB5_32
# %bb.5:                                # %bb.wide_machine
    sllg	%r2, %r0, 2
    larl	%r3, .LJTI5_0
    agf	%r3, 0(%r2,%r3)
    br	%r3
.LBB5_6:                                # %bb.mips64
    cghi	%r1, 2
    ipm	%r0
    afi	%r0, 1879048192
    risbg	%r6, %r0, 63, 191, 33
    mvghi	200(%r15), 18                   # 8-byte Folded Spill
    j	.LBB5_20
.LBB5_7:                                # %next.619
    lghi	%r11, 1
    cgijh	%r0, 39, .LBB5_14
# %bb.8:                                # %next.619
    cgije	%r0, 3, .LBB5_16
# %bb.9:                                # %next.619
    cgije	%r0, 8, .LBB5_19
    j	.LBB5_32
.LBB5_10:                               # %bb.wide_machine
    cghi	%r0, 242
    jh	.LBB5_17
# %bb.11:                               # %bb.wide_machine
    cgije	%r0, 62, .LBB5_16
# %bb.12:                               # %bb.wide_machine
    cghi	%r0, 183
    jlh	.LBB5_32
# %bb.13:                               # %bb.arm64
    mvghi	200(%r15), 257                  # 8-byte Folded Spill
    j	.LBB5_20
.LBB5_14:                               # %next.619
    cghi	%r0, 243
    je	.LBB5_16
# %bb.15:                               # %next.619
    cgije	%r0, 40, .LBB5_19
    j	.LBB5_32
.LBB5_16:
    mvghi	200(%r15), 1                    # 8-byte Folded Spill
    j	.LBB5_20
.LBB5_17:                               # %bb.wide_machine
    cghi	%r0, 243
    je	.LBB5_19
# %bb.18:                               # %bb.wide_machine
    cghi	%r0, 258
    jlh	.LBB5_32
.LBB5_19:                               # %bb.arm_or_mips
    mvghi	200(%r15), 2                    # 8-byte Folded Spill
.LBB5_20:                               # %bb.check_target
    lg	%r2, 424(%r15)
    lgr	%r3, %r13
    lgr	%r4, %r9
    brasl	%r14, native_reloc_target@PLT
    cgije	%r2, 0, .LBB5_32
# %bb.21:                               # %next.632
    stg	%r6, 224(%r15)                  # 8-byte Spill
    stg	%r10, 232(%r15)                 # 8-byte Spill
    lg	%r10, 432(%r15)
    lay	%r6, 8408(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r8
    lgr	%r4, %r7
    lg	%r5, 240(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB5_32
# %bb.22:                               # %next.653
    lrvg	%r0, 8416(%r10)
    cgijlh	%r0, 1, .LBB5_32
# %bb.23:                               # %next.659
    lg	%r5, 416(%r15)
    lay	%r6, 8488(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r8
    lgr	%r4, %r7
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB5_32
# %bb.24:                               # %next.672
    lrvg	%r0, 8496(%r10)
    cgije	%r0, 9, .LBB5_26
# %bb.25:                               # %next.672
    cgijlh	%r0, 4, .LBB5_32
.LBB5_26:                               # %next.683
    cgijlh	%r12, 2, .LBB5_28
# %bb.27:                               # %next.683
    cgije	%r0, 9, .LBB5_32
.LBB5_28:                               # %next.688
    cghi	%r0, 4
    sllg	%r1, %r13, 1
    lgr	%r0, %r13
    je	.LBB5_30
# %bb.29:                               # %next.688
    lghi	%r0, 0
.LBB5_30:                               # %next.688
    lrvg	%r2, 8560(%r10)
    agr	%r0, %r1
    cgrjlh	%r2, %r0, .LBB5_32
# %bb.31:                               # %next.703
    lrvg	%r5, 8528(%r10)
    llill	%r4, 0
    dlgr	%r4, %r0
    cgije	%r4, 0, .LBB5_36
.LBB5_32:                               # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 304(%r15)
    br	%r14
.LBB5_33:                               # %bb.sparc
    mvghi	200(%r15), 32                   # 8-byte Folded Spill
    j	.LBB5_20
.LBB5_34:                               # %bb.powerpc
    mvghi	200(%r15), 38                   # 8-byte Folded Spill
    j	.LBB5_20
.LBB5_35:                               # %bb.s390x
    mvghi	200(%r15), 22                   # 8-byte Folded Spill
    j	.LBB5_20
.LBB5_36:                               # %next.710
    stg	%r4, 208(%r15)                  # 16-byte Spill
    stg	%r5, 216(%r15)                  # 16-byte Spill
    lrvg	%r5, 8536(%r10)
    lay	%r6, 8568(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r8
    lgr	%r4, %r7
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB5_32
# %bb.37:                               # %next.728
    lrvg	%r0, 8576(%r10)
    cgijlh	%r0, 2, .LBB5_32
# %bb.38:                               # %next.734
    lrvg	%r0, 8640(%r10)
    lghi	%r1, 24
    cgije	%r12, 2, .LBB5_40
# %bb.39:                               # %next.734
    lghi	%r1, 16
.LBB5_40:                               # %next.734
    cgrjlh	%r0, %r1, .LBB5_32
# %bb.41:                               # %next.743
    lrvg	%r5, 8616(%r10)
    lay	%r6, 8648(%r10)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lgr	%r3, %r8
    lgr	%r4, %r7
    brasl	%r14, asmx_elf_section@PLT
    cgije	%r2, 0, .LBB5_32
# %bb.42:                               # %next.758
    lrvg	%r0, 8656(%r10)
    cgijlh	%r0, 3, .LBB5_32
# %bb.43:                               # %next.764
    lgr	%r12, %r10
    lghi	%r3, 32
    lg	%r0, 208(%r15)                  # 16-byte Reload
    lg	%r1, 216(%r15)                  # 16-byte Reload
    lgr	%r10, %r1
    lgr	%r2, %r1
    brasl	%r14, calloc@PLT
    lg	%r5, 232(%r15)                  # 8-byte Reload
    lg	%r0, 224(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB5_32
# %bb.44:                               # %next.770
    lgr	%r8, %r2
    lrvg	%r4, 56(%r7)
    stg	%r0, 192(%r15)
    stg	%r9, 184(%r15)
    stg	%r13, 176(%r15)
    mvc	168(8,%r15), 200(%r15)          # 8-byte Folded Reload
    lay	%r3, 8408(%r12)
    stg	%r2, 160(%r15)
    lg	%r2, 248(%r15)                  # 8-byte Reload
    lg	%r6, 424(%r15)
    brasl	%r14, native_reloc_unpack@PLT
    cgijlh	%r2, 0, .LBB5_51
# %bb.45:                               # %next.795
    stg	%r10, 200(%r15)                 # 8-byte Spill
    ltg	%r0, 440(%r15)
    lrvg	%r10, 0(%r6)
    jlh	.LBB5_47
# %bb.46:
    lgrl	%r5, reloc_constant@GOT
    j	.LBB5_48
.LBB5_47:                               # %next.795
    lgrl	%r5, reloc_global@GOT
.LBB5_48:                               # %next.795
    lg	%r6, 432(%r15)
    lrvg	%r7, 8440(%r6)
    lrvg	%r9, 8448(%r6)
    lg	%r12, 240(%r15)                 # 8-byte Reload
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r2, %r12, 32
    srlg	%r3, %r12, 40
    srlg	%r4, %r12, 48
    srlg	%r14, %r12, 56
    stcy	%r12, 8192(%r6)
    srl	%r12, 24
    stcy	%r14, 8199(%r6)
    stcy	%r4, 8198(%r6)
    stcy	%r3, 8197(%r6)
    stcy	%r2, 8196(%r6)
    lgrl	%r3, reloc_section_header@GOT
    stcy	%r12, 8195(%r6)
    stcy	%r1, 8194(%r6)
    lay	%r4, 8192(%r6)
    stcy	%r0, 8193(%r6)
    lgr	%r2, %r6
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r6
    lgr	%r3, %r10
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB5_51
# %bb.49:                               # %next.832
    ag	%r7, 248(%r15)                  # 8-byte Folded Reload
    stg	%r13, 176(%r15)
    lg	%r1, 432(%r15)
    stg	%r1, 160(%r15)
    mvghi	168(%r15), 0
    lgr	%r2, %r10
    lgr	%r3, %r7
    lgr	%r4, %r9
    lgr	%r5, %r8
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, native_reloc_list@PLT
    cgije	%r2, 0, .LBB5_52
.LBB5_50:
    lgr	%r11, %r2
.LBB5_51:                               # %bb.release
    lgr	%r2, %r8
    brasl	%r14, free@PLT
    j	.LBB5_32
.LBB5_52:                               # %next.850
    lgrl	%r2, reloc_list_bridge@GOT
    lgr	%r3, %r10
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB5_51
# %bb.53:                               # %next.858
    stg	%r13, 176(%r15)
    lg	%r1, 432(%r15)
    stg	%r1, 160(%r15)
    mvghi	168(%r15), 1
    lgr	%r2, %r10
    lgr	%r3, %r7
    lgr	%r4, %r9
    lgr	%r5, %r8
    lg	%r6, 200(%r15)                  # 8-byte Reload
    brasl	%r14, native_reloc_list@PLT
    cgijlh	%r2, 0, .LBB5_50
# %bb.54:                               # %next.876
    lg	%r1, 432(%r15)
    lrvg	%r1, 8472(%r1)
    clgijh	%r1, 1, .LBB5_56
# %bb.55:                               # %next.876
    lghi	%r1, 1
.LBB5_56:                               # %next.876
    lay	%r0, -1(%r1)
    ngr	%r0, %r1
    jl	.LBB5_51
# %bb.57:                               # %next.888
    lr	%r0, %r1
    srl	%r0, 8
    lr	%r2, %r1
    srl	%r2, 16
    srlg	%r3, %r1, 32
    srlg	%r4, %r1, 40
    srlg	%r5, %r1, 48
    srlg	%r14, %r1, 56
    lg	%r13, 432(%r15)
    stcy	%r1, 8192(%r13)
    srl	%r1, 24
    stcy	%r14, 8199(%r13)
    stcy	%r5, 8198(%r13)
    stcy	%r4, 8197(%r13)
    stcy	%r3, 8196(%r13)
    stcy	%r1, 8195(%r13)
    lgrl	%r3, reloc_list_finish@GOT
    stcy	%r2, 8194(%r13)
    lay	%r4, 8192(%r13)
    lghi	%r5, 0
    stcy	%r0, 8193(%r13)
    lgr	%r2, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    lgr	%r3, %r10
    brasl	%r14, fputs@PLT
    chi	%r2, -1
    ipm	%r0
    afi	%r0, -268435456
    risbg	%r11, %r0, 63, 191, 33
    j	.LBB5_51
.Lfunc_end5:
    .size	asmx_emit_native_relocated, .Lfunc_end5-asmx_emit_native_relocated
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI5_0:
    .long	.LBB5_6-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_34-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_33-.LJTI5_0
                                        # -- End function
    .type	reloc_targets64_le,@object      # @reloc_targets64_le
    .globl	reloc_targets64_le
reloc_targets64_le:
    .asciz	"x86_64\000aarch64\000arm64\000riscv64\000loongarch64\000powerpc64le\000mips64el\000"
    .size	reloc_targets64_le, 63

    .type	reloc_targets64_be,@object      # @reloc_targets64_be
    .globl	reloc_targets64_be
reloc_targets64_be:
    .asciz	"powerpc64\000s390x\000mips64\000sparc64\000sparcv9\000aarch64_be\000"
    .size	reloc_targets64_be, 51

    .type	reloc_targets32_le,@object      # @reloc_targets32_le
    .globl	reloc_targets32_le
reloc_targets32_le:
    .asciz	"i386\000i486\000i586\000i686\000arm\000armv7\000thumb\000thumbv7\000riscv32\000mipsel\000wasm32\000"
    .size	reloc_targets32_le, 67

    .type	reloc_targets32_be,@object      # @reloc_targets32_be
    .globl	reloc_targets32_be
reloc_targets32_be:
    .asciz	"mips\000armeb\000armebv7\000thumbeb\000powerpc\000sparc\000"
    .size	reloc_targets32_be, 42

    .type	reloc_other_targets,@object     # @reloc_other_targets
    .globl	reloc_other_targets
reloc_other_targets:
    .asciz	"x86_64-\000aarch64-\000arm64-\000riscv64-\000loongarch64-\000s390x-\000powerpc64-\000powerpc64le-\000mips64-\000mips64el-\000sparcv9-\000sparc64-\000i386-\000i686-\000armv7-\000thumbv7-\000riscv32-\000wasm32-\000mips-\000mipsel-\000"
    .size	reloc_other_targets, 173

    .type	reloc_wrong_target,@object      # @reloc_wrong_target
    .globl	reloc_wrong_target
reloc_wrong_target:
    .asciz	"asmx: source data pointer relocations require a 64-bit little-endian target\n"
    .size	reloc_wrong_target, 77

    .type	reloc_wrong_target_be,@object   # @reloc_wrong_target_be
    .globl	reloc_wrong_target_be
reloc_wrong_target_be:
    .asciz	"asmx: source data pointer relocations require a 64-bit big-endian target\n"
    .size	reloc_wrong_target_be, 74

    .type	reloc_wrong_target32_le,@object # @reloc_wrong_target32_le
    .globl	reloc_wrong_target32_le
reloc_wrong_target32_le:
    .asciz	"asmx: source data pointer relocations require a 32-bit little-endian target\n"
    .size	reloc_wrong_target32_le, 77

    .type	reloc_wrong_target32_be,@object # @reloc_wrong_target32_be
    .globl	reloc_wrong_target32_be
reloc_wrong_target32_be:
    .asciz	"asmx: source data pointer relocations require a 32-bit big-endian target\n"
    .size	reloc_wrong_target32_be, 74

    .type	reloc_x32,@object               # @reloc_x32
    .globl	reloc_x32
reloc_x32:
    .asciz	"x32"
    .size	reloc_x32, 4

    .type	reloc_ilp32,@object             # @reloc_ilp32
    .globl	reloc_ilp32
reloc_ilp32:
    .asciz	"ilp32"
    .size	reloc_ilp32, 6

    .type	reloc_section_header,@object    # @reloc_section_header
    .globl	reloc_section_header
reloc_section_header:
    .asciz	"@asmx.data.#0 = private #s <{ "
    .size	reloc_section_header, 31

    .type	reloc_global,@object            # @reloc_global
    .globl	reloc_global
reloc_global:
    .asciz	"global"
    .size	reloc_global, 7

    .type	reloc_constant,@object          # @reloc_constant
    .globl	reloc_constant
reloc_constant:
    .asciz	"constant"
    .size	reloc_constant, 9

    .type	reloc_bytes_type,@object        # @reloc_bytes_type
    .globl	reloc_bytes_type
reloc_bytes_type:
    .asciz	"[#0 x i8]"
    .size	reloc_bytes_type, 10

    .type	reloc_bytes_value,@object       # @reloc_bytes_value
    .globl	reloc_bytes_value
reloc_bytes_value:
    .asciz	"[#0 x i8] "
    .size	reloc_bytes_value, 11

    .type	reloc_pointer_type,@object      # @reloc_pointer_type
    .globl	reloc_pointer_type
reloc_pointer_type:
    .asciz	", ptr, "
    .size	reloc_pointer_type, 8

    .type	reloc_pointer_named,@object     # @reloc_pointer_named
    .globl	reloc_pointer_named
reloc_pointer_named:
    .asciz	", ptr getelementptr (i8, ptr @#s, i64 #0), "
    .size	reloc_pointer_named, 44

    .type	reloc_pointer_section,@object   # @reloc_pointer_section
    .globl	reloc_pointer_section
reloc_pointer_section:
    .asciz	", ptr getelementptr (i8, ptr @asmx.data.#1, i64 #0), "
    .size	reloc_pointer_section, 54

    .type	reloc_list_bridge,@object       # @reloc_list_bridge
    .globl	reloc_list_bridge
reloc_list_bridge:
    .asciz	" }> <{ "
    .size	reloc_list_bridge, 8

    .type	reloc_list_finish,@object       # @reloc_list_finish
    .globl	reloc_list_finish
reloc_list_finish:
    .asciz	" }>, align #0\n"
    .size	reloc_list_finish, 15

    .section	".note.GNU-stack","",@progbits
