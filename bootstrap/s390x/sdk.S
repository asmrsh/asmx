    .file	"<stdin>"
    .text
    .globl	sdk_append_flags                # -- Begin function sdk_append_flags
    .p2align	1
    .type	sdk_append_flags,@function
sdk_append_flags:                       # @sdk_append_flags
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
    cli	0(%r3), 0
    lgr	%r10, %r2
    je	.LBB0_3
# %bb.1:                                # %next.7.preheader
    lgr	%r13, %r3
    lgr	%r12, %r5
    lgr	%r11, %r4
.LBB0_2:                                # %next.7
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r10
    lgr	%r3, %r13
    lgr	%r4, %r11
    lgr	%r5, %r12
    brasl	%r14, append_host_pointer@PLT
    lgr	%r10, %r2
    lgr	%r2, %r13
    brasl	%r14, strlen@PLT
    la	%r1, 0(%r2,%r13)
    cli	1(%r1), 0
    la	%r13, 1(%r2,%r13)
    jlh	.LBB0_2
.LBB0_3:                                # %bb.done
    lgr	%r2, %r10
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end0:
    .size	sdk_append_flags, .Lfunc_end0-sdk_append_flags
    .cfi_endproc
                                        # -- End function
    .globl	sdk_run                         # -- Begin function sdk_run
    .p2align	1
    .type	sdk_run,@function
sdk_run:                                # @sdk_run
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lgrl	%r0, sdk_quiet@GOT
    lgr	%r10, %r6
    lgr	%r13, %r5
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r9, %r2
    lgr	%r2, %r0
    brasl	%r14, getenv@PLT
    cgije	%r2, 0, .LBB1_3
# %bb.1:                                # %next.37
    lgrl	%r2, sdk_null@GOT
    lgrl	%r3, sdk_write@GOT
    brasl	%r14, fopen@PLT
    cgije	%r2, 0, .LBB1_4
# %bb.2:                                # %bb.run
    lgr	%r6, %r2
    stg	%r10, 160(%r15)
    lgr	%r2, %r9
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_host_process@PLT
    lgr	%r13, %r2
    lgr	%r2, %r6
    brasl	%r14, fclose@PLT
    lgr	%r2, %r13
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB1_3:                                # %bb.run.thread
    lghi	%r6, 0
    stg	%r10, 160(%r15)
    lgr	%r2, %r9
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_host_process@PLT
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.LBB1_4:                                # %common.ret
    lghi	%r2, 1
    lmg	%r6, %r15, 216(%r15)
    br	%r14
.Lfunc_end1:
    .size	sdk_run, .Lfunc_end1-sdk_run
    .cfi_endproc
                                        # -- End function
    .globl	sdk_emit_files                  # -- Begin function sdk_emit_files
    .p2align	1
    .type	sdk_emit_files,@function
sdk_emit_files:                         # @sdk_emit_files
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
    lgr	%r11, %r6
    lgr	%r7, %r5
    lgr	%r13, %r4
    lgr	%r8, %r3
    lgr	%r12, %r2
    srlg	%r4, %r2, 8
    srlg	%r1, %r2, 16
    srlg	%r2, %r2, 24
    srlg	%r10, %r12, 32
    srlg	%r9, %r12, 40
    srlg	%r6, %r12, 48
    srlg	%r0, %r12, 56
    stc	%r12, 8(%r13)
    stg	%r0, 240(%r15)                  # 8-byte Spill
    stc	%r0, 15(%r13)
    stc	%r6, 14(%r13)
    stc	%r9, 13(%r13)
    lgrl	%r3, sdk_path@GOT
    lgrl	%r5, sdk_names@GOT
    stc	%r10, 12(%r13)
    stg	%r2, 224(%r15)                  # 8-byte Spill
    stc	%r2, 11(%r13)
    stg	%r1, 232(%r15)                  # 8-byte Spill
    stc	%r1, 10(%r13)
    stg	%r4, 216(%r15)                  # 8-byte Spill
    stc	%r4, 9(%r13)
    lgr	%r2, %r8
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, sdk_write@GOT
    stg	%r8, 208(%r15)                  # 8-byte Spill
    lgr	%r2, %r8
    brasl	%r14, fopen@PLT
    cgije	%r2, 0, .LBB2_10
# %bb.1:                                # %next.103
    lgr	%r8, %r2
    stg	%r6, 184(%r15)                  # 8-byte Spill
    stg	%r9, 192(%r15)                  # 8-byte Spill
    stg	%r10, 200(%r15)                 # 8-byte Spill
    lghi	%r3, 0
    lghi	%r4, 8
    lgr	%r2, %r7
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 8
    lghi	%r4, 8
    lgr	%r10, %r2
    stg	%r7, 168(%r15)                  # 8-byte Spill
    lgr	%r2, %r7
    stg	%r11, 176(%r15)                 # 8-byte Spill
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r6, %r2
    lghi	%r3, 1
    lghi	%r9, 1
    lgr	%r2, %r10
    lgr	%r4, %r6
    lgr	%r5, %r8
    brasl	%r14, fwrite@PLT
    lgr	%r10, %r2
    lgr	%r2, %r8
    brasl	%r14, fclose@PLT
    cijlh	%r2, 0, .LBB2_11
# %bb.2:                                # %next.103
    cgrjlh	%r6, %r10, .LBB2_11
# %bb.3:                                # %next.140
    lgrl	%r11, sdk_names@GOT
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    lgr	%r8, %r2
    la	%r10, 1(%r2,%r11)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stc	%r0, 9(%r13)
    stc	%r12, 8(%r13)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stc	%r0, 10(%r13)
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stc	%r0, 11(%r13)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stc	%r0, 12(%r13)
    lgrl	%r3, sdk_path@GOT
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stc	%r0, 13(%r13)
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stc	%r0, 14(%r13)
    lg	%r11, 208(%r15)                 # 8-byte Reload
    la	%r2, 1024(%r11)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stc	%r0, 15(%r13)
    lgr	%r4, %r13
    lgr	%r5, %r10
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, sdk_write@GOT
    la	%r2, 1024(%r11)
    brasl	%r14, fopen@PLT
    cgije	%r2, 0, .LBB2_11
# %bb.4:                                # %next.103.1
    lgr	%r7, %r2
    stg	%r10, 160(%r15)                 # 8-byte Spill
    lg	%r9, 168(%r15)                  # 8-byte Reload
    la	%r2, 16(%r9)
    lghi	%r3, 0
    lghi	%r4, 8
    lg	%r11, 176(%r15)                 # 8-byte Reload
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r10, %r2
    la	%r2, 16(%r9)
    lghi	%r3, 8
    lghi	%r4, 8
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r6, %r2
    lghi	%r3, 1
    lghi	%r9, 1
    lgr	%r2, %r10
    lgr	%r4, %r6
    lgr	%r5, %r7
    brasl	%r14, fwrite@PLT
    lgr	%r10, %r2
    lgr	%r2, %r7
    brasl	%r14, fclose@PLT
    cijlh	%r2, 0, .LBB2_11
# %bb.5:                                # %next.103.1
    cgrjlh	%r6, %r10, .LBB2_11
# %bb.6:                                # %next.140.1
    lg	%r2, 160(%r15)                  # 8-byte Reload
    brasl	%r14, strlen@PLT
    larl	%r1, sdk_names@GOT
    ag	%r8, 0(%r1)
    la	%r8, 2(%r2,%r8)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stc	%r0, 9(%r13)
    stc	%r12, 8(%r13)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stc	%r0, 10(%r13)
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stc	%r0, 11(%r13)
    lg	%r0, 200(%r15)                  # 8-byte Reload
    stc	%r0, 12(%r13)
    lgrl	%r3, sdk_path@GOT
    lg	%r0, 192(%r15)                  # 8-byte Reload
    stc	%r0, 13(%r13)
    lg	%r0, 184(%r15)                  # 8-byte Reload
    stc	%r0, 14(%r13)
    lg	%r11, 208(%r15)                 # 8-byte Reload
    la	%r2, 2048(%r11)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stc	%r0, 15(%r13)
    lgr	%r4, %r13
    lgr	%r5, %r8
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, sdk_write@GOT
    la	%r2, 2048(%r11)
    brasl	%r14, fopen@PLT
    cgije	%r2, 0, .LBB2_11
# %bb.7:                                # %next.103.2
    lgr	%r7, %r2
    lg	%r1, 168(%r15)                  # 8-byte Reload
    la	%r10, 32(%r1)
    lghi	%r3, 0
    lghi	%r4, 8
    lgr	%r2, %r10
    lg	%r11, 176(%r15)                 # 8-byte Reload
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 8
    lghi	%r4, 8
    lgr	%r6, %r2
    lgr	%r2, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r10, %r2
    lghi	%r3, 1
    lgr	%r2, %r6
    lgr	%r4, %r10
    lgr	%r5, %r7
    brasl	%r14, fwrite@PLT
    lgr	%r6, %r2
    lgr	%r2, %r7
    brasl	%r14, fclose@PLT
    cijlh	%r2, 0, .LBB2_11
# %bb.8:                                # %next.103.2
    cgr	%r10, %r6
    lg	%r10, 200(%r15)                 # 8-byte Reload
    lg	%r7, 192(%r15)                  # 8-byte Reload
    lg	%r6, 184(%r15)                  # 8-byte Reload
    jlh	.LBB2_11
# %bb.9:                                # %next.140.2
    lgr	%r2, %r8
    brasl	%r14, strlen@PLT
    la	%r5, 1(%r2,%r8)
    lg	%r1, 208(%r15)                  # 8-byte Reload
    la	%r2, 3072(%r1)
    lg	%r0, 216(%r15)                  # 8-byte Reload
    stc	%r0, 9(%r13)
    stc	%r12, 8(%r13)
    lg	%r0, 232(%r15)                  # 8-byte Reload
    stc	%r0, 10(%r13)
    lg	%r0, 224(%r15)                  # 8-byte Reload
    stc	%r0, 11(%r13)
    lgrl	%r3, sdk_path@GOT
    stc	%r10, 12(%r13)
    stc	%r7, 13(%r13)
    stc	%r6, 14(%r13)
    lg	%r0, 240(%r15)                  # 8-byte Reload
    stc	%r0, 15(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r9, 0
    j	.LBB2_11
.LBB2_10:
    lghi	%r9, 1
.LBB2_11:                               # %common.ret
    lgr	%r2, %r9
    lmg	%r6, %r15, 296(%r15)
    br	%r14
.Lfunc_end2:
    .size	sdk_emit_files, .Lfunc_end2-sdk_emit_files
    .cfi_endproc
                                        # -- End function
    .globl	sdk_compile                     # -- Begin function sdk_compile
    .p2align	1
    .type	sdk_compile,@function
sdk_compile:                            # @sdk_compile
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
    lgr	%r13, %r2
    lg	%r11, 344(%r15)
    lrvg	%r9, 16(%r2)
    lrvg	%r10, 8(%r2)
    lgr	%r12, %r5
    lgr	%r8, %r4
    stg	%r3, 176(%r15)                  # 8-byte Spill
    lgr	%r2, %r5
    lgr	%r3, %r9
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgrl	%r3, sdk_no_config@GOT
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgrl	%r3, sdk_target@GOT
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgr	%r3, %r10
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgrl	%r10, sdk_base_flags@GOT
    lgr	%r7, %r2
.LBB3_1:                                # %next.7.i
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r10
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgr	%r7, %r2
    lgr	%r2, %r10
    brasl	%r14, strlen@PLT
    la	%r1, 0(%r2,%r10)
    cli	1(%r1), 0
    la	%r10, 1(%r2,%r10)
    jlh	.LBB3_1
# %bb.2:                                # %sdk_append_flags.exit
    lrvg	%r2, 40(%r13)
    cgije	%r2, 0, .LBB3_5
# %bb.3:                                # %next.216
    lgrl	%r3, sdk_sysroot@GOT
    brasl	%r14, asmx_prefix_option@PLT
    cgije	%r2, 0, .LBB3_10
# %bb.4:                                # %next.224
    lgr	%r10, %r2
    lgr	%r2, %r7
    lgr	%r3, %r10
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgr	%r7, %r2
    j	.LBB3_6
.LBB3_5:
    lghi	%r10, 0
.LBB3_6:                                # %bb.abi
    llc	%r0, 104(%r13)
    stg	%r9, 168(%r15)                  # 8-byte Spill
    cije	%r0, 1, .LBB3_12
# %bb.7:                                # %bb.abi
    cije	%r0, 3, .LBB3_11
# %bb.8:                                # %bb.abi
    cijlh	%r0, 2, .LBB3_14
# %bb.9:                                # %bb.mips
    lgrl	%r3, sdk_mips@GOT
    j	.LBB3_13
.LBB3_10:
    lghi	%r13, 1
    j	.LBB3_24
.LBB3_11:                               # %bb.thumb
    lgrl	%r3, sdk_thumb@GOT
    j	.LBB3_13
.LBB3_12:
    lgrl	%r3, sdk_power@GOT
.LBB3_13:                               # %bb.append_abi
    lgr	%r2, %r7
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgr	%r7, %r2
.LBB3_14:                               # %bb.defines
    lgrl	%r13, sdk_defines@GOT
    srlg	%r8, %r8, 13
    lghi	%r9, 13
    j	.LBB3_16
.LBB3_15:                               # %bb.advance
                                        #   in Loop: Header=BB3_16 Depth=1
    lgr	%r2, %r13
    brasl	%r14, strlen@PLT
    la	%r13, 1(%r2,%r13)
    aghi	%r9, -1
    srlg	%r8, %r8, 1
    je	.LBB3_18
.LBB3_16:                               # %next.255
                                        # =>This Inner Loop Header: Depth=1
    tmll	%r8, 1
    je	.LBB3_15
# %bb.17:                               # %next.259
                                        #   in Loop: Header=BB3_16 Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r13
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgr	%r7, %r2
    j	.LBB3_15
.LBB3_18:                               # %bb.compile
    lgrl	%r3, sdk_output@GOT
    lgr	%r2, %r7
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lg	%r13, 176(%r15)                 # 8-byte Reload
    la	%r3, 3072(%r13)
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgr	%r3, %r13
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lghi	%r3, 0
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgrl	%r2, sdk_quiet@GOT
    brasl	%r14, getenv@PLT
    cgije	%r2, 0, .LBB3_21
# %bb.19:                               # %next.37.i
    lgrl	%r2, sdk_null@GOT
    lgrl	%r3, sdk_write@GOT
    brasl	%r14, fopen@PLT
    ltgr	%r6, %r2
    lg	%r2, 168(%r15)                  # 8-byte Reload
    je	.LBB3_22
# %bb.20:                               # %bb.run.i
    lghi	%r4, 0
    lghi	%r5, 0
    la	%r0, 448(%r12)
    stg	%r0, 160(%r15)
    lgr	%r3, %r12
    brasl	%r14, asmx_host_process@PLT
    lgr	%r13, %r2
    lgr	%r2, %r6
    brasl	%r14, fclose@PLT
    j	.LBB3_23
.LBB3_21:                               # %bb.run.thread.i
    lghi	%r4, 0
    lghi	%r5, 0
    lghi	%r6, 0
    la	%r0, 448(%r12)
    stg	%r0, 160(%r15)
    lg	%r2, 168(%r15)                  # 8-byte Reload
    lgr	%r3, %r12
    brasl	%r14, asmx_host_process@PLT
    lgr	%r13, %r2
    j	.LBB3_23
.LBB3_22:
    lghi	%r13, 1
.LBB3_23:                               # %sdk_run.exit
    lgr	%r2, %r10
    brasl	%r14, free@PLT
.LBB3_24:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.Lfunc_end3:
    .size	sdk_compile, .Lfunc_end3-sdk_compile
    .cfi_endproc
                                        # -- End function
    .globl	sdk_validate_imports            # -- Begin function sdk_validate_imports
    .p2align	1
    .type	sdk_validate_imports,@function
sdk_validate_imports:                   # @sdk_validate_imports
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
    lgrl	%r0, sdk_read@GOT
    lgr	%r12, %r4
    lgr	%r11, %r3
    lgr	%r3, %r0
    brasl	%r14, fopen@PLT
    cgije	%r2, 0, .LBB4_12
# %bb.1:                                # %bb.next.preheader
    lgr	%r13, %r2
    lghi	%r3, 8192
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, fgets@PLT
    cgije	%r2, 0, .LBB4_10
# %bb.2:                                # %next.351.preheader
    lgr	%r7, %r2
    lgrl	%r10, sdk_external@GOT
    lgrl	%r8, sdk_declare@GOT
    lhi	%r6, 0
    j	.LBB4_5
.LBB4_3:                                # %bb.declaration
                                        #   in Loop: Header=BB4_5 Depth=1
    lghi	%r4, 8
    lgr	%r2, %r7
    lgr	%r3, %r8
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB4_7
.LBB4_4:                                # %bb.next.backedge
                                        #   in Loop: Header=BB4_5 Depth=1
    lghi	%r3, 8192
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, fgets@PLT
    ltgr	%r7, %r2
    je	.LBB4_10
.LBB4_5:                                # %next.351
                                        # =>This Inner Loop Header: Depth=1
    cli	0(%r7), 64
    jlh	.LBB4_3
# %bb.6:                                # %next.357
                                        #   in Loop: Header=BB4_5 Depth=1
    lgr	%r2, %r7
    lgr	%r3, %r10
    brasl	%r14, strstr@PLT
    cgije	%r2, 0, .LBB4_4
.LBB4_7:                                # %bb.name
                                        #   in Loop: Header=BB4_5 Depth=1
    lghi	%r3, 64
    lgr	%r2, %r7
    brasl	%r14, strchr@PLT
    cgije	%r2, 0, .LBB4_4
# %bb.8:                                # %next.380
                                        #   in Loop: Header=BB4_5 Depth=1
    la	%r7, 1(%r2)
    lgr	%r9, %r2
    lgr	%r2, %r7
    lgrl	%r3, sdk_symbol_end@GOT
    brasl	%r14, strcspn@PLT
    stc	%r6, 1(%r2,%r9)
    lgr	%r2, %r7
    lgr	%r3, %r11
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB4_4
# %bb.9:
    lghi	%r12, 1
    j	.LBB4_11
.LBB4_10:                               # %bb.eof
    lgr	%r2, %r13
    brasl	%r14, ferror@PLT
    llgfr	%r12, %r2
.LBB4_11:                               # %bb.close
    lgr	%r2, %r13
    brasl	%r14, fclose@PLT
    rosbg	%r12, %r2, 32, 63, 0
    j	.LBB4_13
.LBB4_12:
    lghi	%r12, 1
.LBB4_13:                               # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.Lfunc_end4:
    .size	sdk_validate_imports, .Lfunc_end4-sdk_validate_imports
    .cfi_endproc
                                        # -- End function
    .globl	asmx_link_sdk                   # -- Begin function asmx_link_sdk
    .p2align	1
    .type	asmx_link_sdk,@function
asmx_link_sdk:                          # @asmx_link_sdk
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
    lg	%r13, 336(%r15)
    lgrl	%r0, sdk_folder_template@GOT
    lgr	%r7, %r5
    lgr	%r11, %r4
    lgr	%r8, %r3
    lgr	%r10, %r2
    lay	%r4, 4128(%r13)
    lghi	%r5, 0
    lghi	%r9, 0
    lgr	%r2, %r13
    lgr	%r3, %r0
    brasl	%r14, asmx_render@PLT
    lgr	%r2, %r13
    brasl	%r14, mkdtemp@PLT
    cgije	%r2, 0, .LBB5_14
# %bb.1:                                # %next.440
    lgr	%r12, %r2
    stg	%r11, 168(%r15)                 # 8-byte Spill
    lg	%r11, 352(%r15)
    mvi	32(%r13), 0
    mvi	1056(%r13), 0
    mvi	2080(%r13), 0
    la	%r3, 32(%r13)
    lay	%r4, 4128(%r13)
    mvi	3104(%r13), 0
    lgr	%r5, %r6
    lgr	%r6, %r11
    brasl	%r14, sdk_emit_files@PLT
    cgijlh	%r2, 0, .LBB5_5
# %bb.2:                                # %next.461
    lg	%r6, 344(%r15)
    la	%r3, 32(%r13)
    lay	%r5, 4128(%r13)
    stg	%r11, 160(%r15)
    lgr	%r2, %r8
    lgr	%r4, %r7
    brasl	%r14, sdk_compile@PLT
    cgijlh	%r2, 0, .LBB5_5
# %bb.3:                                # %next.476
    la	%r2, 3104(%r13)
    lg	%r1, 168(%r15)                  # 8-byte Reload
    la	%r3, 104(%r1)
    lay	%r4, 4584(%r13)
    brasl	%r14, sdk_validate_imports@PLT
    cgijlh	%r2, 0, .LBB5_5
# %bb.4:                                # %next.489
    lghi	%r3, 0
    lghi	%r4, 0
    lgr	%r2, %r10
    brasl	%r14, fseek@PLT
    cije	%r2, 0, .LBB5_15
.LBB5_5:                                # %bb.cleanup
    la	%r1, 32(%r13)
    cli	0(%r1), 0
    je	.LBB5_7
# %bb.6:                                # %next.590
    la	%r2, 32(%r13)
    brasl	%r14, unlink@PLT
.LBB5_7:                                # %bb.next_path
    cli	1056(%r13), 0
    je	.LBB5_9
# %bb.8:                                # %next.590.1
    la	%r2, 1056(%r13)
    brasl	%r14, unlink@PLT
.LBB5_9:                                # %bb.next_path.1
    cli	2080(%r13), 0
    je	.LBB5_11
# %bb.10:                               # %next.590.2
    la	%r2, 2080(%r13)
    brasl	%r14, unlink@PLT
.LBB5_11:                               # %bb.next_path.2
    cli	3104(%r13), 0
    je	.LBB5_13
# %bb.12:                               # %next.590.3
    la	%r2, 3104(%r13)
    brasl	%r14, unlink@PLT
.LBB5_13:                               # %bb.next_path.3
    lgr	%r2, %r12
    brasl	%r14, rmdir@PLT
.LBB5_14:                               # %common.ret
    lgr	%r2, %r9
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB5_15:                               # %next.496
    brasl	%r14, tmpfile@PLT
    cgije	%r2, 0, .LBB5_5
# %bb.16:                               # %next.499
    lgr	%r7, %r2
    lgrl	%r3, sdk_link_command@GOT
    lay	%r2, 4128(%r13)
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgrl	%r3, sdk_link_flags@GOT
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, sdk_append_flags@PLT
    la	%r3, 3104(%r13)
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgrl	%r3, sdk_output@GOT
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lgrl	%r3, sdk_stdio@GOT
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lghi	%r3, 0
    lgr	%r4, %r6
    lgr	%r5, %r11
    brasl	%r14, append_host_pointer@PLT
    lay	%r3, 4128(%r13)
    lay	%r6, 4576(%r13)
    lgrl	%r2, sdk_link_command@GOT
    lgr	%r4, %r10
    lgr	%r5, %r7
    brasl	%r14, sdk_run@PLT
    cgije	%r2, 0, .LBB5_18
# %bb.17:                               # %bb.close_output
    lgr	%r2, %r7
    brasl	%r14, fclose@PLT
    j	.LBB5_5
.LBB5_18:                               # %next.569
    lgr	%r2, %r10
    brasl	%r14, fclose@PLT
    lr	%r0, %r7
    srl	%r0, 8
    lr	%r1, %r7
    srl	%r1, 16
    srlg	%r2, %r7, 32
    srlg	%r3, %r7, 40
    srlg	%r4, %r7, 48
    srlg	%r5, %r7, 56
    lg	%r11, 168(%r15)                 # 8-byte Reload
    stc	%r7, 0(%r11)
    lr	%r14, %r7
    srl	%r14, 24
    stc	%r5, 7(%r11)
    stc	%r4, 6(%r11)
    stc	%r3, 5(%r11)
    stc	%r2, 4(%r11)
    stc	%r14, 3(%r11)
    stc	%r1, 2(%r11)
    stc	%r0, 1(%r11)
    lgr	%r9, %r7
    j	.LBB5_5
.Lfunc_end5:
    .size	asmx_link_sdk, .Lfunc_end5-asmx_link_sdk
    .cfi_endproc
                                        # -- End function
    .type	sdk_folder_template,@object     # @sdk_folder_template
    .section	.rodata,"a",@progbits
    .globl	sdk_folder_template
sdk_folder_template:
    .asciz	"/tmp/asmx-sdk.XXXXXX"
    .size	sdk_folder_template, 21

    .type	sdk_path,@object                # @sdk_path
    .globl	sdk_path
sdk_path:
    .asciz	"#b/#s"
    .size	sdk_path, 6

    .type	sdk_names,@object               # @sdk_names
    .globl	sdk_names
sdk_names:
    .asciz	"os_sdk.c\000os_sdk_posix.h\000os_sdk_windows.h\000sdk.ll"
    .size	sdk_names, 48

    .type	sdk_base_flags,@object          # @sdk_base_flags
    .globl	sdk_base_flags
sdk_base_flags:
    .asciz	"-std=c11\000-S\000-emit-llvm\000-O2\000-ffreestanding\000-fno-stack-protector\000-fno-ident\000"
    .size	sdk_base_flags, 75

    .type	sdk_defines,@object             # @sdk_defines
    .globl	sdk_defines
sdk_defines:
    .asciz	"-DASMX_OS_SPAWN=1\000-DASMX_OS_WAIT=1\000-DASMX_OS_PROCESS_TERMINATE=1\000-DASMX_OS_SEEK=1\000-DASMX_OS_STAT=1\000-DASMX_OS_FSTAT=1\000-DASMX_OS_MKDIR=1\000-DASMX_OS_RMDIR=1\000-DASMX_OS_UNLINK=1\000-DASMX_OS_RENAME=1\000-DASMX_OS_DIR_OPEN=1\000-DASMX_OS_DIR_NEXT=1\000-DASMX_OS_DIR_CLOSE=1"
    .size	sdk_defines, 255

    .type	sdk_no_config,@object           # @sdk_no_config
    .globl	sdk_no_config
sdk_no_config:
    .asciz	"--no-default-config"
    .size	sdk_no_config, 20

    .type	sdk_target,@object              # @sdk_target
    .globl	sdk_target
sdk_target:
    .asciz	"-target"
    .size	sdk_target, 8

    .type	sdk_output,@object              # @sdk_output
    .globl	sdk_output
sdk_output:
    .asciz	"-o"
    .size	sdk_output, 3

    .type	sdk_mips,@object                # @sdk_mips
    .globl	sdk_mips
sdk_mips:
    .asciz	"-mabi=64"
    .size	sdk_mips, 9

    .type	sdk_power,@object               # @sdk_power
    .globl	sdk_power
sdk_power:
    .asciz	"-mabi=elfv2"
    .size	sdk_power, 12

    .type	sdk_thumb,@object               # @sdk_thumb
    .globl	sdk_thumb
sdk_thumb:
    .asciz	"-mthumb"
    .size	sdk_thumb, 8

    .type	sdk_sysroot,@object             # @sdk_sysroot
    .globl	sdk_sysroot
sdk_sysroot:
    .asciz	"--sysroot="
    .size	sdk_sysroot, 11

    .type	sdk_link_command,@object        # @sdk_link_command
    .globl	sdk_link_command
sdk_link_command:
    .asciz	"llvm-link"
    .size	sdk_link_command, 10

    .type	sdk_link_flags,@object          # @sdk_link_flags
    .globl	sdk_link_flags
sdk_link_flags:
    .asciz	"-S\000--internalize\000-\000"
    .size	sdk_link_flags, 20

    .type	sdk_stdio,@object               # @sdk_stdio
    .globl	sdk_stdio
sdk_stdio:
    .asciz	"-"
    .size	sdk_stdio, 2

    .type	sdk_read,@object                # @sdk_read
    .globl	sdk_read
sdk_read:
    .asciz	"r"
    .size	sdk_read, 2

    .type	sdk_write,@object               # @sdk_write
    .globl	sdk_write
sdk_write:
    .asciz	"wb"
    .size	sdk_write, 3

    .type	sdk_quiet,@object               # @sdk_quiet
    .globl	sdk_quiet
sdk_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	sdk_quiet, 24

    .type	sdk_null,@object                # @sdk_null
    .globl	sdk_null
sdk_null:
    .asciz	"/dev/null"
    .size	sdk_null, 10

    .type	sdk_external,@object            # @sdk_external
    .globl	sdk_external
sdk_external:
    .asciz	" external "
    .size	sdk_external, 11

    .type	sdk_declare,@object             # @sdk_declare
    .globl	sdk_declare
sdk_declare:
    .asciz	"declare "
    .size	sdk_declare, 9

    .type	sdk_symbol_end,@object          # @sdk_symbol_end
    .globl	sdk_symbol_end
sdk_symbol_end:
    .asciz	" ()=,"
    .size	sdk_symbol_end, 6

    .section	".note.GNU-stack","",@progbits
