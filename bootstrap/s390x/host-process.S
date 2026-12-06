    .file	"<stdin>"
    .text
    .globl	asmx_posix_start                # -- Begin function asmx_posix_start
    .p2align	1
    .type	asmx_posix_start,@function
asmx_posix_start:                       # @asmx_posix_start
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    lr	%r0, %r4
    srl	%r0, 8
    lr	%r1, %r4
    srl	%r1, 16
    srlg	%r5, %r4, 32
    lgrl	%r14, linux_environment@GOT
    srlg	%r13, %r4, 40
    srlg	%r12, %r4, 48
    srlg	%r11, %r4, 56
    stc	%r4, 0(%r14)
    srl	%r4, 24
    stc	%r11, 7(%r14)
    stc	%r12, 6(%r14)
    stc	%r13, 5(%r14)
    stc	%r5, 4(%r14)
    stc	%r4, 3(%r14)
    stc	%r1, 2(%r14)
    stc	%r0, 1(%r14)
    lmg	%r11, %r15, 88(%r15)
    jg	main@PLT
.Lfunc_end0:
    .size	asmx_posix_start, .Lfunc_end0-asmx_posix_start
    .cfi_endproc
                                        # -- End function
    .globl	__errno_location                # -- Begin function __errno_location
    .p2align	1
    .type	__errno_location,@function
__errno_location:                       # @__errno_location
# %bb.0:                                # %entry
    lgrl	%r2, linux_errno@GOT
    br	%r14
.Lfunc_end1:
    .size	__errno_location, .Lfunc_end1-__errno_location
                                        # -- End function
    .globl	linux_set_errno                 # -- Begin function linux_set_errno
    .p2align	1
    .type	linux_set_errno,@function
linux_set_errno:                        # @linux_set_errno
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, append_host_pointer@PLT
    lghi	%r2, 0
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end2:
    .size	linux_set_errno, .Lfunc_end2-linux_set_errno
    .cfi_endproc
                                        # -- End function
    .globl	asmx_linux_errno                # -- Begin function asmx_linux_errno
    .p2align	1
    .type	asmx_linux_errno,@function
asmx_linux_errno:                       # @asmx_linux_errno
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lghi	%r0, -4096
    lhi	%r13, 0
    clgrjle	%r2, %r0, .LBB3_2
# %bb.1:                                # %next.33
    lcgr	%r13, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, append_host_pointer@PLT
.LBB3_2:                                # %common.ret
    lgfr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    br	%r14
.Lfunc_end3:
    .size	asmx_linux_errno, .Lfunc_end3-asmx_linux_errno
    .cfi_endproc
                                        # -- End function
    .globl	fork                            # -- Begin function fork
    .p2align	1
    .type	fork,@function
fork:                                   # @fork
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    mvghi	168(%r15), 0
    lghi	%r2, 7
    lghi	%r3, 17
    lghi	%r4, 0
    lghi	%r5, 0
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    lghi	%r0, -4096
    clgrjle	%r2, %r0, .LBB4_2
# %bb.1:                                # %asmx_linux_errno.exit
    lcgr	%r13, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, append_host_pointer@PLT
    lhi	%r2, -1
.LBB4_2:
    lgfr	%r2, %r2
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end4:
    .size	fork, .Lfunc_end4-fork
    .cfi_endproc
                                        # -- End function
    .globl	waitpid                         # -- Begin function waitpid
    .p2align	1
    .type	waitpid,@function
waitpid:                                # @waitpid
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    lgr	%r0, %r3
    llgfr	%r3, %r2
    llgfr	%r5, %r4
    mvghi	168(%r15), 0
    lghi	%r2, 8
    lghi	%r6, 0
    mvghi	160(%r15), 0
    lgr	%r4, %r0
    brasl	%r14, asmx_linux_call@PLT
    lghi	%r0, -4096
    clgrjle	%r2, %r0, .LBB5_2
# %bb.1:                                # %asmx_linux_errno.exit
    lcgr	%r13, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, append_host_pointer@PLT
    lhi	%r2, -1
.LBB5_2:
    lgfr	%r2, %r2
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end5:
    .size	waitpid, .Lfunc_end5-waitpid
    .cfi_endproc
                                        # -- End function
    .globl	dup2                            # -- Begin function dup2
    .p2align	1
    .type	dup2,@function
dup2:                                   # @dup2
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    crje	%r2, %r3, .LBB6_3
# %bb.1:                                # %next.86
    llgfr	%r4, %r3
    llgfr	%r3, %r2
    mvghi	168(%r15), 0
    lghi	%r2, 9
    lghi	%r5, 0
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    lghi	%r0, -4096
    clgrjle	%r2, %r0, .LBB6_3
# %bb.2:                                # %asmx_linux_errno.exit
    lcgr	%r13, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r13
    brasl	%r14, append_host_pointer@PLT
    lhi	%r2, -1
.LBB6_3:                                # %common.ret
    lgfr	%r2, %r2
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end6:
    .size	dup2, .Lfunc_end6-dup2
    .cfi_endproc
                                        # -- End function
    .globl	_exit                           # -- Begin function _exit
    .p2align	1
    .type	_exit,@function
_exit:                                  # @_exit
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r6, %r15, 48(%r15)
    .cfi_offset %r6, -112
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -176
    .cfi_def_cfa_offset 336
    llgfr	%r3, %r2
    mvghi	168(%r15), 0
    lghi	%r2, 11
    lghi	%r4, 0
    lghi	%r5, 0
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end7:
    .size	_exit, .Lfunc_end7-_exit
    .cfi_endproc
                                        # -- End function
    .globl	getenv                          # -- Begin function getenv
    .p2align	1
    .type	getenv,@function
getenv:                                 # @getenv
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
    brasl	%r14, strlen@PLT
    lgrl	%r1, linux_environment@GOT
    lrvg	%r10, 0(%r1)
    lgr	%r12, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    llgfr	%r11, %r2
    lghi	%r3, 0
    lghi	%r4, 8
    lghi	%r8, 0
    lgr	%r2, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    cgije	%r2, 0, .LBB8_6
# %bb.1:                                # %next.133.preheader
    lgr	%r9, %r2
    la	%r10, 8(%r10)
    j	.LBB8_3
.LBB8_2:                                # %bb.next.backedge
                                        #   in Loop: Header=BB8_3 Depth=1
    lghi	%r3, 0
    lghi	%r4, 8
    lgr	%r2, %r10
    lgr	%r5, %r11
    brasl	%r14, asmx_elf_word@PLT
    ltgr	%r9, %r2
    la	%r10, 8(%r10)
    je	.LBB8_6
.LBB8_3:                                # %next.133
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r9
    lgr	%r3, %r13
    lgr	%r4, %r12
    brasl	%r14, strncmp@PLT
    cijlh	%r2, 0, .LBB8_2
# %bb.4:                                # %next.144
                                        #   in Loop: Header=BB8_3 Depth=1
    agr	%r9, %r12
    cli	0(%r9), 61
    jlh	.LBB8_2
# %bb.5:                                # %next.151
    la	%r8, 1(%r9)
.LBB8_6:                                # %common.ret
    lgr	%r2, %r8
    lmg	%r8, %r15, 224(%r15)
    br	%r14
.Lfunc_end8:
    .size	getenv, .Lfunc_end8-getenv
    .cfi_endproc
                                        # -- End function
    .globl	execvp                          # -- Begin function execvp
    .p2align	1
    .type	execvp,@function
execvp:                                 # @execvp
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
    lgrl	%r1, linux_environment@GOT
    lrvg	%r8, 0(%r1)
    lgr	%r12, %r3
    lghi	%r3, 47
    lgr	%r11, %r2
    brasl	%r14, strchr@PLT
    cgije	%r2, 0, .LBB9_3
# %bb.1:                                # %bb.direct
    mvghi	168(%r15), 0
    lghi	%r2, 10
    lghi	%r6, 0
    mvghi	160(%r15), 0
    lgr	%r3, %r11
    lgr	%r4, %r12
    lgr	%r5, %r8
    brasl	%r14, asmx_linux_call@PLT
    lghi	%r0, -4095
    clgrjl	%r2, %r0, .LBB9_31
# %bb.2:                                # %next.33.i40
    lcgr	%r7, %r2
    j	.LBB9_30
.LBB9_3:                                # %next.170
    lgrl	%r2, linux_path_name@GOT
    brasl	%r14, getenv@PLT
    cgijlh	%r2, 0, .LBB9_5
# %bb.4:
    lgrl	%r2, linux_default_path@GOT
.LBB9_5:                                # %next.170
    lgr	%r13, %r2
    brasl	%r14, strlen@PLT
    lgr	%r10, %r2
    lgr	%r2, %r11
    brasl	%r14, strlen@PLT
    lgr	%r9, %r2
    la	%r2, 2(%r2,%r10)
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB9_31
# %bb.6:                                # %bb.entry.preheader
    lgr	%r10, %r2
    stg	%r8, 184(%r15)                  # 8-byte Spill
    la	%r0, 1(%r9)
    stg	%r0, 176(%r15)                  # 8-byte Spill
    lghi	%r8, 0
    lgr	%r3, %r13
.LBB9_7:                                # %bb.entry
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB9_8 Depth 2
    lghi	%r7, 3
    lghi	%r9, 0
.LBB9_8:                                # %bb.scan
                                        #   Parent Loop BB9_7 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    llc	%r13, -3(%r7,%r3)
    cije	%r13, 0, .LBB9_17
# %bb.9:                                # %bb.scan
                                        #   in Loop: Header=BB9_8 Depth=2
    cije	%r13, 58, .LBB9_17
# %bb.10:                               # %next.206
                                        #   in Loop: Header=BB9_8 Depth=2
    llc	%r13, -2(%r7,%r3)
    cije	%r13, 0, .LBB9_18
# %bb.11:                               # %next.206
                                        #   in Loop: Header=BB9_8 Depth=2
    cije	%r13, 58, .LBB9_18
# %bb.12:                               # %next.206.1
                                        #   in Loop: Header=BB9_8 Depth=2
    llc	%r13, -1(%r7,%r3)
    cije	%r13, 0, .LBB9_19
# %bb.13:                               # %next.206.1
                                        #   in Loop: Header=BB9_8 Depth=2
    cije	%r13, 58, .LBB9_19
# %bb.14:                               # %next.206.2
                                        #   in Loop: Header=BB9_8 Depth=2
    llc	%r13, 0(%r7,%r3)
    cije	%r13, 0, .LBB9_20
# %bb.15:                               # %next.206.2
                                        #   in Loop: Header=BB9_8 Depth=2
    cije	%r13, 58, .LBB9_20
# %bb.16:                               # %next.206.3
                                        #   in Loop: Header=BB9_8 Depth=2
    la	%r9, 4(%r9)
    la	%r7, 4(%r7)
    j	.LBB9_8
.LBB9_17:                               # %bb.candidatesplitsplitsplit
                                        #   in Loop: Header=BB9_7 Depth=1
    agr	%r9, %r3
    aghi	%r7, -3
    j	.LBB9_21
.LBB9_18:                               # %next.206.bb.candidatesplitsplit_crit_edge
                                        #   in Loop: Header=BB9_7 Depth=1
    la	%r9, 1(%r9,%r3)
    aghi	%r7, -2
    j	.LBB9_21
.LBB9_19:                               # %next.206.1.bb.candidatesplit_crit_edge
                                        #   in Loop: Header=BB9_7 Depth=1
    la	%r9, 2(%r9,%r3)
    aghi	%r7, -1
    j	.LBB9_21
.LBB9_20:                               # %next.206.2.bb.candidate_crit_edge
                                        #   in Loop: Header=BB9_7 Depth=1
    lgr	%r9, %r3
    agr	%r9, %r7
.LBB9_21:                               # %bb.candidate
                                        #   in Loop: Header=BB9_7 Depth=1
    lgr	%r2, %r10
    cgije	%r7, 0, .LBB9_23
# %bb.22:                               # %next.211
                                        #   in Loop: Header=BB9_7 Depth=1
    lgr	%r2, %r10
    lgr	%r4, %r7
    brasl	%r14, memcpy@PLT
    lhi	%r0, 47
    stc	%r0, 0(%r10,%r7)
    la	%r2, 1(%r10,%r7)
.LBB9_23:                               # %bb.append
                                        #   in Loop: Header=BB9_7 Depth=1
    lgr	%r3, %r11
    lg	%r4, 176(%r15)                  # 8-byte Reload
    brasl	%r14, memcpy@PLT
    mvghi	168(%r15), 0
    mvghi	160(%r15), 0
    lghi	%r2, 10
    lghi	%r6, 0
    lghi	%r7, 0
    lgr	%r3, %r10
    lgr	%r4, %r12
    lg	%r5, 184(%r15)                  # 8-byte Reload
    brasl	%r14, asmx_linux_call@PLT
    lghi	%r0, -4095
    clgrjl	%r2, %r0, .LBB9_29
# %bb.24:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB9_7 Depth=1
    lgr	%r6, %r2
    lcgr	%r7, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgrl	%r2, linux_errno@GOT
    lgr	%r3, %r7
    brasl	%r14, append_host_pointer@PLT
    clgijh	%r7, 20, .LBB9_29
# %bb.25:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB9_7 Depth=1
    lhi	%r0, 1
    sll	%r0, 0(%r7)
    nilf	%r0, 1056772
    je	.LBB9_29
# %bb.26:                               # %bb.next
                                        #   in Loop: Header=BB9_7 Depth=1
    cghi	%r6, -13
    ipm	%r0
    afi	%r0, -268435456
    rosbg	%r8, %r0, 63, 63, 33
    la	%r3, 1(%r9)
    cijlh	%r13, 0, .LBB9_7
# %bb.27:                               # %bb.exhausted
    lghi	%r7, 2
    cgije	%r8, 0, .LBB9_29
# %bb.28:                               # %bb.exhausted
    lghi	%r7, 13
.LBB9_29:                               # %bb.release
    lgr	%r2, %r10
    brasl	%r14, free@PLT
.LBB9_30:                               # %bb.failed.sink.split
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r7
    brasl	%r14, append_host_pointer@PLT
.LBB9_31:                               # %bb.failed
    lghi	%r2, -1
    lmg	%r6, %r15, 240(%r15)
    br	%r14
.Lfunc_end9:
    .size	execvp, .Lfunc_end9-execvp
    .cfi_endproc
                                        # -- End function
    .globl	stat                            # -- Begin function stat
    .p2align	1
    .type	stat,@function
stat:                                   # @stat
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
    lgr	%r5, %r3
    lgr	%r4, %r2
    mvghi	168(%r15), 0
    lghi	%r2, 12
    lghi	%r3, -100
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r13, %r2
    lghi	%r0, -4095
    clgrjl	%r2, %r0, .LBB10_2
# %bb.1:                                # %next.33.i
    lcgr	%r12, %r13
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r12
    brasl	%r14, append_host_pointer@PLT
.LBB10_2:                               # %asmx_linux_errno.exit
    lghi	%r0, -4096
    clgr	%r13, %r0
    ipm	%r0
    sllg	%r0, %r0, 34
    srag	%r2, %r0, 63
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end10:
    .size	stat, .Lfunc_end10-stat
    .cfi_endproc
                                        # -- End function
    .globl	unlink                          # -- Begin function unlink
    .p2align	1
    .type	unlink,@function
unlink:                                 # @unlink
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
    lgr	%r4, %r2
    mvghi	168(%r15), 0
    lghi	%r2, 13
    lghi	%r3, -100
    lghi	%r5, 0
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r13, %r2
    lghi	%r0, -4095
    clgrjl	%r2, %r0, .LBB11_2
# %bb.1:                                # %next.33.i
    lcgr	%r12, %r13
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r12
    brasl	%r14, append_host_pointer@PLT
.LBB11_2:                               # %asmx_linux_errno.exit
    lghi	%r0, -4096
    clgr	%r13, %r0
    ipm	%r0
    sllg	%r0, %r0, 34
    srag	%r2, %r0, 63
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end11:
    .size	unlink, .Lfunc_end11-unlink
    .cfi_endproc
                                        # -- End function
    .globl	rmdir                           # -- Begin function rmdir
    .p2align	1
    .type	rmdir,@function
rmdir:                                  # @rmdir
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
    lgr	%r4, %r2
    mvghi	168(%r15), 0
    lghi	%r2, 13
    lghi	%r3, -100
    lghi	%r5, 512
    lghi	%r6, 0
    mvghi	160(%r15), 0
    brasl	%r14, asmx_linux_call@PLT
    lgr	%r13, %r2
    lghi	%r0, -4095
    clgrjl	%r2, %r0, .LBB12_2
# %bb.1:                                # %next.33.i
    lcgr	%r12, %r13
    brasl	%r14, asmx_host_big_endian@PLT
    lgrl	%r0, linux_errno@GOT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgr	%r2, %r0
    lgr	%r3, %r12
    brasl	%r14, append_host_pointer@PLT
.LBB12_2:                               # %asmx_linux_errno.exit
    lghi	%r0, -4096
    clgr	%r13, %r0
    ipm	%r0
    sllg	%r0, %r0, 34
    srag	%r2, %r0, 63
    lmg	%r6, %r15, 224(%r15)
    br	%r14
.Lfunc_end12:
    .size	rmdir, .Lfunc_end12-rmdir
    .cfi_endproc
                                        # -- End function
    .globl	mkdtemp                         # -- Begin function mkdtemp
    .p2align	1
    .type	mkdtemp,@function
mkdtemp:                                # @mkdtemp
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
    aghi	%r15, -224
    .cfi_def_cfa_offset 384
    lgr	%r13, %r2
    brasl	%r14, strlen@PLT
    lghi	%r10, 0
    clgijhe	%r2, 6, .LBB13_2
.LBB13_1:                               # %common.ret
    lgr	%r2, %r10
    lmg	%r6, %r15, 272(%r15)
    br	%r14
.LBB13_2:                               # %next.352
    lay	%r1, -6(%r2,%r13)
    stg	%r1, 216(%r15)                  # 8-byte Spill
    lay	%r1, -5(%r2,%r13)
    stg	%r1, 208(%r15)                  # 8-byte Spill
    lay	%r1, -4(%r2,%r13)
    stg	%r1, 200(%r15)                  # 8-byte Spill
    lay	%r1, -3(%r2,%r13)
    stg	%r1, 192(%r15)                  # 8-byte Spill
    lay	%r1, -2(%r2,%r13)
    stg	%r1, 184(%r15)                  # 8-byte Spill
    lgrl	%r12, linux_random@GOT
    lgrl	%r7, linux_temp_alphabet@GOT
    lay	%r1, -1(%r2,%r13)
    stg	%r1, 176(%r15)                  # 8-byte Spill
    lghi	%r11, 127
.LBB13_3:                               # %next.363
                                        # =>This Inner Loop Header: Depth=1
    mvghi	168(%r15), 0
    lghi	%r2, 16
    lghi	%r4, 8
    lghi	%r5, 0
    lghi	%r6, 0
    mvghi	160(%r15), 0
    lgr	%r3, %r12
    brasl	%r14, asmx_linux_call@PLT
    cgijlh	%r2, 8, .LBB13_7
# %bb.4:                                # %bb.randomize
                                        #   in Loop: Header=BB13_3 Depth=1
    llgc	%r0, 1(%r12)
    llgc	%r1, 0(%r12)
    sllg	%r0, %r0, 8
    llgc	%r2, 2(%r12)
    lgr	%r3, %r0
    risbg	%r4, %r1, 58, 191, 0
    lb	%r4, 0(%r7,%r4)
    ogr	%r0, %r1
    llgc	%r1, 3(%r12)
    lgb	%r5, 4(%r12)
    lg	%r14, 216(%r15)                 # 8-byte Reload
    stc	%r4, 0(%r14)
    risbg	%r4, %r0, 58, 191, 58
    lb	%r0, 0(%r7,%r4)
    rosbg	%r3, %r2, 0, 47, 16
    lg	%r4, 208(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r4)
    risbg	%r3, %r3, 58, 191, 52
    lb	%r0, 0(%r7,%r3)
    lg	%r3, 200(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r3)
    srlg	%r2, %r2, 2
    lb	%r0, 0(%r7,%r2)
    lg	%r2, 192(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r2)
    risbg	%r2, %r1, 58, 191, 0
    lb	%r0, 0(%r7,%r2)
    sllg	%r2, %r5, 8
    ogr	%r2, %r1
    lg	%r1, 184(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r1)
    risbg	%r1, %r2, 58, 191, 58
    lb	%r0, 0(%r7,%r1)
    lg	%r1, 176(%r15)                  # 8-byte Reload
    stc	%r0, 0(%r1)
    mvghi	168(%r15), 0
    lghi	%r2, 14
    lghi	%r3, -100
    lghi	%r5, 448
    mvghi	160(%r15), 0
    lgr	%r4, %r13
    brasl	%r14, asmx_linux_call@PLT
    cgije	%r2, 0, .LBB13_11
# %bb.5:                                # %next.415
                                        #   in Loop: Header=BB13_3 Depth=1
    lgr	%r9, %r2
    lghi	%r0, -4095
    lghi	%r10, 0
    clgrjl	%r2, %r0, .LBB13_1
# %bb.6:                                # %asmx_linux_errno.exit23
                                        #   in Loop: Header=BB13_3 Depth=1
    lcgr	%r8, %r9
    brasl	%r14, asmx_host_big_endian@PLT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgrl	%r2, linux_errno@GOT
    lgr	%r3, %r8
    brasl	%r14, append_host_pointer@PLT
    cgije	%r9, -17, .LBB13_9
    j	.LBB13_1
.LBB13_7:                               # %next.378
                                        #   in Loop: Header=BB13_3 Depth=1
    lghi	%r0, -4095
    lghi	%r10, 0
    clgrjl	%r2, %r0, .LBB13_1
# %bb.8:                                # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB13_3 Depth=1
    lcgr	%r9, %r2
    lgr	%r8, %r2
    brasl	%r14, asmx_host_big_endian@PLT
    llgfr	%r5, %r2
    lghi	%r4, 4
    lgrl	%r2, linux_errno@GOT
    lgr	%r3, %r9
    brasl	%r14, append_host_pointer@PLT
    cgijlh	%r8, -4, .LBB13_1
.LBB13_9:                               # %asmx_linux_errno.exit
                                        #   in Loop: Header=BB13_3 Depth=1
    cgije	%r11, 0, .LBB13_1
# %bb.10:                               # %next.363.backedge
                                        #   in Loop: Header=BB13_3 Depth=1
    aghi	%r11, -1
    j	.LBB13_3
.LBB13_11:
    lgr	%r10, %r13
    j	.LBB13_1
.Lfunc_end13:
    .size	mkdtemp, .Lfunc_end13-mkdtemp
    .cfi_endproc
                                        # -- End function
    .type	linux_environment,@object       # @linux_environment
    .section	.bss,"aw",@nobits
    .globl	linux_environment
linux_environment:
    .space	8
    .size	linux_environment, 8

    .type	linux_errno,@object             # @linux_errno
    .globl	linux_errno
linux_errno:
    .space	4
    .size	linux_errno, 4

    .type	linux_random,@object            # @linux_random
    .globl	linux_random
linux_random:
    .space	8
    .size	linux_random, 8

    .type	linux_path_name,@object         # @linux_path_name
    .section	.rodata,"a",@progbits
    .globl	linux_path_name
linux_path_name:
    .asciz	"PATH"
    .size	linux_path_name, 5

    .type	linux_default_path,@object      # @linux_default_path
    .globl	linux_default_path
linux_default_path:
    .asciz	"/bin:/usr/bin"
    .size	linux_default_path, 14

    .type	linux_temp_alphabet,@object     # @linux_temp_alphabet
    .globl	linux_temp_alphabet
linux_temp_alphabet:
    .asciz	"0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_-"
    .size	linux_temp_alphabet, 65

    .section	".note.GNU-stack","",@progbits
