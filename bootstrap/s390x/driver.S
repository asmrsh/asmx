    .file	"<stdin>"
    .text
    .globl	driver_diagnostic               # -- Begin function driver_diagnostic
    .p2align	1
    .type	driver_diagnostic,@function
driver_diagnostic:                      # @driver_diagnostic
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    aghi	%r15, -160
    lgrl	%r3, driver_write_mode@GOT
    lgr	%r13, %r2
    lghi	%r2, 2
    brasl	%r14, fdopen@PLT
    cgije	%r2, 0, .LBB0_2
# %bb.1:                                # %next.7
    lgr	%r12, %r2
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, fputs@PLT
    lgr	%r2, %r12
    lmg	%r12, %r15, 256(%r15)
    jg	fflush@PLT
.LBB0_2:                                # %bb.done
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end0:
    .size	driver_diagnostic, .Lfunc_end0-driver_diagnostic
                                        # -- End function
    .globl	asmx_host_main                  # -- Begin function asmx_host_main
    .p2align	1
    .type	asmx_host_main,@function
asmx_host_main:                         # @asmx_host_main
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
    lgr	%r13, %r6
    lgr	%r6, %r5
    lgr	%r12, %r4
    lgr	%r4, %r13
    lgr	%r5, %r12
    brasl	%r14, asmx_cli@PLT
    cgije	%r2, 0, .LBB1_40
# %bb.1:                                # %entry
    cgije	%r2, 2, .LBB1_4
# %bb.2:                                # %entry
    cgijlh	%r2, 3, .LBB1_6
# %bb.3:                                # %bb.print_version
    lgrl	%r2, driver_version@GOT
    j	.LBB1_5
.LBB1_4:                                # %bb.print_help
    lgrl	%r2, driver_usage@GOT
.LBB1_5:                                # %common.ret
    brasl	%r14, puts@PLT
    lhi	%r12, 0
    j	.LBB1_43
.LBB1_6:                                # %next.42
    lb	%r11, 72(%r13)
    lb	%r10, 73(%r13)
    brasl	%r14, asmx_native_option_flags@PLT
    tmll	%r2, 1
    llgfr	%r1, %r2
    jne	.LBB1_10
# %bb.7:                                # %bb.positional_arity
    tmll	%r11, 255
    ipm	%r0
    afi	%r0, 1879048192
    srl	%r0, 31
    llcr	%r2, %r10
    crjlh	%r2, %r0, .LBB1_40
# %bb.8:                                # %next.62
    llcr	%r2, %r11
    cijlh	%r2, 1, .LBB1_27
# %bb.9:                                # %next.66
    lrvg	%r0, 64(%r13)
    clgfi	%r0, 6
    lhi	%r0, 1
    jle	.LBB1_12
    j	.LBB1_40
.LBB1_10:                               # %next.51
    tmll	%r10, 255
    jne	.LBB1_40
# %bb.11:                               # %next.51
    tmll	%r11, 255
    lhi	%r0, 1
    je	.LBB1_40
.LBB1_12:                               # %next.81
    tmll	%r1, 2
    je	.LBB1_15
# %bb.13:                               # %next.85
    llcr	%r1, %r11
    cijh	%r1, 16, .LBB1_40
# %bb.14:                               # %next.85
    lhi	%r2, 1
    sll	%r2, 0(%r1)
    nilf	%r2, 65550
    je	.LBB1_40
.LBB1_15:                               # %bb.source_arch
    lrvg	%r2, 32(%r13)
    cgije	%r2, 0, .LBB1_19
# %bb.16:                               # %next.100
    cije	%r0, 0, .LBB1_40
# %bb.17:                               # %next.102
    llcr	%r0, %r11
    nilf	%r11, 254
    chi	%r11, 6
    ipm	%r1
    afi	%r1, -268435456
    chi	%r0, 16
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    rosbg	%r0, %r1, 63, 63, 33
    llgfr	%r3, %r0
    brasl	%r14, asmx_host_arch_flag@PLT
    cgije	%r2, 0, .LBB1_40
# %bb.18:                               # %next.118
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 96(%r13)
    srl	%r2, 24
    stc	%r14, 103(%r13)
    stc	%r5, 102(%r13)
    stc	%r4, 101(%r13)
    stc	%r3, 100(%r13)
    stc	%r2, 99(%r13)
    stc	%r1, 98(%r13)
    stc	%r0, 97(%r13)
.LBB1_19:                               # %bb.paths
    lrvg	%r11, 0(%r13)
    cgije	%r11, 0, .LBB1_40
# %bb.20:                               # %next.125
    lrvg	%r9, 56(%r13)
    lgrl	%r3, driver_ir@GOT
    lrvg	%r10, 8(%r13)
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgije	%r2, 0, .LBB1_29
.LBB1_21:                               # %bb.target_flags
    lrvg	%r9, 24(%r13)
    cgije	%r10, 0, .LBB1_32
# %bb.22:                               # %bb.normalize
    lgr	%r2, %r10
    brasl	%r14, asmx_target_triple@PLT
    lgr	%r10, %r2
    lr	%r0, %r10
    srl	%r0, 8
    lr	%r1, %r10
    srl	%r1, 16
    srlg	%r2, %r2, 32
    srlg	%r3, %r10, 40
    srlg	%r4, %r10, 48
    srlg	%r5, %r10, 56
    stc	%r10, 8(%r13)
    lr	%r14, %r10
    srl	%r14, 24
    stc	%r5, 15(%r13)
    stc	%r4, 14(%r13)
    stc	%r3, 13(%r13)
    stc	%r2, 12(%r13)
    stc	%r14, 11(%r13)
    stc	%r1, 10(%r13)
    stc	%r0, 9(%r13)
    cli	74(%r13), 0
    jlh	.LBB1_24
# %bb.23:                               # %next.171
    brasl	%r14, asmx_set_system_os@PLT
.LBB1_24:                               # %bb.classify
    lgr	%r2, %r10
    brasl	%r14, asmx_target_class@PLT
    stc	%r2, 104(%r13)
    cgije	%r9, 0, .LBB1_34
# %bb.25:                               # %next.179
    chi	%r2, 1
    ipm	%r0
    afi	%r0, -268435456
    srl	%r0, 31
    chi	%r2, 4
    ipm	%r1
    afi	%r1, -268435456
    rosbg	%r0, %r1, 63, 63, 33
    llgfr	%r3, %r0
    lgr	%r2, %r9
    brasl	%r14, asmx_host_arch_flag@PLT
    cgije	%r2, 0, .LBB1_40
# %bb.26:                               # %next.193
    lr	%r0, %r2
    srl	%r0, 8
    lr	%r1, %r2
    srl	%r1, 16
    srlg	%r3, %r2, 32
    srlg	%r4, %r2, 40
    srlg	%r5, %r2, 48
    srlg	%r14, %r2, 56
    stc	%r2, 88(%r13)
    srl	%r2, 24
    stc	%r14, 95(%r13)
    stc	%r5, 94(%r13)
    stc	%r4, 93(%r13)
    stc	%r3, 92(%r13)
    stc	%r2, 91(%r13)
    stc	%r1, 90(%r13)
    stc	%r0, 89(%r13)
    j	.LBB1_34
.LBB1_27:                               # %bb.external_signatures
    tmll	%r11, 255
    jne	.LBB1_12
# %bb.28:                               # %bb.external_signatures
    risbg	%r2, %r1, 61, 189, 0
    jlh	.LBB1_40
    j	.LBB1_12
.LBB1_29:                               # %next.137
    cgije	%r10, 0, .LBB1_40
# %bb.30:                               # %next.139
    lgrl	%r3, driver_obj@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_21
# %bb.31:                               # %next.147
    lgrl	%r3, driver_asm@GOT
    lgr	%r2, %r9
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_21
    j	.LBB1_40
.LBB1_32:                               # %next.159
    cgijlh	%r9, 0, .LBB1_40
# %bb.33:
    lghi	%r10, 0
.LBB1_34:                               # %bb.open_input
    lrvg	%r9, 48(%r13)
    cgije	%r9, 0, .LBB1_37
# %bb.35:                               # %next.200
    lgr	%r2, %r11
    lgr	%r3, %r9
    brasl	%r14, asmx_host_path_status@PLT
    cije	%r2, -1, .LBB1_40
# %bb.36:                               # %next.200
    cijlh	%r2, 0, .LBB1_44
.LBB1_37:                               # %bb.read_source
    lgrl	%r3, driver_read_mode@GOT
    lgr	%r2, %r11
    brasl	%r14, fopen@PLT
    cgije	%r2, 0, .LBB1_40
# %bb.38:                               # %next.219
    lgr	%r7, %r2
    lghi	%r3, 0
    lghi	%r4, 0
    brasl	%r14, fseek@PLT
    cije	%r2, 0, .LBB1_46
# %bb.39:                               # %bb.close_input
    lgr	%r2, %r7
    brasl	%r14, fclose@PLT
.LBB1_40:                               # %bb.unsupported
    lgrl	%r2, driver_quiet@GOT
    brasl	%r14, getenv@PLT
    lhi	%r12, 125
    cgijlh	%r2, 0, .LBB1_43
# %bb.41:                               # %next.326
    lgrl	%r3, driver_write_mode@GOT
    lghi	%r2, 2
    brasl	%r14, fdopen@PLT
    cgije	%r2, 0, .LBB1_43
# %bb.42:                               # %next.7.i
    lgr	%r13, %r2
    lgrl	%r2, driver_unsupported@GOT
    lghi	%r3, 76
    lghi	%r4, 1
    lgr	%r5, %r13
    brasl	%r14, fwrite@PLT
    lgr	%r2, %r13
    brasl	%r14, fflush@PLT
.LBB1_43:                               # %common.ret
    llgfr	%r2, %r12
    lmg	%r6, %r15, 208(%r15)
    br	%r14
.LBB1_44:                               # %bb.same_file
    lgrl	%r2, driver_same_file@GOT
.LBB1_45:                               # %next.314
    brasl	%r14, driver_diagnostic@PLT
    lhi	%r12, 1
    j	.LBB1_43
.LBB1_46:                               # %next.226
    lg	%r8, 320(%r15)
    lghi	%r4, 8192
    lgr	%r2, %r7
    lgr	%r3, %r8
    brasl	%r14, asmx_host_snapshot@PLT
    lgr	%r6, %r2
    lgr	%r2, %r7
    brasl	%r14, fclose@PLT
    cgije	%r6, 0, .LBB1_40
# %bb.47:                               # %next.237
    lgr	%r2, %r6
    brasl	%r14, asmx_host_compile_source@PLT
    cgije	%r2, 0, .LBB1_52
# %bb.48:                               # %next.242
    lgr	%r7, %r2
    lghi	%r3, 0
    lghi	%r4, 0
    brasl	%r14, fseek@PLT
    cijlh	%r2, 0, .LBB1_59
# %bb.49:                               # %next.249
    cgijlh	%r10, 0, .LBB1_58
# %bb.50:                               # %bb.copy_ir
    lgrl	%r3, driver_write_mode@GOT
    cgije	%r9, 0, .LBB1_54
# %bb.51:                               # %next.271
    lgr	%r2, %r9
    brasl	%r14, fopen@PLT
    j	.LBB1_55
.LBB1_52:                               # %bb.invalid_source
    lgrl	%r2, driver_quiet@GOT
    brasl	%r14, getenv@PLT
    lhi	%r12, 125
    cgijlh	%r2, 0, .LBB1_43
# %bb.53:                               # %next.311
    brasl	%r14, asmx_host_compile_diagnostic@PLT
    cgijlh	%r2, 0, .LBB1_45
    j	.LBB1_40
.LBB1_54:                               # %bb.stdout
    lghi	%r2, 1
    brasl	%r14, fdopen@PLT
.LBB1_55:                               # %bb.copy
    ltgr	%r13, %r2
    je	.LBB1_59
# %bb.56:                               # %next.282
    lghi	%r5, 8192
    lgr	%r2, %r7
    lgr	%r3, %r13
    lgr	%r4, %r8
    brasl	%r14, asmx_host_copy_stream@PLT
    cijlh	%r2, 0, .LBB1_59
# %bb.57:                               # %next.292
    lgr	%r2, %r13
    brasl	%r14, fflush@PLT
    lhi	%r12, 0
    cije	%r2, 0, .LBB1_43
    j	.LBB1_59
.LBB1_58:                               # %next.251
    lrvg	%r4, 88(%r13)
    la	%r5, 112(%r13)
    lgr	%r2, %r7
    lgr	%r3, %r13
    lgr	%r6, %r12
    brasl	%r14, asmx_host_codegen@PLT
    lrvg	%r11, 16(%r13)
.LBB1_59:                               # %bb.io_error
    lgr	%r2, %r11
    brasl	%r14, perror@PLT
    lhi	%r12, 1
    j	.LBB1_43
.Lfunc_end1:
    .size	asmx_host_main, .Lfunc_end1-asmx_host_main
    .cfi_endproc
                                        # -- End function
    .type	driver_usage,@object            # @driver_usage
    .section	.rodata,"a",@progbits
    .globl	driver_usage
driver_usage:
    .asciz	"usage: asmx INPUT [OPTIONS]\nCompile portable assembly or translate supported native assembly.\n\n  --target TRIPLE      target CPU or Clang target triple\n  --emit asm|obj|ir    output optimized assembly, object code, or LLVM IR\n  -o PATH              write output to a file\n  --from ARCH          source instruction set for native input\n  --args COUNT         positional integer signature for one native function\n  --signature DECL     declare NAME=COUNT, or NAME=TYPE(TYPES) for a typed function\n  --extern DECL        declare a separately linked function, using the same syntax\n  --extern-data NAME   declare an external data symbol\n  --indirect DECL      declare LINE=TYPE(TYPES) for a native indirect call\n  --source-march ISA   source architecture features for the input assembler\n  --march ISA          target architecture features for Clang\n  --clang PATH         select the Clang executable\n  --os-runtime MODE    select system or external OS bindings\n  --os-sysroot PATH    select a target sysroot for OS SDK bindings\n  --version            print the compiler version\n  -h, --help           show this help"
    .size	driver_usage, 1113

    .type	driver_version,@object          # @driver_version
    .globl	driver_version
driver_version:
    .asciz	"asmx 0.1.0"
    .size	driver_version, 11

    .type	driver_quiet,@object            # @driver_quiet
    .globl	driver_quiet
driver_quiet:
    .asciz	"ASMX_REFERENCE_FALLBACK"
    .size	driver_quiet, 24

    .type	driver_unsupported,@object      # @driver_unsupported
    .globl	driver_unsupported
driver_unsupported:
    .asciz	"asmx: input or options are outside the assembly compiler's supported subset\n"
    .size	driver_unsupported, 77

    .type	driver_same_file,@object        # @driver_same_file
    .globl	driver_same_file
driver_same_file:
    .asciz	"asmx: output would overwrite the input\n"
    .size	driver_same_file, 40

    .type	driver_read_mode,@object        # @driver_read_mode
    .globl	driver_read_mode
driver_read_mode:
    .asciz	"r"
    .size	driver_read_mode, 2

    .type	driver_write_mode,@object       # @driver_write_mode
    .globl	driver_write_mode
driver_write_mode:
    .asciz	"wb"
    .size	driver_write_mode, 3

    .type	driver_ir,@object               # @driver_ir
    .globl	driver_ir
driver_ir:
    .asciz	"ir"
    .size	driver_ir, 3

    .type	driver_asm,@object              # @driver_asm
    .globl	driver_asm
driver_asm:
    .asciz	"asm"
    .size	driver_asm, 4

    .type	driver_obj,@object              # @driver_obj
    .globl	driver_obj
driver_obj:
    .asciz	"obj"
    .size	driver_obj, 4

    .section	".note.GNU-stack","",@progbits
