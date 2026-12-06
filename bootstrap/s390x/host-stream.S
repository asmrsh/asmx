    .file	"<stdin>"
    .text
    .globl	stream_open                     # -- Begin function stream_open
    .p2align	1
    .type	stream_open,@function
stream_open:                            # @stream_open
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r2
    lghi	%r2, 4120
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB0_2
# %bb.1:                                # %next.4
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    stc	%r13, 0(%r2)
    srl	%r13, 24
    stc	%r13, 3(%r2)
    stc	%r1, 2(%r2)
    stc	%r0, 1(%r2)
.LBB0_2:                                # %common.ret
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end0:
    .size	stream_open, .Lfunc_end0-stream_open
    .cfi_endproc
                                        # -- End function
    .globl	stream_own                      # -- Begin function stream_own
    .p2align	1
    .type	stream_own,@function
stream_own:                             # @stream_own
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r13, %r2
    brasl	%r14, asmx_linux_errno@PLT
    chi	%r2, 0
    lghi	%r2, 0
    je	.LBB1_2
# %bb.1:                                # %common.ret
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB1_2:                                # %next.16
    lghi	%r2, 4120
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB1_4
# %bb.3:                                # %stream_open.exit
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    stc	%r13, 0(%r2)
    srl	%r13, 24
    stc	%r13, 3(%r2)
    stc	%r1, 2(%r2)
    stc	%r0, 1(%r2)
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB1_4:                                # %next.21
    mvghi	168(%r15), 0
    mvghi	160(%r15), 0
    lghi	%r2, 2
    lghi	%r4, 0
    lghi	%r5, 0
    lghi	%r6, 0
    lgr	%r3, %r13
    brasl	%r14, asmx_linux_call@PLT
    lghi	%r2, 0
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end1:
    .size	stream_own, .Lfunc_end1-stream_own
    .cfi_endproc
                                        # -- End function
    .globl	fdopen                          # -- Begin function fdopen
    .p2align	1
    .type	fdopen,@function
fdopen:                                 # @fdopen
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r2
    lghi	%r2, 4120
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB2_2
# %bb.1:                                # %next.4.i
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    stc	%r13, 0(%r2)
    srl	%r13, 24
    stc	%r13, 3(%r2)
    stc	%r1, 2(%r2)
    stc	%r0, 1(%r2)
.LBB2_2:                                # %stream_open.exit
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end2:
    .size	fdopen, .Lfunc_end2-fdopen
    .cfi_endproc
                                        # -- End function
    .globl	fopen                           # -- Begin function fopen
    .p2align	1
    .type	fopen,@function
fopen:                                  # @fopen
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    cli	0(%r3), 119
    lgr	%r13, %r2
    lgfi	%r12, 524865
    je	.LBB3_2
# %bb.1:                                # %entry
    llilh	%r12, 8
.LBB3_2:                                # %entry
    lghi	%r6, 438
.LBB3_3:                                # %bb.again
                                        # =>This Inner Loop Header: Depth=1
    mvghi	168(%r15), 0
    lghi	%r2, 6
    lghi	%r3, -100
    mvghi	160(%r15), 0
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB3_3
# %bb.4:                                # %next.62
    lgr	%r13, %r2
    brasl	%r14, asmx_linux_errno@PLT
    chi	%r2, 0
    lghi	%r2, 0
    je	.LBB3_6
# %bb.5:                                # %stream_own.exit
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB3_6:                                # %next.16.i
    lghi	%r2, 4120
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB3_8
# %bb.7:                                # %stream_open.exit.i
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    stc	%r13, 0(%r2)
    srl	%r13, 24
    stc	%r13, 3(%r2)
    stc	%r1, 2(%r2)
    stc	%r0, 1(%r2)
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB3_8:                                # %next.21.i
    mvghi	168(%r15), 0
    mvghi	160(%r15), 0
    lghi	%r2, 2
    lghi	%r4, 0
    lghi	%r5, 0
    lghi	%r6, 0
    lgr	%r3, %r13
    brasl	%r14, asmx_linux_call@PLT
    lghi	%r2, 0
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end3:
    .size	fopen, .Lfunc_end3-fopen
    .cfi_endproc
                                        # -- End function
    .globl	tmpfile                         # -- Begin function tmpfile
    .p2align	1
    .type	tmpfile,@function
tmpfile:                                # @tmpfile
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    mvghi	168(%r15), 0
    mvghi	160(%r15), 0
    lgrl	%r3, stream_temp_name@GOT
    lghi	%r2, 15
    lghi	%r4, 1
    lghi	%r5, 0
    lghi	%r6, 0
    lghi	%r12, 0
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r13, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cijlh	%r2, 0, .LBB4_4
# %bb.1:                                # %next.16.i
    lghi	%r2, 4120
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB4_3
# %bb.2:                                # %stream_open.exit.i
    lgr	%r12, %r2
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    stc	%r13, 0(%r2)
    srl	%r13, 24
    stc	%r13, 3(%r2)
    stc	%r1, 2(%r2)
    stc	%r0, 1(%r2)
    j	.LBB4_4
.LBB4_3:                                # %next.21.i
    mvghi	168(%r15), 0
    mvghi	160(%r15), 0
    lghi	%r2, 2
    lghi	%r4, 0
    lghi	%r5, 0
    lgr	%r3, %r13
    brasl	%r14, asmx_linux_call@PLT
.LBB4_4:                                # %stream_own.exit
    lgr	%r2, %r12
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end4:
    .size	tmpfile, .Lfunc_end4-tmpfile
    .cfi_endproc
                                        # -- End function
    .globl	fileno                          # -- Begin function fileno
    .p2align	1
    .type	fileno,@function
fileno:                                 # @fileno
# %bb.0:                                # %entry
    lrv	%r0, 0(%r2)
    lgfr	%r2, %r0
    br	%r14
.Lfunc_end5:
    .size	fileno, .Lfunc_end5-fileno
                                        # -- End function
    .globl	ferror                          # -- Begin function ferror
    .p2align	1
    .type	ferror,@function
ferror:                                 # @ferror
# %bb.0:                                # %entry
    lrv	%r0, 4(%r2)
    lgfr	%r2, %r0
    br	%r14
.Lfunc_end6:
    .size	ferror, .Lfunc_end6-ferror
                                        # -- End function
    .globl	fclose                          # -- Begin function fclose
    .p2align	1
    .type	fclose,@function
fclose:                                 # @fclose
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r13, %r2
    lrv	%r0, 0(%r2)
    llgfr	%r3, %r0
    mvghi	168(%r15), 0
    lghi	%r2, 2
    lghi	%r4, 0
    lghi	%r5, 0
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    brasl	%r14, asmx_linux_errno@PLT
    lgr	%r12, %r2
    lgr	%r2, %r13
    brasl	%r14, free@PLT
    chi	%r12, 0
    ipm	%r0
    afi	%r0, 1879048192
    sllg	%r0, %r0, 32
    srag	%r2, %r0, 63
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end7:
    .size	fclose, .Lfunc_end7-fclose
    .cfi_endproc
                                        # -- End function
    .globl	fflush                          # -- Begin function fflush
    .p2align	1
    .type	fflush,@function
fflush:                                 # @fflush
# %bb.0:                                # %entry
    lghi	%r2, 0
    br	%r14
.Lfunc_end8:
    .size	fflush, .Lfunc_end8-fflush
                                        # -- End function
    .globl	fseek                           # -- Begin function fseek
    .p2align	1
    .type	fseek,@function
fseek:                                  # @fseek
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r13, %r2
    lrv	%r1, 0(%r2)
    lgr	%r0, %r3
    llgfr	%r5, %r4
    llgfr	%r3, %r1
    cijlh	%r4, 1, .LBB9_2
# %bb.1:                                # %next.124
    lrvg	%r1, 8(%r13)
    lrvg	%r2, 16(%r13)
    agr	%r1, %r0
    sgr	%r1, %r2
    lgr	%r0, %r1
.LBB9_2:                                # %bb.seek
    mvghi	168(%r15), 0
    lghi	%r2, 3
    lghi	%r6, 0
    mvghi	160(%r15), 0
    lgr	%r4, %r0
    brasl	%r14, asmx_linux_call@PLT
    brasl	%r14, asmx_linux_errno@PLT
    lhi	%r0, -1
    cijlh	%r2, 0, .LBB9_4
# %bb.3:                                # %next.150
    mvghi	8(%r13), 0
    mvghi	16(%r13), 0
    lhi	%r0, 0
.LBB9_4:                                # %common.ret
    lgfr	%r2, %r0
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end9:
    .size	fseek, .Lfunc_end9-fseek
    .cfi_endproc
                                        # -- End function
    .globl	ftell                           # -- Begin function ftell
    .p2align	1
    .type	ftell,@function
ftell:                                  # @ftell
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r13, %r2
    lrv	%r0, 0(%r2)
    llgfr	%r3, %r0
    mvghi	168(%r15), 0
    lghi	%r2, 3
    lghi	%r4, 0
    lghi	%r5, 1
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r12, %r2
    brasl	%r14, asmx_linux_errno@PLT
    chi	%r2, 0
    lghi	%r2, -1
    je	.LBB10_2
# %bb.1:                                # %common.ret
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB10_2:                               # %next.173
    lrvg	%r2, 8(%r13)
    lrvg	%r0, 16(%r13)
    agr	%r2, %r12
    sgr	%r2, %r0
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end10:
    .size	ftell, .Lfunc_end10-ftell
    .cfi_endproc
                                        # -- End function
    .globl	stream_refill                   # -- Begin function stream_refill
    .p2align	1
    .type	stream_refill,@function
stream_refill:                          # @stream_refill
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r13, %r2
    lrv	%r0, 0(%r2)
    llgfr	%r12, %r0
    lghi	%r6, 0
.LBB11_1:                               # %bb.retry
                                        # =>This Inner Loop Header: Depth=1
    mvghi	168(%r15), 0
    la	%r4, 24(%r13)
    lghi	%r2, 0
    lghi	%r5, 4096
    mvghi	160(%r15), 0
    lgr	%r3, %r12
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB11_1
# %bb.2:                                # %next.205
    lgr	%r12, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cije	%r2, 0, .LBB11_4
# %bb.3:                                # %bb.failed
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    stc	%r2, 4(%r13)
    srl	%r2, 24
    stc	%r2, 7(%r13)
    stc	%r1, 6(%r13)
    stc	%r0, 5(%r13)
    lghi	%r2, 0
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB11_4:                               # %next.210
    mvghi	8(%r13), 0
    lgr	%r2, %r12
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r12, 32
    srlg	%r4, %r12, 40
    srlg	%r5, %r12, 48
    srlg	%r14, %r12, 56
    stc	%r2, 16(%r13)
    srl	%r12, 24
    stc	%r14, 23(%r13)
    stc	%r5, 22(%r13)
    stc	%r4, 21(%r13)
    stc	%r3, 20(%r13)
    stc	%r12, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end11:
    .size	stream_refill, .Lfunc_end11-stream_refill
    .cfi_endproc
                                        # -- End function
    .globl	stream_next                     # -- Begin function stream_next
    .p2align	1
    .type	stream_next,@function
stream_next:                            # @stream_next
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r13, %r2
    lrvg	%r1, 8(%r2)
    lrvg	%r0, 16(%r2)
    clgrjhe	%r1, %r0, .LBB12_3
# %bb.1:                                # %entry.bb.read_crit_edge
    la	%r11, 24(%r13)
.LBB12_2:                               # %bb.read
    la	%r0, 1(%r1)
    llgc	%r2, 0(%r1,%r11)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 8(%r13)
    srl	%r0, 24
    stc	%r12, 15(%r13)
    stc	%r14, 14(%r13)
    stc	%r5, 13(%r13)
    stc	%r4, 12(%r13)
    stc	%r0, 11(%r13)
    stc	%r3, 10(%r13)
    stc	%r1, 9(%r13)
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB12_3:                               # %next.231
    lrv	%r0, 0(%r13)
    llgfr	%r12, %r0
    la	%r11, 24(%r13)
    lghi	%r6, 0
.LBB12_4:                               # %bb.retry.i
                                        # =>This Inner Loop Header: Depth=1
    mvghi	168(%r15), 0
    la	%r4, 24(%r13)
    lghi	%r2, 0
    lghi	%r5, 4096
    mvghi	160(%r15), 0
    lgr	%r3, %r12
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB12_4
# %bb.5:                                # %next.205.i
    lgr	%r12, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cije	%r2, 0, .LBB12_8
# %bb.6:                                # %stream_refill.exit.thread
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    stc	%r2, 4(%r13)
    srl	%r2, 24
    stc	%r2, 7(%r13)
    stc	%r1, 6(%r13)
    stc	%r0, 5(%r13)
.LBB12_7:
    lghi	%r2, -1
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB12_8:                               # %stream_refill.exit
    mvghi	8(%r13), 0
    lr	%r0, %r12
    srl	%r0, 8
    lr	%r1, %r12
    srl	%r1, 16
    srlg	%r2, %r12, 32
    srlg	%r3, %r12, 40
    srlg	%r4, %r12, 48
    srlg	%r5, %r12, 56
    stc	%r12, 16(%r13)
    lr	%r14, %r12
    srl	%r14, 24
    stc	%r5, 23(%r13)
    stc	%r4, 22(%r13)
    stc	%r3, 21(%r13)
    stc	%r2, 20(%r13)
    stc	%r14, 19(%r13)
    stc	%r1, 18(%r13)
    stc	%r0, 17(%r13)
    lghi	%r1, 0
    cgijlh	%r12, 0, .LBB12_2
    j	.LBB12_7
.Lfunc_end12:
    .size	stream_next, .Lfunc_end12-stream_next
    .cfi_endproc
                                        # -- End function
    .globl	stream_items                    # -- Begin function stream_items
    .p2align	1
    .type	stream_items,@function
stream_items:                           # @stream_items
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    cgijlh	%r3, 1, .LBB13_2
# %bb.1:
    lgr	%r0, %r2
    j	.LBB13_3
.LBB13_2:                               # %next.255
    lghi	%r0, 0
    clgrjhe	%r2, %r3, .LBB13_4
.LBB13_3:                               # %common.ret
    lgr	%r2, %r0
    lmg	%r13, %r15, 104(%r15)
    br	%r14
.LBB13_4:                               # %bb.grow.preheader
    srlg	%r0, %r2, 1
    lghi	%r1, 1
    clgrjh	%r3, %r0, .LBB13_13
.LBB13_5:                               # %next.268
                                        # =>This Inner Loop Header: Depth=1
    sllg	%r4, %r3, 1
    clgrjh	%r4, %r0, .LBB13_9
# %bb.6:                                # %next.268.1
                                        #   in Loop: Header=BB13_5 Depth=1
    sllg	%r4, %r3, 2
    clgrjh	%r4, %r0, .LBB13_10
# %bb.7:                                # %next.268.2
                                        #   in Loop: Header=BB13_5 Depth=1
    sllg	%r4, %r3, 3
    clgrjh	%r4, %r0, .LBB13_11
# %bb.8:                                # %next.268.3
                                        #   in Loop: Header=BB13_5 Depth=1
    sllg	%r3, %r3, 4
    sllg	%r1, %r1, 4
    clgrjle	%r3, %r0, .LBB13_5
    j	.LBB13_13
.LBB13_9:                               # %bb.step.preheader.loopexit.split.loop.exit25
    sllg	%r1, %r1, 1
    j	.LBB13_12
.LBB13_10:                              # %bb.step.preheader.loopexit.split.loop.exit22
    sllg	%r1, %r1, 2
    j	.LBB13_12
.LBB13_11:                              # %bb.step.preheader.loopexit.split.loop.exit19
    sllg	%r1, %r1, 3
.LBB13_12:                              # %bb.step.preheader
    lgr	%r3, %r4
.LBB13_13:                              # %bb.step.preheader
    lghi	%r0, 0
    j	.LBB13_15
.LBB13_14:                              # %bb.step.3
                                        #   in Loop: Header=BB13_15 Depth=1
    ogr	%r0, %r4
    sgr	%r2, %r13
    srlg	%r1, %r1, 4
    srlg	%r3, %r3, 4
    cgije	%r1, 0, .LBB13_3
.LBB13_15:                              # %bb.step
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r4, 0
    clgrjl	%r2, %r3, .LBB13_17
# %bb.16:                               # %bb.step
                                        #   in Loop: Header=BB13_15 Depth=1
    lgr	%r4, %r1
.LBB13_17:                              # %bb.step
                                        #   in Loop: Header=BB13_15 Depth=1
    ogr	%r0, %r4
    srlg	%r4, %r1, 1
    cgije	%r4, 0, .LBB13_3
# %bb.18:                               # %bb.step.1
                                        #   in Loop: Header=BB13_15 Depth=1
    lghi	%r14, 0
    lghi	%r13, 0
    clgrjl	%r2, %r3, .LBB13_20
# %bb.19:                               # %bb.step.1
                                        #   in Loop: Header=BB13_15 Depth=1
    lgr	%r13, %r3
.LBB13_20:                              # %bb.step.1
                                        #   in Loop: Header=BB13_15 Depth=1
    srlg	%r5, %r3, 1
    sgr	%r2, %r13
    clgrjl	%r2, %r5, .LBB13_22
# %bb.21:                               # %bb.step.1
                                        #   in Loop: Header=BB13_15 Depth=1
    lgr	%r14, %r4
.LBB13_22:                              # %bb.step.1
                                        #   in Loop: Header=BB13_15 Depth=1
    ogr	%r0, %r14
    srlg	%r14, %r1, 2
    cgije	%r14, 0, .LBB13_3
# %bb.23:                               # %bb.step.2
                                        #   in Loop: Header=BB13_15 Depth=1
    lghi	%r4, 0
    lghi	%r13, 0
    clgrjl	%r2, %r5, .LBB13_25
# %bb.24:                               # %bb.step.2
                                        #   in Loop: Header=BB13_15 Depth=1
    lgr	%r13, %r5
.LBB13_25:                              # %bb.step.2
                                        #   in Loop: Header=BB13_15 Depth=1
    srlg	%r5, %r3, 2
    sgr	%r2, %r13
    clgrjl	%r2, %r5, .LBB13_27
# %bb.26:                               # %bb.step.2
                                        #   in Loop: Header=BB13_15 Depth=1
    lgr	%r4, %r14
.LBB13_27:                              # %bb.step.2
                                        #   in Loop: Header=BB13_15 Depth=1
    ogr	%r4, %r0
    srlg	%r14, %r1, 3
    cgije	%r14, 0, .LBB13_32
# %bb.28:                               # %bb.step.3
                                        #   in Loop: Header=BB13_15 Depth=1
    lghi	%r0, 0
    lghi	%r13, 0
    clgrjl	%r2, %r5, .LBB13_30
# %bb.29:                               # %bb.step.3
                                        #   in Loop: Header=BB13_15 Depth=1
    lgr	%r13, %r5
.LBB13_30:                              # %bb.step.3
                                        #   in Loop: Header=BB13_15 Depth=1
    srlg	%r5, %r3, 3
    sgr	%r2, %r13
    lghi	%r13, 0
    clgrjl	%r2, %r5, .LBB13_14
# %bb.31:                               # %bb.step.3
                                        #   in Loop: Header=BB13_15 Depth=1
    lgr	%r0, %r14
    lgr	%r13, %r5
    j	.LBB13_14
.LBB13_32:
    lgr	%r0, %r4
    j	.LBB13_3
.Lfunc_end13:
    .size	stream_items, .Lfunc_end13-stream_items
                                        # -- End function
    .globl	fread                           # -- Begin function fread
    .p2align	1
    .type	fread,@function
fread:                                  # @fread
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
    lgr	%r11, %r5
    lgr	%r12, %r4
    lgr	%r13, %r3
    lgr	%r10, %r2
    lgr	%r2, %r3
    lgr	%r3, %r4
    brasl	%r14, asmx_size_product@PLT
    cgije	%r2, 0, .LBB14_10
# %bb.1:                                # %bb.next.preheader
    lgr	%r9, %r2
    lb	%r1, 15(%r11)
    lb	%r0, 14(%r11)
    lb	%r2, 13(%r11)
    lb	%r3, 12(%r11)
    lb	%r4, 11(%r11)
    lb	%r5, 10(%r11)
    lb	%r14, 9(%r11)
    lb	%r6, 8(%r11)
    lghi	%r7, 0
    j	.LBB14_3
.LBB14_2:                               # %bb.copy
                                        #   in Loop: Header=BB14_3 Depth=1
    la	%r3, 24(%r11)
    agr	%r3, %r6
    lgr	%r2, %r7
    agr	%r2, %r10
    lgr	%r4, %r8
    brasl	%r14, memcpy@PLT
    la	%r6, 0(%r6,%r8)
    srlg	%r14, %r6, 8
    srlg	%r5, %r6, 16
    srlg	%r4, %r6, 24
    srlg	%r3, %r6, 32
    srlg	%r2, %r6, 40
    srlg	%r0, %r6, 48
    srlg	%r1, %r6, 56
    stc	%r6, 8(%r11)
    stc	%r1, 15(%r11)
    stc	%r0, 14(%r11)
    stc	%r2, 13(%r11)
    stc	%r3, 12(%r11)
    stc	%r4, 11(%r11)
    stc	%r5, 10(%r11)
    la	%r7, 0(%r7,%r8)
    stc	%r14, 9(%r11)
    clgrjhe	%r7, %r9, .LBB14_20
.LBB14_3:                               # %bb.next
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB14_5 Depth 2
    llgcr	%r8, %r6
    rosbg	%r8, %r14, 48, 55, 8
    rosbg	%r8, %r5, 40, 47, 16
    rosbg	%r8, %r4, 32, 39, 24
    risbg	%r3, %r3, 24, 159, 32
    lr	%r3, %r8
    rosbg	%r3, %r2, 16, 23, 40
    lrvg	%r8, 16(%r11)
    sllg	%r6, %r1, 56
    rosbg	%r6, %r0, 8, 15, 48
    ogr	%r6, %r3
    clgrjl	%r6, %r8, .LBB14_8
# %bb.4:                                # %next.313
                                        #   in Loop: Header=BB14_3 Depth=1
    lrv	%r0, 0(%r11)
    llgfr	%r8, %r0
.LBB14_5:                               # %bb.retry.i
                                        #   Parent Loop BB14_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    la	%r4, 24(%r11)
    lghi	%r2, 0
    lghi	%r5, 4096
    lghi	%r6, 0
    mvghi	160(%r15), 0
    lgr	%r3, %r8
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB14_5
# %bb.6:                                # %next.205.i
                                        #   in Loop: Header=BB14_3 Depth=1
    lgr	%r8, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cijlh	%r2, 0, .LBB14_11
# %bb.7:                                # %stream_refill.exit
                                        #   in Loop: Header=BB14_3 Depth=1
    mvghi	8(%r11), 0
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r1, %r8
    srl	%r1, 16
    srlg	%r2, %r8, 32
    srlg	%r3, %r8, 40
    srlg	%r4, %r8, 48
    srlg	%r5, %r8, 56
    stc	%r8, 16(%r11)
    lr	%r14, %r8
    srl	%r14, 24
    stc	%r5, 23(%r11)
    stc	%r4, 22(%r11)
    stc	%r3, 21(%r11)
    stc	%r2, 20(%r11)
    stc	%r14, 19(%r11)
    stc	%r1, 18(%r11)
    stc	%r0, 17(%r11)
    cgije	%r8, 0, .LBB14_12
.LBB14_8:                               # %bb.copy
                                        #   in Loop: Header=BB14_3 Depth=1
    lgr	%r0, %r9
    sgr	%r0, %r7
    sgr	%r8, %r6
    clgrjl	%r8, %r0, .LBB14_2
# %bb.9:                                # %bb.copy
                                        #   in Loop: Header=BB14_3 Depth=1
    lgr	%r8, %r0
    j	.LBB14_2
.LBB14_10:
    lghi	%r12, 0
    j	.LBB14_20
.LBB14_11:                              # %stream_refill.exit.thread
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    stc	%r2, 4(%r11)
    srl	%r2, 24
    stc	%r2, 7(%r11)
    stc	%r1, 6(%r11)
    stc	%r0, 5(%r11)
.LBB14_12:                              # %bb.partial
    cgije	%r13, 1, .LBB14_19
# %bb.13:                               # %next.255.i
    lghi	%r12, 0
    clgrjl	%r7, %r13, .LBB14_20
# %bb.14:                               # %bb.grow.preheader.i
    srlg	%r1, %r7, 1
    lghi	%r0, 1
    clgrjl	%r1, %r13, .LBB14_25
.LBB14_15:                              # %next.268.i
                                        # =>This Inner Loop Header: Depth=1
    sllg	%r2, %r13, 1
    clgrjh	%r2, %r1, .LBB14_21
# %bb.16:                               # %next.268.i.1
                                        #   in Loop: Header=BB14_15 Depth=1
    sllg	%r2, %r13, 2
    clgrjh	%r2, %r1, .LBB14_22
# %bb.17:                               # %next.268.i.2
                                        #   in Loop: Header=BB14_15 Depth=1
    sllg	%r2, %r13, 3
    clgrjh	%r2, %r1, .LBB14_23
# %bb.18:                               # %next.268.i.3
                                        #   in Loop: Header=BB14_15 Depth=1
    sllg	%r13, %r13, 4
    sllg	%r0, %r0, 4
    clgrjle	%r13, %r1, .LBB14_15
    j	.LBB14_25
.LBB14_19:
    lgr	%r12, %r7
.LBB14_20:                              # %common.ret
    lgr	%r2, %r12
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB14_21:                              # %bb.step.i.preheader.loopexit.split.loop.exit58
    sllg	%r0, %r0, 1
    j	.LBB14_24
.LBB14_22:                              # %bb.step.i.preheader.loopexit.split.loop.exit55
    sllg	%r0, %r0, 2
    j	.LBB14_24
.LBB14_23:                              # %bb.step.i.preheader.loopexit.split.loop.exit52
    sllg	%r0, %r0, 3
.LBB14_24:                              # %bb.step.i.preheader
    lgr	%r13, %r2
.LBB14_25:                              # %bb.step.i.preheader
    lghi	%r12, 0
    j	.LBB14_27
.LBB14_26:                              # %bb.step.i.3
                                        #   in Loop: Header=BB14_27 Depth=1
    ogr	%r12, %r1
    sgr	%r7, %r4
    srlg	%r0, %r0, 4
    srlg	%r13, %r13, 4
    cgije	%r0, 0, .LBB14_20
.LBB14_27:                              # %bb.step.i
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r1, 0
    clgrjl	%r7, %r13, .LBB14_29
# %bb.28:                               # %bb.step.i
                                        #   in Loop: Header=BB14_27 Depth=1
    lgr	%r1, %r0
.LBB14_29:                              # %bb.step.i
                                        #   in Loop: Header=BB14_27 Depth=1
    ogr	%r12, %r1
    srlg	%r1, %r0, 1
    cgije	%r1, 0, .LBB14_20
# %bb.30:                               # %bb.step.i.1
                                        #   in Loop: Header=BB14_27 Depth=1
    lghi	%r3, 0
    lghi	%r4, 0
    clgrjl	%r7, %r13, .LBB14_32
# %bb.31:                               # %bb.step.i.1
                                        #   in Loop: Header=BB14_27 Depth=1
    lgr	%r4, %r13
.LBB14_32:                              # %bb.step.i.1
                                        #   in Loop: Header=BB14_27 Depth=1
    srlg	%r2, %r13, 1
    sgr	%r7, %r4
    clgrjl	%r7, %r2, .LBB14_34
# %bb.33:                               # %bb.step.i.1
                                        #   in Loop: Header=BB14_27 Depth=1
    lgr	%r3, %r1
.LBB14_34:                              # %bb.step.i.1
                                        #   in Loop: Header=BB14_27 Depth=1
    ogr	%r12, %r3
    srlg	%r3, %r0, 2
    cgije	%r3, 0, .LBB14_20
# %bb.35:                               # %bb.step.i.2
                                        #   in Loop: Header=BB14_27 Depth=1
    lghi	%r1, 0
    lghi	%r4, 0
    clgrjl	%r7, %r2, .LBB14_37
# %bb.36:                               # %bb.step.i.2
                                        #   in Loop: Header=BB14_27 Depth=1
    lgr	%r4, %r2
.LBB14_37:                              # %bb.step.i.2
                                        #   in Loop: Header=BB14_27 Depth=1
    srlg	%r2, %r13, 2
    sgr	%r7, %r4
    clgrjl	%r7, %r2, .LBB14_39
# %bb.38:                               # %bb.step.i.2
                                        #   in Loop: Header=BB14_27 Depth=1
    lgr	%r1, %r3
.LBB14_39:                              # %bb.step.i.2
                                        #   in Loop: Header=BB14_27 Depth=1
    ogr	%r1, %r12
    srlg	%r3, %r0, 3
    cgije	%r3, 0, .LBB14_44
# %bb.40:                               # %bb.step.i.3
                                        #   in Loop: Header=BB14_27 Depth=1
    lghi	%r12, 0
    lghi	%r4, 0
    clgrjl	%r7, %r2, .LBB14_42
# %bb.41:                               # %bb.step.i.3
                                        #   in Loop: Header=BB14_27 Depth=1
    lgr	%r4, %r2
.LBB14_42:                              # %bb.step.i.3
                                        #   in Loop: Header=BB14_27 Depth=1
    srlg	%r2, %r13, 3
    sgr	%r7, %r4
    lghi	%r4, 0
    clgrjl	%r7, %r2, .LBB14_26
# %bb.43:                               # %bb.step.i.3
                                        #   in Loop: Header=BB14_27 Depth=1
    lgr	%r12, %r3
    lgr	%r4, %r2
    j	.LBB14_26
.LBB14_44:
    lgr	%r12, %r1
    j	.LBB14_20
.Lfunc_end14:
    .size	fread, .Lfunc_end14-fread
    .cfi_endproc
                                        # -- End function
    .globl	stream_write                    # -- Begin function stream_write
    .p2align	1
    .type	stream_write,@function
stream_write:                           # @stream_write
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    cgije	%r4, 0, .LBB15_8
# %bb.1:                                # %bb.next.outer.split.preheader
    lgr	%r12, %r4
    lgr	%r11, %r3
    llgfr	%r10, %r2
    lghi	%r13, 0
    lgr	%r9, %r4
    lghi	%r6, 0
.LBB15_2:                               # %bb.next.outer.split
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB15_3 Depth 2
    lgr	%r8, %r13
    agr	%r8, %r11
.LBB15_3:                               # %bb.next
                                        #   Parent Loop BB15_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    lghi	%r2, 1
    mvghi	160(%r15), 0
    lgr	%r3, %r10
    lgr	%r4, %r8
    lgr	%r5, %r9
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB15_3
# %bb.4:                                # %next.396
                                        #   in Loop: Header=BB15_2 Depth=1
    lgr	%r9, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cgije	%r9, 0, .LBB15_9
# %bb.5:                                # %next.396
                                        #   in Loop: Header=BB15_2 Depth=1
    cijlh	%r2, 0, .LBB15_9
# %bb.6:                                # %bb.next.outer
                                        #   in Loop: Header=BB15_2 Depth=1
    agr	%r13, %r9
    lgr	%r9, %r12
    sgr	%r9, %r13
    jne	.LBB15_2
# %bb.7:
    lgr	%r13, %r12
    j	.LBB15_9
.LBB15_8:
    lghi	%r13, 0
.LBB15_9:                               # %bb.done
    lgr	%r2, %r13
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end15:
    .size	stream_write, .Lfunc_end15-stream_write
    .cfi_endproc
                                        # -- End function
    .globl	fwrite                          # -- Begin function fwrite
    .p2align	1
    .type	fwrite,@function
fwrite:                                 # @fwrite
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
    lgr	%r11, %r5
    lgr	%r13, %r4
    lgr	%r12, %r3
    lgr	%r10, %r2
    lgr	%r2, %r3
    lgr	%r3, %r4
    brasl	%r14, asmx_size_product@PLT
    cgije	%r2, 0, .LBB16_7
# %bb.1:                                # %next.419
    lgr	%r9, %r2
    stg	%r12, 184(%r15)                 # 8-byte Spill
    stg	%r11, 176(%r15)                 # 8-byte Spill
    lrv	%r0, 0(%r11)
    llgfr	%r8, %r0
    lghi	%r12, 0
    lgr	%r7, %r2
    lghi	%r6, 0
.LBB16_2:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB16_3 Depth 2
    lgr	%r11, %r12
    agr	%r11, %r10
.LBB16_3:                               # %bb.next.i
                                        #   Parent Loop BB16_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    lghi	%r2, 1
    mvghi	160(%r15), 0
    lgr	%r3, %r8
    lgr	%r4, %r11
    lgr	%r5, %r7
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB16_3
# %bb.4:                                # %next.396.i
                                        #   in Loop: Header=BB16_2 Depth=1
    lgr	%r11, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cgije	%r11, 0, .LBB16_8
# %bb.5:                                # %next.396.i
                                        #   in Loop: Header=BB16_2 Depth=1
    cijlh	%r2, 0, .LBB16_8
# %bb.6:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB16_2 Depth=1
    agr	%r12, %r11
    lgr	%r7, %r9
    sgr	%r7, %r12
    jne	.LBB16_2
    j	.LBB16_17
.LBB16_7:
    lghi	%r13, 0
    j	.LBB16_17
.LBB16_8:                               # %stream_write.exit
    cgrje	%r12, %r9, .LBB16_17
# %bb.9:                                # %bb.partial
    llilh	%r0, 256
    lg	%r5, 184(%r15)                  # 8-byte Reload
    lg	%r1, 176(%r15)                  # 8-byte Reload
    st	%r0, 4(%r1)
    cgije	%r5, 1, .LBB16_16
# %bb.10:                               # %next.255.i
    lghi	%r13, 0
    clgrjl	%r12, %r5, .LBB16_17
# %bb.11:                               # %bb.grow.preheader.i
    srlg	%r1, %r12, 1
    lghi	%r0, 1
    clgrjl	%r1, %r5, .LBB16_22
.LBB16_12:                              # %next.268.i
                                        # =>This Inner Loop Header: Depth=1
    sllg	%r2, %r5, 1
    clgrjh	%r2, %r1, .LBB16_18
# %bb.13:                               # %next.268.i.1
                                        #   in Loop: Header=BB16_12 Depth=1
    sllg	%r2, %r5, 2
    clgrjh	%r2, %r1, .LBB16_19
# %bb.14:                               # %next.268.i.2
                                        #   in Loop: Header=BB16_12 Depth=1
    sllg	%r2, %r5, 3
    clgrjh	%r2, %r1, .LBB16_20
# %bb.15:                               # %next.268.i.3
                                        #   in Loop: Header=BB16_12 Depth=1
    sllg	%r5, %r5, 4
    sllg	%r0, %r0, 4
    clgrjle	%r5, %r1, .LBB16_12
    j	.LBB16_22
.LBB16_16:
    lgr	%r13, %r12
.LBB16_17:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.LBB16_18:                              # %bb.step.i.preheader.loopexit.split.loop.exit22
    sllg	%r0, %r0, 1
    j	.LBB16_21
.LBB16_19:                              # %bb.step.i.preheader.loopexit.split.loop.exit19
    sllg	%r0, %r0, 2
    j	.LBB16_21
.LBB16_20:                              # %bb.step.i.preheader.loopexit.split.loop.exit16
    sllg	%r0, %r0, 3
.LBB16_21:                              # %bb.step.i.preheader
    lgr	%r5, %r2
.LBB16_22:                              # %bb.step.i.preheader
    lghi	%r13, 0
    j	.LBB16_24
.LBB16_23:                              # %bb.step.i.3
                                        #   in Loop: Header=BB16_24 Depth=1
    ogr	%r13, %r1
    sgr	%r12, %r4
    srlg	%r0, %r0, 4
    srlg	%r5, %r5, 4
    cgije	%r0, 0, .LBB16_17
.LBB16_24:                              # %bb.step.i
                                        # =>This Inner Loop Header: Depth=1
    lghi	%r1, 0
    clgrjl	%r12, %r5, .LBB16_26
# %bb.25:                               # %bb.step.i
                                        #   in Loop: Header=BB16_24 Depth=1
    lgr	%r1, %r0
.LBB16_26:                              # %bb.step.i
                                        #   in Loop: Header=BB16_24 Depth=1
    ogr	%r13, %r1
    srlg	%r1, %r0, 1
    cgije	%r1, 0, .LBB16_17
# %bb.27:                               # %bb.step.i.1
                                        #   in Loop: Header=BB16_24 Depth=1
    lghi	%r3, 0
    lghi	%r4, 0
    clgrjl	%r12, %r5, .LBB16_29
# %bb.28:                               # %bb.step.i.1
                                        #   in Loop: Header=BB16_24 Depth=1
    lgr	%r4, %r5
.LBB16_29:                              # %bb.step.i.1
                                        #   in Loop: Header=BB16_24 Depth=1
    srlg	%r2, %r5, 1
    sgr	%r12, %r4
    clgrjl	%r12, %r2, .LBB16_31
# %bb.30:                               # %bb.step.i.1
                                        #   in Loop: Header=BB16_24 Depth=1
    lgr	%r3, %r1
.LBB16_31:                              # %bb.step.i.1
                                        #   in Loop: Header=BB16_24 Depth=1
    ogr	%r13, %r3
    srlg	%r3, %r0, 2
    cgije	%r3, 0, .LBB16_17
# %bb.32:                               # %bb.step.i.2
                                        #   in Loop: Header=BB16_24 Depth=1
    lghi	%r1, 0
    lghi	%r4, 0
    clgrjl	%r12, %r2, .LBB16_34
# %bb.33:                               # %bb.step.i.2
                                        #   in Loop: Header=BB16_24 Depth=1
    lgr	%r4, %r2
.LBB16_34:                              # %bb.step.i.2
                                        #   in Loop: Header=BB16_24 Depth=1
    srlg	%r2, %r5, 2
    sgr	%r12, %r4
    clgrjl	%r12, %r2, .LBB16_36
# %bb.35:                               # %bb.step.i.2
                                        #   in Loop: Header=BB16_24 Depth=1
    lgr	%r1, %r3
.LBB16_36:                              # %bb.step.i.2
                                        #   in Loop: Header=BB16_24 Depth=1
    ogr	%r1, %r13
    srlg	%r3, %r0, 3
    cgije	%r3, 0, .LBB16_41
# %bb.37:                               # %bb.step.i.3
                                        #   in Loop: Header=BB16_24 Depth=1
    lghi	%r13, 0
    lghi	%r4, 0
    clgrjl	%r12, %r2, .LBB16_39
# %bb.38:                               # %bb.step.i.3
                                        #   in Loop: Header=BB16_24 Depth=1
    lgr	%r4, %r2
.LBB16_39:                              # %bb.step.i.3
                                        #   in Loop: Header=BB16_24 Depth=1
    srlg	%r2, %r5, 3
    sgr	%r12, %r4
    lghi	%r4, 0
    clgrjl	%r12, %r2, .LBB16_23
# %bb.40:                               # %bb.step.i.3
                                        #   in Loop: Header=BB16_24 Depth=1
    lgr	%r13, %r3
    lgr	%r4, %r2
    j	.LBB16_23
.LBB16_41:
    lgr	%r13, %r1
    j	.LBB16_17
.Lfunc_end16:
    .size	fwrite, .Lfunc_end16-fwrite
    .cfi_endproc
                                        # -- End function
    .globl	fputs                           # -- Begin function fputs
    .p2align	1
    .type	fputs,@function
fputs:                                  # @fputs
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
    lgr	%r13, %r3
    lgr	%r12, %r2
    brasl	%r14, strlen@PLT
    lghi	%r3, 1
    lgr	%r11, %r2
    lgr	%r2, %r12
    lgr	%r4, %r11
    lgr	%r5, %r13
    brasl	%r14, fwrite@PLT
    cgr	%r2, %r11
    ipm	%r0
    afi	%r0, 1879048192
    sllg	%r0, %r0, 32
    srag	%r2, %r0, 63
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end17:
    .size	fputs, .Lfunc_end17-fputs
    .cfi_endproc
                                        # -- End function
    .globl	puts                            # -- Begin function puts
    .p2align	1
    .type	puts,@function
puts:                                   # @puts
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r12, %r2
    brasl	%r14, strlen@PLT
    ltgr	%r13, %r2
    lghi	%r9, 0
    je	.LBB18_7
# %bb.1:                                # %bb.next.outer.split.i.preheader
    lgr	%r11, %r13
    lghi	%r6, 0
.LBB18_2:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_3 Depth 2
    lgr	%r10, %r9
    agr	%r10, %r12
.LBB18_3:                               # %bb.next.i
                                        #   Parent Loop BB18_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    lghi	%r2, 1
    lghi	%r3, 1
    mvghi	160(%r15), 0
    lgr	%r4, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB18_3
# %bb.4:                                # %next.396.i
                                        #   in Loop: Header=BB18_2 Depth=1
    lgr	%r11, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cgije	%r11, 0, .LBB18_7
# %bb.5:                                # %next.396.i
                                        #   in Loop: Header=BB18_2 Depth=1
    cijlh	%r2, 0, .LBB18_7
# %bb.6:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB18_2 Depth=1
    agr	%r9, %r11
    lgr	%r11, %r13
    sgr	%r11, %r9
    jne	.LBB18_2
    j	.LBB18_8
.LBB18_7:                               # %stream_write.exit
    cgrjlh	%r9, %r13, .LBB18_16
.LBB18_8:                               # %bb.next.outer.split.i4.preheader
    lghi	%r11, 0
    lghi	%r13, 1
    larl	%r10, stream_newline@GOT
    lghi	%r6, 0
.LBB18_9:                               # %bb.next.outer.split.i4
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB18_10 Depth 2
    lgr	%r12, %r11
    ag	%r12, 0(%r10)
.LBB18_10:                              # %bb.next.i8
                                        #   Parent Loop BB18_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    lghi	%r2, 1
    lghi	%r3, 1
    mvghi	160(%r15), 0
    lgr	%r4, %r12
    lgr	%r5, %r13
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB18_10
# %bb.11:                               # %next.396.i11
                                        #   in Loop: Header=BB18_9 Depth=1
    lgr	%r13, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cgije	%r13, 0, .LBB18_15
# %bb.12:                               # %next.396.i11
                                        #   in Loop: Header=BB18_9 Depth=1
    cijlh	%r2, 0, .LBB18_15
# %bb.13:                               # %bb.next.outer.i16
                                        #   in Loop: Header=BB18_9 Depth=1
    agr	%r11, %r13
    lghi	%r13, 1
    sgr	%r13, %r11
    jne	.LBB18_9
# %bb.14:
    lhi	%r0, 0
    j	.LBB18_17
.LBB18_15:                              # %stream_write.exit21
    lhi	%r0, 0
    cgijlh	%r11, 0, .LBB18_17
.LBB18_16:                              # %bb.failed
    lhi	%r0, -1
.LBB18_17:                              # %common.ret
    lgfr	%r2, %r0
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end18:
    .size	puts, .Lfunc_end18-puts
    .cfi_endproc
                                        # -- End function
    .globl	perror                          # -- Begin function perror
    .p2align	1
    .type	perror,@function
perror:                                 # @perror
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
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r12, %r2
    brasl	%r14, __errno_location@PLT
    lgr	%r13, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    llgfr	%r5, %r2
    lghi	%r3, 0
    lghi	%r4, 4
    lgr	%r2, %r13
    brasl	%r14, asmx_elf_word@PLT
    lgr	%r13, %r2
    cgijlh	%r12, 0, .LBB19_2
# %bb.1:
    lgrl	%r12, stream_error_name@GOT
.LBB19_2:                               # %entry
    lgr	%r2, %r12
    brasl	%r14, strlen@PLT
    cgije	%r2, 0, .LBB19_9
# %bb.3:                                # %bb.next.outer.split.i.preheader
    lgr	%r11, %r2
    lghi	%r8, 0
    lgr	%r10, %r2
    lghi	%r6, 0
.LBB19_4:                               # %bb.next.outer.split.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_5 Depth 2
    lgr	%r9, %r8
    agr	%r9, %r12
.LBB19_5:                               # %bb.next.i
                                        #   Parent Loop BB19_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    lghi	%r2, 1
    lghi	%r3, 2
    mvghi	160(%r15), 0
    lgr	%r4, %r9
    lgr	%r5, %r10
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB19_5
# %bb.6:                                # %next.396.i
                                        #   in Loop: Header=BB19_4 Depth=1
    lgr	%r10, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cgije	%r10, 0, .LBB19_9
# %bb.7:                                # %next.396.i
                                        #   in Loop: Header=BB19_4 Depth=1
    cijlh	%r2, 0, .LBB19_9
# %bb.8:                                # %bb.next.outer.i
                                        #   in Loop: Header=BB19_4 Depth=1
    agr	%r8, %r10
    lgr	%r10, %r11
    sgr	%r10, %r8
    jne	.LBB19_4
.LBB19_9:                               # %bb.next.outer.split.i9.preheader
    lghi	%r10, 0
    lghi	%r12, 8
    larl	%r9, stream_error_label@GOT
    lghi	%r6, 0
.LBB19_10:                              # %bb.next.outer.split.i9
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_11 Depth 2
    lgr	%r11, %r10
    ag	%r11, 0(%r9)
.LBB19_11:                              # %bb.next.i13
                                        #   Parent Loop BB19_10 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    lghi	%r2, 1
    lghi	%r3, 2
    mvghi	160(%r15), 0
    lgr	%r4, %r11
    lgr	%r5, %r12
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB19_11
# %bb.12:                               # %next.396.i16
                                        #   in Loop: Header=BB19_10 Depth=1
    lgr	%r12, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cgije	%r12, 0, .LBB19_15
# %bb.13:                               # %next.396.i16
                                        #   in Loop: Header=BB19_10 Depth=1
    cijlh	%r2, 0, .LBB19_15
# %bb.14:                               # %bb.next.outer.i21
                                        #   in Loop: Header=BB19_10 Depth=1
    agr	%r10, %r12
    lghi	%r12, 8
    sgr	%r12, %r10
    jne	.LBB19_10
.LBB19_15:                              # %stream_write.exit26
    lgrl	%r12, stream_diagnostic@GOT
    lgr	%r2, %r12
    lgr	%r3, %r13
    brasl	%r14, asmx_append_integer@PLT
    lgr	%r13, %r2
    mvi	0(%r2), 10
    sgr	%r13, %r12
    algfi	%r13, 1
    jnle	.LBB19_22
# %bb.16:                               # %bb.next.outer.split.i28.preheader
    lghi	%r10, 0
    larl	%r9, stream_diagnostic@GOT
    lgr	%r12, %r13
    lghi	%r6, 0
.LBB19_17:                              # %bb.next.outer.split.i28
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB19_18 Depth 2
    lgr	%r11, %r10
    ag	%r11, 0(%r9)
.LBB19_18:                              # %bb.next.i32
                                        #   Parent Loop BB19_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    mvghi	168(%r15), 0
    lghi	%r2, 1
    lghi	%r3, 2
    mvghi	160(%r15), 0
    lgr	%r4, %r11
    lgr	%r5, %r12
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, -4, .LBB19_18
# %bb.19:                               # %next.396.i35
                                        #   in Loop: Header=BB19_17 Depth=1
    lgr	%r12, %r2
    brasl	%r14, asmx_linux_errno@PLT
    cgije	%r12, 0, .LBB19_22
# %bb.20:                               # %next.396.i35
                                        #   in Loop: Header=BB19_17 Depth=1
    cijlh	%r2, 0, .LBB19_22
# %bb.21:                               # %bb.next.outer.i40
                                        #   in Loop: Header=BB19_17 Depth=1
    agr	%r10, %r12
    lgr	%r12, %r13
    sgr	%r12, %r10
    jne	.LBB19_17
.LBB19_22:                              # %stream_write.exit45
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end19:
    .size	perror, .Lfunc_end19-perror
    .cfi_endproc
                                        # -- End function
    .globl	fgets                           # -- Begin function fgets
    .p2align	1
    .type	fgets,@function
fgets:                                  # @fgets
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
    cije	%r3, 0, .LBB20_9
# %bb.1:                                # %next.546
    lgr	%r13, %r2
    llgfr	%r10, %r3
    aghi	%r10, -1
    je	.LBB20_6
# %bb.2:                                # %next.553.preheader
    lgr	%r12, %r4
    lghi	%r11, 0
.LBB20_3:                               # %next.553
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    brasl	%r14, stream_next@PLT
    cgije	%r2, -1, .LBB20_8
# %bb.4:                                # %next.560
                                        #   in Loop: Header=BB20_3 Depth=1
    stc	%r2, 0(%r11,%r13)
    la	%r11, 1(%r11)
    cgije	%r2, 10, .LBB20_7
# %bb.5:                                # %bb.next
                                        #   in Loop: Header=BB20_3 Depth=1
    cgrjlh	%r10, %r11, .LBB20_3
.LBB20_6:
    lgr	%r11, %r10
.LBB20_7:                               # %bb.terminate
    lhi	%r0, 0
    stc	%r0, 0(%r13,%r11)
    j	.LBB20_10
.LBB20_8:                               # %bb.eof
    cgijlh	%r11, 0, .LBB20_7
.LBB20_9:
    lghi	%r13, 0
.LBB20_10:                              # %common.ret
    lgr	%r2, %r13
    lmg	%r10, %r15, 240(%r15)
    br	%r14
.Lfunc_end20:
    .size	fgets, .Lfunc_end20-fgets
    .cfi_endproc
                                        # -- End function
    .globl	getline                         # -- Begin function getline
    .p2align	1
    .type	getline,@function
getline:                                # @getline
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
    lgr	%r13, %r4
    lgr	%r11, %r3
    lgr	%r10, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    llgfr	%r9, %r2
    lghi	%r3, 0
    lghi	%r4, 8
    lghi	%r12, 0
    stg	%r10, 160(%r15)                 # 8-byte Spill
    lgr	%r2, %r10
    lgr	%r5, %r9
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r3, 0
    lghi	%r4, 8
    lgr	%r10, %r2
    stg	%r11, 168(%r15)                 # 8-byte Spill
    lgr	%r2, %r11
    lgr	%r5, %r9
    brasl	%r14, asmx_elf_word@PLT
    lghi	%r7, 0
    cgije	%r10, 0, .LBB21_2
# %bb.1:                                # %entry
    lgr	%r7, %r2
.LBB21_2:                               # %entry
    lghi	%r11, -1
    j	.LBB21_6
.LBB21_3:                               # %next.625
                                        #   in Loop: Header=BB21_6 Depth=1
    lgr	%r2, %r7
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB21_16
# %bb.4:                                # %next.642
                                        #   in Loop: Header=BB21_6 Depth=1
    lgr	%r8, %r2
    lgr	%r3, %r10
    lgr	%r4, %r12
    brasl	%r14, memcpy@PLT
    lgr	%r2, %r10
    brasl	%r14, free@PLT
    lghi	%r4, 8
    lg	%r2, 160(%r15)                  # 8-byte Reload
    lgr	%r3, %r8
    lgr	%r5, %r9
    brasl	%r14, append_host_pointer@PLT
    lghi	%r4, 8
    lg	%r2, 168(%r15)                  # 8-byte Reload
    lgr	%r3, %r7
    lgr	%r5, %r9
    brasl	%r14, append_host_pointer@PLT
    lgr	%r10, %r8
.LBB21_5:                               # %bb.append
                                        #   in Loop: Header=BB21_6 Depth=1
    stc	%r6, 0(%r12,%r10)
    la	%r12, 1(%r12)
    cgije	%r6, 10, .LBB21_15
.LBB21_6:                               # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    brasl	%r14, stream_next@PLT
    cgije	%r2, -1, .LBB21_14
# %bb.7:                                # %next.606
                                        #   in Loop: Header=BB21_6 Depth=1
    la	%r0, 2(%r12)
    cgije	%r0, 0, .LBB21_16
# %bb.8:                                # %next.613
                                        #   in Loop: Header=BB21_6 Depth=1
    lgr	%r6, %r2
    clgrjle	%r0, %r7, .LBB21_5
# %bb.9:                                # %next.618
                                        #   in Loop: Header=BB21_6 Depth=1
    cgijl	%r7, 0, .LBB21_16
# %bb.10:                               # %next.625
                                        #   in Loop: Header=BB21_6 Depth=1
    sllg	%r7, %r7, 1
    clgrjh	%r7, %r0, .LBB21_12
# %bb.11:                               # %next.625
                                        #   in Loop: Header=BB21_6 Depth=1
    la	%r7, 2(%r12)
.LBB21_12:                              # %next.625
                                        #   in Loop: Header=BB21_6 Depth=1
    clgijh	%r7, 128, .LBB21_3
# %bb.13:                               # %next.625
                                        #   in Loop: Header=BB21_6 Depth=1
    lghi	%r7, 128
    j	.LBB21_3
.LBB21_14:                              # %bb.eof
    cgije	%r12, 0, .LBB21_17
.LBB21_15:                              # %bb.terminate
    lhi	%r0, 0
    stc	%r0, 0(%r12,%r10)
    lgr	%r11, %r12
.LBB21_16:                              # %common.ret
    lgr	%r2, %r11
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.LBB21_17:
    lghi	%r11, -1
    j	.LBB21_16
.Lfunc_end21:
    .size	getline, .Lfunc_end21-getline
    .cfi_endproc
                                        # -- End function
    .type	stream_temp_name,@object        # @stream_temp_name
    .section	.rodata,"a",@progbits
    .globl	stream_temp_name
stream_temp_name:
    .asciz	"asmx"
    .size	stream_temp_name, 5

    .type	stream_newline,@object          # @stream_newline
    .globl	stream_newline
stream_newline:
    .asciz	"\n"
    .size	stream_newline, 2

    .type	stream_error_label,@object      # @stream_error_label
    .globl	stream_error_label
stream_error_label:
    .asciz	": errno "
    .size	stream_error_label, 9

    .type	stream_error_name,@object       # @stream_error_name
    .globl	stream_error_name
stream_error_name:
    .asciz	"asmx"
    .size	stream_error_name, 5

    .type	stream_diagnostic,@object       # @stream_diagnostic
    .section	.bss,"aw",@nobits
    .globl	stream_diagnostic
stream_diagnostic:
    .space	32
    .size	stream_diagnostic, 32

    .section	".note.GNU-stack","",@progbits
