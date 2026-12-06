    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_llvm_type                 ; -- Begin function asmx_llvm_type
    .p2align	2
_asmx_llvm_type:                        ; @asmx_llvm_type
; %bb.0:                                ; %entry
    sub	x8, x0, #1
    cmp	x8, #17
    b.hi	LBB0_2
; %bb.1:                                ; %switch.lookup
Lloh0:
    adrp	x9, l_switch.table.asmx_llvm_type@PAGE
Lloh1:
    add	x9, x9, l_switch.table.asmx_llvm_type@PAGEOFF
    ldr	x0, [x9, x8, lsl #3]
    ret
LBB0_2:
    mov	x0, #0                          ; =0x0
    ret
    .loh AdrpAdd	Lloh0, Lloh1
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_llvm_contract
lCPI1_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI1_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI1_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI1_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_llvm_contract
    .p2align	2
_asmx_llvm_contract:                    ; @asmx_llvm_contract
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    cmp	x0, #6
    b.ls	LBB1_7
; %bb.1:                                ; %bb.vector_type
    cmp	x1, #3
    b.eq	LBB1_16
; %bb.2:                                ; %bb.vector_type
    cmp	x1, #1
    b.ne	LBB1_4
; %bb.3:                                ; %next.119
    cmp	x0, #13
    b.lo	LBB1_18
LBB1_4:                                 ; %bb.plain_vector
    sub	x9, x0, #7
    cmp	x9, #11
    b.hi	LBB1_17
; %bb.5:                                ; %bb.plain_vector
Lloh2:
    adrp	x8, _abi_none@PAGE
Lloh3:
    add	x8, x8, _abi_none@PAGEOFF
Lloh4:
    adrp	x0, _abi_i8x16@PAGE
Lloh5:
    add	x0, x0, _abi_i8x16@PAGEOFF
Lloh6:
    adrp	x10, LJTI1_0@PAGE
Lloh7:
    add	x10, x10, LJTI1_0@PAGEOFF
    adr	x11, LBB1_6
    ldrb	w12, [x10, x9]
    add	x11, x11, x12, lsl #2
    mov	x9, x8
    br	x11
LBB1_6:                                 ; %bb.i16x8.i26
Lloh8:
    adrp	x0, _abi_i16x8@PAGE
Lloh9:
    add	x0, x0, _abi_i16x8@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_7:                                 ; %next.67
    cmp	x0, #3
    b.gt	LBB1_12
; %bb.8:                                ; %next.67
    cmp	x0, #1
    b.eq	LBB1_19
; %bb.9:                                ; %next.67
    cmp	x0, #2
    b.eq	LBB1_21
; %bb.10:                               ; %next.67
    cmp	x0, #3
    b.ne	LBB1_17
; %bb.11:                               ; %bb.pointer.i
Lloh10:
    adrp	x8, _abi_none@PAGE
Lloh11:
    add	x8, x8, _abi_none@PAGEOFF
Lloh12:
    adrp	x0, _abi_pointer@PAGE
Lloh13:
    add	x0, x0, _abi_pointer@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_12:                                ; %next.67
    cmp	x0, #4
    b.eq	LBB1_20
; %bb.13:                               ; %next.67
    cmp	x0, #5
    b.eq	LBB1_28
; %bb.14:                               ; %next.67
    cmp	x0, #6
    b.ne	LBB1_17
; %bb.15:                               ; %bb.void.i
Lloh14:
    adrp	x8, _abi_none@PAGE
Lloh15:
    add	x8, x8, _abi_none@PAGEOFF
Lloh16:
    adrp	x0, _abi_void@PAGE
Lloh17:
    add	x0, x0, _abi_void@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_16:
Lloh18:
    adrp	x9, _abi_inreg_prefix@PAGE
Lloh19:
    add	x9, x9, _abi_inreg_prefix@PAGEOFF
Lloh20:
    adrp	x8, _abi_none@PAGE
Lloh21:
    add	x8, x8, _abi_none@PAGEOFF
Lloh22:
    adrp	x0, _abi_pair@PAGE
Lloh23:
    add	x0, x0, _abi_pair@PAGEOFF
    b	LBB1_43
LBB1_17:                                ; %bb.invalid.i
    mov	x0, #0                          ; =0x0
Lloh24:
    adrp	x8, _abi_none@PAGE
Lloh25:
    add	x8, x8, _abi_none@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_18:
Lloh26:
    adrp	x8, _abi_none@PAGE
Lloh27:
    add	x8, x8, _abi_none@PAGEOFF
Lloh28:
    adrp	x0, _abi_i128@PAGE
Lloh29:
    add	x0, x0, _abi_i128@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_19:
Lloh30:
    adrp	x8, _abi_none@PAGE
Lloh31:
    add	x8, x8, _abi_none@PAGEOFF
Lloh32:
    adrp	x0, _abi_i64@PAGE
Lloh33:
    add	x0, x0, _abi_i64@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_20:                                ; %bb.float.i
Lloh34:
    adrp	x8, _abi_none@PAGE
Lloh35:
    add	x8, x8, _abi_none@PAGEOFF
Lloh36:
    adrp	x0, _abi_float@PAGE
Lloh37:
    add	x0, x0, _abi_float@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_21:                                ; %asmx_llvm_type.exit
    cbz	x3, LBB1_29
; %bb.22:                               ; %next.76
    cmp	x2, #1
    b.eq	LBB1_42
; %bb.23:                               ; %next.76
    mov	x19, x4
    cmp	x2, #2
    b.eq	LBB1_30
; %bb.24:                               ; %next.84
Lloh38:
    adrp	x1, _abi_riscv64@PAGE
Lloh39:
    add	x1, x1, _abi_riscv64@PAGEOFF
    mov	x0, x3
    mov	w2, #8                          ; =0x8
    mov	x20, x3
    bl	_strncmp
    cbz	w0, LBB1_30
; %bb.25:                               ; %next.93
Lloh40:
    adrp	x1, _abi_loongarch64@PAGE
Lloh41:
    add	x1, x1, _abi_loongarch64@PAGEOFF
    mov	x0, x20
    mov	w2, #12                         ; =0xc
    bl	_strncmp
    cbz	w0, LBB1_30
; %bb.26:                               ; %next.102
Lloh42:
    adrp	x1, _abi_s390x@PAGE
Lloh43:
    add	x1, x1, _abi_s390x@PAGEOFF
    mov	x0, x20
    mov	w2, #6                          ; =0x6
    bl	_strncmp
    cbz	w0, LBB1_30
; %bb.27:
Lloh44:
    adrp	x8, _abi_none@PAGE
Lloh45:
    add	x8, x8, _abi_none@PAGEOFF
Lloh46:
    adrp	x0, _abi_i32@PAGE
Lloh47:
    add	x0, x0, _abi_i32@PAGEOFF
    mov	x9, x8
    b	LBB1_31
LBB1_28:                                ; %bb.double.i
Lloh48:
    adrp	x8, _abi_none@PAGE
Lloh49:
    add	x8, x8, _abi_none@PAGEOFF
Lloh50:
    adrp	x0, _abi_double@PAGE
Lloh51:
    add	x0, x0, _abi_double@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_29:
Lloh52:
    adrp	x8, _abi_none@PAGE
Lloh53:
    add	x8, x8, _abi_none@PAGEOFF
Lloh54:
    adrp	x0, _abi_i32@PAGE
Lloh55:
    add	x0, x0, _abi_i32@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_30:                                ; %bb.signed
Lloh56:
    adrp	x9, _abi_signed_prefix@PAGE
Lloh57:
    add	x9, x9, _abi_signed_prefix@PAGEOFF
Lloh58:
    adrp	x8, _abi_signed_suffix@PAGE
Lloh59:
    add	x8, x8, _abi_signed_suffix@PAGEOFF
Lloh60:
    adrp	x0, _abi_i32@PAGE
Lloh61:
    add	x0, x0, _abi_i32@PAGEOFF
LBB1_31:                                ; %bb.done
    mov	x4, x19
    b	LBB1_43
LBB1_32:                                ; %bb.f64x4.i15
Lloh62:
    adrp	x0, _abi_f64x4@PAGE
Lloh63:
    add	x0, x0, _abi_f64x4@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_33:                                ; %bb.f32x4.i23
Lloh64:
    adrp	x0, _abi_f32x4@PAGE
Lloh65:
    add	x0, x0, _abi_f32x4@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_34:                                ; %bb.i64x4.i18
Lloh66:
    adrp	x0, _abi_i64x4@PAGE
Lloh67:
    add	x0, x0, _abi_i64x4@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_35:                                ; %bb.i32x4.i25
Lloh68:
    adrp	x0, _abi_i32x4@PAGE
Lloh69:
    add	x0, x0, _abi_i32x4@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_36:                                ; %bb.i64x2.i24
Lloh70:
    adrp	x0, _abi_i64x2@PAGE
Lloh71:
    add	x0, x0, _abi_i64x2@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_37:                                ; %bb.i16x16.i20
Lloh72:
    adrp	x0, _abi_i16x16@PAGE
Lloh73:
    add	x0, x0, _abi_i16x16@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_38:                                ; %bb.f64x2.i22
Lloh74:
    adrp	x0, _abi_f64x2@PAGE
Lloh75:
    add	x0, x0, _abi_f64x2@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_39:                                ; %bb.i8x32.i21
Lloh76:
    adrp	x0, _abi_i8x32@PAGE
Lloh77:
    add	x0, x0, _abi_i8x32@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_40:                                ; %bb.f32x8.i17
Lloh78:
    adrp	x0, _abi_f32x8@PAGE
Lloh79:
    add	x0, x0, _abi_f32x8@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_41:                                ; %bb.i32x8.i19
Lloh80:
    adrp	x0, _abi_i32x8@PAGE
Lloh81:
    add	x0, x0, _abi_i32x8@PAGEOFF
    mov	x9, x8
    b	LBB1_43
LBB1_42:
Lloh82:
    adrp	x9, _abi_zero_prefix@PAGE
Lloh83:
    add	x9, x9, _abi_zero_prefix@PAGEOFF
Lloh84:
    adrp	x8, _abi_zero_suffix@PAGE
Lloh85:
    add	x8, x8, _abi_zero_suffix@PAGEOFF
Lloh86:
    adrp	x0, _abi_i32@PAGE
Lloh87:
    add	x0, x0, _abi_i32@PAGEOFF
LBB1_43:                                ; %bb.done
    dup.2d	v0, x9
Lloh88:
    adrp	x9, lCPI1_0@PAGE
Lloh89:
    ldr	q1, [x9, lCPI1_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh90:
    adrp	x9, lCPI1_1@PAGE
Lloh91:
    ldr	q3, [x9, lCPI1_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh92:
    adrp	x9, lCPI1_2@PAGE
Lloh93:
    ldr	q5, [x9, lCPI1_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh94:
    adrp	x9, lCPI1_3@PAGE
Lloh95:
    ldr	q7, [x9, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x4]
    dup.2d	v0, x8
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x4, #8]
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpLdr	Lloh94, Lloh95
    .loh AdrpAdrp	Lloh92, Lloh94
    .loh AdrpLdr	Lloh92, Lloh93
    .loh AdrpAdrp	Lloh90, Lloh92
    .loh AdrpLdr	Lloh90, Lloh91
    .loh AdrpAdrp	Lloh88, Lloh90
    .loh AdrpLdr	Lloh88, Lloh89
    .cfi_endproc
    .section	__TEXT,__const
LJTI1_0:
    .byte	(LBB1_43-LBB1_6)>>2
    .byte	(LBB1_6-LBB1_6)>>2
    .byte	(LBB1_35-LBB1_6)>>2
    .byte	(LBB1_36-LBB1_6)>>2
    .byte	(LBB1_33-LBB1_6)>>2
    .byte	(LBB1_38-LBB1_6)>>2
    .byte	(LBB1_39-LBB1_6)>>2
    .byte	(LBB1_37-LBB1_6)>>2
    .byte	(LBB1_41-LBB1_6)>>2
    .byte	(LBB1_34-LBB1_6)>>2
    .byte	(LBB1_40-LBB1_6)>>2
    .byte	(LBB1_32-LBB1_6)>>2
                                        ; -- End function
    .globl	_abi_i64                        ; @abi_i64
_abi_i64:
    .asciz	"i64"

    .globl	_abi_i32                        ; @abi_i32
_abi_i32:
    .asciz	"i32"

    .globl	_abi_i128                       ; @abi_i128
_abi_i128:
    .asciz	"i128"

    .globl	_abi_pointer                    ; @abi_pointer
_abi_pointer:
    .asciz	"ptr"

    .globl	_abi_float                      ; @abi_float
_abi_float:
    .asciz	"float"

    .globl	_abi_double                     ; @abi_double
_abi_double:
    .asciz	"double"

    .globl	_abi_void                       ; @abi_void
_abi_void:
    .asciz	"void"

    .globl	_abi_i8x16                      ; @abi_i8x16
_abi_i8x16:
    .asciz	"<16 x i8>"

    .globl	_abi_i16x8                      ; @abi_i16x8
_abi_i16x8:
    .asciz	"<8 x i16>"

    .globl	_abi_i32x4                      ; @abi_i32x4
_abi_i32x4:
    .asciz	"<4 x i32>"

    .globl	_abi_i64x2                      ; @abi_i64x2
_abi_i64x2:
    .asciz	"<2 x i64>"

    .globl	_abi_f32x4                      ; @abi_f32x4
_abi_f32x4:
    .asciz	"<4 x float>"

    .globl	_abi_f64x2                      ; @abi_f64x2
_abi_f64x2:
    .asciz	"<2 x double>"

    .globl	_abi_i8x32                      ; @abi_i8x32
_abi_i8x32:
    .asciz	"<32 x i8>"

    .globl	_abi_i16x16                     ; @abi_i16x16
_abi_i16x16:
    .asciz	"<16 x i16>"

    .globl	_abi_i32x8                      ; @abi_i32x8
_abi_i32x8:
    .asciz	"<8 x i32>"

    .globl	_abi_i64x4                      ; @abi_i64x4
_abi_i64x4:
    .asciz	"<4 x i64>"

    .globl	_abi_f32x8                      ; @abi_f32x8
_abi_f32x8:
    .asciz	"<8 x float>"

    .globl	_abi_f64x4                      ; @abi_f64x4
_abi_f64x4:
    .asciz	"<4 x double>"

    .globl	_abi_pair                       ; @abi_pair
_abi_pair:
    .asciz	"{ i64, i64 }"

    .globl	_abi_none                       ; @abi_none
_abi_none:
    .space	1

    .globl	_abi_inreg_prefix               ; @abi_inreg_prefix
_abi_inreg_prefix:
    .asciz	"inreg "

    .globl	_abi_signed_prefix              ; @abi_signed_prefix
_abi_signed_prefix:
    .asciz	"signext "

    .globl	_abi_signed_suffix              ; @abi_signed_suffix
_abi_signed_suffix:
    .asciz	" signext"

    .globl	_abi_zero_prefix                ; @abi_zero_prefix
_abi_zero_prefix:
    .asciz	"zeroext "

    .globl	_abi_zero_suffix                ; @abi_zero_suffix
_abi_zero_suffix:
    .asciz	" zeroext"

    .globl	_abi_riscv64                    ; @abi_riscv64
_abi_riscv64:
    .asciz	"riscv64-"

    .globl	_abi_loongarch64                ; @abi_loongarch64
_abi_loongarch64:
    .asciz	"loongarch64-"

    .globl	_abi_s390x                      ; @abi_s390x
_abi_s390x:
    .asciz	"s390x-"

    .section	__DATA,__const
    .p2align	3, 0x0                          ; @switch.table.asmx_llvm_type
l_switch.table.asmx_llvm_type:
    .quad	_abi_i64
    .quad	_abi_i32
    .quad	_abi_pointer
    .quad	_abi_float
    .quad	_abi_double
    .quad	_abi_void
    .quad	_abi_i8x16
    .quad	_abi_i16x8
    .quad	_abi_i32x4
    .quad	_abi_i64x2
    .quad	_abi_f32x4
    .quad	_abi_f64x2
    .quad	_abi_i8x32
    .quad	_abi_i16x16
    .quad	_abi_i32x8
    .quad	_abi_i64x4
    .quad	_abi_f32x8
    .quad	_abi_f64x4

.subsections_via_symbols
