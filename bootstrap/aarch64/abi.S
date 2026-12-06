    .file	"<stdin>"
    .text
    .globl	asmx_llvm_type                  // -- Begin function asmx_llvm_type
    .p2align	2
    .type	asmx_llvm_type,@function
asmx_llvm_type:                         // @asmx_llvm_type
// %bb.0:                               // %entry
    sub	x8, x0, #1
    cmp	x8, #17
    b.hi	.LBB0_2
// %bb.1:                               // %switch.lookup
    adrp	x9, .Lswitch.table.asmx_llvm_type
    add	x9, x9, :lo12:.Lswitch.table.asmx_llvm_type
    ldr	x0, [x9, x8, lsl #3]
    ret
.LBB0_2:
    mov	x0, xzr
    ret
.Lfunc_end0:
    .size	asmx_llvm_type, .Lfunc_end0-asmx_llvm_type
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_llvm_contract
.LCPI1_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI1_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI1_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_llvm_contract
    .p2align	2
    .type	asmx_llvm_contract,@function
asmx_llvm_contract:                     // @asmx_llvm_contract
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    cmp	x0, #6
    b.ls	.LBB1_7
// %bb.1:                               // %bb.vector_type
    cmp	x1, #3
    b.eq	.LBB1_16
// %bb.2:                               // %bb.vector_type
    cmp	x1, #1
    b.ne	.LBB1_4
// %bb.3:                               // %next.119
    cmp	x0, #13
    b.lo	.LBB1_18
.LBB1_4:                                // %bb.plain_vector
    sub	x9, x0, #7
    cmp	x9, #11
    b.hi	.LBB1_17
// %bb.5:                               // %bb.plain_vector
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_i8x16
    adrp	x10, .LJTI1_0
    add	x10, x10, :lo12:.LJTI1_0
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_i8x16]
    adr	x11, .LBB1_6
    ldrb	w12, [x10, x9]
    add	x11, x11, x12, lsl #2
    mov	x9, x8
    br	x11
.LBB1_6:                                // %bb.i16x8.i26
    adrp	x0, :got:abi_i16x8
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_i16x8]
    b	.LBB1_43
.LBB1_7:                                // %next.67
    cmp	x0, #3
    b.gt	.LBB1_12
// %bb.8:                               // %next.67
    cmp	x0, #1
    b.eq	.LBB1_19
// %bb.9:                               // %next.67
    cmp	x0, #2
    b.eq	.LBB1_21
// %bb.10:                              // %next.67
    cmp	x0, #3
    b.ne	.LBB1_17
// %bb.11:                              // %bb.pointer.i
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_pointer
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_pointer]
    mov	x9, x8
    b	.LBB1_43
.LBB1_12:                               // %next.67
    cmp	x0, #4
    b.eq	.LBB1_20
// %bb.13:                              // %next.67
    cmp	x0, #5
    b.eq	.LBB1_28
// %bb.14:                              // %next.67
    cmp	x0, #6
    b.ne	.LBB1_17
// %bb.15:                              // %bb.void.i
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_void
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_void]
    mov	x9, x8
    b	.LBB1_43
.LBB1_16:
    adrp	x9, :got:abi_inreg_prefix
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_pair
    ldr	x9, [x9, :got_lo12:abi_inreg_prefix]
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_pair]
    b	.LBB1_43
.LBB1_17:                               // %bb.invalid.i
    adrp	x8, :got:abi_none
    mov	x0, xzr
    ldr	x8, [x8, :got_lo12:abi_none]
    mov	x9, x8
    b	.LBB1_43
.LBB1_18:
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_i128
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_i128]
    mov	x9, x8
    b	.LBB1_43
.LBB1_19:
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_i64
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_i64]
    mov	x9, x8
    b	.LBB1_43
.LBB1_20:                               // %bb.float.i
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_float
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_float]
    mov	x9, x8
    b	.LBB1_43
.LBB1_21:                               // %asmx_llvm_type.exit
    cbz	x3, .LBB1_29
// %bb.22:                              // %next.76
    cmp	x2, #1
    b.eq	.LBB1_42
// %bb.23:                              // %next.76
    mov	x19, x4
    cmp	x2, #2
    b.eq	.LBB1_30
// %bb.24:                              // %next.84
    adrp	x1, :got:abi_riscv64
    mov	x0, x3
    mov	w2, #8                          // =0x8
    ldr	x1, [x1, :got_lo12:abi_riscv64]
    mov	x20, x3
    bl	strncmp
    cbz	w0, .LBB1_30
// %bb.25:                              // %next.93
    adrp	x1, :got:abi_loongarch64
    mov	x0, x20
    mov	w2, #12                         // =0xc
    ldr	x1, [x1, :got_lo12:abi_loongarch64]
    bl	strncmp
    cbz	w0, .LBB1_30
// %bb.26:                              // %next.102
    adrp	x1, :got:abi_s390x
    mov	x0, x20
    mov	w2, #6                          // =0x6
    ldr	x1, [x1, :got_lo12:abi_s390x]
    bl	strncmp
    cbz	w0, .LBB1_30
// %bb.27:
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_i32
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_i32]
    mov	x9, x8
    b	.LBB1_31
.LBB1_28:                               // %bb.double.i
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_double
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_double]
    mov	x9, x8
    b	.LBB1_43
.LBB1_29:
    adrp	x8, :got:abi_none
    adrp	x0, :got:abi_i32
    ldr	x8, [x8, :got_lo12:abi_none]
    ldr	x0, [x0, :got_lo12:abi_i32]
    mov	x9, x8
    b	.LBB1_43
.LBB1_30:                               // %bb.signed
    adrp	x9, :got:abi_signed_prefix
    adrp	x8, :got:abi_signed_suffix
    adrp	x0, :got:abi_i32
    ldr	x9, [x9, :got_lo12:abi_signed_prefix]
    ldr	x8, [x8, :got_lo12:abi_signed_suffix]
    ldr	x0, [x0, :got_lo12:abi_i32]
.LBB1_31:                               // %bb.done
    mov	x4, x19
    b	.LBB1_43
.LBB1_32:                               // %bb.f64x4.i15
    adrp	x0, :got:abi_f64x4
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_f64x4]
    b	.LBB1_43
.LBB1_33:                               // %bb.f32x4.i23
    adrp	x0, :got:abi_f32x4
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_f32x4]
    b	.LBB1_43
.LBB1_34:                               // %bb.i64x4.i18
    adrp	x0, :got:abi_i64x4
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_i64x4]
    b	.LBB1_43
.LBB1_35:                               // %bb.i32x4.i25
    adrp	x0, :got:abi_i32x4
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_i32x4]
    b	.LBB1_43
.LBB1_36:                               // %bb.i64x2.i24
    adrp	x0, :got:abi_i64x2
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_i64x2]
    b	.LBB1_43
.LBB1_37:                               // %bb.i16x16.i20
    adrp	x0, :got:abi_i16x16
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_i16x16]
    b	.LBB1_43
.LBB1_38:                               // %bb.f64x2.i22
    adrp	x0, :got:abi_f64x2
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_f64x2]
    b	.LBB1_43
.LBB1_39:                               // %bb.i8x32.i21
    adrp	x0, :got:abi_i8x32
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_i8x32]
    b	.LBB1_43
.LBB1_40:                               // %bb.f32x8.i17
    adrp	x0, :got:abi_f32x8
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_f32x8]
    b	.LBB1_43
.LBB1_41:                               // %bb.i32x8.i19
    adrp	x0, :got:abi_i32x8
    mov	x9, x8
    ldr	x0, [x0, :got_lo12:abi_i32x8]
    b	.LBB1_43
.LBB1_42:
    adrp	x9, :got:abi_zero_prefix
    adrp	x8, :got:abi_zero_suffix
    adrp	x0, :got:abi_i32
    ldr	x9, [x9, :got_lo12:abi_zero_prefix]
    ldr	x8, [x8, :got_lo12:abi_zero_suffix]
    ldr	x0, [x0, :got_lo12:abi_i32]
.LBB1_43:                               // %bb.done
    adrp	x10, .LCPI1_0
    adrp	x11, .LCPI1_1
    dup	v0.2d, x9
    adrp	x9, .LCPI1_2
    dup	v3.2d, x8
    adrp	x8, .LCPI1_3
    ldr	q1, [x10, :lo12:.LCPI1_0]
    ldr	q2, [x11, :lo12:.LCPI1_1]
    ldr	q4, [x9, :lo12:.LCPI1_2]
    ldr	q5, [x8, :lo12:.LCPI1_3]
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x4]
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end1:
    .size	asmx_llvm_contract, .Lfunc_end1-asmx_llvm_contract
    .cfi_endproc
    .section	.rodata,"a",@progbits
.LJTI1_0:
    .byte	(.LBB1_43-.LBB1_6)>>2
    .byte	(.LBB1_6-.LBB1_6)>>2
    .byte	(.LBB1_35-.LBB1_6)>>2
    .byte	(.LBB1_36-.LBB1_6)>>2
    .byte	(.LBB1_33-.LBB1_6)>>2
    .byte	(.LBB1_38-.LBB1_6)>>2
    .byte	(.LBB1_39-.LBB1_6)>>2
    .byte	(.LBB1_37-.LBB1_6)>>2
    .byte	(.LBB1_41-.LBB1_6)>>2
    .byte	(.LBB1_34-.LBB1_6)>>2
    .byte	(.LBB1_40-.LBB1_6)>>2
    .byte	(.LBB1_32-.LBB1_6)>>2
                                        // -- End function
    .type	abi_i64,@object                 // @abi_i64
    .globl	abi_i64
abi_i64:
    .asciz	"i64"
    .size	abi_i64, 4

    .type	abi_i32,@object                 // @abi_i32
    .globl	abi_i32
abi_i32:
    .asciz	"i32"
    .size	abi_i32, 4

    .type	abi_i128,@object                // @abi_i128
    .globl	abi_i128
abi_i128:
    .asciz	"i128"
    .size	abi_i128, 5

    .type	abi_pointer,@object             // @abi_pointer
    .globl	abi_pointer
abi_pointer:
    .asciz	"ptr"
    .size	abi_pointer, 4

    .type	abi_float,@object               // @abi_float
    .globl	abi_float
abi_float:
    .asciz	"float"
    .size	abi_float, 6

    .type	abi_double,@object              // @abi_double
    .globl	abi_double
abi_double:
    .asciz	"double"
    .size	abi_double, 7

    .type	abi_void,@object                // @abi_void
    .globl	abi_void
abi_void:
    .asciz	"void"
    .size	abi_void, 5

    .type	abi_i8x16,@object               // @abi_i8x16
    .globl	abi_i8x16
abi_i8x16:
    .asciz	"<16 x i8>"
    .size	abi_i8x16, 10

    .type	abi_i16x8,@object               // @abi_i16x8
    .globl	abi_i16x8
abi_i16x8:
    .asciz	"<8 x i16>"
    .size	abi_i16x8, 10

    .type	abi_i32x4,@object               // @abi_i32x4
    .globl	abi_i32x4
abi_i32x4:
    .asciz	"<4 x i32>"
    .size	abi_i32x4, 10

    .type	abi_i64x2,@object               // @abi_i64x2
    .globl	abi_i64x2
abi_i64x2:
    .asciz	"<2 x i64>"
    .size	abi_i64x2, 10

    .type	abi_f32x4,@object               // @abi_f32x4
    .globl	abi_f32x4
abi_f32x4:
    .asciz	"<4 x float>"
    .size	abi_f32x4, 12

    .type	abi_f64x2,@object               // @abi_f64x2
    .globl	abi_f64x2
abi_f64x2:
    .asciz	"<2 x double>"
    .size	abi_f64x2, 13

    .type	abi_i8x32,@object               // @abi_i8x32
    .globl	abi_i8x32
abi_i8x32:
    .asciz	"<32 x i8>"
    .size	abi_i8x32, 10

    .type	abi_i16x16,@object              // @abi_i16x16
    .globl	abi_i16x16
abi_i16x16:
    .asciz	"<16 x i16>"
    .size	abi_i16x16, 11

    .type	abi_i32x8,@object               // @abi_i32x8
    .globl	abi_i32x8
abi_i32x8:
    .asciz	"<8 x i32>"
    .size	abi_i32x8, 10

    .type	abi_i64x4,@object               // @abi_i64x4
    .globl	abi_i64x4
abi_i64x4:
    .asciz	"<4 x i64>"
    .size	abi_i64x4, 10

    .type	abi_f32x8,@object               // @abi_f32x8
    .globl	abi_f32x8
abi_f32x8:
    .asciz	"<8 x float>"
    .size	abi_f32x8, 12

    .type	abi_f64x4,@object               // @abi_f64x4
    .globl	abi_f64x4
abi_f64x4:
    .asciz	"<4 x double>"
    .size	abi_f64x4, 13

    .type	abi_pair,@object                // @abi_pair
    .globl	abi_pair
abi_pair:
    .asciz	"{ i64, i64 }"
    .size	abi_pair, 13

    .type	abi_none,@object                // @abi_none
    .globl	abi_none
abi_none:
    .zero	1
    .size	abi_none, 1

    .type	abi_inreg_prefix,@object        // @abi_inreg_prefix
    .globl	abi_inreg_prefix
abi_inreg_prefix:
    .asciz	"inreg "
    .size	abi_inreg_prefix, 7

    .type	abi_signed_prefix,@object       // @abi_signed_prefix
    .globl	abi_signed_prefix
abi_signed_prefix:
    .asciz	"signext "
    .size	abi_signed_prefix, 9

    .type	abi_signed_suffix,@object       // @abi_signed_suffix
    .globl	abi_signed_suffix
abi_signed_suffix:
    .asciz	" signext"
    .size	abi_signed_suffix, 9

    .type	abi_zero_prefix,@object         // @abi_zero_prefix
    .globl	abi_zero_prefix
abi_zero_prefix:
    .asciz	"zeroext "
    .size	abi_zero_prefix, 9

    .type	abi_zero_suffix,@object         // @abi_zero_suffix
    .globl	abi_zero_suffix
abi_zero_suffix:
    .asciz	" zeroext"
    .size	abi_zero_suffix, 9

    .type	abi_riscv64,@object             // @abi_riscv64
    .globl	abi_riscv64
abi_riscv64:
    .asciz	"riscv64-"
    .size	abi_riscv64, 9

    .type	abi_loongarch64,@object         // @abi_loongarch64
    .globl	abi_loongarch64
abi_loongarch64:
    .asciz	"loongarch64-"
    .size	abi_loongarch64, 13

    .type	abi_s390x,@object               // @abi_s390x
    .globl	abi_s390x
abi_s390x:
    .asciz	"s390x-"
    .size	abi_s390x, 7

    .type	.Lswitch.table.asmx_llvm_type,@object // @switch.table.asmx_llvm_type
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_llvm_type:
    .xword	abi_i64
    .xword	abi_i32
    .xword	abi_pointer
    .xword	abi_float
    .xword	abi_double
    .xword	abi_void
    .xword	abi_i8x16
    .xword	abi_i16x8
    .xword	abi_i32x4
    .xword	abi_i64x2
    .xword	abi_f32x4
    .xword	abi_f64x2
    .xword	abi_i8x32
    .xword	abi_i16x16
    .xword	abi_i32x8
    .xword	abi_i64x4
    .xword	abi_f32x8
    .xword	abi_f64x4
    .size	.Lswitch.table.asmx_llvm_type, 144

    .section	".note.GNU-stack","",@progbits
