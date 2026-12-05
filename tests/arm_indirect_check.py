"""Compare typed AArch32 callbacks with ARM and Thumb originals."""

import argparse
from pathlib import Path
import re
from subprocess import run as capture
from tempfile import TemporaryDirectory

from a64_muldiv_check import llvm_function
from check import TOOL, clang, executable, run
from loong_mips_muldiv_check import TARGETS
from power_s390_muldiv_check import llvm_source


def check_module(work, state, asm, signatures, sites, harness):
    executable(work, "armv7", asm.stem + "-original", harness, asm)
    flags = [arg for name, contract in signatures.items() for arg in ("--signature", f"{name}={contract}")]
    flags += [arg for line, contract in sites for arg in ("--indirect", f"{line}={contract}")]
    for target in TARGETS:
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", state, "--arm-aapcs", *flags, "--target", target, "--emit", "obj", "-o", obj)
        # Catch accidental truncation in copies and stack slots even when the
        # host's default static layout normally puts callbacks below 4 GiB.
        high_text = ("-mcmodel=large", "-Wl,--image-base=0x180000000", "-DHIGH_TEXT") if target == "x86_64" else ()
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, harness, obj, *high_text)


def handwritten(work, state):
    thumb = state == "thumbv7"
    rows = [".text", ".syntax unified", ".thumb" if thumb else ".arm"]
    signatures, sites = {}, []

    def define(name, contract, instructions, callback):
        signatures[name] = contract
        if thumb:
            rows.append(".thumb_func")
        rows.extend((f".globl {name}", f"{name}:"))
        for text in instructions:
            rows.append(text)
            if re.fullmatch(r"(?:blx(?:ne|eq)? \w+|bx(?:ne|eq)? (?!lr$)\w+)", text):
                sites.append((len(rows), callback))

    define("call_wide", "u64(ptr,u64,u32)",
           ["push {r4,lr}", "sub sp,sp,#8", "str r0,[sp]", "ldr r4,[sp]", "add sp,sp,#8",
            "mov r0,r2", "mov r1,r3", "ldr r2,[sp,#8]", "blx r4", "eor r1,r1,#1", "pop {r4,pc}"],
           "u64(u64,u32)")
    define("conditional_callback", "u32(ptr,u32)", [
        "push {r4,lr}", "mov r4,r0", "mov r0,r1", "cmp r0,#0", *(["it ne"] if thumb else []),
        "blxne r4", "add r0,r0,#3", "pop {r4,pc}"], "u32(u32)")
    define("stack_tail", "u64(u32,u32,u32,u32,ptr,u64)", [
        "ldr r12,[sp]", "cmp r0,#0", "ldrd r0,r1,[sp,#8]", *(["it eq"] if thumb else []),
        "bxeq r12", "bx lr"], "u64(u64,u32)")
    define("call_pointer", "ptr(ptr,ptr)", [
        "push {r4,lr}", "mov r4,r0", "mov r0,r1", "blx r4", "pop {r4,pc}"], "ptr(ptr)")
    define("call_void", "void(ptr,u32)", [
        "push {r4,lr}", "mov ip,r0", "mov r0,r1", "blx ip", "pop {r4,pc}"], "void(u32)")
    define("reuse_stack_slot", "u32(ptr,u32,u32,u32,u32)", [
        "str r0,[sp]", "ldr r12,[sp]", "mov r0,r1", "bx r12"], "u32(u32)")
    define("callback_doubles", "f64(ptr,f64,f64)", [
        "push {r4,lr}", "blx r0", "pop {r4,pc}"], "f64(f64,f64)")
    define("callback_present", "u32(ptr)", [
        "cmp r0,#0", "mov r0,#0", *(["it ne"] if thumb else []), "movne r0,#1", "bx lr"], None)
    asm = work / f"{state}-indirect.s"
    asm.write_text("\n".join(rows) + "\n")
    body = """
typedef __UINT32_TYPE__ u32;
typedef u64 (*wide_callback)(u64,u32);
u64 call_wide(wide_callback,u64,u32);
u64 stack_tail(u32,u32,u32,u32,wide_callback,u64);
u32 conditional_callback(u32 (*)(u32),u32);
void *call_pointer(void *(*)(void *),void *);
void call_void(void (*)(u32),u32);
u32 callback_present(const void *);
u32 reuse_stack_slot(u32 (*)(u32),u32,u32,u32,u32);
double callback_doubles(double (*)(double,double),double,double);
static volatile u32 observed;
static u64 mix(u64 n,u32 m) { return n ^ ((u64)m << 32) ^ 42; }
static u32 word(u32 n) { return n * 5; }
static void save(u32 n) { observed = n; }
static double blend(double x,double y) { return 2*x-y; }
static void *identity(void *p) { return p; }
static int check(void) {
#ifdef HIGH_TEXT
    if (((u64)(__UINTPTR_TYPE__)mix >> 32) == 0) return 7;
    if (callback_present((void *)(__UINTPTR_TYPE__)0x100000000ULL) != 1) return 8;
#endif
    if (callback_present(0) || callback_present((const void *)&observed) != 1) return 9;
    if (reuse_stack_slot(word,11,12,13,14) != 55) return 10;
    if (callback_doubles(blend,-3.25,1.5) != -8.0) return 11;
    for (unsigned i = 0; i < COUNT; ++i) {
        u64 x = vectors[i];
        if (call_wide(mix,x,29) != (mix(x,29) ^ (1ULL<<32))) return 1;
        if (conditional_callback(word,(u32)x) != word((u32)x)+3) return 2;
        if (stack_tail(0,1,17,3,mix,x) != mix(x,17)) return 3;
        if (stack_tail(1,1,17,3,mix,x) != x) return 4;
        if (call_pointer(identity,(void *)&observed) != (void *)&observed) return 5;
        call_void(save,(u32)x);
        if (observed != (u32)x) return 6;
    }
    return 0;
}
"""
    check_module(work, state, asm, signatures, sites, body)
    sigs = [arg for name, contract in signatures.items() for arg in ("--signature", f"{name}={contract}")]
    command = [TOOL, asm, "--from", state, "--arm-aapcs", *sigs, "--emit", "ir"]
    missing = capture(command, capture_output=True, text=True)
    if missing.returncode == 0 or f"requires --indirect {sites[0][0]}=SIGNATURE" not in missing.stderr:
        raise AssertionError(missing.stderr)
    notes = [arg for line, contract in sites for arg in ("--indirect", f"{line}={contract}")]
    unmatched = capture([*command, *notes, "--indirect", "1=0"], capture_output=True, text=True)
    if unmatched.returncode == 0 or "does not match an indirect call at line(s) 1" not in unmatched.stderr:
        raise AssertionError(unmatched.stderr)


def generated(work, state):
    source = work / f"{state}-generated.c"
    source.write_text("""
typedef __UINT32_TYPE__ U;
typedef U (*callback)(U,U,U,U,U,U);
U invoke(callback cb, U x) { return cb(x, x+1, x+2, x+3, x+4, x+5) ^ 17; }
""")
    asm = source.with_suffix(".s")
    clang("armv7", "-O2", "-S", "-mthumb" if state == "thumbv7" else "-marm", source, "-o", asm)
    [line] = [i for i, row in enumerate(asm.read_text().splitlines(), 1) if re.match(r"\s*blx\s", row)]
    body = """
typedef __UINT32_TYPE__ u32;
typedef u32 (*callback)(u32,u32,u32,u32,u32,u32);
u32 invoke(callback,u32);
static u32 sum(u32 a,u32 b,u32 c,u32 d,u32 e,u32 f) { return a+b+c+d+e+f; }
static int check(void) {
    for (unsigned i=0; i<COUNT; ++i) {
        u32 x=vectors[i];
        if (invoke(sum,x) != ((6*x+15)^17)) return 1;
    }
    return 0;
}
"""
    check_module(work, state, asm, {"invoke": "u32(ptr,u32)"}, [(line, "6")], body)


def upstream(work, state):
    source = llvm_source("ARM/call.ll", "98d5a285753774b02ac63c987ef249081c84fdfc49dad205636b517792133edd")
    fixture = llvm_function(source, "m_231b")
    header = fixture.splitlines()[0]
    call = fixture[fixture.index("  %9 = call"):]
    # Supply the callback as a target-ABI argument. Preserve LLVM's original
    # mixed scalar/pointer argument order and indirect call result.
    header = header.replace("ptr, ptr, ptr)", "ptr, ptr, ptr, ptr %callback)")
    call = call.replace("%8(", "%callback(").replace("%9", "%result")
    ir = work / f"{state}-llvm-callback.ll"
    ir.write_text(header + "\nentry:\n" + call + "\n")
    asm = ir.with_suffix(".s")
    clang("armv7", "-O2", "-S", "-Wno-override-module", "-mthumb" if state == "thumbv7" else "-marm", ir, "-o", asm)
    [line] = [i for i, row in enumerate(asm.read_text().splitlines(), 1)
              if re.match(r"\s*(?:blx|bx)\s+(?!lr\b)\w+", row)]
    body = """
typedef __UINT32_TYPE__ u32;
typedef void *(*callback)(u32,void *,u32,void *,void *,void *);
void *m_231b(u32,u32,void *,void *,void *,callback);
static unsigned a,b,c;
static void *dispatch(u32 x,void *z,u32 y,void *p,void *q,void *r) {
    return x==19 && y==23 && !z && p==&a && q==&b && r==&c ? r : 0;
}
static int check(void) {
    return m_231b(19,23,&a,&b,&c,dispatch) != &c;
}
"""
    check_module(work, state, asm, {"m_231b": "ptr(u32,u32,ptr,ptr,ptr,ptr)"},
                 [(line, "ptr(u32,ptr,u32,ptr,ptr,ptr)")], body)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse the pinned LLVM ARM callback fixture")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-arm-indirect-") as temp:
        work = Path(temp)
        for state in ("armv7", "thumbv7"):
            handwritten(work, state)
            generated(work, state)
        print(f"Passed ARM and Thumb typed callbacks and diagnostics across {len(TARGETS)} targets.")
        if options.llvm_upstream:
            for state in ("armv7", "thumbv7"):
                upstream(work, state)
            print(f"Passed the adapted LLVM ARM callback in both states across {len(TARGETS)} targets.")
