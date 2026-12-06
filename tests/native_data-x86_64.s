.text
.globl asmx_data_change
.type asmx_data_change,@function
asmx_data_change:
    movq asmx_counter(%rip), %rax
    addq %rdi, %rax
    movq %rax, asmx_counter(%rip)
    ret
.size asmx_data_change, .-asmx_data_change
.globl asmx_data_load_sse
.type asmx_data_load_sse,@function
asmx_data_load_sse:
    movsd .Lliteral(%rip), %xmm0
    ret
.size asmx_data_load_sse, .-asmx_data_load_sse
.globl asmx_data_pointer
.type asmx_data_pointer,@function
asmx_data_pointer:
    leaq asmx_counter(%rip), %rax
    ret
.size asmx_data_pointer, .-asmx_data_pointer
.globl asmx_data_offset
.type asmx_data_offset,@function
asmx_data_offset:
    movzbl asmx_counter+3(%rip), %eax
    ret
.size asmx_data_offset, .-asmx_data_offset
.globl asmx_data_x86_external
.type asmx_data_x86_external,@function
asmx_data_x86_external:
    movq asmx_external_counter@GOTPCREL(%rip), %rax
    movq (%rax), %rax
    ret
.size asmx_data_x86_external, .-asmx_data_x86_external

.globl asmx_x86_indexed_data
.type asmx_x86_indexed_data,@function
asmx_x86_indexed_data:
    movl %edx, 1(%rdi,%rsi,4)
    movl 1(%rdi,%rsi,4), %eax
    ret
.size asmx_x86_indexed_data, .-asmx_x86_indexed_data

.globl asmx_x86_lea_without_base
.type asmx_x86_lea_without_base,@function
asmx_x86_lea_without_base:
    leaq 21(,%rdi,8), %rax
    ret
.size asmx_x86_lea_without_base, .-asmx_x86_lea_without_base

.globl asmx_x86_lea_word
.type asmx_x86_lea_word,@function
asmx_x86_lea_word:
    leal (%rdi,%rsi), %eax
    ret
.size asmx_x86_lea_word, .-asmx_x86_lea_word

.section .rodata.cst8,"aM",@progbits,8
.p2align 3
.Lliteral:
    .quad 0x400c000000000000

.bss
.globl asmx_counter
.p2align 4
.type asmx_counter,@object
asmx_counter:
    .zero 8
.size asmx_counter, .-asmx_counter
.section .note.GNU-stack,"",@progbits
