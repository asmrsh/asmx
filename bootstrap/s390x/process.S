    .file	"<stdin>"
    .text
    .globl	asmx_host_replace               # -- Begin function asmx_host_replace
    .p2align	1
    .type	asmx_host_replace,@function
asmx_host_replace:                      # @asmx_host_replace
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r3
    lgr	%r12, %r2
    lgr	%r2, %r4
    brasl	%r14, fileno@PLT
    lghi	%r3, 0
    brasl	%r14, dup2@PLT
    cije	%r2, -1, .LBB0_2
# %bb.1:                                # %next.14
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, execvp@PLT
.LBB0_2:                                # %bb.error
    lghi	%r2, 1
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end0:
    .size	asmx_host_replace, .Lfunc_end0-asmx_host_replace
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_process               # -- Begin function asmx_host_process
    .p2align	1
    .type	asmx_host_process,@function
asmx_host_process:                      # @asmx_host_process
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
    lghi	%r2, 1
    lgr	%r10, %r5
    lgr	%r9, %r4
    lgr	%r12, %r3
    brasl	%r14, htonl@PLT
    chi	%r2, 1
    ipm	%r8
    brasl	%r14, fork@PLT
    lgr	%r11, %r2
    cije	%r11, -1, .LBB1_13
# %bb.1:                                # %entry
    cijlh	%r11, 0, .LBB1_10
# %bb.2:                                # %bb.redirect_input
    cgije	%r9, 0, .LBB1_4
# %bb.3:                                # %next.72
    lgr	%r2, %r9
    brasl	%r14, fileno@PLT
    lghi	%r3, 0
    brasl	%r14, dup2@PLT
    cije	%r2, -1, .LBB1_9
.LBB1_4:                                # %bb.redirect_output
    cgije	%r10, 0, .LBB1_6
# %bb.5:                                # %next.85
    lgr	%r2, %r10
    brasl	%r14, fileno@PLT
    lghi	%r3, 1
    brasl	%r14, dup2@PLT
    cije	%r2, -1, .LBB1_9
.LBB1_6:                                # %bb.redirect_errors
    cgije	%r6, 0, .LBB1_8
# %bb.7:                                # %next.98
    lgr	%r2, %r6
    brasl	%r14, fileno@PLT
    lghi	%r3, 2
    brasl	%r14, dup2@PLT
    cije	%r2, -1, .LBB1_9
.LBB1_8:                                # %bb.execute
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, execvp@PLT
.LBB1_9:                                # %bb.child_error
    lghi	%r2, 1
    brasl	%r14, _exit@PLT
    j	.LBB1_13
.LBB1_10:                               # %bb.wait.preheader
    lg	%r13, 320(%r15)
    afi	%r8, -268435456
    risbg	%r12, %r8, 63, 191, 33
    lgfr	%r10, %r11
.LBB1_11:                               # %bb.wait
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r4, 0
    lgr	%r2, %r10
    lgr	%r3, %r13
    brasl	%r14, waitpid@PLT
    crje	%r2, %r11, .LBB1_14
# %bb.12:                               # %next.48
                                        #   in Loop: Header=BB1_11 Depth=1
    brasl	%r14, __errno_location@PLT
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r5, %r12
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 4, .LBB1_11
.LBB1_13:                               # %common.ret
    lghi	%r2, -1
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.LBB1_14:                               # %bb.result
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r13
    lgr	%r5, %r12
    lmg	%r8, %r15, 224(%r15)
    jg	asmx_elf_word@PLT
.Lfunc_end1:
    .size	asmx_host_process, .Lfunc_end1-asmx_host_process
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
