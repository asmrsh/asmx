.section .rodata
native_call_name: .asciz "call"
native_callq_name: .asciz "callq"
native_push_name: .asciz "pushq"
native_pop_name: .asciz "popq"
native_sub_name: .asciz "subq"
native_add_name: .asciz "addq"
native_mov_name: .asciz "movq"
native_sp_name: .asciz "%rsp"
native_call_text: .asciz "    call rax, %s"
native_call_void_text: .asciz "    call_void %s"
native_call_kill_rax: .asciz "    .asmx_kill rax\n"
native_argument_text: .asciz ", %s"
native_stack_store: .asciz "    mov __asmx_stack_%zu, %s\n"
native_stack_load: .asciz "    mov %s, __asmx_stack_%zu\n"
native_stack_kill: .asciz "    .asmx_kill __asmx_stack_%zu\n"
native_call_clobbers: .asciz "\n    .asmx_kill rcx\n    .asmx_kill rdx\n    .asmx_kill rdi\n    .asmx_kill rsi\n    .asmx_kill r8\n    .asmx_kill r9\n    .asmx_kill r10\n    .asmx_kill r11\n"

.section .bss
.align 8
native_signature_tree: .zero 8
native_signatures_left: .zero 8
native_externals: .zero 8
native_depth: .zero 8
native_stack_used: .zero 1
native_branch_seen: .zero 1

.text
# Register a native contract using the compiler state.
.globl asmx_native_signature_cli
.type asmx_native_signature_cli,@function
asmx_native_signature_cli:
    subq $24, %rsp
    leaq native_signature_tree(%rip), %rdx
    movq %rsp, %rcx
    call asmx_register_native_signature
    addq $24, %rsp
    ret
.size asmx_native_signature_cli,.-asmx_native_signature_cli

.type get_native_signature,@function
get_native_signature:
    leaq native_signature_tree(%rip), %rsi
    jmp asmx_get_native_signature
.size get_native_signature,.-get_native_signature

.type get_native_call_signature,@function
get_native_call_signature:
    leaq native_signature_tree(%rip), %rsi
    jmp asmx_get_native_call_signature
.size get_native_call_signature,.-get_native_call_signature

# Track the supported linear System V stack forms as local virtual words.
# Other memory instructions continue through the regular operand decoder.
.type lift_x86_stack,@function
lift_x86_stack:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12
    leaq tokens(%rip), %r13
    movq (%r13), %r14
    movq %r14, %rdi
    leaq native_call_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lnative_direct_call
    movq %r14, %rdi
    leaq native_callq_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lnative_direct_call
    movq %r14, %rdi
    leaq native_push_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lnative_push
    movq %r14, %rdi
    leaq native_pop_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lnative_pop
    movq %r14, %rdi
    leaq native_sub_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lnative_sub_depth
    movq %r14, %rdi
    leaq native_add_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lnative_add_depth
    movq %r14, %rdi
    leaq native_mov_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lnative_spill
    jmp .Lnative_not_stack

.Lnative_direct_call:
    cmpq $2, token_count(%rip)
    jne .Lnative_stack_error
    cmpb $0, native_branch_seen(%rip)
    jne .Lnative_stack_error
    movq native_depth(%rip), %rax
    andl $15, %eax
    cmpl $8, %eax
    jne .Lnative_stack_error
    movq 8(%r13), %rdi
    call get_native_call_signature
    testq %rax, %rax
    je .Lnative_stack_error
    movq (%rax), %r15
    cmpq $6, %r15
    ja .Lnative_stack_error
    movq 16(%rax), %rax
    movq %rax, -40(%rbp)
    movq %r12, %rdi
    cmpq $6, %rax
    je .Lnative_void_call
    leaq native_call_text(%rip), %rsi
    jmp .Lnative_print_call
.Lnative_void_call:
    leaq native_call_void_text(%rip), %rsi
.Lnative_print_call:
    movq 8(%r13), %rdx
    xorl %eax, %eax
    call fprintf
    xorl %r14d, %r14d
.Lnative_call_arg:
    cmpq %r15, %r14
    jae .Lnative_call_finish
    movq %r12, %rdi
    leaq native_argument_text(%rip), %rsi
    leaq .Lnative_registers(%rip), %rdx
    movslq (%rdx,%r14,4), %rax
    addq %rax, %rdx
    xorl %eax, %eax
    call fprintf
    incq %r14
    jmp .Lnative_call_arg
.Lnative_call_finish:
    leaq native_call_clobbers(%rip), %rdi
    movq %r12, %rsi
    call fputs
    cmpq $6, -40(%rbp)
    jne .Lnative_stack_ok
    leaq native_call_kill_rax(%rip), %rdi
    movq %r12, %rsi
    call fputs
    jmp .Lnative_stack_ok

.Lnative_push:
    cmpq $2, token_count(%rip)
    jne .Lnative_stack_error
    cmpb $0, native_branch_seen(%rip)
    jne .Lnative_stack_error
    movq 8(%r13), %rdi
    movl $56, %esi
    call asmx_x86_register
    testq %rax, %rax
    je .Lnative_stack_error
    addq $8, native_depth(%rip)
    cmpq $4096, native_depth(%rip)
    ja .Lnative_stack_error
    movq %rax, %rcx
    movq native_depth(%rip), %rdx
    leaq native_stack_store(%rip), %rsi
    jmp .Lnative_store_word
.Lnative_pop:
    cmpq $2, token_count(%rip)
    jne .Lnative_stack_error
    cmpb $0, native_branch_seen(%rip)
    jne .Lnative_stack_error
    cmpq $8, native_depth(%rip)
    jb .Lnative_stack_error
    movq 8(%r13), %rdi
    movl $56, %esi
    call asmx_x86_register
    testq %rax, %rax
    je .Lnative_stack_error
    movq %rax, %rdx
    movq native_depth(%rip), %rcx
    movq %r12, %rdi
    leaq native_stack_load(%rip), %rsi
    xorl %eax, %eax
    call fprintf
    movq native_depth(%rip), %rdx
    movq %r12, %rdi
    leaq native_stack_kill(%rip), %rsi
    xorl %eax, %eax
    call fprintf
    subq $8, native_depth(%rip)
    jmp .Lnative_stack_ok

.Lnative_sub_depth:
    xorl %r15d, %r15d
    jmp .Lnative_adjust
.Lnative_add_depth:
    movl $1, %r15d
.Lnative_adjust:
    cmpq $4, token_count(%rip)
    jne .Lnative_not_stack
    movq 24(%r13), %rdi
    leaq native_sp_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    jne .Lnative_not_stack
    cmpb $0, native_branch_seen(%rip)
    jne .Lnative_stack_error
    movq 16(%r13), %rax
    cmpw $44, (%rax)
    jne .Lnative_stack_error
    movq 8(%r13), %rdi
    cmpb $36, (%rdi)
    jne .Lnative_stack_error
    incq %rdi
    leaq -40(%rbp), %rsi
    call asmx_literal
    testq %rax, %rax
    je .Lnative_stack_error
    movq -40(%rbp), %rax
    cmpq $4096, %rax
    ja .Lnative_stack_error
    testb $7, %al
    jne .Lnative_stack_error
    testl %r15d, %r15d
    jne .Lnative_release_stack
    addq %rax, native_depth(%rip)
    cmpq $4096, native_depth(%rip)
    ja .Lnative_stack_error
    jmp .Lnative_stack_ok
.Lnative_release_stack:
    movq native_depth(%rip), %r14
    cmpq %r14, %rax
    ja .Lnative_stack_error
    movq %r14, %r15
    subq %rax, %r15
    movq %r15, native_depth(%rip)
.Lnative_release_word:
    cmpq %r15, %r14
    je .Lnative_stack_ok
    movq %r12, %rdi
    leaq native_stack_kill(%rip), %rsi
    movq %r14, %rdx
    xorl %eax, %eax
    call fprintf
    subq $8, %r14
    jmp .Lnative_release_word

.Lnative_spill:
    cmpq $6, token_count(%rip)
    jb .Lnative_not_stack
    cmpq $7, token_count(%rip)
    ja .Lnative_not_stack
    movq 8(%r13), %rax
    cmpb $37, (%rax)
    je .Lnative_spill_store
    movq 16(%r13), %rdi
    cmpq $6, token_count(%rip)
    je .Lnative_spill_load_base
    movq 24(%r13), %rdi
.Lnative_spill_load_base:
    leaq native_sp_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    jne .Lnative_not_stack
    xorl %r15d, %r15d
    movl $1, %r14d
    jmp .Lnative_spill_fields
.Lnative_spill_store:
    movq 32(%r13), %rdi
    cmpq $6, token_count(%rip)
    je .Lnative_spill_store_base
    movq 40(%r13), %rdi
.Lnative_spill_store_base:
    leaq native_sp_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    jne .Lnative_not_stack
    movl $1, %r15d
    movl $3, %r14d
.Lnative_spill_fields:
    cmpb $0, native_branch_seen(%rip)
    jne .Lnative_stack_error
    movq $0, -40(%rbp)
    cmpq $6, token_count(%rip)
    je .Lnative_stack_offset
    movq (%r13,%r14,8), %rdi
    leaq -40(%rbp), %rsi
    call asmx_literal
    testq %rax, %rax
    je .Lnative_stack_error
    incq %r14
.Lnative_stack_offset:
    movq -40(%rbp), %rax
    testb $7, %al
    jne .Lnative_stack_error
    movq native_depth(%rip), %rdx
    cmpq %rdx, %rax
    jae .Lnative_stack_error
    subq %rax, %rdx
    movq %rdx, -48(%rbp)
    movq (%r13,%r14,8), %rax
    cmpw $40, (%rax)
    jne .Lnative_stack_error
    movq 16(%r13,%r14,8), %rax
    cmpw $41, (%rax)
    jne .Lnative_stack_error
    testl %r15d, %r15d
    jne .Lnative_spill_store_word
    movq 24(%r13,%r14,8), %rax
    cmpw $44, (%rax)
    jne .Lnative_stack_error
    movq 32(%r13,%r14,8), %rdi
    movl $56, %esi
    call asmx_x86_register
    testq %rax, %rax
    je .Lnative_stack_error
    movq %rax, %rdx
    movq -48(%rbp), %rcx
    leaq native_stack_load(%rip), %rsi
    jmp .Lnative_store_word
.Lnative_spill_store_word:
    movq 16(%r13), %rax
    cmpw $44, (%rax)
    jne .Lnative_stack_error
    movq 8(%r13), %rdi
    movl $56, %esi
    call asmx_x86_register
    testq %rax, %rax
    je .Lnative_stack_error
    movq %rax, %rcx
    movq -48(%rbp), %rdx
    leaq native_stack_store(%rip), %rsi
.Lnative_store_word:
    movq %r12, %rdi
    xorl %eax, %eax
    call fprintf
.Lnative_stack_ok:
    movb $1, native_stack_used(%rip)
    movq $0, native_flags(%rip)
    movl $1, %eax
    jmp .Lnative_stack_done
.Lnative_not_stack:
    xorl %eax, %eax
    jmp .Lnative_stack_done
.Lnative_stack_error:
    movl $-1, %eax
.Lnative_stack_done:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    ret
.size lift_x86_stack,.-lift_x86_stack
