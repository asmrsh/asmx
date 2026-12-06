.text
.globl asmx_native_pointer_rv
.type asmx_native_pointer_rv,@function
asmx_native_pointer_rv:
    addi sp, sp, -16
    sd ra, 8(sp)
    mv t0, a0
    mv a0, a1

    jalr ra, 0(t0)
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
.size asmx_native_pointer_rv, .-asmx_native_pointer_rv

.globl asmx_native_tail_rv
.type asmx_native_tail_rv,@function
asmx_native_tail_rv:
    mv t0, a0
    mv a0, a1
    jalr zero, 0(t0)
.size asmx_native_tail_rv, .-asmx_native_tail_rv

.globl asmx_native_forward_rv
.type asmx_native_forward_rv,@function
asmx_native_forward_rv:
    tail asmx_callback
.size asmx_native_forward_rv, .-asmx_native_forward_rv

.globl asmx_native_stack_rv
.type asmx_native_stack_rv,@function
asmx_native_stack_rv:
    addi sp, sp, -16
    sd ra, 8(sp)
    sd s0, 0(sp)
    slli s0, a0, 32
    srli s0, s0, 32
    call asmx_callback
    add a0, a0, s0
    ld ra, 8(sp)
    ld s0, 0(sp)
    addi sp, sp, 16
    ret
.size asmx_native_stack_rv, .-asmx_native_stack_rv
