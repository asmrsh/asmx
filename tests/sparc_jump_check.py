"""Compare SPARC V9 jump-table dispatch and delay slots across target ISAs."""

import argparse
from pathlib import Path
import re
import resource
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, run
from power_s390_muldiv_check import llvm_source
from sparc_check import SPARC, TARGETS, translate

GCC_SOURCE = """
typedef unsigned long W;
extern W one(W),two(W),three(W),four(W),five(W),six(W),seven(W),eight(W),nine(W),ten(W),eleven(W);
#define C(n,f) case n: return f(x);
W choose(unsigned id,W x) {
    switch(id) {
        C(2,one) C(3,two) C(4,three) C(5,four) C(6,five) C(7,six)
        C(9,seven) C(10,eight) C(11,nine) C(12,ten) C(13,eleven)
        default:return x;
    }
}
W choose_ptr(unsigned id,W x,W (*f)(W)) {
    if(id>=8) return x;
    return f(x);
}
"""
CASES = {
    "one": 2, "two": 3, "three": 4, "four": 5, "five": 6, "six": 7, "seven": 9,
    "eight": 10, "nine": 11, "ten": 12, "eleven": 13,
}
GCC_CHECK = "\n".join(f"u64 {name}(u64 x){{return x*{case}+{case};}}" for name, case in CASES.items()) + """
u64 choose(unsigned,u64),choose_ptr(unsigned,u64,u64 (*)(u64));
static int check(void){
    for(unsigned n=0;n<COUNT;n++){
        u64 x=vectors[n];
        for(unsigned id=0;id<20;id++){
            u64 expected=id>=2 && id<=13 && id!=8 ? x*id+id : x;
            if(choose(id,x)!=expected) return 1;
            if(choose_ptr(id,x,three)!=(id<8 ? x*4+4 : x)) return 2;
        }
        if(choose(~0U,x)!=x || choose(0x80000002U,x)!=x) return 3;
    }
    return 0;
}
"""
ASSEMBLY = """
.text
.globl select_table
select_table:
    cmp %o0, 2
    bgu,pn %xcc, .Ldefault
    sllx %o0, 2, %g1
    sethi %hi(.Ltable), %g2
    or %g2, %lo(.Ltable), %g2
    {lookup}
    {jump}
    add %o0, 11, %o0
.Lzero:
    retl
    add %o0, 100, %o0
.Ltwo:
    retl
    add %o0, 200, %o0
.Ldefault:
    retl
    mov 77, %o0
.globl reg_offset_call
reg_offset_call:
    save %sp, -176, %sp
    mov %i0, %o0
    jmpl %i1+%i2, %o7
    mov %g0, %i1
    ret
    restore %g0, %o0, %o0
.globl reg_tail
reg_tail:
    jmpl %o1, %g0
    add %o0, 5, %o0
.globl window_return
window_return:
    save %sp, -176, %sp
    return %i7+8
    add %o1, %o0, %o0
.section .rodata
.p2align 2
.Ltable:
    .word .Lzero{suffix}, .Ldefault{suffix}, .Ltwo{suffix}
"""
ASM_CHECK = """
u64 select_table(u64),reg_offset_call(u64,void*,u64),reg_tail(u64,u64 (*)(u64)),window_return(u64,u64);
u64 triple(u64 x){ return x*3; }
static int check(void){
    if(select_table(0)!=111 || select_table(1)!=77 || select_table(2)!=213
       || select_table(3)!=77 || select_table(0x100000000ULL)!=77) return 1;
    for(unsigned i=0;i<COUNT;i++){
        u64 v=vectors[i];
        if(reg_offset_call(v,(void *)((__UINTPTR_TYPE__)triple-4),4)!=v*3) return 2;
        if(reg_tail(v,triple)!=(v+5)*3 || window_return(v,v+1)!=v+v+1) return 3;
    }
    return 0;
}
"""


def indirect(assembly, after=0):
    site = r"(?:call\s+%|jmpl\s+%[^,]+,\s*%(o7|g0))"
    return [part for i, line in enumerate(assembly.splitlines(), 1) if i > after and re.match(r"\s*" + site, line)
            for part in ("--indirect", f"{i}=1")]


def object_source(work, assembly, pic, gas):
    obj = assembly.with_suffix(".o")
    if gas:
        run(gas, "-64", *(("-KPIC",) if pic else ()), assembly, "-o", obj)
    else:
        normalized = work / (assembly.stem + "-normalized.s")
        normalized.write_text(re.sub(r"(?m)^(\s*\.subsection\s+)-1\s*$", r"\g<1>2147483647",
                                     assembly.read_text()))
        clang(SPARC, "-fPIC" if pic else "-fno-pic", "-c", normalized, "-o", obj)
    return obj


def gcc(work, compiler, gas):
    source = work / "switch.c"
    source.write_text(GCC_SOURCE)
    contract = {"choose": "u64(u32,u64)", "choose_ptr": "u64(u32,u64,ptr)"}
    externals = [part for name in CASES for part in ("--extern", f"{name}=1")]
    configs = [("-O0", "-fno-pic"), ("-O0", "-fPIC"), ("-O2", "-fPIC"),
               *(("-O2", "-fno-pic", f"-mcmodel={model}") for model in ("medlow", "medmid", "medany"))]
    for i, flags in enumerate(configs):
        asm = work / f"gcc-switch-{i}.s"
        run(compiler, *flags, "-S", source, "-o", asm)
        text = asm.read_text()
        if not re.search(r"\.word\s+\.L\d+|\.xword\s+\.L\d+", text):
            raise ValueError("GCC did not emit a SPARC jump table")
        opts = (*indirect(text), *externals)
        original = object_source(work, asm, "-fPIC" in flags, gas)
        translate(work, asm, contract, GCC_CHECK, opts, original=original)
        command = [TOOL, "--from", SPARC, "--emit", "ir", *externals]
        for name, sig in contract.items():
            command += ["--signature", f"{name}={sig}"]
        ir = subprocess.check_output([*command, *indirect(text), asm], text=True)
        if "switch i64" not in ir:
            raise ValueError(f"jump table was not recovered for {' '.join(flags)}")
        if "-fPIC" in flags and "-O2" in flags:
            changed = work / "invalid-pic.s"
            bad_addend = text.replace("_GLOBAL_OFFSET_TABLE_-4", "_GLOBAL_OFFSET_TABLE_-8", 1)
            padding = re.sub(r"(?m)^(\s*call\s+__sparc_get_pc_thunk[^\n]+)", r"\t.align 64\n\1", text, count=1)
            for invalid in (bad_addend, padding):
                changed.write_text(invalid)
                result = subprocess.run([*command, *indirect(invalid), changed], capture_output=True, text=True)
                if result.returncode == 0:
                    raise ValueError("invalid PC thunk placement or addend was accepted")


def hand_written(work):
    contracts = {"select_table": "1", "reg_offset_call": "u64(u64,ptr,u64)", "reg_tail": "u64(u64,ptr)",
                 "window_return": "2"}
    for relative in (False, True):
        asm = work / ("relative.s" if relative else "absolute.s")
        code = ASSEMBLY.format(lookup="ldsw [%g2+%g1], %g1" if relative else "lduw [%g2+%g1], %g1",
                               jump="jmp %g2+%g1" if relative else "jmpl %g1, %g0",
                               suffix="-.Ltable" if relative else "")
        # The first jmpl in the absolute case is a table dispatch with inferred targets.
        line_offset = code[:code.index(".globl reg_offset_call")].count("\n")
        opts = indirect(code, after=line_offset)
        asm.write_text(code)
        translate(work, asm, contracts, ASM_CHECK, opts, original=object_source(work, asm, False, None))
        if relative:
            continue
        bad = work / "invalid.s"
        bad.write_text(code.replace("cmp %o0, 2", "cmp %o0, 3"))
        command = [TOOL, bad, "--from", SPARC, "--emit", "ir", *opts]
        for name, sig in contracts.items():
            command += ["--signature", f"{name}={sig}"]
        result = subprocess.run(command, text=True, capture_output=True)
        if result.returncode == 0 or "matching bound" not in result.stderr:
            raise ValueError("out-of-bounds SPARC jump table was not rejected")


def upstream(work):
    filename = "SPARC/2007-05-09-JumpTables.ll"
    source = work / "llvm-switch.ll"
    source.write_text(llvm_source(filename, "9282aa6d1774606aad3fb2ad83e71b05623e1fdf27e1543c26250481a0eaa626"))
    asm = source.with_suffix(".s")
    clang(SPARC, "-Wno-override-module", "-O2", "-S", source, "-o", asm)
    harness = """
unsigned foo(unsigned);
static int check(void){
    const unsigned expected[]={1,2,5,9,0,0,0};
    for(unsigned i=0;i<7;i++) if(foo(i)!=expected[i]) return 1;
    return foo(~0U)!=0;
}
"""
    translate(work, asm, {"foo": "u32(u32)"}, harness)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gcc", help="SPARC64 cross-compiler for the compiler-generated switch matrix")
    parser.add_argument("--gas", help="GNU SPARC64 assembler for the original compiler-generated inputs")
    parser.add_argument("--llvm-upstream", action="store_true")
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-sparc-jump-") as directory:
        work = Path(directory)
        hand_written(work)
        if args.gcc:
            gcc(work, args.gcc, args.gas)
        if args.llvm_upstream:
            upstream(work)
    print("SPARC V9 jump-table and indirect control flow passed on " + ", ".join(TARGETS))


if __name__ == "__main__":
    main()
