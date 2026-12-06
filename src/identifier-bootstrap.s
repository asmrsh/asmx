# First-stage implementation of src/identifier.pa for the x86-64 host.
.text
.globl asmx_character_classes
.type asmx_character_classes,@function
asmx_character_classes:
    # A byte lies in a closed interval when both differences are nonnegative.
    movq %rdi, %r8
    subq $48, %r8
    movq $57, %r9
    subq %rdi, %r9
    orq %r9, %r8
    shrq $63, %r8
    xorq $1, %r8

    movq %rdi, %r10
    orq $32, %r10
    movq %r10, %r11
    subq $97, %r10
    movq $122, %rax
    subq %r11, %rax
    orq %rax, %r10
    shrq $63, %r10
    xorq $1, %r10

    movq %rdi, %r9
    xorq $95, %r9
    xorl %eax, %eax
    subq %r9, %rax
    orq %rax, %r9
    shrq $63, %r9
    xorq $1, %r9
    orq %r9, %r10
    shlq $1, %r10
    orq %r8, %r10

    # Values outside the byte domain have neither character class.
    movq %rdi, %r11
    shrq $8, %r11
    xorl %eax, %eax
    subq %r11, %rax
    orq %rax, %r11
    shrq $63, %r11
    subq $1, %r11
    andq %r11, %r10
    movq %r10, %rax
    ret
.size asmx_character_classes,.-asmx_character_classes

.section .note.GNU-stack,"",@progbits
