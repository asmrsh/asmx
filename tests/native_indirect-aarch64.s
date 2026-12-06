.text
.globl asmx_native_pointer_arm
.type asmx_native_pointer_arm,%function
asmx_native_pointer_arm:
    sub sp, sp, #16
    str x30, [sp, #8]
    mov x8, x0
    mov w0, w1

    blr x8
    ldr x30, [sp, #8]
    add sp, sp, #16
    ret
.size asmx_native_pointer_arm, .-asmx_native_pointer_arm

.globl asmx_native_tail_arm
.type asmx_native_tail_arm,%function
asmx_native_tail_arm:
    mov x8, x0
    mov w0, w1
    br x8
.size asmx_native_tail_arm, .-asmx_native_tail_arm

.globl asmx_native_forward_arm
.type asmx_native_forward_arm,%function
asmx_native_forward_arm:
    b asmx_callback
.size asmx_native_forward_arm, .-asmx_native_forward_arm

.globl asmx_native_stack_arm
.type asmx_native_stack_arm,@function
asmx_native_stack_arm:
    stp x29, x30, [sp, #-32]!
    str x19, [sp, #16]
    mov x29, sp
    mov w19, w0
    bl asmx_callback
    add x0, x0, x19
    ldr x19, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
.size asmx_native_stack_arm, .-asmx_native_stack_arm
