    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_statement_kind             # -- Begin function asmx_statement_kind
    .p2align	1
    .type	asmx_statement_kind,@function
asmx_statement_kind:                    # @asmx_statement_kind
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    mv	s0, a0
    lbu	a0, 0(a0)
    li	a1, 46
    beq	a0, a1, .LBB0_5
# %bb.1:                                # %entry
    li	a1, 111
    bne	a0, a1, .LBB0_19
# %bb.2:                                # %next.10
    lbu	a0, 1(s0)
    li	a1, 115
    bne	a0, a1, .LBB0_19
# %bb.3:                                # %next.16
    lbu	a0, 2(s0)
    li	a1, 95
    bne	a0, a1, .LBB0_19
# %bb.4:
    li	a0, 3
    j	.LBB0_23
.LBB0_5:                                # %bb.internal
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(syntax_atomic)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_7
# %bb.6:
    li	a0, 8
    j	.LBB0_23
.LBB0_7:                                # %next.49
.Lpcrel_hi2:
    auipc	a0, %got_pcrel_hi(syntax_fence)
    ld	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_9
# %bb.8:
    li	a0, 9
    j	.LBB0_23
.LBB0_9:                                # %next.57
.Lpcrel_hi3:
    auipc	a0, %got_pcrel_hi(syntax_icall)
    ld	a1, %pcrel_lo(.Lpcrel_hi3)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_11
# %bb.10:
    li	a0, 10
    j	.LBB0_23
.LBB0_11:                               # %next.65
.Lpcrel_hi4:
    auipc	a0, %got_pcrel_hi(syntax_icall_void)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_13
# %bb.12:
    li	a0, 11
    j	.LBB0_23
.LBB0_13:                               # %next.73
.Lpcrel_hi5:
    auipc	a0, %got_pcrel_hi(syntax_tls_address)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_15
# %bb.14:
    li	a0, 12
    j	.LBB0_23
.LBB0_15:                               # %next.81
.Lpcrel_hi6:
    auipc	a0, %got_pcrel_hi(syntax_trap_if)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_17
# %bb.16:
    li	a0, 13
    j	.LBB0_23
.LBB0_17:                               # %next.89
.Lpcrel_hi7:
    auipc	a0, %got_pcrel_hi(syntax_stack_copy)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a0)
    mv	a0, s0
    call	asmx_streq
    beqz	a0, .LBB0_19
# %bb.18:
    li	a0, 14
    j	.LBB0_23
.LBB0_19:                               # %next.27.preheader
.Lpcrel_hi0:
    auipc	a0, %got_pcrel_hi(syntax_statements)
    ld	s1, %pcrel_lo(.Lpcrel_hi0)(a0)
.LBB0_20:                               # %next.27
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB0_22
# %bb.21:                               # %next.34
                                        #   in Loop: Header=BB0_20 Depth=1
    lbu	a0, 12(s1)
    addi	s1, s1, 12
    bnez	a0, .LBB0_20
    j	.LBB0_23
.LBB0_22:                               # %bb.found
    lbu	a0, 11(s1)
.LBB0_23:                               # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_statement_kind, .Lfunc_end0-asmx_statement_kind
    .cfi_endproc
                                        # -- End function
    .globl	asmx_directive_kind             # -- Begin function asmx_directive_kind
    .p2align	1
    .type	asmx_directive_kind,@function
asmx_directive_kind:                    # @asmx_directive_kind
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    sd	s2, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    mv	s1, a0
.Lpcrel_hi8:
    auipc	a0, %got_pcrel_hi(syntax_directives)
    ld	s2, %pcrel_lo(.Lpcrel_hi8)(a0)
    li	s0, 1
.LBB1_1:                                # %next.111
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s1
    mv	a1, s2
    call	asmx_streq
    bnez	a0, .LBB1_4
# %bb.2:                                # %next.118
                                        #   in Loop: Header=BB1_1 Depth=1
    lbu	a0, 8(s2)
    addi	s2, s2, 8
    addi	s0, s0, 1
    bnez	a0, .LBB1_1
# %bb.3:
    li	s0, 0
.LBB1_4:                                # %common.ret
    mv	a0, s0
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    ld	s2, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end1:
    .size	asmx_directive_kind, .Lfunc_end1-asmx_directive_kind
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_metadata            # -- Begin function asmx_native_metadata
    .p2align	1
    .type	asmx_native_metadata,@function
asmx_native_metadata:                   # @asmx_native_metadata
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -32
    .cfi_def_cfa_offset 32
    sd	ra, 24(sp)                      # 8-byte Folded Spill
    sd	s0, 16(sp)                      # 8-byte Folded Spill
    sd	s1, 8(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    mv	s0, a0
.Lpcrel_hi9:
    auipc	a0, %got_pcrel_hi(syntax_addrsig_symbol)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a0)
    mv	a0, s0
    call	asmx_streq
    mv	a1, a0
    li	a0, 1
    bnez	a1, .LBB2_8
# %bb.1:                                # %next.139.preheader
.Lpcrel_hi10:
    auipc	a0, %got_pcrel_hi(syntax_metadata)
    ld	s1, %pcrel_lo(.Lpcrel_hi10)(a0)
.LBB2_2:                                # %next.139
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB2_7
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB2_2 Depth=1
    lbu	a0, 16(s1)
    addi	s1, s1, 16
    bnez	a0, .LBB2_2
# %bb.4:                                # %next.153.preheader
.Lpcrel_hi11:
    auipc	a0, %got_pcrel_hi(syntax_cfi)
    ld	s1, %pcrel_lo(.Lpcrel_hi11)(a0)
.LBB2_5:                                # %next.153
                                        # =>This Inner Loop Header: Depth=1
    mv	a0, s0
    mv	a1, s1
    call	asmx_streq
    bnez	a0, .LBB2_7
# %bb.6:                                # %bb.cfi_next
                                        #   in Loop: Header=BB2_5 Depth=1
    lbu	a0, 24(s1)
    addi	s1, s1, 24
    bnez	a0, .LBB2_5
    j	.LBB2_8
.LBB2_7:
    li	a0, 1
.LBB2_8:                                # %common.ret
    ld	ra, 24(sp)                      # 8-byte Folded Reload
    ld	s0, 16(sp)                      # 8-byte Folded Reload
    ld	s1, 8(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    addi	sp, sp, 32
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end2:
    .size	asmx_native_metadata, .Lfunc_end2-asmx_native_metadata
    .cfi_endproc
                                        # -- End function
    .type	syntax_statements,@object       # @syntax_statements
    .section	.rodata,"a",@progbits
    .globl	syntax_statements
syntax_statements:
    .asciz	"ret\000\000\000\000\000\000\000\000\001jmp\000\000\000\000\000\000\000\000\002br\000\000\000\000\000\000\000\000\000\002brz\000\000\000\000\000\000\000\000\002switch\000\000\000\000\000\002call\000\000\000\000\000\000\000\004call_void\000\000\005addr\000\000\000\000\000\000\000\006.asmx_kill\000\007"
    .size	syntax_statements, 109

    .type	syntax_directives,@object       # @syntax_directives
    .globl	syntax_directives
syntax_directives:
    .asciz	".func\000\000\000.extern\000.const\000\000.data\000\000\000.zero\000\000\000"
    .size	syntax_directives, 41

    .type	syntax_metadata,@object         # @syntax_metadata
    .globl	syntax_metadata
syntax_metadata:
    .asciz	".text\000\000\000\000\000\000\000\000\000\000\000.file\000\000\000\000\000\000\000\000\000\000\000.type\000\000\000\000\000\000\000\000\000\000\000.size\000\000\000\000\000\000\000\000\000\000\000.p2align\000\000\000\000\000\000\000\000.prefalign\000\000\000\000\000\000.align\000\000\000\000\000\000\000\000\000\000.att_syntax\000\000\000\000\000.cfi_startproc\000\000.cfi_endproc\000\000\000\000.ident\000\000\000\000\000\000\000\000\000\000.addrsig\000\000\000\000\000\000\000\000.attribute\000\000\000\000\000\000.option\000\000\000\000\000\000\000\000\000.arch\000\000\000\000\000\000\000\000\000\000\000.arch_extension\000.syntax\000\000\000\000\000\000\000\000\000.arm\000\000\000\000\000\000\000\000\000\000\000\000.thumb\000\000\000\000\000\000\000\000\000\000.thumb_func\000\000\000\000\000.eabi_attribute\000.fpu\000\000\000\000\000\000\000\000\000\000\000\000.code\000\000\000\000\000\000\000\000\000\000\000.cpu\000\000\000\000\000\000\000\000\000\000\000\000.abiversion\000\000\000\000\000.localentry\000\000\000\000\000.machine\000\000\000\000\000\000\000\000.gnu_attribute\000\000.abicalls\000\000\000\000\000\000\000.ent\000\000\000\000\000\000\000\000\000\000\000\000.end\000\000\000\000\000\000\000\000\000\000\000\000.frame\000\000\000\000\000\000\000\000\000\000.mask\000\000\000\000\000\000\000\000\000\000\000.fmask\000\000\000\000\000\000\000\000\000\000.set\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	syntax_metadata, 561

    .type	syntax_addrsig_symbol,@object   # @syntax_addrsig_symbol
    .globl	syntax_addrsig_symbol
syntax_addrsig_symbol:
    .asciz	".addrsig_sym"
    .size	syntax_addrsig_symbol, 13

    .type	syntax_cfi,@object              # @syntax_cfi
    .globl	syntax_cfi
syntax_cfi:
    .asciz	".cfi_def_cfa\000\000\000\000\000\000\000\000\000\000\000\000.cfi_def_cfa_offset\000\000\000\000\000.cfi_def_cfa_register\000\000\000.cfi_offset\000\000\000\000\000\000\000\000\000\000\000\000\000.cfi_rel_offset\000\000\000\000\000\000\000\000\000.cfi_adjust_cfa_offset\000\000.cfi_restore\000\000\000\000\000\000\000\000\000\000\000\000.cfi_remember_state\000\000\000\000\000.cfi_restore_state\000\000\000\000\000\000"
    .size	syntax_cfi, 217

    .type	syntax_atomic,@object           # @syntax_atomic
    .globl	syntax_atomic
syntax_atomic:
    .asciz	".asmx_atom"
    .size	syntax_atomic, 11

    .type	syntax_fence,@object            # @syntax_fence
    .globl	syntax_fence
syntax_fence:
    .asciz	".asmx_fence"
    .size	syntax_fence, 12

    .type	syntax_icall,@object            # @syntax_icall
    .globl	syntax_icall
syntax_icall:
    .asciz	".asmx_icall"
    .size	syntax_icall, 12

    .type	syntax_icall_void,@object       # @syntax_icall_void
    .globl	syntax_icall_void
syntax_icall_void:
    .asciz	".asmx_icall_void"
    .size	syntax_icall_void, 17

    .type	syntax_tls_address,@object      # @syntax_tls_address
    .globl	syntax_tls_address
syntax_tls_address:
    .asciz	".asmx_tls_addr"
    .size	syntax_tls_address, 15

    .type	syntax_trap_if,@object          # @syntax_trap_if
    .globl	syntax_trap_if
syntax_trap_if:
    .asciz	".asmx_trap_if"
    .size	syntax_trap_if, 14

    .type	syntax_stack_copy,@object       # @syntax_stack_copy
    .globl	syntax_stack_copy
syntax_stack_copy:
    .asciz	".asmx_stack_copy"
    .size	syntax_stack_copy, 17

    .section	".note.GNU-stack","",@progbits
