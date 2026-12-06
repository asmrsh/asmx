.text
.globl asmx_native_pointer_x86
.type asmx_native_pointer_x86,@function
asmx_native_pointer_x86:
    movq %rdi, %rax
    movl %esi, %edi

    # The signature line includes comments and empty lines.
    subq $8, %rsp
    callq *%rax
    addq $8, %rsp
    ret
.size asmx_native_pointer_x86, .-asmx_native_pointer_x86

.globl asmx_native_tail_x86
.type asmx_native_tail_x86,@function
asmx_native_tail_x86:
    movq %rdi, %rax
    movl %esi, %edi
    jmp *%rax
.size asmx_native_tail_x86, .-asmx_native_tail_x86

.globl asmx_native_forward_x86
.type asmx_native_forward_x86,@function
asmx_native_forward_x86:
    jmp asmx_callback@PLT
.size asmx_native_forward_x86, .-asmx_native_forward_x86

.globl asmx_native_stack_x86
.type asmx_native_stack_x86,@function
asmx_native_stack_x86:
    pushq %rbx
    movl %edi, %ebx
    call asmx_callback
    addq %rbx, %rax
    popq %rbx
    ret
.size asmx_native_stack_x86, .-asmx_native_stack_x86
