.text
.globl asmx_atomic_add_arm
.type asmx_atomic_add_arm,%function
asmx_atomic_add_arm:
    ldaddal w1, w0, [x0]
    ret
.size asmx_atomic_add_arm, .-asmx_atomic_add_arm

.globl asmx_atomic_cas_arm
.type asmx_atomic_cas_arm,%function
asmx_atomic_cas_arm:
    casal w1, w2, [x0]
    mov w0, w1
    ret
.size asmx_atomic_cas_arm, .-asmx_atomic_cas_arm

.globl asmx_atomic_store_arm
.type asmx_atomic_store_arm,%function
asmx_atomic_store_arm:
    stlr w1, [x0]
    dmb ish
    ret
.size asmx_atomic_store_arm, .-asmx_atomic_store_arm

.globl asmx_atomic_read_arm
.type asmx_atomic_read_arm,%function
asmx_atomic_read_arm:
    ldar w0, [x0]
    ret
.size asmx_atomic_read_arm, .-asmx_atomic_read_arm

.globl asmx_atomic_retry_arm
.type asmx_atomic_retry_arm,%function
asmx_atomic_retry_arm:
.Lretry:
    ldaxr w2, [x0]
    add w3, w2, w1
    stlxr w4, w3, [x0]
    cbnz w4, .Lretry
    mov w0, w2
    ret
.size asmx_atomic_retry_arm, .-asmx_atomic_retry_arm
