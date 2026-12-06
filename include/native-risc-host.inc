.section .rodata
native_risc_sp: .asciz "sp"
native_risc_xsp: .asciz "x2"
native_risc_ra: .asciz "ra"
native_risc_xra: .asciz "x1"
native_risc_arm_ra: .asciz "x30"
native_risc_bl: .asciz "bl"
native_risc_addi: .asciz "addi"
native_risc_str: .asciz "str"
native_risc_ldr: .asciz "ldr"
native_risc_sd: .asciz "sd"
native_risc_ld: .asciz "ld"
native_risc_call_text: .asciz "    call %s, %s"
native_kill_arm_result: .asciz "    .asmx_kill x0\n"
native_kill_rv_result: .asciz "    .asmx_kill x10\n"
native_arm_clobbers: .asciz "\n    .asmx_kill x1\n    .asmx_kill x2\n    .asmx_kill x3\n    .asmx_kill x4\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x8\n    .asmx_kill x9\n    .asmx_kill x10\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n"
native_rv_clobbers: .asciz "\n    .asmx_kill x5\n    .asmx_kill x6\n    .asmx_kill x7\n    .asmx_kill x11\n    .asmx_kill x12\n    .asmx_kill x13\n    .asmx_kill x14\n    .asmx_kill x15\n    .asmx_kill x16\n    .asmx_kill x17\n    .asmx_kill x28\n    .asmx_kill x29\n    .asmx_kill x30\n    .asmx_kill x31\n"

.section .bss
.align 8
native_link_slot: .zero 8
native_link_alive: .zero 1

.text
# Save and restore RISC link registers as control-flow state. Ordinary
# local words are represented by portable virtual registers.
.type lift_risc_stack,@function
lift_risc_stack:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %r12
    leaq tokens(%rip), %r13
    movq (%r13), %r14
    movq %r14, %rdi
    leaq native_call_name(%rip), %rsi
    leaq native_risc_bl(%rip), %rax
    cmpb $2, native_input(%rip)
    cmove %rax, %rsi
    call strcmp
    testl %eax, %eax
    je .Lrisc_direct_call

    cmpb $2, native_input(%rip)
    jne .Lrisc_rv_adjust
    movq %r14, %rdi
    leaq native_sub_name(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lrisc_arm_sub
    # AArch64 mnemonics have no AT&T operand-size suffix.
    cmpb $115, (%r14)
    jne .Lrisc_arm_add
    cmpl $0x00627573, (%r14)
    je .Lrisc_arm_sub
.Lrisc_arm_add:
    cmpl $0x00646461, (%r14)
    jne .Lrisc_memory_form
    movl $1, %r15d
    jmp .Lrisc_adjust
.Lrisc_arm_sub:
    xorl %r15d, %r15d
    jmp .Lrisc_adjust
.Lrisc_rv_adjust:
    movq %r14, %rdi
    leaq native_risc_addi(%rip), %rsi
    call strcmp
    testl %eax, %eax
    jne .Lrisc_memory_form
    movl $1, %r15d
    jmp .Lrisc_adjust

.Lrisc_direct_call:
    cmpq $2, token_count(%rip)
    jne .Lrisc_stack_error
    cmpb $0, native_branch_seen(%rip)
    jne .Lrisc_stack_error
    testb $15, native_depth(%rip)
    jne .Lrisc_stack_error
    cmpq $0, native_link_slot(%rip)
    je .Lrisc_stack_error
    movq 8(%r13), %rdi
    call get_native_call_signature
    testq %rax, %rax
    je .Lrisc_stack_error
    movq (%rax), %r15
    cmpq $8, %r15
    ja .Lrisc_stack_error
    movq 16(%rax), %rax
    movq %rax, -48(%rbp)
    movq %r12, %rdi
    cmpq $6, %rax
    je .Lrisc_void_call
    leaq native_risc_call_text(%rip), %rsi
    leaq native_rv0(%rip), %rdx
    leaq native_arm0(%rip), %rax
    cmpb $2, native_input(%rip)
    cmove %rax, %rdx
    movq 8(%r13), %rcx
    jmp .Lrisc_print_call
.Lrisc_void_call:
    leaq native_call_void_text(%rip), %rsi
    movq 8(%r13), %rdx
.Lrisc_print_call:
    xorl %eax, %eax
    call fprintf
    xorl %r14d, %r14d
.Lrisc_call_arg:
    cmpq %r15, %r14
    jae .Lrisc_finish_call
    movq %r12, %rdi
    leaq native_argument_text(%rip), %rsi
    leaq .Lrv_registers(%rip), %rdx
    leaq .Larm_registers(%rip), %rax
    cmpb $2, native_input(%rip)
    cmove %rax, %rdx
    movslq (%rdx,%r14,4), %rax
    addq %rax, %rdx
    xorl %eax, %eax
    call fprintf
    incq %r14
    jmp .Lrisc_call_arg
.Lrisc_finish_call:
    movb $0, native_link_alive(%rip)
    leaq native_rv_clobbers(%rip), %rdi
    leaq native_arm_clobbers(%rip), %rax
    cmpb $2, native_input(%rip)
    cmove %rax, %rdi
    movq %r12, %rsi
    call fputs
    cmpq $6, -48(%rbp)
    je .Lrisc_kill_result
    cmpb $3, native_input(%rip)
    jne .Lrisc_stack_ok
    cmpq $2, -48(%rbp)
    jne .Lrisc_stack_ok
    movq %r12, %rdi
    leaq native_signed_word(%rip), %rsi
    leaq native_rv0(%rip), %rdx
    xorl %eax, %eax
    call fprintf
    jmp .Lrisc_stack_ok
.Lrisc_kill_result:
    leaq native_kill_rv_result(%rip), %rdi
    leaq native_kill_arm_result(%rip), %rax
    cmpb $2, native_input(%rip)
    cmove %rax, %rdi
    movq %r12, %rsi
    call fputs
    jmp .Lrisc_stack_ok

.Lrisc_adjust:
    cmpq $6, token_count(%rip)
    jne .Lrisc_not_stack
    movq 8(%r13), %rdi
    call risc_is_sp
    testl %eax, %eax
    je .Lrisc_not_stack
    cmpb $0, native_branch_seen(%rip)
    jne .Lrisc_stack_error
    movq 24(%r13), %rdi
    call risc_is_sp
    testl %eax, %eax
    je .Lrisc_stack_error
    movq 16(%r13), %rax
    cmpw $44, (%rax)
    jne .Lrisc_stack_error
    movq 32(%r13), %rax
    cmpw $44, (%rax)
    jne .Lrisc_stack_error
    movq 40(%r13), %rdi
    cmpb $35, (%rdi)
    jne .Lrisc_adjust_number
    incq %rdi
.Lrisc_adjust_number:
    leaq -40(%rbp), %rsi
    call asmx_literal
    testq %rax, %rax
    je .Lrisc_stack_error
    movq -40(%rbp), %rax
    cmpb $2, native_input(%rip)
    jne .Lrisc_adjust_width
    testq %rax, %rax
    js .Lrisc_stack_error
    testl %r15d, %r15d
    jne .Lrisc_adjust_width
    negq %rax
.Lrisc_adjust_width:
    testb $7, %al
    jne .Lrisc_stack_error
    movq native_depth(%rip), %r14
    movq %r14, %r15
    subq %rax, %r15
    cmpq $4096, %r15
    ja .Lrisc_stack_error
    movq %r15, native_depth(%rip)
    cmpq native_link_slot(%rip), %r15
    jae .Lrisc_release_word
    movq $0, native_link_slot(%rip)
.Lrisc_release_word:
    cmpq %r15, %r14
    jbe .Lrisc_stack_ok
    movq %r12, %rdi
    leaq native_stack_kill(%rip), %rsi
    movq %r14, %rdx
    xorl %eax, %eax
    call fprintf
    subq $8, %r14
    jmp .Lrisc_release_word

.Lrisc_memory_form:
    movq %r14, %rdi
    leaq native_risc_str(%rip), %rsi
    leaq native_risc_sd(%rip), %rax
    cmpb $3, native_input(%rip)
    cmove %rax, %rsi
    call strcmp
    xorl %r15d, %r15d
    testl %eax, %eax
    je .Lrisc_stack_memory
    movq %r14, %rdi
    leaq native_risc_ldr(%rip), %rsi
    leaq native_risc_ld(%rip), %rax
    cmpb $3, native_input(%rip)
    cmove %rax, %rsi
    call strcmp
    testl %eax, %eax
    jne .Lrisc_not_stack
    movl $1, %r15d
.Lrisc_stack_memory:
    cmpb $3, native_input(%rip)
    je .Lrisc_rv_memory
    cmpq $6, token_count(%rip)
    je .Lrisc_arm_base
    cmpq $8, token_count(%rip)
    jne .Lrisc_not_stack
.Lrisc_arm_base:
    movq 32(%r13), %rdi
    call risc_is_sp
    testl %eax, %eax
    je .Lrisc_not_stack
    testb $15, native_depth(%rip)
    jne .Lrisc_stack_error
    movq 24(%r13), %rax
    cmpw $91, (%rax)
    jne .Lrisc_stack_error
    movq 40(%r13), %rax
    cmpq $6, token_count(%rip)
    jne .Lrisc_arm_offset
    cmpw $93, (%rax)
    jne .Lrisc_stack_error
    movq $0, -40(%rbp)
    jmp .Lrisc_memory_checked
.Lrisc_arm_offset:
    cmpw $44, (%rax)
    jne .Lrisc_stack_error
    movq 56(%r13), %rax
    cmpw $93, (%rax)
    jne .Lrisc_stack_error
    movq 48(%r13), %rdi
    cmpb $35, (%rdi)
    jne .Lrisc_memory_offset
    incq %rdi
    jmp .Lrisc_memory_offset
.Lrisc_rv_memory:
    cmpq $7, token_count(%rip)
    jne .Lrisc_not_stack
    movq 40(%r13), %rdi
    call risc_is_sp
    testl %eax, %eax
    je .Lrisc_not_stack
    movq 32(%r13), %rax
    cmpw $40, (%rax)
    jne .Lrisc_stack_error
    movq 48(%r13), %rax
    cmpw $41, (%rax)
    jne .Lrisc_stack_error
    movq 24(%r13), %rdi
.Lrisc_memory_offset:
    leaq -40(%rbp), %rsi
    call asmx_literal
    testq %rax, %rax
    je .Lrisc_stack_error
.Lrisc_memory_checked:
    cmpb $0, native_branch_seen(%rip)
    jne .Lrisc_stack_error
    movq 16(%r13), %rax
    cmpw $44, (%rax)
    jne .Lrisc_stack_error
    movq -40(%rbp), %rax
    testb $7, %al
    jne .Lrisc_stack_error
    movq native_depth(%rip), %rdx
    cmpq %rdx, %rax
    jae .Lrisc_stack_error
    subq %rax, %rdx
    movq %rdx, -48(%rbp)
    movq 8(%r13), %rdi
    call risc_is_link
    testl %eax, %eax
    je .Lrisc_stack_value
    testl %r15d, %r15d
    jne .Lrisc_restore_link
    cmpb $0, native_link_alive(%rip)
    je .Lrisc_stack_error
    movq -48(%rbp), %rax
    movq %rax, native_link_slot(%rip)
    movq %rax, %rdx
    movq %r12, %rdi
    leaq native_stack_kill(%rip), %rsi
    xorl %eax, %eax
    call fprintf
    jmp .Lrisc_stack_ok
.Lrisc_restore_link:
    movq -48(%rbp), %rax
    cmpq native_link_slot(%rip), %rax
    jne .Lrisc_stack_error
    movb $1, native_link_alive(%rip)
    jmp .Lrisc_stack_ok
.Lrisc_stack_value:
    movq 8(%r13), %rdi
    cmpb $2, native_input(%rip)
    jne .Lrisc_stack_rv_name
    movl $120, %esi
    leaq -56(%rbp), %rdx
    call asmx_arm_register
    jmp .Lrisc_stack_register
.Lrisc_stack_rv_name:
    call asmx_rv_register
.Lrisc_stack_register:
    testq %rax, %rax
    je .Lrisc_stack_error
    testl %r15d, %r15d
    jne .Lrisc_stack_load
    movq -48(%rbp), %rdx
    cmpq native_link_slot(%rip), %rdx
    jne .Lrisc_store_value
    movq $0, native_link_slot(%rip)
.Lrisc_store_value:
    movq %rax, %rcx
    leaq native_stack_store(%rip), %rsi
    jmp .Lrisc_emit_memory
.Lrisc_stack_load:
    cmpb $48, (%rax)
    je .Lrisc_stack_error
    movq -48(%rbp), %rcx
    cmpq native_link_slot(%rip), %rcx
    je .Lrisc_stack_error
    movq %rax, %rdx
    leaq native_stack_load(%rip), %rsi
.Lrisc_emit_memory:
    movq %r12, %rdi
    xorl %eax, %eax
    call fprintf
.Lrisc_stack_ok:
    movb $1, native_stack_used(%rip)
    movl $1, %eax
    jmp .Lrisc_stack_done
.Lrisc_not_stack:
    xorl %eax, %eax
    jmp .Lrisc_stack_done
.Lrisc_stack_error:
    movl $-1, %eax
.Lrisc_stack_done:
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    ret
.size lift_risc_stack,.-lift_risc_stack

.type risc_is_sp,@function
risc_is_sp:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    subq $8, %rsp
    movq %rdi, %r12
    leaq native_risc_sp(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lrisc_sp_yes
    cmpb $3, native_input(%rip)
    jne .Lrisc_sp_no
    movq %r12, %rdi
    leaq native_risc_xsp(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lrisc_sp_yes
.Lrisc_sp_no:
    xorl %eax, %eax
    jmp .Lrisc_sp_done
.Lrisc_sp_yes:
    movl $1, %eax
.Lrisc_sp_done:
    addq $8, %rsp
    popq %r12
    popq %rbp
    ret
.size risc_is_sp,.-risc_is_sp

.type risc_is_link,@function
risc_is_link:
    pushq %rbp
    movq %rsp, %rbp
    pushq %r12
    subq $8, %rsp
    movq %rdi, %r12
    leaq native_risc_ra(%rip), %rsi
    leaq native_risc_arm_ra(%rip), %rax
    cmpb $2, native_input(%rip)
    cmove %rax, %rsi
    call strcmp
    testl %eax, %eax
    je .Lrisc_link_yes
    cmpb $3, native_input(%rip)
    jne .Lrisc_link_no
    movq %r12, %rdi
    leaq native_risc_xra(%rip), %rsi
    call strcmp
    testl %eax, %eax
    je .Lrisc_link_yes
.Lrisc_link_no:
    xorl %eax, %eax
    jmp .Lrisc_link_done
.Lrisc_link_yes:
    movl $1, %eax
.Lrisc_link_done:
    addq $8, %rsp
    popq %r12
    popq %rbp
    ret
.size risc_is_link,.-risc_is_link
