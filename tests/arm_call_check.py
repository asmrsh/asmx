"""Run ARM/Thumb module calls against native ARM and translated objects."""

from pathlib import Path
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run

TARGETS = (*ARCHES, "s390x", "thumbv7")


def seven_argument_module(work, source_mode):
    source = work / "calls.c"
    source.write_text("""
extern unsigned helper(unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned);
__attribute__((noinline)) unsigned combine(unsigned a,unsigned b,unsigned c,unsigned d,
                                            unsigned e,unsigned f,unsigned g) {
    return (a+e)*(b^f)+(c+d)*g;
}
unsigned caller(unsigned a,unsigned b,unsigned c,unsigned d,unsigned e,unsigned f,unsigned g) {
    return combine(a,b,c,d,e,f,g)+helper(g,e,d,a,b,c,f);
}
""")
    asm = work / f"calls-{source_mode}.s"
    mode = "-mthumb" if source_mode == "thumbv7" else "-marm"
    clang("armv7", mode, "-O2", "-S", source, "-o", asm)
    harness = """
#ifdef ORIGINAL_ARM
typedef unsigned word;
#else
typedef u64 word;
#endif
word caller(word,word,word,word,word,word,word);
word helper(word a,word b,word c,word d,word e,word f,word g) {
    unsigned result = ((unsigned)a + (unsigned)g) ^ ((unsigned)b * (unsigned)e);
    return result + (unsigned)c - (unsigned)d + (unsigned)f;
}
static int check(void) {
    for (unsigned i = 0; i < COUNT; ++i) {
        unsigned a = vectors[i], b = vectors[(i+1)%COUNT], c = vectors[(i+2)%COUNT];
        unsigned d = vectors[(i+3)%COUNT], e = vectors[(i+4)%COUNT], f = vectors[(i+5)%COUNT];
        unsigned g = vectors[(i+6)%COUNT];
        unsigned first = (a+e)*(b^f)+(c+d)*g;
        unsigned second = ((g+f) ^ (e*b)) + d - a + c;
        if (caller(a,b,c,d,e,f,g) != first+second) return 1;
    }
    return 0;
}
"""
    executable(work, "armv7", f"calls-{source_mode}-original", "#define ORIGINAL_ARM\n" + harness, asm)
    for target in TARGETS:
        artifact = work / f"calls-{source_mode}-{target}.o"
        run(TOOL, asm, "--from", source_mode, "--signature", "caller=7", "--signature", "combine=7",
            "--extern", "helper=7", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, "armv7" if target == "thumbv7" else target, f"calls-{source_mode}-{target}", harness, artifact)


def conditional_and_tail(work, source_mode):
    thumb = source_mode == "thumbv7"
    mode = ".thumb" if thumb else ".arm"
    thumb_symbol = ".thumb_func\n" if thumb else ""
    predicate = "it ne\n" if thumb else ""
    source = work / f"routes-{source_mode}.s"
    source.write_text(f"""
.syntax unified
{mode}
.globl do_cond_call
{thumb_symbol}do_cond_call:
    push {{r4,lr}}
    mov r4,r0
    cmp r0,#0
    {predicate}blne triple
    add r0,r0,r4
    pop {{r4,pc}}
.size do_cond_call, .-do_cond_call
.globl do_cond_tail
{thumb_symbol}do_cond_tail:
    cmp r0,#0
    bne triple
    mov r0,#9
    bx lr
.size do_cond_tail, .-do_cond_tail
.globl triple
{thumb_symbol}triple:
    add r0,r0,r0,lsl #1
    bx lr
.size triple, .-triple
.globl tail7
{thumb_symbol}tail7:
    ldr r12,[sp,#8]
    add r12,r12,#1
    str r12,[sp,#8]
    b sink7
.size tail7, .-tail7
""")
    harness = """
#ifdef ORIGINAL_ARM
typedef unsigned word;
#else
typedef u64 word;
#endif
word do_cond_call(word);
word do_cond_tail(word);
word tail7(word,word,word,word,word,word,word);
word sink7(word a,word b,word c,word d,word e,word f,word g) {
    return (unsigned)(a+b+c+d+e+f+g);
}
static int check(void) {
    for (unsigned i = 0; i < COUNT; ++i) {
        unsigned a = vectors[i];
        if (do_cond_call(a) != 4*a) return 1;
        if (do_cond_tail(a) != (a ? 3*a : 9)) return 2;
        if (tail7(1,2,3,4,5,6,a) != 22+a) return 3;
    }
    return 0;
}
"""
    executable(work, "armv7", f"routes-{source_mode}-original", "#define ORIGINAL_ARM\n" + harness, source)
    for target in TARGETS:
        artifact = work / f"routes-{source_mode}-{target}.o"
        run(TOOL, source, "--from", source_mode, "--signature", "do_cond_call=1", "--signature", "do_cond_tail=1",
            "--signature", "triple=1", "--signature", "tail7=7", "--extern", "sink7=7",
            "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, "armv7" if target == "thumbv7" else target, f"routes-{source_mode}-{target}", harness, artifact)


def translated_memory(work):
    source = work / "call-memory.s"
    source.write_text("""
.globl update
update:
    push {r4,lr}
    mov r4,r0
    bl adapter
    mov r0,r4
    mov r1,#17
    bl store
    pop {r4,pc}
.size update, .-update
.globl store
store:
    strb r1,[r0,#1]
    bx lr
.size store, .-store
""")
    harness = """
void update(u64,u64);
void adapter(u64 offset, u64 memory) {
    unsigned char *base = (void *)(__UINTPTR_TYPE__)memory;
    base[offset] += 3;
}
static int check(void) {
    unsigned char data[] = {9,19,39,79};
    update(1, (u64)(__UINTPTR_TYPE__)data);
    return data[0] != 9 || data[1] != 22 || data[2] != 17 || data[3] != 79;
}
"""
    for target in TARGETS:
        artifact = work / f"call-memory-{target}.o"
        run(TOOL, source, "--from", "armv7", "--arm-memory", "--signature", "update=void(u64)",
            "--signature", "store=void(u64,u64)", "--extern", "adapter=void(u64)",
            "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, "armv7" if target == "thumbv7" else target, f"call-memory-{target}", harness, artifact)


def mixed_state_calls(work):
    source = work / "call-mixed-state.s"
    source.write_text("""
.syntax unified
.arm
.globl run_mixed
run_mixed:
    push {r4,lr}
    mov r4,r0
    blx thumb_step
    add r0,r0,r4
    pop {r4,pc}
.size run_mixed, .-run_mixed
.thumb
.thumb_func
.globl thumb_step
thumb_step:
    push {r4,lr}
    blx arm_recur
    adds r0,#11
    pop {r4,pc}
.size thumb_step, .-thumb_step
.arm
.globl arm_recur
arm_recur:
    cmp r0,#0
    bxeq lr
    push {r4,lr}
    sub r0,r0,#1
    bl arm_recur
    add r0,r0,#2
    pop {r4,pc}
.size arm_recur, .-arm_recur
""")
    harness = """
#ifdef ORIGINAL_ARM
unsigned run_mixed(unsigned);
#else
u64 run_mixed(u64);
#endif
static int check(void) {
    for (unsigned n = 0; n < 20; ++n)
        if (run_mixed(n) != 3*n+11) return 1;
    return 0;
}
"""
    executable(work, "armv7", "call-mixed-original", "#define ORIGINAL_ARM\n" + harness, source)
    for target in TARGETS:
        artifact = work / f"call-mixed-{target}.o"
        run(TOOL, source, "--from", "armv7", "--signature", "run_mixed=1", "--signature", "thumb_step=1",
            "--signature", "arm_recur=1", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, "armv7" if target == "thumbv7" else target, f"call-mixed-{target}", harness, artifact)


def rejected_calls(work):
    source = work / "call-invalid.s"
    cases = (
        ("bl unlisted\nbx lr", 1, None, "requires a signature"),
        ("push {lr}\nbl g\npop {pc}", 1, 1, "source stack is misaligned at call"),
        ("push {r4,lr}\nsub sp,#8\nbl g\nadd sp,#8\npop {r4,pc}", 4, 5, "uninitialized stack data"),
        ("bl g\nbx lr", 1, 1, "without restoring the source link register"),
        ("push {r4,lr}\nbl g\nadd r0,r0,r1\npop {r4,pc}", 1, 1, "undefined register r1"),
        ("push {r4,lr}\nbl g\nmoveq r0,#1\npop {r4,pc}", 1, 1, "undefined register ZR"),
        ("b g", 4, 5, "stack access outside the private frame or incoming arguments"),
    )
    for body, argc, external_count, diagnostic in cases:
        source.write_text(f"f:\n{body}\n")
        command = [TOOL, source, "--from", "armv7", "--args", str(argc), "--emit", "ir"]
        if external_count is not None:
            command.extend(("--extern", f"g={external_count}"))
        failure = subprocess.run(command, capture_output=True, text=True)
        if failure.returncode != 1 or diagnostic not in failure.stderr:
            raise RuntimeError(f"expected {diagnostic!r} for {body!r}, got {failure.stderr!r}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-arm-call-") as temporary:
        work = Path(temporary)
        for mode in ("armv7", "thumbv7"):
            seven_argument_module(work, mode)
            conditional_and_tail(work, mode)
        translated_memory(work)
        mixed_state_calls(work)
        rejected_calls(work)
    print("Passed 30 ARM/Thumb module, external, tail, memory and interworking translations to 5 targets.")
    print("Passed 7 ARM/Thumb call rejection cases.")
