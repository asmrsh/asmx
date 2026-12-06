.text
.globl asmx_a64_quotient
.type asmx_a64_quotient, %function
asmx_a64_quotient:
    sdiv x0, x0, x1
    ret
.size asmx_a64_quotient, .-asmx_a64_quotient

.globl asmx_a64_upper
.type asmx_a64_upper, %function
asmx_a64_upper:
    umulh x0, x0, x1
    ret
.size asmx_a64_upper, .-asmx_a64_upper

.globl asmx_a64_long_add
.type asmx_a64_long_add, %function
asmx_a64_long_add:
    smaddl x0, w0, w1, x2
    ret
.size asmx_a64_long_add, .-asmx_a64_long_add
