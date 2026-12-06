.text
.globl asmx_atomic_add_rv
.type asmx_atomic_add_rv,@function
asmx_atomic_add_rv:
    amoadd.w.aqrl a0, a1, (a0)
    ret
.size asmx_atomic_add_rv, .-asmx_atomic_add_rv

.globl asmx_atomic_cas_rv
.type asmx_atomic_cas_rv,@function
asmx_atomic_cas_rv:
    amocas.w.aqrl a1, a2, (a0)
    fence r, rw
    mv a0, a1
    ret
.size asmx_atomic_cas_rv, .-asmx_atomic_cas_rv

.globl asmx_atomic_retry_rv
.type asmx_atomic_retry_rv,@function
asmx_atomic_retry_rv:
.Lretry:
    lr.w.aq a2, (a0)
    add a3, a2, a1
    sc.w.rl a4, a3, (a0)
    bnez a4, .Lretry
    mv a0, a2
    ret
.size asmx_atomic_retry_rv, .-asmx_atomic_retry_rv
