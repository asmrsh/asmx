    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	windows_quote_argument;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	windows_quote_argument          // -- Begin function windows_quote_argument
    .p2align	2
windows_quote_argument:                 // @windows_quote_argument
// %bb.0:                               // %entry
    mov	w8, #34                         // =0x22
    strb	w8, [x0]
    mov	w8, #92                         // =0x5c
.LBB0_1:                                // %bb.next
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB0_3 Depth 2
                                        //     Child Loop BB0_6 Depth 2
    ldrb	w9, [x1]
    cmp	w9, #92
    b.ne	.LBB0_4
// %bb.2:                               // %next.11.preheader
                                        //   in Loop: Header=BB0_1 Depth=1
    mov	x10, xzr
.LBB0_3:                                // %next.11
                                        //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w9, [x1, #1]!
    add	x10, x10, #1
    cmp	w9, #92
    b.eq	.LBB0_3
    b	.LBB0_5
.LBB0_4:                                //   in Loop: Header=BB0_1 Depth=1
    mov	x10, xzr
.LBB0_5:                                //   in Loop: Header=BB0_1 Depth=1
    cmp	w9, #34
    fmov	s0, w9
    cset	w11, eq
    cmp	w9, #0
    csinc	w11, w11, wzr, ne
    cmp	w9, #34
    lsl	x10, x10, x11
    cinc	x10, x10, eq
    cbz	x10, .LBB0_7
.LBB0_6:                                // %next.34
                                        //   Parent Loop BB0_1 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    subs	x10, x10, #1
    strb	w8, [x0, #1]!
    b.ne	.LBB0_6
.LBB0_7:                                // %bb.write_byte.loopexit
                                        //   in Loop: Header=BB0_1 Depth=1
    add	x10, x0, #1
    cbz	w9, .LBB0_9
// %bb.8:                               // %next.42
                                        //   in Loop: Header=BB0_1 Depth=1
    str	b0, [x10]
    add	x1, x1, #1
    mov	x0, x10
    b	.LBB0_1
.LBB0_9:                                // %bb.finish
    mov	w8, #34                         // =0x22
    add	x0, x0, #2
    strb	w8, [x10]
    ret
                                        // -- End function
    .def	windows_command_line;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_command_line            // -- Begin function windows_command_line
    .p2align	2
windows_command_line:                   // @windows_command_line
.seh_proc windows_command_line
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x19, x0
    ldr	x0, [x0]
    cbz	x0, .LBB1_6
// %bb.1:                               // %next.61.preheader
    add	x21, x19, #8
    mov	w20, #1                         // =0x1
.LBB1_2:                                // %next.61
                                        // =>This Inner Loop Header: Depth=1
    bl	strlen
    cmp	x0, #32, lsl #12                // =131072
    b.hi	.LBB1_5
// %bb.3:                               // %next.68
                                        //   in Loop: Header=BB1_2 Depth=1
    add	x8, x20, x0, lsl #1
    add	x20, x8, #3
    cmp	x20, #64, lsl #12               // =262144
    b.hi	.LBB1_5
// %bb.4:                               // %bb.measure
                                        //   in Loop: Header=BB1_2 Depth=1
    ldr	x0, [x21], #8
    cbnz	x0, .LBB1_2
    b	.LBB1_7
.LBB1_5:
    mov	x0, xzr
    b	.LBB1_23
.LBB1_6:
    mov	w20, #1                         // =0x1
.LBB1_7:                                // %bb.allocate
    mov	x0, x20
    bl	malloc
    cbz	x0, .LBB1_23
// %bb.8:                               // %next.86
    ldr	x8, [x19]
    mov	x12, x0
    cbz	x8, .LBB1_22
// %bb.9:                               // %next.92.preheader
    mov	w9, #34                         // =0x22
    mov	w10, #92                        // =0x5c
    mov	w11, #32                        // =0x20
    mov	x13, x19
    mov	x12, x0
    b	.LBB1_11
.LBB1_10:                               // %windows_quote_argument.exit
                                        //   in Loop: Header=BB1_11 Depth=1
    strb	w9, [x15]
    add	x12, x12, #2
    ldr	x8, [x13, #8]!
    cbz	x8, .LBB1_22
.LBB1_11:                               // %next.92
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_14 Depth 2
                                        //       Child Loop BB1_16 Depth 3
                                        //       Child Loop BB1_19 Depth 3
    cmp	x13, x19
    b.eq	.LBB1_13
// %bb.12:                              // %next.97
                                        //   in Loop: Header=BB1_11 Depth=1
    strb	w11, [x12], #1
.LBB1_13:                               // %bb.encode
                                        //   in Loop: Header=BB1_11 Depth=1
    strb	w9, [x12]
.LBB1_14:                               // %bb.next.i
                                        //   Parent Loop BB1_11 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB1_16 Depth 3
                                        //       Child Loop BB1_19 Depth 3
    ldrb	w14, [x8]
    cmp	w14, #92
    b.ne	.LBB1_17
// %bb.15:                              // %next.11.i.preheader
                                        //   in Loop: Header=BB1_14 Depth=2
    mov	x15, xzr
.LBB1_16:                               // %next.11.i
                                        //   Parent Loop BB1_11 Depth=1
                                        //     Parent Loop BB1_14 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    ldrb	w14, [x8, #1]!
    add	x15, x15, #1
    cmp	w14, #92
    b.eq	.LBB1_16
    b	.LBB1_18
.LBB1_17:                               //   in Loop: Header=BB1_14 Depth=2
    mov	x15, xzr
.LBB1_18:                               //   in Loop: Header=BB1_14 Depth=2
    cmp	w14, #34
    fmov	s0, w14
    cset	w16, eq
    cmp	w14, #0
    csinc	w16, w16, wzr, ne
    cmp	w14, #34
    lsl	x15, x15, x16
    cinc	x15, x15, eq
    cbz	x15, .LBB1_20
.LBB1_19:                               // %next.34.i
                                        //   Parent Loop BB1_11 Depth=1
                                        //     Parent Loop BB1_14 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    subs	x15, x15, #1
    strb	w10, [x12, #1]!
    b.ne	.LBB1_19
.LBB1_20:                               // %bb.write_byte.i.loopexit
                                        //   in Loop: Header=BB1_14 Depth=2
    add	x15, x12, #1
    cbz	w14, .LBB1_10
// %bb.21:                              // %next.42.i
                                        //   in Loop: Header=BB1_14 Depth=2
    str	b0, [x15]
    add	x8, x8, #1
    mov	x12, x15
    b	.LBB1_14
.LBB1_22:                               // %bb.finish
    strb	wzr, [x12]
    mov	x19, x0
    bl	asmx_windows_wide
    mov	x20, x0
    mov	x0, x19
    bl	free
    mov	x0, x20
.LBB1_23:                               // %common.ret
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	windows_duplicate_stdio;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_duplicate_stdio         // -- Begin function windows_duplicate_stdio
    .p2align	2
windows_duplicate_stdio:                // @windows_duplicate_stdio
.seh_proc windows_duplicate_stdio
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x20, x3
    mov	x19, x2
    cbz	x0, .LBB2_3
// %bb.1:                               // %next.124
    bl	fileno
    bl	_get_osfhandle
    mov	x1, x0
    cbz	x0, .LBB2_4
.LBB2_2:                                // %next.137
    mov	x0, x20
    mov	x2, x20
    mov	x3, x19
    mov	w4, wzr
    mov	w5, #1                          // =0x1
    mov	w6, #2                          // =0x2
    bl	DuplicateHandle
    mov	w0, w0
    b	.LBB2_5
.LBB2_3:                                // %bb.standard
    mov	w8, #-10                        // =0xfffffff6
    sub	w0, w8, w1
    bl	GetStdHandle
    mov	x1, x0
    cbnz	x0, .LBB2_2
.LBB2_4:
    mov	x0, xzr
.LBB2_5:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_process;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_host_process
.LCPI3_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI3_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI3_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI3_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_host_process
    .p2align	2
asmx_host_process:                      // @asmx_host_process
.seh_proc asmx_host_process
// %bb.0:                               // %entry
    sub	sp, sp, #80
    .seh_stackalloc	80
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x30, [sp, #64]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 64
    .seh_endprologue
    mov	x0, x1
    mov	x21, x5
    mov	x22, x4
    mov	x24, x3
    mov	x25, x2
    bl	windows_command_line
    cbz	x0, .LBB3_3
// %bb.1:                               // %next.163
    adrp	x8, windows_process_storage+15
    add	x8, x8, :lo12:windows_process_storage+15
    mov	x19, x0
    and	x20, x8, #0xfffffffffffffff0
    mov	w1, wzr
    mov	w2, #136                        // =0x88
    mov	x0, x20
    bl	memset
    movi	v0.2s, #112
    movi	v1.2s, #1, lsl #8
    str	s0, [x20]
    str	s1, [x20, #60]
    bl	GetCurrentProcess
    mov	x23, x0
    cbz	x25, .LBB3_4
// %bb.2:                               // %next.124.i
    mov	x0, x25
    bl	fileno
    bl	_get_osfhandle
    mov	x1, x0
    cbnz	x0, .LBB3_5
    b	.LBB3_21
.LBB3_3:
    mov	x21, #-1                        // =0xffffffffffffffff
    b	.LBB3_28
.LBB3_4:                                // %bb.standard.i
    mov	w0, #-10                        // =0xfffffff6
    bl	GetStdHandle
    mov	x1, x0
    cbz	x0, .LBB3_21
.LBB3_5:                                // %windows_duplicate_stdio.exit
    add	x3, x20, #80
    mov	x0, x23
    mov	x2, x23
    mov	w4, wzr
    mov	w5, #1                          // =0x1
    mov	w6, #2                          // =0x2
    bl	DuplicateHandle
    cbz	w0, .LBB3_21
// %bb.6:                               // %next.192
    cbz	x24, .LBB3_8
// %bb.7:                               // %next.124.i49
    mov	x0, x24
    bl	fileno
    bl	_get_osfhandle
    mov	x1, x0
    cbnz	x0, .LBB3_9
    b	.LBB3_21
.LBB3_8:                                // %bb.standard.i60
    mov	w0, #-11                        // =0xfffffff5
    bl	GetStdHandle
    mov	x1, x0
    cbz	x0, .LBB3_21
.LBB3_9:                                // %windows_duplicate_stdio.exit62
    add	x3, x20, #88
    mov	x0, x23
    mov	x2, x23
    mov	w4, wzr
    mov	w5, #1                          // =0x1
    mov	w6, #2                          // =0x2
    bl	DuplicateHandle
    cbz	w0, .LBB3_21
// %bb.10:                              // %next.204
    cbz	x22, .LBB3_12
// %bb.11:                              // %next.124.i64
    mov	x0, x22
    bl	fileno
    bl	_get_osfhandle
    mov	x1, x0
    cbnz	x0, .LBB3_13
    b	.LBB3_21
.LBB3_12:                               // %bb.standard.i75
    mov	w0, #-12                        // =0xfffffff4
    bl	GetStdHandle
    mov	x1, x0
    cbz	x0, .LBB3_21
.LBB3_13:                               // %windows_duplicate_stdio.exit77
    add	x3, x20, #96
    mov	x0, x23
    mov	x2, x23
    mov	w4, wzr
    mov	w5, #1                          // =0x1
    mov	w6, #2                          // =0x2
    bl	DuplicateHandle
    cbz	w0, .LBB3_21
// %bb.14:                              // %next.216
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    mov	w1, #1                          // =0x1
    mov	w2, wzr
    mov	x3, x21
    str	d0, [x21]
    bl	InitializeProcThreadAttributeList
    ldr	x0, [x21]
    cbz	x0, .LBB3_21
// %bb.15:                              // %next.228
    bl	malloc
    cbz	x0, .LBB3_21
// %bb.16:                              // %next.233
    mov	w1, #1                          // =0x1
    mov	w2, wzr
    mov	x3, x21
    mov	x22, x0
    bl	InitializeProcThreadAttributeList
    cbz	w0, .LBB3_30
// %bb.17:                              // %next.242
    adrp	x8, .LCPI3_0
    dup	v0.2d, x22
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    add	x3, x20, #80
    mov	x0, x22
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	w1, wzr
    mov	w2, #131074                     // =0x20002
    mov	w4, #24                         // =0x18
    mov	x5, xzr
    mov	x6, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #104]
    bl	UpdateProcThreadAttribute
    cbz	w0, .LBB3_29
// %bb.18:                              // %next.257
    add	x8, x20, #112
    mov	x0, xzr
    mov	x2, xzr
    mov	x3, xzr
    mov	x6, xzr
    mov	x7, xzr
    mov	x1, x19
    mov	w4, #1                          // =0x1
    mov	w5, #524288                     // =0x80000
    stp	x20, x8, [sp]
    bl	CreateProcessW
    cbz	w0, .LBB3_29
// %bb.19:                              // %next.273
    ldr	x0, [x20, #120]
    bl	CloseHandle
    ldr	x23, [x20, #112]
    mov	w1, #-1                         // =0xffffffff
    mov	x0, x23
    bl	WaitForSingleObject
    cbz	w0, .LBB3_31
.LBB3_20:
    mov	x21, #-1                        // =0xffffffffffffffff
    b	.LBB3_33
.LBB3_21:
    mov	x21, #-1                        // =0xffffffffffffffff
    ldur	x0, [x20, #80]
    cbz	x0, .LBB3_23
.LBB3_22:                               // %next.307
    bl	CloseHandle
.LBB3_23:                               // %bb.next_handle
    ldr	x0, [x20, #88]
    cbz	x0, .LBB3_25
// %bb.24:                              // %next.307.1
    bl	CloseHandle
.LBB3_25:                               // %bb.next_handle.1
    ldr	x0, [x20, #96]
    cbz	x0, .LBB3_27
// %bb.26:                              // %next.307.2
    bl	CloseHandle
.LBB3_27:                               // %bb.next_handle.2
    mov	x0, x19
    bl	free
.LBB3_28:                               // %common.ret
    mov	x0, x21
    .seh_startepilogue
    ldp	x25, x30, [sp, #64]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #80
    .seh_stackalloc	80
    .seh_endepilogue
    ret
.LBB3_29:
    mov	x21, #-1                        // =0xffffffffffffffff
    b	.LBB3_34
.LBB3_30:
    mov	x21, #-1                        // =0xffffffffffffffff
    b	.LBB3_35
.LBB3_31:                               // %next.286
    mov	x0, x23
    mov	x1, x21
    bl	GetExitCodeProcess
    cbz	w0, .LBB3_20
// %bb.32:                              // %next.293
    movi	d0, #0x000000ffffffff
    ldr	s1, [x21]
    and	v0.8b, v1.8b, v0.8b
    fmov	x21, d0
.LBB3_33:                               // %bb.release_child
    mov	x0, x23
    bl	CloseHandle
.LBB3_34:                               // %bb.release_attributes
    mov	x0, x22
    bl	DeleteProcThreadAttributeList
.LBB3_35:                               // %bb.release_list
    mov	x0, x22
    bl	free
    ldur	x0, [x20, #80]
    cbnz	x0, .LBB3_22
    b	.LBB3_23
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_replace;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_replace               // -- Begin function asmx_host_replace
    .p2align	2
asmx_host_replace:                      // @asmx_host_replace
.seh_proc asmx_host_replace
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .seh_save_reg_x	x30, 16
    .seh_endprologue
    mov	x5, x3
    mov	x3, xzr
    mov	x4, xzr
    bl	asmx_host_process
    cmn	x0, #1
    b.eq	.LBB4_2
// %bb.1:                               // %next.340
                                        // kill: def $w0 killed $w0 killed $x0
    bl	_exit
.LBB4_2:                                // %bb.failed
    mov	w0, #1                          // =0x1
    .seh_startepilogue
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    .seh_save_reg_x	x30, 16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .bss
    .globl	windows_process_storage         // @windows_process_storage
windows_process_storage:
    .zero	160

