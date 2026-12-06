    .file	"<stdin>"
    .text
    .globl	asmx_llvm_type                  # -- Begin function asmx_llvm_type
    .p2align	1
    .type	asmx_llvm_type,@function
asmx_llvm_type:                         # @asmx_llvm_type
# %bb.0:                                # %entry
    aghi	%r2, -1
    lghi	%r0, 0
    clgijh	%r2, 17, .LBB0_2
# %bb.1:                                # %switch.lookup
    sllg	%r1, %r2, 3
    larl	%r2, .Lswitch.table.asmx_llvm_type
    lg	%r0, 0(%r1,%r2)
.LBB0_2:                                # %common.ret
    lgr	%r2, %r0
    br	%r14
.Lfunc_end0:
    .size	asmx_llvm_type, .Lfunc_end0-asmx_llvm_type
                                        # -- End function
    .globl	asmx_llvm_contract              # -- Begin function asmx_llvm_contract
    .p2align	1
    .type	asmx_llvm_contract,@function
asmx_llvm_contract:                     # @asmx_llvm_contract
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
    clgijle	%r2, 6, .LBB1_7
# %bb.1:                                # %bb.vector_type
    cgije	%r3, 3, .LBB1_16
# %bb.2:                                # %bb.vector_type
    cgijlh	%r3, 1, .LBB1_4
# %bb.3:                                # %next.119
    clgijl	%r2, 13, .LBB1_18
.LBB1_4:                                # %bb.plain_vector
    aghi	%r2, -7
    clgijh	%r2, 11, .LBB1_17
# %bb.5:                                # %bb.plain_vector
    lgrl	%r13, abi_none@GOT
    sllg	%r1, %r2, 2
    larl	%r3, .LJTI1_1
    agf	%r3, 0(%r1,%r3)
    lgrl	%r2, abi_i8x16@GOT
    lgr	%r0, %r13
    br	%r3
.LBB1_6:                                # %bb.i16x8.i26
    lgrl	%r2, abi_i16x8@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_7:                                # %next.67
    aghi	%r2, -1
    clgijh	%r2, 5, .LBB1_17
# %bb.8:                                # %next.67
    lgrl	%r13, abi_none@GOT
    sllg	%r1, %r2, 2
    larl	%r3, .LJTI1_0
    agf	%r3, 0(%r1,%r3)
    lgrl	%r2, abi_i64@GOT
    lgr	%r0, %r13
    br	%r3
.LBB1_9:                                # %asmx_llvm_type.exit
    lgrl	%r2, abi_i32@GOT
    cgije	%r5, 0, .LBB1_23
# %bb.10:                               # %next.76
    cgije	%r4, 1, .LBB1_36
# %bb.11:                               # %next.76
    lgr	%r12, %r2
    cgije	%r4, 2, .LBB1_24
# %bb.12:                               # %next.84
    lgrl	%r3, abi_riscv64@GOT
    lghi	%r4, 8
    lgr	%r2, %r5
    lgr	%r11, %r5
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB1_24
# %bb.13:                               # %next.93
    lgrl	%r3, abi_loongarch64@GOT
    lghi	%r4, 12
    lgr	%r2, %r11
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB1_24
# %bb.14:                               # %next.102
    lgrl	%r3, abi_s390x@GOT
    lghi	%r4, 6
    lgr	%r2, %r11
    brasl	%r14, strncmp@PLT
    cije	%r2, 0, .LBB1_24
# %bb.15:
    lgr	%r0, %r13
    j	.LBB1_25
.LBB1_16:
    lgrl	%r0, abi_inreg_prefix@GOT
    lgrl	%r13, abi_none@GOT
    lgrl	%r2, abi_pair@GOT
    j	.LBB1_37
.LBB1_17:                               # %bb.invalid.i
    lgrl	%r13, abi_none@GOT
    lghi	%r2, 0
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_18:
    lgrl	%r13, abi_none@GOT
    lgrl	%r2, abi_i128@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_19:                               # %bb.double.i
    lgrl	%r2, abi_double@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_20:                               # %bb.pointer.i
    lgrl	%r2, abi_pointer@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_21:                               # %bb.float.i
    lgrl	%r2, abi_float@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_22:                               # %bb.void.i
    lgrl	%r2, abi_void@GOT
.LBB1_23:
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_24:                               # %bb.signed
    lgrl	%r0, abi_signed_prefix@GOT
    lgrl	%r13, abi_signed_suffix@GOT
.LBB1_25:                               # %bb.done
    lgr	%r2, %r12
    j	.LBB1_37
.LBB1_26:                               # %bb.f64x4.i15
    lgrl	%r2, abi_f64x4@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_27:                               # %bb.f32x4.i23
    lgrl	%r2, abi_f32x4@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_28:                               # %bb.i64x4.i18
    lgrl	%r2, abi_i64x4@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_29:                               # %bb.i32x4.i25
    lgrl	%r2, abi_i32x4@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_30:                               # %bb.i64x2.i24
    lgrl	%r2, abi_i64x2@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_31:                               # %bb.i16x16.i20
    lgrl	%r2, abi_i16x16@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_32:                               # %bb.f64x2.i22
    lgrl	%r2, abi_f64x2@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_33:                               # %bb.i8x32.i21
    lgrl	%r2, abi_i8x32@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_34:                               # %bb.f32x8.i17
    lgrl	%r2, abi_f32x8@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_35:                               # %bb.i32x8.i19
    lgrl	%r2, abi_i32x8@GOT
    lgr	%r0, %r13
    j	.LBB1_37
.LBB1_36:
    lgrl	%r0, abi_zero_prefix@GOT
    lgrl	%r13, abi_zero_suffix@GOT
.LBB1_37:                               # %bb.done
    lr	%r1, %r0
    srl	%r1, 8
    lr	%r3, %r0
    srl	%r3, 16
    srlg	%r4, %r0, 32
    srlg	%r5, %r0, 40
    srlg	%r14, %r0, 48
    srlg	%r12, %r0, 56
    stc	%r0, 0(%r6)
    srl	%r0, 24
    stc	%r12, 7(%r6)
    stc	%r14, 6(%r6)
    stc	%r5, 5(%r6)
    stc	%r4, 4(%r6)
    stc	%r0, 3(%r6)
    stc	%r3, 2(%r6)
    stc	%r1, 1(%r6)
    lr	%r0, %r13
    srl	%r0, 8
    lr	%r1, %r13
    srl	%r1, 16
    srlg	%r3, %r13, 32
    srlg	%r4, %r13, 40
    srlg	%r5, %r13, 48
    srlg	%r14, %r13, 56
    stc	%r13, 8(%r6)
    srl	%r13, 24
    stc	%r14, 15(%r6)
    stc	%r5, 14(%r6)
    stc	%r4, 13(%r6)
    stc	%r3, 12(%r6)
    stc	%r13, 11(%r6)
    stc	%r1, 10(%r6)
    stc	%r0, 9(%r6)
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_llvm_contract, .Lfunc_end1-asmx_llvm_contract
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_37-.LJTI1_0
    .long	.LBB1_9-.LJTI1_0
    .long	.LBB1_20-.LJTI1_0
    .long	.LBB1_21-.LJTI1_0
    .long	.LBB1_19-.LJTI1_0
    .long	.LBB1_22-.LJTI1_0
.LJTI1_1:
    .long	.LBB1_37-.LJTI1_1
    .long	.LBB1_6-.LJTI1_1
    .long	.LBB1_29-.LJTI1_1
    .long	.LBB1_30-.LJTI1_1
    .long	.LBB1_27-.LJTI1_1
    .long	.LBB1_32-.LJTI1_1
    .long	.LBB1_33-.LJTI1_1
    .long	.LBB1_31-.LJTI1_1
    .long	.LBB1_35-.LJTI1_1
    .long	.LBB1_28-.LJTI1_1
    .long	.LBB1_34-.LJTI1_1
    .long	.LBB1_26-.LJTI1_1
                                        # -- End function
    .type	abi_i64,@object                 # @abi_i64
    .globl	abi_i64
abi_i64:
    .asciz	"i64"
    .size	abi_i64, 4

    .type	abi_i32,@object                 # @abi_i32
    .globl	abi_i32
abi_i32:
    .asciz	"i32"
    .size	abi_i32, 4

    .type	abi_i128,@object                # @abi_i128
    .globl	abi_i128
abi_i128:
    .asciz	"i128"
    .size	abi_i128, 5

    .type	abi_pointer,@object             # @abi_pointer
    .globl	abi_pointer
abi_pointer:
    .asciz	"ptr"
    .size	abi_pointer, 4

    .type	abi_float,@object               # @abi_float
    .globl	abi_float
abi_float:
    .asciz	"float"
    .size	abi_float, 6

    .type	abi_double,@object              # @abi_double
    .globl	abi_double
abi_double:
    .asciz	"double"
    .size	abi_double, 7

    .type	abi_void,@object                # @abi_void
    .globl	abi_void
abi_void:
    .asciz	"void"
    .size	abi_void, 5

    .type	abi_i8x16,@object               # @abi_i8x16
    .globl	abi_i8x16
abi_i8x16:
    .asciz	"<16 x i8>"
    .size	abi_i8x16, 10

    .type	abi_i16x8,@object               # @abi_i16x8
    .globl	abi_i16x8
abi_i16x8:
    .asciz	"<8 x i16>"
    .size	abi_i16x8, 10

    .type	abi_i32x4,@object               # @abi_i32x4
    .globl	abi_i32x4
abi_i32x4:
    .asciz	"<4 x i32>"
    .size	abi_i32x4, 10

    .type	abi_i64x2,@object               # @abi_i64x2
    .globl	abi_i64x2
abi_i64x2:
    .asciz	"<2 x i64>"
    .size	abi_i64x2, 10

    .type	abi_f32x4,@object               # @abi_f32x4
    .globl	abi_f32x4
abi_f32x4:
    .asciz	"<4 x float>"
    .size	abi_f32x4, 12

    .type	abi_f64x2,@object               # @abi_f64x2
    .globl	abi_f64x2
abi_f64x2:
    .asciz	"<2 x double>"
    .size	abi_f64x2, 13

    .type	abi_i8x32,@object               # @abi_i8x32
    .globl	abi_i8x32
abi_i8x32:
    .asciz	"<32 x i8>"
    .size	abi_i8x32, 10

    .type	abi_i16x16,@object              # @abi_i16x16
    .globl	abi_i16x16
abi_i16x16:
    .asciz	"<16 x i16>"
    .size	abi_i16x16, 11

    .type	abi_i32x8,@object               # @abi_i32x8
    .globl	abi_i32x8
abi_i32x8:
    .asciz	"<8 x i32>"
    .size	abi_i32x8, 10

    .type	abi_i64x4,@object               # @abi_i64x4
    .globl	abi_i64x4
abi_i64x4:
    .asciz	"<4 x i64>"
    .size	abi_i64x4, 10

    .type	abi_f32x8,@object               # @abi_f32x8
    .globl	abi_f32x8
abi_f32x8:
    .asciz	"<8 x float>"
    .size	abi_f32x8, 12

    .type	abi_f64x4,@object               # @abi_f64x4
    .globl	abi_f64x4
abi_f64x4:
    .asciz	"<4 x double>"
    .size	abi_f64x4, 13

    .type	abi_pair,@object                # @abi_pair
    .globl	abi_pair
abi_pair:
    .asciz	"{ i64, i64 }"
    .size	abi_pair, 13

    .type	abi_none,@object                # @abi_none
    .globl	abi_none
abi_none:
    .space	1
    .size	abi_none, 1

    .type	abi_inreg_prefix,@object        # @abi_inreg_prefix
    .globl	abi_inreg_prefix
abi_inreg_prefix:
    .asciz	"inreg "
    .size	abi_inreg_prefix, 7

    .type	abi_signed_prefix,@object       # @abi_signed_prefix
    .globl	abi_signed_prefix
abi_signed_prefix:
    .asciz	"signext "
    .size	abi_signed_prefix, 9

    .type	abi_signed_suffix,@object       # @abi_signed_suffix
    .globl	abi_signed_suffix
abi_signed_suffix:
    .asciz	" signext"
    .size	abi_signed_suffix, 9

    .type	abi_zero_prefix,@object         # @abi_zero_prefix
    .globl	abi_zero_prefix
abi_zero_prefix:
    .asciz	"zeroext "
    .size	abi_zero_prefix, 9

    .type	abi_zero_suffix,@object         # @abi_zero_suffix
    .globl	abi_zero_suffix
abi_zero_suffix:
    .asciz	" zeroext"
    .size	abi_zero_suffix, 9

    .type	abi_riscv64,@object             # @abi_riscv64
    .globl	abi_riscv64
abi_riscv64:
    .asciz	"riscv64-"
    .size	abi_riscv64, 9

    .type	abi_loongarch64,@object         # @abi_loongarch64
    .globl	abi_loongarch64
abi_loongarch64:
    .asciz	"loongarch64-"
    .size	abi_loongarch64, 13

    .type	abi_s390x,@object               # @abi_s390x
    .globl	abi_s390x
abi_s390x:
    .asciz	"s390x-"
    .size	abi_s390x, 7

    .type	.Lswitch.table.asmx_llvm_type,@object # @switch.table.asmx_llvm_type
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_llvm_type:
    .quad	abi_i64
    .quad	abi_i32
    .quad	abi_pointer
    .quad	abi_float
    .quad	abi_double
    .quad	abi_void
    .quad	abi_i8x16
    .quad	abi_i16x8
    .quad	abi_i32x4
    .quad	abi_i64x2
    .quad	abi_f32x4
    .quad	abi_f64x2
    .quad	abi_i8x32
    .quad	abi_i16x16
    .quad	abi_i32x8
    .quad	abi_i64x4
    .quad	abi_f32x8
    .quad	abi_f64x4
    .size	.Lswitch.table.asmx_llvm_type, 144

    .section	".note.GNU-stack","",@progbits
