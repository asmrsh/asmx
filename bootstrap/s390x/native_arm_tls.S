    .file	"<stdin>"
    .text
    .globl	asmx_lower_arm_tls_pointer      # -- Begin function asmx_lower_arm_tls_pointer
    .p2align	1
    .type	asmx_lower_arm_tls_pointer,@function
asmx_lower_arm_tls_pointer:             # @asmx_lower_arm_tls_pointer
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
    aghi	%r15, -168
    .cfi_def_cfa_offset 328
    lrvg	%r8, 160(%r6)
    lgr	%r10, %r4
    lrvg	%r0, 0(%r4)
    cgije	%r8, 0, .LBB0_16
# %bb.1:                                # %bb.add_offset
    lghi	%r13, -1
    cgijlh	%r5, 9, .LBB0_34
# %bb.2:                                # %next.78
    lgr	%r12, %r2
    lgr	%r11, %r3
    lgrl	%r3, arm_tls_add@GOT
    lgr	%r2, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_34
# %bb.3:                                # %next.86
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    jlh	.LBB0_34
# %bb.4:                                # %next.94
    lrvg	%r1, 32(%r10)
    cli	0(%r1), 44
    jlh	.LBB0_34
# %bb.5:                                # %next.102
    lrvg	%r1, 40(%r10)
    cli	0(%r1), 58
    jlh	.LBB0_34
# %bb.6:                                # %next.110
    lrvg	%r1, 56(%r10)
    cli	0(%r1), 58
    jlh	.LBB0_34
# %bb.7:                                # %next.118
    lrvg	%r2, 24(%r10)
    lghi	%r3, 120
    lgr	%r4, %r11
    brasl	%r14, asmx_arm_register@PLT
    cgrjlh	%r2, %r8, .LBB0_34
# %bb.8:                                # %next.131
    lrvg	%r2, 8(%r10)
    lghi	%r3, 120
    lgr	%r4, %r11
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB0_34
# %bb.9:                                # %next.141
    cli	0(%r2), 120
    jlh	.LBB0_34
# %bb.10:                               # %next.147
    stg	%r2, 160(%r15)                  # 8-byte Spill
    lrvg	%r9, 64(%r10)
    lrvg	%r7, 48(%r10)
    lgr	%r2, %r9
    brasl	%r14, asmx_is_data_name@PLT
    cgije	%r2, 0, .LBB0_34
# %bb.11:                               # %next.156
    lgr	%r2, %r6
    lgr	%r3, %r8
    brasl	%r14, asmx_address_register@PLT
    cgije	%r2, 0, .LBB0_35
# %bb.12:                               # %bb.low_half
    lgr	%r10, %r2
    lgrl	%r3, arm_tls_low@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_14
# %bb.13:                               # %next.203
    lgrl	%r3, arm_tls_low_nc@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_34
.LBB0_14:                               # %bb.match_symbol
    lrvg	%r1, 0(%r10)
    lrvg	%r3, 16(%r1)
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    lg	%r1, 160(%r15)                  # 8-byte Reload
    cgije	%r2, 0, .LBB0_34
# %bb.15:                               # %next.222
    lgr	%r13, %r1
    lgr	%r2, %r10
    brasl	%r14, asmx_discard_address@PLT
    mvghi	160(%r6), 0
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    lr	%r2, %r13
    srl	%r2, 24
    srlg	%r3, %r13, 32
    srlg	%r5, %r13, 40
    srlg	%r14, %r13, 48
    srlg	%r10, %r13, 56
    stc	%r10, 15(%r11)
    stc	%r14, 14(%r11)
    stc	%r5, 13(%r11)
    stc	%r3, 12(%r11)
    lgrl	%r3, arm_tls_address@GOT
    stc	%r2, 11(%r11)
    stc	%r1, 10(%r11)
    stc	%r0, 9(%r11)
    stc	%r13, 8(%r11)
    lgr	%r2, %r12
    lgr	%r4, %r11
    lgr	%r5, %r9
    j	.LBB0_33
.LBB0_16:                               # %next.10
    lghi	%r13, 0
    cgijlh	%r5, 4, .LBB0_34
# %bb.17:                               # %next.14
    lgr	%r12, %r2
    lgr	%r11, %r3
    lgrl	%r3, arm_tls_mrs@GOT
    lgr	%r2, %r0
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_34
# %bb.18:                               # %next.22
    lrvg	%r1, 16(%r10)
    cli	0(%r1), 44
    lghi	%r13, -1
    jlh	.LBB0_34
# %bb.19:                               # %next.30
    lrvg	%r1, 24(%r10)
    lb	%r0, 0(%r1)
    lgrl	%r2, arm_tls_tpidr@GOT
    lhi	%r4, 116
    lghi	%r3, 0
.LBB0_20:                               # %next.39
                                        # =>This Inner Loop Header: Depth=1
    xr	%r4, %r0
    tmll	%r4, 223
    jne	.LBB0_34
# %bb.21:                               # %next.48
                                        #   in Loop: Header=BB0_20 Depth=1
    llc	%r4, 1(%r2,%r3)
    lb	%r0, 1(%r3,%r1)
    cije	%r4, 0, .LBB0_28
# %bb.22:                               # %next.39.1
                                        #   in Loop: Header=BB0_20 Depth=1
    xr	%r4, %r0
    tmll	%r4, 223
    jne	.LBB0_34
# %bb.23:                               # %next.48.1
                                        #   in Loop: Header=BB0_20 Depth=1
    llc	%r4, 2(%r2,%r3)
    lb	%r0, 2(%r3,%r1)
    cije	%r4, 0, .LBB0_28
# %bb.24:                               # %next.39.2
                                        #   in Loop: Header=BB0_20 Depth=1
    xr	%r4, %r0
    tmll	%r4, 223
    jne	.LBB0_34
# %bb.25:                               # %next.48.2
                                        #   in Loop: Header=BB0_20 Depth=1
    llc	%r4, 3(%r2,%r3)
    lb	%r0, 3(%r3,%r1)
    cije	%r4, 0, .LBB0_28
# %bb.26:                               # %next.39.3
                                        #   in Loop: Header=BB0_20 Depth=1
    xr	%r4, %r0
    tmll	%r4, 223
    jne	.LBB0_34
# %bb.27:                               # %next.48.3
                                        #   in Loop: Header=BB0_20 Depth=1
    llc	%r4, 4(%r2,%r3)
    lb	%r0, 4(%r3,%r1)
    la	%r3, 4(%r3)
    cijlh	%r4, 0, .LBB0_20
.LBB0_28:                               # %bb.started
    tmll	%r0, 255
    jne	.LBB0_34
# %bb.29:                               # %next.54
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
    jl	.LBB0_34
# %bb.30:                               # %next.58
    lrvg	%r2, 8(%r10)
    lghi	%r3, 120
    lgr	%r4, %r11
    brasl	%r14, asmx_arm_register@PLT
    cgije	%r2, 0, .LBB0_34
# %bb.31:                               # %next.68
    cli	0(%r2), 120
    jlh	.LBB0_34
.LBB0_32:                               # %bb.defer
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r4, %r2, 32
    srlg	%r3, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 160(%r6)
    lr	%r13, %r2
    srl	%r13, 24
    stc	%r14, 167(%r6)
    stc	%r5, 166(%r6)
    stc	%r3, 165(%r6)
    lgrl	%r3, arm_tls_kill@GOT
    stc	%r4, 164(%r6)
    stc	%r13, 163(%r6)
    stc	%r1, 162(%r6)
    stc	%r0, 161(%r6)
    lgr	%r5, %r2
    lgr	%r2, %r12
    lgr	%r4, %r11
.LBB0_33:                               # %common.ret
    brasl	%r14, asmx_render@PLT
    lghi	%r13, 1
.LBB0_34:                               # %common.ret
    lgr	%r2, %r13
    lmg	%r7, %r15, 224(%r15)
    br	%r14
.LBB0_35:                               # %next.163
    lgrl	%r3, arm_tls_high@GOT
    lgr	%r2, %r7
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB0_34
# %bb.36:                               # %next.171
    lghi	%r5, 4
    lgr	%r2, %r6
    lg	%r10, 160(%r15)                 # 8-byte Reload
    lgr	%r3, %r10
    lgr	%r4, %r9
    brasl	%r14, asmx_remember_address@PLT
    ltgr	%r0, %r2
    lgr	%r2, %r10
    jlh	.LBB0_32
    j	.LBB0_34
.Lfunc_end0:
    .size	asmx_lower_arm_tls_pointer, .Lfunc_end0-asmx_lower_arm_tls_pointer
    .cfi_endproc
                                        # -- End function
    .type	arm_tls_mrs,@object             # @arm_tls_mrs
    .section	.rodata,"a",@progbits
    .globl	arm_tls_mrs
arm_tls_mrs:
    .asciz	"mrs"
    .size	arm_tls_mrs, 4

    .type	arm_tls_tpidr,@object           # @arm_tls_tpidr
    .globl	arm_tls_tpidr
arm_tls_tpidr:
    .asciz	"tpidr_el0"
    .size	arm_tls_tpidr, 10

    .type	arm_tls_add,@object             # @arm_tls_add
    .globl	arm_tls_add
arm_tls_add:
    .asciz	"add"
    .size	arm_tls_add, 4

    .type	arm_tls_high,@object            # @arm_tls_high
    .globl	arm_tls_high
arm_tls_high:
    .asciz	"tprel_hi12"
    .size	arm_tls_high, 11

    .type	arm_tls_low,@object             # @arm_tls_low
    .globl	arm_tls_low
arm_tls_low:
    .asciz	"tprel_lo12"
    .size	arm_tls_low, 11

    .type	arm_tls_low_nc,@object          # @arm_tls_low_nc
    .globl	arm_tls_low_nc
arm_tls_low_nc:
    .asciz	"tprel_lo12_nc"
    .size	arm_tls_low_nc, 14

    .type	arm_tls_kill,@object            # @arm_tls_kill
    .globl	arm_tls_kill
arm_tls_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	arm_tls_kill, 19

    .type	arm_tls_address,@object         # @arm_tls_address
    .globl	arm_tls_address
arm_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	arm_tls_address, 27

    .section	".note.GNU-stack","",@progbits
