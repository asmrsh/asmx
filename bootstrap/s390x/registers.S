    .file	"<stdin>"
    .text
    .globl	compiler_register               # -- Begin function compiler_register
    .p2align	1
    .type	compiler_register,@function
compiler_register:                      # @compiler_register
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
    lgr	%r13, %r4
    lgr	%r12, %r3
    lgr	%r10, %r2
    brasl	%r14, asmx_is_identifier@PLT
    cgije	%r2, 0, .LBB0_8
# %bb.1:                                # %next.7
    la	%r3, 24(%r12)
    lgr	%r2, %r10
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB0_3
# %bb.2:                                # %bb.found
    lrvg	%r2, 0(%r2)
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB0_3:                                # %next.16
    lgr	%r2, %r10
    brasl	%r14, strlen@PLT
    lgr	%r9, %r2
    la	%r2, 9(%r2)
    brasl	%r14, malloc@PLT
    cgije	%r2, 0, .LBB0_8
# %bb.4:                                # %next.28
    lgr	%r11, %r2
    la	%r4, 1(%r9)
    la	%r2, 8(%r2)
    la	%r9, 8(%r11)
    lgr	%r3, %r10
    brasl	%r14, memcpy@PLT
    la	%r2, 8(%r11)
    la	%r3, 24(%r12)
    brasl	%r14, asmx_symbols_insert@PLT
    cgije	%r2, 0, .LBB0_7
# %bb.5:                                # %next.44
    lb	%r0, 52(%r12)
    lb	%r1, 53(%r12)
    lrv	%r2, 48(%r12)
    risbg	%r3, %r0, 24, 159, 32
    llgc	%r4, 54(%r12)
    lgb	%r5, 55(%r12)
    rosbg	%r3, %r1, 16, 23, 40
    l	%r14, 48(%r12)
    lr	%r3, %r2
    sllg	%r2, %r4, 48
    rosbg	%r2, %r5, 0, 7, 56
    ogr	%r2, %r3
    stc	%r1, 5(%r11)
    stc	%r0, 4(%r11)
    st	%r14, 0(%r11)
    stc	%r4, 6(%r11)
    la	%r0, 1(%r2)
    stc	%r5, 7(%r11)
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r2, %r0
    srl	%r2, 16
    srlg	%r3, %r0, 32
    srlg	%r4, %r0, 40
    srlg	%r5, %r0, 48
    srlg	%r14, %r0, 56
    stc	%r0, 48(%r12)
    srl	%r0, 24
    stc	%r14, 55(%r12)
    stc	%r5, 54(%r12)
    stc	%r4, 53(%r12)
    stc	%r3, 52(%r12)
    lgrl	%r3, new_register_ir@GOT
    stc	%r0, 51(%r12)
    stc	%r2, 50(%r12)
    lay	%r4, 8192(%r13)
    stc	%r1, 49(%r12)
    lgr	%r2, %r13
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 0(%r12)
    lgr	%r2, %r13
    brasl	%r14, fputs@PLT
    lgr	%r0, %r2
    lgr	%r2, %r9
    cije	%r0, -1, .LBB0_8
# %bb.6:                                # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.LBB0_7:                                # %bb.free_key
    lgr	%r2, %r11
    brasl	%r14, free@PLT
.LBB0_8:                                # %bb.invalid
    lghi	%r2, 0
    lmg	%r9, %r15, 232(%r15)
    br	%r14
.Lfunc_end0:
    .size	compiler_register, .Lfunc_end0-compiler_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_write_register             # -- Begin function asmx_write_register
    .p2align	1
    .type	asmx_write_register,@function
asmx_write_register:                    # @asmx_write_register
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
    brasl	%r14, compiler_register@PLT
    ltgr	%r12, %r2
    lghi	%r2, 0
    je	.LBB1_2
# %bb.1:                                # %next.98
    la	%r3, 32(%r13)
    lgr	%r2, %r12
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB1_3
.LBB1_2:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB1_3:                                # %next.107
    la	%r3, 32(%r13)
    lgr	%r2, %r12
    brasl	%r14, asmx_symbols_insert@PLT
    cghi	%r2, 0
    lghi	%r2, 0
    je	.LBB1_2
# %bb.4:                                # %next.114
    la	%r3, 40(%r13)
    lgr	%r2, %r12
    brasl	%r14, asmx_symbols_remove@PLT
    lrvg	%r2, -8(%r12)
    la	%r4, 48(%r13)
    lghi	%r3, 0
    lmg	%r12, %r15, 256(%r15)
    jg	asmx_host_graph_effect@PLT
.Lfunc_end1:
    .size	asmx_write_register, .Lfunc_end1-asmx_write_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_kill_register              # -- Begin function asmx_kill_register
    .p2align	1
    .type	asmx_kill_register,@function
asmx_kill_register:                     # @asmx_kill_register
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
    brasl	%r14, compiler_register@PLT
    cgije	%r2, 0, .LBB2_3
# %bb.1:                                # %next.149
    lgr	%r12, %r2
    la	%r3, 32(%r13)
    brasl	%r14, asmx_symbols_remove@PLT
    la	%r3, 40(%r13)
    lgr	%r2, %r12
    brasl	%r14, asmx_symbols_insert@PLT
    cgije	%r2, 0, .LBB2_3
# %bb.2:                                # %next.164
    lrvg	%r2, -8(%r12)
    la	%r4, 48(%r13)
    lghi	%r3, 1
    lmg	%r12, %r15, 256(%r15)
    jg	asmx_host_graph_effect@PLT
.LBB2_3:                                # %common.ret
    lghi	%r2, 0
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_kill_register, .Lfunc_end2-asmx_kill_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_read_operand               # -- Begin function asmx_read_operand
    .p2align	1
    .type	asmx_read_operand,@function
asmx_read_operand:                      # @asmx_read_operand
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
    lgr	%r11, %r5
    lgr	%r13, %r5
    aghi	%r13, 8192
    lgr	%r10, %r4
    lgr	%r12, %r3
    lgr	%r9, %r2
    lgr	%r3, %r13
    brasl	%r14, asmx_literal@PLT
    cgije	%r2, 0, .LBB3_4
# %bb.1:                                # %bb.literal_value
    lrvg	%r3, 0(%r13)
    lgr	%r2, %r12
    brasl	%r14, asmx_append_integer@PLT
    mvi	0(%r2), 0
.LBB3_2:                                # %common.ret
    lhi	%r6, 0
.LBB3_3:                                # %common.ret
    llgfr	%r2, %r6
    lmg	%r6, %r15, 232(%r15)
    br	%r14
.LBB3_4:                                # %next.192
    lgr	%r2, %r9
    lgr	%r3, %r10
    lgr	%r4, %r11
    brasl	%r14, compiler_register@PLT
    lhi	%r6, 1
    cgije	%r2, 0, .LBB3_3
# %bb.5:                                # %next.201
    lgr	%r8, %r2
    la	%r3, 32(%r10)
    lgr	%r2, %r9
    brasl	%r14, asmx_symbols_find@PLT
    cgijlh	%r2, 0, .LBB3_9
# %bb.6:                                # %next.210
    la	%r3, 40(%r10)
    lgr	%r2, %r9
    brasl	%r14, asmx_symbols_find@PLT
    cgije	%r2, 0, .LBB3_8
# %bb.7:                                # %next.219
    lrvg	%r1, 80(%r10)
    lr	%r0, %r8
    srl	%r0, 8
    lr	%r2, %r8
    srl	%r2, 16
    srlg	%r3, %r8, 32
    srlg	%r4, %r8, 40
    srlg	%r5, %r8, 48
    srlg	%r14, %r8, 56
    stc	%r8, 48(%r1)
    srl	%r8, 24
    stc	%r14, 55(%r1)
    stc	%r5, 54(%r1)
    stc	%r4, 53(%r1)
    stc	%r3, 52(%r1)
    stc	%r8, 51(%r1)
    stc	%r2, 50(%r1)
    stc	%r0, 49(%r1)
    j	.LBB3_9
.LBB3_8:                                # %bb.require_register
    lrvg	%r2, -8(%r8)
    la	%r4, 48(%r10)
    lgr	%r3, %r8
    brasl	%r14, asmx_host_graph_read@PLT
    cgije	%r2, 0, .LBB3_3
.LBB3_9:                                # %bb.emit_read
    stg	%r12, 160(%r15)                 # 8-byte Spill
    lb	%r0, 20(%r10)
    stg	%r0, 176(%r15)                  # 8-byte Spill
    lb	%r1, 21(%r10)
    stg	%r1, 168(%r15)                  # 8-byte Spill
    lrv	%r4, 16(%r10)
    risbg	%r5, %r0, 24, 159, 32
    llgc	%r2, 22(%r10)
    lgb	%r3, 23(%r10)
    rosbg	%r5, %r1, 16, 23, 40
    lr	%r5, %r4
    sllg	%r4, %r2, 48
    rosbg	%r4, %r3, 0, 7, 56
    ogr	%r4, %r5
    la	%r5, 1(%r4)
    l	%r4, 16(%r10)
    lr	%r14, %r5
    srl	%r14, 8
    lr	%r8, %r5
    srl	%r8, 16
    srlg	%r1, %r5, 32
    srlg	%r0, %r5, 40
    srlg	%r12, %r5, 48
    srlg	%r7, %r5, 56
    stc	%r5, 16(%r10)
    srl	%r5, 24
    stc	%r7, 23(%r10)
    stc	%r12, 22(%r10)
    stc	%r0, 21(%r10)
    stc	%r1, 20(%r10)
    stc	%r5, 19(%r10)
    stc	%r8, 18(%r10)
    stc	%r14, 17(%r10)
    stcy	%r3, 8199(%r11)
    lgrl	%r3, read_register_ir@GOT
    stcy	%r2, 8198(%r11)
    lg	%r0, 168(%r15)                  # 8-byte Reload
    stcy	%r0, 8197(%r11)
    lg	%r0, 176(%r15)                  # 8-byte Reload
    stcy	%r0, 8196(%r11)
    sty	%r4, 8192(%r11)
    lgr	%r2, %r11
    lgr	%r4, %r13
    lgr	%r5, %r9
    brasl	%r14, asmx_render@PLT
    lrvg	%r3, 8(%r10)
    lgr	%r2, %r11
    brasl	%r14, fputs@PLT
    cije	%r2, -1, .LBB3_3
# %bb.10:                               # %next.270
    lgrl	%r3, temporary_ir@GOT
    lghi	%r5, 0
    lg	%r2, 160(%r15)                  # 8-byte Reload
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    j	.LBB3_2
.Lfunc_end3:
    .size	asmx_read_operand, .Lfunc_end3-asmx_read_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_clear_defined              # -- Begin function asmx_clear_defined
    .p2align	1
    .type	asmx_clear_defined,@function
asmx_clear_defined:                     # @asmx_clear_defined
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r13, %r15, 104(%r15)
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    la	%r0, 32(%r2)
    lghi	%r3, -1
    la	%r13, 40(%r2)
    lgr	%r2, %r0
    brasl	%r14, asmx_symbols_discard@PLT
    lghi	%r3, -1
    lgr	%r2, %r13
    lmg	%r13, %r15, 264(%r15)
    jg	asmx_symbols_discard@PLT
.Lfunc_end4:
    .size	asmx_clear_defined, .Lfunc_end4-asmx_clear_defined
    .cfi_endproc
                                        # -- End function
    .type	new_register_ir,@object         # @new_register_ir
    .section	.rodata,"a",@progbits
    .globl	new_register_ir
new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"
    .size	new_register_ir, 22

    .type	read_register_ir,@object        # @read_register_ir
    .globl	read_register_ir
read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"
    .size	read_register_ir, 31

    .type	temporary_ir,@object            # @temporary_ir
    .globl	temporary_ir
temporary_ir:
    .asciz	"%t.#0"
    .size	temporary_ir, 6

    .section	".note.GNU-stack","",@progbits
