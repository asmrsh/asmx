    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_windows_wide;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_windows_wide               // -- Begin function asmx_windows_wide
    .p2align	2
asmx_windows_wide:                      // @asmx_windows_wide
.seh_proc asmx_windows_wide
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x19, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x19
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    bl	MultiByteToWideChar
    cbz	w0, .LBB0_4
// %bb.1:                               // %next.10
    mov	w21, w0
    ubfiz	x0, x21, #1, #32
    bl	malloc
    mov	x20, x0
    cbz	x0, .LBB0_5
// %bb.2:                               // %next.17
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x19
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x20
    mov	w5, w21
    bl	MultiByteToWideChar
    cmp	w0, w21
    b.eq	.LBB0_5
// %bb.3:                               // %next.32
    mov	x0, x20
    bl	free
.LBB0_4:                                // %common.ret
    mov	x20, xzr
.LBB0_5:                                // %common.ret
    mov	x0, x20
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
    .def	windows_utf8;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_utf8                    // -- Begin function windows_utf8
    .p2align	2
windows_utf8:                           // @windows_utf8
.seh_proc windows_utf8
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x19, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #128                        // =0x80
    mov	x2, x19
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    mov	x6, xzr
    mov	x7, xzr
    bl	WideCharToMultiByte
    cbz	w0, .LBB1_4
// %bb.1:                               // %next.50
    mov	w21, w0
    mov	w0, w0
    bl	malloc
    mov	x20, x0
    cbz	x0, .LBB1_5
// %bb.2:                               // %next.55
    mov	w0, #65001                      // =0xfde9
    mov	w1, #128                        // =0x80
    mov	x2, x19
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x20
    mov	w5, w21
    mov	x6, xzr
    mov	x7, xzr
    bl	WideCharToMultiByte
    cmp	w0, w21
    b.eq	.LBB1_5
// %bb.3:                               // %next.72
    mov	x0, x20
    bl	free
.LBB1_4:                                // %common.ret
    mov	x20, xzr
.LBB1_5:                                // %common.ret
    mov	x0, x20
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
    .def	wmain;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function wmain
.LCPI2_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI2_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI2_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI2_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	wmain
    .p2align	2
wmain:                                  // @wmain
.seh_proc wmain
// %bb.0:                               // %entry
    sub	sp, sp, #144
    .seh_stackalloc	144
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    stp	x27, x30, [sp, #128]            // 16-byte Folded Spill
    .seh_save_lrpair	x27, 128
    .seh_endprologue
    mov	w25, w0
    mov	x21, x1
    mov	w20, w0
    add	x0, x25, #1
    mov	w1, #8                          // =0x8
    bl	calloc
    cbz	x0, .LBB2_8
// %bb.1:                               // %bb.next.preheader
    mov	x19, x0
    cbz	w20, .LBB2_7
// %bb.2:                               // %next.92.preheader
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q0, [x8, :lo12:.LCPI2_0]
    adrp	x11, .LCPI2_3
    mov	x26, xzr
    mov	x27, x19
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI2_1]
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI2_2]
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x11, :lo12:.LCPI2_3]
    str	q0, [sp]                        // 16-byte Spill
.LBB2_3:                                // %next.92
                                        // =>This Inner Loop Header: Depth=1
    ldr	x22, [x21], #8
    mov	w0, #65001                      // =0xfde9
    mov	w1, #128                        // =0x80
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	x2, x22
    mov	w5, wzr
    mov	x6, xzr
    mov	x7, xzr
    bl	WideCharToMultiByte
    cbz	w0, .LBB2_10
// %bb.4:                               // %next.50.i
                                        //   in Loop: Header=BB2_3 Depth=1
    mov	w23, w0
    mov	w0, w0
    bl	malloc
    cbz	x0, .LBB2_10
// %bb.5:                               // %next.55.i
                                        //   in Loop: Header=BB2_3 Depth=1
    mov	x24, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #128                        // =0x80
    mov	x2, x22
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x24
    mov	w5, w23
    mov	x6, xzr
    mov	x7, xzr
    bl	WideCharToMultiByte
    cmp	w0, w23
    b.ne	.LBB2_9
// %bb.6:                               // %next.102
                                        //   in Loop: Header=BB2_3 Depth=1
    dup	v0.2d, x24
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    add	x26, x26, #1
    cmp	x25, x26
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x27], #8
    b.ne	.LBB2_3
.LBB2_7:                                // %bb.launch
    mov	w0, w20
    mov	x1, x19
    bl	main
    mov	w20, w0
    cbnz	x25, .LBB2_11
    b	.LBB2_13
.LBB2_8:
    mov	w20, #1                         // =0x1
    b	.LBB2_14
.LBB2_9:                                // %next.72.i
    mov	x0, x24
    bl	free
.LBB2_10:
    mov	w20, #1                         // =0x1
    mov	x25, x26
    cbz	x25, .LBB2_13
.LBB2_11:                               // %next.115.preheader
    add	x8, x19, x25, lsl #3
    sub	x21, x8, #8
.LBB2_12:                               // %next.115
                                        // =>This Inner Loop Header: Depth=1
    ldr	x0, [x21], #-8
    sub	x25, x25, #1
    bl	free
    cbnz	x25, .LBB2_12
.LBB2_13:                               // %bb.release_argv
    mov	x0, x19
    bl	free
.LBB2_14:                               // %common.ret
    mov	w0, w20
    .seh_startepilogue
    ldp	x27, x30, [sp, #128]            // 16-byte Folded Reload
    .seh_save_lrpair	x27, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #144
    .seh_stackalloc	144
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	fopen;
    .scl	2;
    .type	32;
    .endef
    .globl	fopen                           // -- Begin function fopen
    .p2align	2
fopen:                                  // @fopen
.seh_proc fopen
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x20, x1
    adrp	x1, windows_null_path
    add	x1, x1, :lo12:windows_null_path
    mov	x19, x0
    bl	asmx_streq
    cmp	x0, #0
    adrp	x8, windows_null_device
    add	x8, x8, :lo12:windows_null_device
    csel	x21, x19, x8, eq
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    bl	MultiByteToWideChar
    cbz	w0, .LBB3_7
// %bb.1:                               // %next.10.i
    mov	w22, w0
    ubfiz	x0, x22, #1, #32
    bl	malloc
    cbz	x0, .LBB3_7
// %bb.2:                               // %next.17.i
    mov	x19, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x19
    mov	w5, w22
    bl	MultiByteToWideChar
    cmp	w0, w22
    b.ne	.LBB3_8
// %bb.3:                               // %next.147
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x20
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    bl	MultiByteToWideChar
    cbz	w0, .LBB3_8
// %bb.4:                               // %next.10.i9
    mov	w22, w0
    ubfiz	x0, x22, #1, #32
    bl	malloc
    cbz	x0, .LBB3_8
// %bb.5:                               // %next.17.i15
    mov	x21, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x20
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x21
    mov	w5, w22
    bl	MultiByteToWideChar
    cmp	w0, w22
    b.ne	.LBB3_11
// %bb.6:                               // %next.152
    mov	x0, x19
    mov	x1, x21
    bl	_wfopen
    mov	x20, x0
    b	.LBB3_12
.LBB3_7:
    mov	x20, xzr
    b	.LBB3_10
.LBB3_8:
    mov	x20, xzr
.LBB3_9:                                // %common.ret.sink.split
    mov	x0, x19
    bl	free
.LBB3_10:                               // %common.ret
    mov	x0, x20
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB3_11:
    mov	x20, xzr
.LBB3_12:                               // %bb.release_name.sink.split
    mov	x0, x21
    bl	free
    b	.LBB3_9
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	stat;
    .scl	2;
    .type	32;
    .endef
    .globl	stat                            // -- Begin function stat
    .p2align	2
stat:                                   // @stat
.seh_proc stat
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x21, x0
    mov	x19, x1
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    mov	w20, #-1                        // =0xffffffff
    bl	MultiByteToWideChar
    cbz	w0, .LBB4_8
// %bb.1:                               // %next.10.i
    mov	w22, w0
    ubfiz	x0, x22, #1, #32
    bl	malloc
    cbz	x0, .LBB4_7
// %bb.2:                               // %next.17.i
    mov	x20, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x20
    mov	w5, w22
    bl	MultiByteToWideChar
    cmp	w0, w22
    b.ne	.LBB4_6
// %bb.3:                               // %next.171
    mov	x0, x20
    mov	w1, #128                        // =0x80
    mov	w2, #7                          // =0x7
    mov	x3, xzr
    mov	w4, #3                          // =0x3
    mov	w5, #33554432                   // =0x2000000
    mov	x6, xzr
    bl	CreateFileW
    mov	x21, x0
    mov	x0, x20
    bl	free
    cmn	x21, #1
    b.eq	.LBB4_7
// %bb.4:                               // %next.186
    mov	x0, x21
    mov	x1, x19
    bl	GetFileInformationByHandle
    mov	w20, w0
    mov	x0, x21
    bl	CloseHandle
    cbz	w20, .LBB4_7
// %bb.5:                               // %next.196
    ldr	s0, [x19, #28]
    ldr	s1, [x19, #48]
    add	x8, x19, #44
    mov	w20, wzr
    mov	v0.s[1], wzr
    str	d0, [x19]
    ld1	{ v1.s }[1], [x8]
    str	d1, [x19, #8]
    b	.LBB4_8
.LBB4_6:                                // %next.32.i
    mov	x0, x20
    bl	free
.LBB4_7:
    mov	w20, #-1                        // =0xffffffff
.LBB4_8:                                // %common.ret
    mov	w0, w20
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	windows_make_temp;
    .scl	2;
    .type	32;
    .endef
    .globl	windows_make_temp               // -- Begin function windows_make_temp
    .p2align	2
windows_make_temp:                      // @windows_make_temp
.seh_proc windows_make_temp
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    adrp	x1, windows_temp_path
    add	x1, x1, :lo12:windows_temp_path
    mov	w0, #260                        // =0x104
    bl	GetTempPathW
    sub	w8, w0, #260
    cmn	w8, #260
    b.hi	.LBB5_2
// %bb.1:
    mov	x0, xzr
    b	.LBB5_3
.LBB5_2:                                // %next.226
    adrp	x19, windows_temp_file
    add	x19, x19, :lo12:windows_temp_file
    adrp	x0, windows_temp_path
    add	x0, x0, :lo12:windows_temp_path
    adrp	x1, windows_prefix
    add	x1, x1, :lo12:windows_prefix
    mov	w2, wzr
    mov	x3, x19
    bl	GetTempFileNameW
    cmp	w0, #0
    csel	x0, xzr, x19, eq
.LBB5_3:                                // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	tmpfile;
    .scl	2;
    .type	32;
    .endef
    .globl	tmpfile                         // -- Begin function tmpfile
    .p2align	2
tmpfile:                                // @tmpfile
.seh_proc tmpfile
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    adrp	x1, windows_temp_path
    add	x1, x1, :lo12:windows_temp_path
    mov	w0, #260                        // =0x104
    bl	GetTempPathW
    sub	w8, w0, #260
    cmn	w8, #259
    b.lo	.LBB6_8
// %bb.1:                               // %next.226.i
    adrp	x0, windows_temp_path
    add	x0, x0, :lo12:windows_temp_path
    adrp	x1, windows_prefix
    add	x1, x1, :lo12:windows_prefix
    adrp	x3, windows_temp_file
    add	x3, x3, :lo12:windows_temp_file
    mov	w2, wzr
    bl	GetTempFileNameW
    cbz	w0, .LBB6_8
// %bb.2:                               // %next.245
    mov	w5, #256                        // =0x100
    adrp	x0, windows_temp_file
    add	x0, x0, :lo12:windows_temp_file
    mov	w1, #-1073741824                // =0xc0000000
    mov	w2, #7                          // =0x7
    mov	x3, xzr
    mov	w4, #3                          // =0x3
    movk	w5, #1024, lsl #16
    mov	x6, xzr
    bl	CreateFileW
    cmn	x0, #1
    b.eq	.LBB6_7
// %bb.3:                               // %next.258
    mov	w1, #32898                      // =0x8082
    mov	x19, x0
    bl	_open_osfhandle
    cmn	w0, #1
    b.eq	.LBB6_6
// %bb.4:                               // %next.266
    adrp	x1, windows_temp_mode
    add	x1, x1, :lo12:windows_temp_mode
    mov	w19, w0
    bl	fdopen
    cbnz	x0, .LBB6_9
// %bb.5:                               // %next.274
    mov	w0, w19
    bl	_close
    b	.LBB6_8
.LBB6_6:                                // %bb.discard_handle
    mov	x0, x19
    bl	CloseHandle
.LBB6_7:                                // %bb.discard_name
    adrp	x0, windows_temp_file
    add	x0, x0, :lo12:windows_temp_file
    bl	DeleteFileW
.LBB6_8:                                // %common.ret
    mov	x0, xzr
.LBB6_9:                                // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	mkdtemp;
    .scl	2;
    .type	32;
    .endef
    .globl	mkdtemp                         // -- Begin function mkdtemp
    .p2align	2
mkdtemp:                                // @mkdtemp
.seh_proc mkdtemp
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    adrp	x1, windows_temp_path
    add	x1, x1, :lo12:windows_temp_path
    mov	w0, #260                        // =0x104
    bl	GetTempPathW
    sub	w8, w0, #260
    cmn	w8, #259
    b.lo	.LBB7_10
// %bb.1:                               // %next.226.i
    adrp	x0, windows_temp_path
    add	x0, x0, :lo12:windows_temp_path
    adrp	x1, windows_prefix
    add	x1, x1, :lo12:windows_prefix
    adrp	x3, windows_temp_file
    add	x3, x3, :lo12:windows_temp_file
    mov	w2, wzr
    bl	GetTempFileNameW
    cbz	w0, .LBB7_10
// %bb.2:                               // %next.290
    adrp	x0, windows_temp_file
    add	x0, x0, :lo12:windows_temp_file
    bl	DeleteFileW
    cbz	w0, .LBB7_10
// %bb.3:                               // %next.295
    adrp	x0, windows_temp_file
    add	x0, x0, :lo12:windows_temp_file
    mov	x1, xzr
    bl	CreateDirectoryW
    cbz	w0, .LBB7_10
// %bb.4:                               // %next.301
    adrp	x2, windows_temp_file
    add	x2, x2, :lo12:windows_temp_file
    mov	w0, #65001                      // =0xfde9
    mov	w1, #128                        // =0x80
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    mov	x6, xzr
    mov	x7, xzr
    bl	WideCharToMultiByte
    cbz	w0, .LBB7_9
// %bb.5:                               // %next.50.i
    mov	w20, w0
    mov	w0, w0
    bl	malloc
    cbz	x0, .LBB7_9
// %bb.6:                               // %next.55.i
    mov	x19, x0
    adrp	x2, windows_temp_file
    add	x2, x2, :lo12:windows_temp_file
    mov	w0, #65001                      // =0xfde9
    mov	w1, #128                        // =0x80
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x19
    mov	w5, w20
    mov	x6, xzr
    mov	x7, xzr
    bl	WideCharToMultiByte
    cmp	w0, w20
    b.ne	.LBB7_8
// %bb.7:                               // %next.306
    mov	x0, x19
    bl	strlen
    add	x2, x0, #1
    cmp	x2, #1024
    b.ls	.LBB7_12
.LBB7_8:                                // %bb.discard_directory.sink.split
    mov	x0, x19
    bl	free
.LBB7_9:                                // %bb.discard_directory
    adrp	x0, windows_temp_file
    add	x0, x0, :lo12:windows_temp_file
    bl	RemoveDirectoryW
.LBB7_10:
    mov	x0, xzr
.LBB7_11:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
.LBB7_12:                               // %next.315
    adrp	x20, windows_sdk_directory
    add	x20, x20, :lo12:windows_sdk_directory
    mov	x1, x19
    mov	x0, x20
    bl	memcpy
    mov	x0, x19
    bl	free
    mov	x0, x20
    b	.LBB7_11
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	unlink;
    .scl	2;
    .type	32;
    .endef
    .globl	unlink                          // -- Begin function unlink
    .p2align	2
unlink:                                 // @unlink
.seh_proc unlink
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x21, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    mov	w19, #-1                        // =0xffffffff
    bl	MultiByteToWideChar
    cbz	w0, .LBB8_6
// %bb.1:                               // %next.10.i
    mov	w22, w0
    ubfiz	x0, x22, #1, #32
    bl	malloc
    cbz	x0, .LBB8_5
// %bb.2:                               // %next.17.i
    mov	x20, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x20
    mov	w5, w22
    mov	w19, #-1                        // =0xffffffff
    bl	MultiByteToWideChar
    cmp	w0, w22
    b.ne	.LBB8_4
// %bb.3:                               // %next.339
    mov	x0, x20
    bl	_wunlink
    mov	w19, w0
.LBB8_4:                                // %common.ret.sink.split
    mov	x0, x20
    bl	free
    b	.LBB8_6
.LBB8_5:
    mov	w19, #-1                        // =0xffffffff
.LBB8_6:                                // %common.ret
    mov	w0, w19
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	rmdir;
    .scl	2;
    .type	32;
    .endef
    .globl	rmdir                           // -- Begin function rmdir
    .p2align	2
rmdir:                                  // @rmdir
.seh_proc rmdir
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x21, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, xzr
    mov	w5, wzr
    mov	w19, #-1                        // =0xffffffff
    bl	MultiByteToWideChar
    cbz	w0, .LBB9_6
// %bb.1:                               // %next.10.i
    mov	w22, w0
    ubfiz	x0, x22, #1, #32
    bl	malloc
    cbz	x0, .LBB9_5
// %bb.2:                               // %next.17.i
    mov	x20, x0
    mov	w0, #65001                      // =0xfde9
    mov	w1, #8                          // =0x8
    mov	x2, x21
    mov	w3, #-1                         // =0xffffffff
    mov	x4, x20
    mov	w5, w22
    mov	w19, #-1                        // =0xffffffff
    bl	MultiByteToWideChar
    cmp	w0, w22
    b.ne	.LBB9_4
// %bb.3:                               // %next.353
    mov	x0, x20
    bl	_wrmdir
    mov	w19, w0
.LBB9_4:                                // %common.ret.sink.split
    mov	x0, x20
    bl	free
    b	.LBB9_6
.LBB9_5:
    mov	w19, #-1                        // =0xffffffff
.LBB9_6:                                // %common.ret
    mov	w0, w19
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	getline;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function getline
.LCPI10_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI10_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI10_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI10_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	getline
    .p2align	2
getline:                                // @getline
.seh_proc getline
// %bb.0:                               // %entry
    sub	sp, sp, #144
    .seh_stackalloc	144
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    str	x30, [sp, #128]                 // 8-byte Spill
    .seh_save_reg	x30, 128
    .seh_endprologue
    adrp	x8, .LCPI10_0
    ldr	x23, [x0]
    ldr	x9, [x1]
    ldr	q0, [x8, :lo12:.LCPI10_0]
    adrp	x8, .LCPI10_1
    adrp	x10, .LCPI10_3
    cmp	x23, #0
    mov	x20, x2
    mov	x21, x1
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI10_1]
    adrp	x8, .LCPI10_2
    mov	x22, x0
    mov	x19, xzr
    csel	x24, xzr, x9, eq
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI10_2]
    mov	w26, #128                       // =0x80
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI10_3]
    str	q0, [sp]                        // 16-byte Spill
    b	.LBB10_2
.LBB10_1:                               // %bb.append
                                        //   in Loop: Header=BB10_2 Depth=1
    cmp	w25, #10
    strb	w25, [x23, x19]
    add	x19, x19, #1
    b.eq	.LBB10_8
.LBB10_2:                               // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    bl	fgetc
    cmn	w0, #1
    b.eq	.LBB10_7
// %bb.3:                               // %next.378
                                        //   in Loop: Header=BB10_2 Depth=1
    add	x8, x19, #2
    mov	w25, w0
    cmp	x8, x24
    b.ls	.LBB10_1
// %bb.4:                               // %next.385
                                        //   in Loop: Header=BB10_2 Depth=1
    tbnz	x24, #63, .LBB10_9
// %bb.5:                               // %next.392
                                        //   in Loop: Header=BB10_2 Depth=1
    lsl	x8, x24, #1
    mov	x0, x23
    cmp	x8, #128
    csel	x24, x8, x26, hi
    mov	x1, x24
    bl	realloc
    cbz	x0, .LBB10_9
// %bb.6:                               // %next.404
                                        //   in Loop: Header=BB10_2 Depth=1
    dup	v0.2d, x0
    dup	v1.2d, x24
    mov	x23, x0
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x22]
    str	d1, [x21]
    b	.LBB10_1
.LBB10_7:                               // %bb.eof
    cbz	x19, .LBB10_9
.LBB10_8:                               // %bb.finish
    strb	wzr, [x23, x19]
    b	.LBB10_10
.LBB10_9:
    mov	x19, #-1                        // =0xffffffffffffffff
.LBB10_10:                              // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldr	x30, [sp, #128]                 // 8-byte Reload
    .seh_save_reg	x30, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #144
    .seh_stackalloc	144
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .bss
    .globl	windows_temp_path               // @windows_temp_path
windows_temp_path:
    .zero	520

    .globl	windows_temp_file               // @windows_temp_file
windows_temp_file:
    .zero	520

    .globl	windows_sdk_directory           // @windows_sdk_directory
windows_sdk_directory:
    .zero	1024

    .section	.rdata,"dr"
    .globl	windows_prefix                  // @windows_prefix
windows_prefix:
    .asciz	"a\000s\000x\000\000"

    .globl	windows_temp_mode               // @windows_temp_mode
windows_temp_mode:
    .asciz	"w+b"

    .globl	windows_null_path               // @windows_null_path
windows_null_path:
    .asciz	"/dev/null"

    .globl	windows_null_device             // @windows_null_device
windows_null_device:
    .asciz	"NUL"

