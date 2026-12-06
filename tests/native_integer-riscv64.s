.text
.globl asmx_rv_quotient
.type asmx_rv_quotient, @function
asmx_rv_quotient:
    div a0, a0, a1
    ret
.size asmx_rv_quotient, .-asmx_rv_quotient

.globl asmx_rv_rem
.type asmx_rv_rem, @function
asmx_rv_rem:
    remuw a0, a0, a1
    ret
.size asmx_rv_rem, .-asmx_rv_rem

.globl asmx_rv_upper
.type asmx_rv_upper, @function
asmx_rv_upper:
    mulhsu a0, a0, a1
    ret
.size asmx_rv_upper, .-asmx_rv_upper
