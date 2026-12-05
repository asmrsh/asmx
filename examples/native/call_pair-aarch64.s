.text
.globl call_pair
.type call_pair,%function
call_pair:
    sub sp, sp, #16
    str x30, [sp, #8]
    str x1, [sp]
    bl step
    ldr x1, [sp]
    bl step
    ldr x30, [sp, #8]
    add sp, sp, #16
    ret
.size call_pair, .-call_pair

.globl step
.type step,%function
step:
    add x2, x0, x0
    add x0, x2, x0
    add x0, x0, x1
    ret
.size step, .-step
