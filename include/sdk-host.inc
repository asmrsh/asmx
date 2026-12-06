# The target SDK supplies structures such as stat and process attributes.
# Embed these sources so the installed compiler can build only the
# runtime operations requested by the input.
.equ SDK_OPERATIONS, 0x03ffe000

.section .rodata
sdk_template_text: .asciz "/tmp/asmx-sdk.XXXXXX"
sdk_format_path: .asciz "%s/%s"
sdk_source_name: .asciz "os_sdk.c"
sdk_posix_name: .asciz "os_sdk_posix.h"
sdk_windows_name: .asciz "os_sdk_windows.h"
sdk_object_name: .asciz "sdk.ll"
sdk_std: .asciz "-std=c11"
sdk_freestanding: .asciz "-ffreestanding"
sdk_stack: .asciz "-fno-stack-protector"
sdk_llvm_link: .asciz "llvm-link"
sdk_internalize: .asciz "--internalize"
sdk_sysroot_prefix: .asciz "--sysroot="
sdk_external: .asciz " external "
sdk_declare: .asciz "declare "
sdk_symbol_end: .asciz " ()=,"
sdk_c_source:
    .incbin "runtime/os_sdk.c"
sdk_c_end:
sdk_posix_source:
    .incbin "runtime/os_sdk_posix.h"
sdk_posix_end:
sdk_windows_source:
    .incbin "runtime/os_sdk_windows.h"
sdk_windows_end:

.macro sdk_option name
.Lsdk_define_\name: .asciz "-DASMX_OS_\name=1"
.endm
.irp op, SPAWN,WAIT,PROCESS_TERMINATE,SEEK,STAT,FSTAT,MKDIR,RMDIR,UNLINK,RENAME,DIR_OPEN,DIR_NEXT,DIR_CLOSE
    sdk_option \op
.endr
.align 4
.Lsdk_options:
.irp op, SPAWN,WAIT,PROCESS_TERMINATE,SEEK,STAT,FSTAT,MKDIR,RMDIR,UNLINK,RENAME,DIR_OPEN,DIR_NEXT,DIR_CLOSE
    .long .Lsdk_define_\op - .Lsdk_options
.endr

.section .bss
.align 8
sdk_mask: .zero 8
sdk_folder: .zero 32
sdk_files: .zero 4*96
sdk_result: .zero 8

.text
.type link_sdk,@function
link_sdk:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    pushq %r13
    movq %rdi, sdk_mask(%rip)
    leaq sdk_folder(%rip), %rdi
    leaq sdk_template_text(%rip), %rsi
    call strcpy
    movq %rax, %rdi
    call mkdtemp
    testq %rax, %rax
    je .Lsdk_link_fail
    leaq sdk_files(%rip), %rdi
    leaq sdk_source_name(%rip), %rsi
    leaq sdk_c_source(%rip), %rdx
    movl $sdk_c_end-sdk_c_source, %ecx
    call sdk_save_file
    testl %eax, %eax
    jne .Lsdk_cleanup_fail
    leaq sdk_files+96(%rip), %rdi
    leaq sdk_posix_name(%rip), %rsi
    leaq sdk_posix_source(%rip), %rdx
    movl $sdk_posix_end-sdk_posix_source, %ecx
    call sdk_save_file
    testl %eax, %eax
    jne .Lsdk_cleanup_fail
    leaq sdk_files+192(%rip), %rdi
    leaq sdk_windows_name(%rip), %rsi
    leaq sdk_windows_source(%rip), %rdx
    movl $sdk_windows_end-sdk_windows_source, %ecx
    call sdk_save_file
    testl %eax, %eax
    jne .Lsdk_cleanup_fail
    leaq sdk_files+288(%rip), %rdi
    leaq sdk_object_name(%rip), %rsi
    call sdk_make_path
    call sdk_compile
    testl %eax, %eax
    jne .Lsdk_cleanup_fail
    call sdk_validate_imports
    testl %eax, %eax
    jne .Lsdk_cleanup_fail
    call tmpfile
    testq %rax, %rax
    je .Lsdk_cleanup_fail
    movq %rax, sdk_result(%rip)
    movq ir_file(%rip), %rdi
    xorl %esi, %esi
    xorl %edx, %edx
    call fseek
    testl %eax, %eax
    jne .Lsdk_cleanup_fail

    leaq child_args(%rip), %r12
    arg sdk_llvm_link
    arg clang_asm
    arg sdk_internalize
    arg stdin_name
    arg sdk_files+288
    arg arg_output
    arg stdin_name
    movq $0, (%r12)
    leaq child_args(%rip), %rdi
    movq ir_file(%rip), %rsi
    movq sdk_result(%rip), %rdx
    call sdk_process
    testl %eax, %eax
    jne .Lsdk_cleanup_fail
    movq ir_file(%rip), %rdi
    call fclose
    movq sdk_result(%rip), %rax
    movq %rax, ir_file(%rip)
    xorl %r13d, %r13d
    jmp .Lsdk_cleanup
.Lsdk_cleanup_fail:
    movl $1, %r13d
.Lsdk_cleanup:
    leaq sdk_files(%rip), %r12
.Lsdk_remove_file:
    cmpb $0, (%r12)
    je .Lsdk_remove_next
    movq %r12, %rdi
    call unlink
.Lsdk_remove_next:
    addq $96, %r12
    leaq sdk_files+384(%rip), %rax
    cmpq %rax, %r12
    jb .Lsdk_remove_file
    leaq sdk_folder(%rip), %rdi
    call rmdir
    movl %r13d, %eax
    jmp .Lsdk_link_done
.Lsdk_link_fail:
    movl $1, %eax
.Lsdk_link_done:
    popq %r13
    popq %r12
    popq %rbp
    ret
.size link_sdk,.-link_sdk

.type sdk_make_path,@function
sdk_make_path:
    movq %rsi, %r8
    movl $96, %esi
    leaq sdk_format_path(%rip), %rdx
    leaq sdk_folder(%rip), %rcx
    xorl %eax, %eax
    jmp snprintf
.size sdk_make_path,.-sdk_make_path

.type sdk_save_file,@function
sdk_save_file:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movq %rdx, %r13
    movq %rcx, %r14
    call sdk_make_path
    movq %r12, %rdi
    leaq write_mode(%rip), %rsi
    call fopen
    testq %rax, %rax
    je .Lsdk_save_error
    movq %rax, %r15
    movq %r13, %rdi
    movl $1, %esi
    movq %r14, %rdx
    movq %r15, %rcx
    call fwrite
    cmpq %r14, %rax
    sete %r14b
    movq %r15, %rdi
    call fclose
    testl %eax, %eax
    jne .Lsdk_save_error
    xorb $1, %r14b
    movzbl %r14b, %eax
    jmp .Lsdk_save_done
.Lsdk_save_error:
    movl $1, %eax
.Lsdk_save_done:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    ret
.size sdk_save_file,.-sdk_save_file

.type sdk_compile,@function
sdk_compile:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    pushq %r13
    leaq child_args(%rip), %r12
    movq clang_path(%rip), %rax
    movq %rax, (%r12)
    addq $8, %r12
    arg clang_no_config
    arg clang_target
    movq target(%rip), %rax
    movq %rax, (%r12)
    addq $8, %r12
    arg sdk_std
    arg clang_asm
    arg clang_ir
    arg clang_opt
    arg sdk_freestanding
    arg sdk_stack
    arg clang_ident
    movq os_sysroot(%rip), %rdi
    testq %rdi, %rdi
    je .Lsdk_target_abi
    leaq sdk_sysroot_prefix(%rip), %rsi
    call asmx_prefix_option
    testq %rax, %rax
    je .Lsdk_compile_error
    movq %rax, (%r12)
    addq $8, %r12
.Lsdk_target_abi:
    cmpb $1, target_kind(%rip)
    jne .Lsdk_target_mips
    arg elfv2_option
    jmp .Lsdk_defines
.Lsdk_target_mips:
    cmpb $2, target_kind(%rip)
    jne .Lsdk_target_thumb
    arg mips_abi_option
    jmp .Lsdk_defines
.Lsdk_target_thumb:
    cmpb $3, target_kind(%rip)
    jne .Lsdk_defines
    arg thumb_option
.Lsdk_defines:
    xorl %r13d, %r13d
.Lsdk_define_next:
    leaq 13(%r13), %rax
    btq %rax, sdk_mask(%rip)
    jnc .Lsdk_define_skip
    leaq .Lsdk_options(%rip), %rax
    movslq (%rax,%r13,4), %rdx
    addq %rdx, %rax
    movq %rax, (%r12)
    addq $8, %r12
.Lsdk_define_skip:
    incq %r13
    cmpq $13, %r13
    jb .Lsdk_define_next
    arg arg_output
    arg sdk_files+288
    arg sdk_files
    movq $0, (%r12)
    leaq child_args(%rip), %rdi
    xorl %esi, %esi
    xorl %edx, %edx
    call sdk_process
    jmp .Lsdk_compile_done
.Lsdk_compile_error:
    movl $1, %eax
.Lsdk_compile_done:
    popq %r13
    popq %r12
    popq %rbp
    ret
.size sdk_compile,.-sdk_compile

# Reject conflicts between the source module and imported SDK APIs.
.type sdk_validate_imports,@function
sdk_validate_imports:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    pushq %r13
    leaq sdk_files+288(%rip), %rdi
    leaq read_mode(%rip), %rsi
    call fopen
    testq %rax, %rax
    je .Lsdk_import_error
    movq %rax, %r12
    xorl %r13d, %r13d
.Lsdk_import_line:
    leaq transfer_buffer(%rip), %rdi
    movl $8192, %esi
    movq %r12, %rdx
    call fgets
    testq %rax, %rax
    je .Lsdk_import_eof
    cmpb $64, (%rax)
    jne .Lsdk_check_declare
    movq %rax, %rdi
    leaq sdk_external(%rip), %rsi
    call strstr
    testq %rax, %rax
    jne .Lsdk_import_name
    jmp .Lsdk_import_line
.Lsdk_check_declare:
    movq %rax, %rdi
    leaq sdk_declare(%rip), %rsi
    movl $8, %edx
    call strncmp
    testl %eax, %eax
    jne .Lsdk_import_line
.Lsdk_import_name:
    leaq transfer_buffer(%rip), %rdi
    movl $64, %esi
    call strchr
    testq %rax, %rax
    je .Lsdk_import_line
    leaq 1(%rax), %rdi
    leaq sdk_symbol_end(%rip), %rsi
    call strcspn
    leaq transfer_buffer(%rip), %rdi
    movl $64, %esi
    # Preserve the length while finding the start again.
    movq %rax, %r13
    call strchr
    leaq 1(%rax), %rdi
    movb $0, (%rdi,%r13)
    xorl %r13d, %r13d
    leaq functions(%rip), %rsi
    call asmx_symbols_find
    testq %rax, %rax
    je .Lsdk_import_line
    movl $1, %r13d
    jmp .Lsdk_import_done
.Lsdk_import_eof:
    movq %r12, %rdi
    call ferror
    movl %eax, %r13d
.Lsdk_import_done:
    movq %r12, %rdi
    call fclose
    orl %r13d, %eax
    jmp .Lsdk_import_exit
.Lsdk_import_error:
    movl $1, %eax
.Lsdk_import_exit:
    popq %r13
    popq %r12
    popq %rbp
    ret
.size sdk_validate_imports,.-sdk_validate_imports

.type sdk_process,@function
sdk_process:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12
    movq %rsi, %r13
    movq %rdx, %r14
    xorl %r15d, %r15d
    leaq quiet_flag(%rip), %rdi
    call getenv
    testq %rax, %rax
    je .Lsdk_process_start
    leaq null_path(%rip), %rdi
    leaq write_mode(%rip), %rsi
    call fopen
    testq %rax, %rax
    je .Lsdk_process_error
    movq %rax, %r15
.Lsdk_process_start:
    movq (%r12), %rdi
    movq %r12, %rsi
    movq %r13, %rdx
    movq %r14, %rcx
    movq %r15, %r8
    leaq -40(%rbp), %r9
    call asmx_host_process
    movq %rax, %r12
    testq %r15, %r15
    je .Lsdk_process_status
    movq %r15, %rdi
    call fclose
.Lsdk_process_status:
    movq %r12, %rax
    jmp .Lsdk_process_done
.Lsdk_process_error:
    movl $1, %eax
.Lsdk_process_done:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    ret
.size sdk_process,.-sdk_process
