.text
.globl call_pair
.type call_pair,@function
call_pair:
    pushq %rsi
    call step
    movq %rax, %rdi
    movq (%rsp), %rsi
    call step
    addq $8, %rsp
    ret
.size call_pair, .-call_pair

.globl step
.type step,@function
step:
    movq %rdi, %rax
    imulq $3, %rax
    addq %rsi, %rax
    ret
.size step, .-step
