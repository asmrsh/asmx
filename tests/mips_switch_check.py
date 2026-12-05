"""Compare guarded MIPS jump tables under PIC and absolute addressing."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from mips_check import MIPS, TARGETS
from mips_o32_check import ARCHES as O32_ARCHES, DESTINATIONS as O32_DESTINATIONS
from power_s390_muldiv_check import llvm_source

SOURCE = """
typedef __UINT64_TYPE__ U;
extern U a(U),b(U),c(U),d(U),e(U),f(U);
U dispatch(U x,U v){
    switch(x){
        case 0:return a(v)+1;
        case 1:return b(v)+2;
        case 2:return c(v)+3;
        case 3:return d(v)+4;
        case 4:return e(v)+5;
        case 5:return f(v)+6;
        default:return x;
    }
}
U displaced(U x,U v){
    switch(x){
        case 41:return a(v)+1;
        case 42:return b(v)+2;
        case 44:return d(v)+4;
        case 45:return e(v)+5;
        case 46:return f(v)+6;
        default:return c(v)+x;
    }
}
"""

HARNESS = """
typedef WORD U;
U dispatch(U,U),displaced(U,U);
U a(U v){return v^7;}
U b(U v){return v+23;}
U c(U v){return v*v;}
U d(U v){return 17*v;}
U e(U v){return v-11;}
U f(U v){return~v;}
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        U v=(U)vectors[i];
        const U expected[]={a(v)+1,b(v)+2,c(v)+3,d(v)+4,e(v)+5,f(v)+6};
        for(unsigned j=0;j<6;j++){
            if(dispatch(j,v)!=expected[j]) return 1;
            if(displaced(41+j,v)!=(j==2 ? c(v)+43 : expected[j])) return 2;
        }
        if(dispatch(6,v)!=6 || dispatch((U)-1,v)!=(U)-1) return 3;
        if(displaced(40,v)!=c(v)+40 || displaced(47,v)!=c(v)+47 || displaced((U)-1,v)!=c(v)-1) return 4;
    }
    return 0;
}
"""

OPTIONS = ("--signature", "dispatch=2", "--signature", "displaced=2") + tuple(
    token for name in "abcdef" for token in ("--extern", f"{name}=1"))


def compare(work, arch, pic, assembly, options, harness):
    executable(work, arch, assembly.stem + "-original", harness, assembly, mips_pic=pic)
    destinations = O32_DESTINATIONS if arch in O32_ARCHES else TARGETS
    for target in destinations:
        artifact = work / f"{assembly.stem}-{target}.o"
        run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        runner = ("qemu-arm", "-cpu", "cortex-a15") if target in {"armv7", "thumbv7"} else None
        executable(work, "armv7" if target == "thumbv7" else target, artifact.stem, harness, artifact, runner=runner,
                   mips_pic=pic and target in (*MIPS, *O32_ARCHES))


def check_compiler(work, arch, pic, optimization, large=False):
    o32 = arch in O32_ARCHES
    suffix = "large" if large else "pic" if pic else "abs"
    source, assembly = work / "switch.c", work / f"switch-{arch}-{suffix}-{optimization[1:]}.s"
    word = "__UINT32_TYPE__" if o32 else "__UINT64_TYPE__"
    source.write_text(SOURCE.replace("__UINT64_TYPE__", word))
    clang(arch, optimization, *(("-mxgot",) if large else ()), "-S", source, "-o", assembly, mips_pic=pic)
    text = assembly.read_text()
    directive = (".gpword" if pic else ".4byte") if o32 else (".gpdword" if pic else ".8byte")
    if text.count(directive) < 12:
        raise AssertionError(f"expected two {directive} jump tables from Clang")
    compare(work, arch, pic, assembly, OPTIONS, f"#define WORD {word}\n" + HARNESS)
    bad = work / f"{assembly.stem}-bad.s"
    wrong_limit = re.sub(r"(\bsltiu\s+\$\d+, \$\d+, )6\b", r"\g<1>7", text, count=1)
    if wrong_limit == text:
        raise AssertionError("missing Clang switch bounds check")
    bad.write_text(wrong_limit)
    result = subprocess.run((TOOL, bad, "--from", arch, *OPTIONS, "--emit", "ir"), capture_output=True, text=True)
    if result.returncode == 0 or "requires a matching unsigned bounds check" not in result.stderr:
        raise AssertionError(result.stderr)
    if optimization == "-O0" and pic:
        spill = r"(\bsw\s+\$1, 20\(\$fp\)[^\n]*\n)" if o32 else r"(\bsd\s+\$1, 0\(\$fp\)[^\n]*\n)"
        corrupt = "sh $zero, 22($fp)" if o32 else "sw $zero, 4($fp)"
        overwrite = re.sub(spill, rf"\1\t{corrupt}\n", text, count=1)
        if overwrite == text:
            raise AssertionError("expected a spilled GOT base in unoptimized PIC")
        bad.write_text(overwrite)
        result = subprocess.run((TOOL, bad, "--from", arch, *OPTIONS, "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or "no matching high part" not in result.stderr:
            raise AssertionError(result.stderr)


def check_delay_slot(work, arch, pic):
    mode = "pic" if pic else "abs"
    assembly = work / f"slot-{arch}-{mode}.s"
    o32 = arch in O32_ARCHES
    gp = """
    lui $8,%hi(%neg(%gp_rel(switch_slot)))
    daddu $8,$8,$25
    daddiu $8,$8,%lo(%neg(%gp_rel(switch_slot)))
""" if pic else ""
    address = """
    ld $11,%got_page(.Ltable)($8)
    daddu $10,$9,$11
    ld $10,%got_ofst(.Ltable)($10)
    daddu $10,$8,$10
""" if pic else """
    lui $11,%highest(.Ltable)
    daddiu $11,$11,%higher(.Ltable)
    dsll $11,$11,16
    daddiu $11,$11,%hi(.Ltable)
    dsll $11,$11,16
    daddu $10,$9,$11
    ld $10,%lo(.Ltable)($10)
"""
    directive = ".gpdword" if pic else ".8byte"
    prefix = "d"
    shift = 3
    absolute_word = ".8byte"
    if o32:
        prefix, shift, absolute_word = "", 2, ".4byte"
        gp = "    .cpload $25\n" if pic else ""
        address = """
    lw $11,%got(.Ltable)($gp)
    addu $10,$9,$11
    lw $10,%lo(.Ltable)($10)
    addu $10,$gp,$10
""" if pic else """
    lui $11,%hi(.Ltable)
    addu $10,$9,$11
    lw $10,%lo(.Ltable)($10)
"""
        directive = ".gpword" if pic else absolute_word
    code = f"""
{'.abicalls' if pic else ''}
.text
.set noreorder
.set nomacro
.globl switch_slot
switch_slot:
{gp}
    sltiu $2,$4,2
    beq $zero,$2,.Ldefault
    nop
    {prefix}sll $9,$4,{shift}
{address}
    jr $10
    {prefix}addiu $4,$4,10
.Lfirst:
    jr $ra
    {prefix}addu $2,$4,$9
.Lsecond:
    {prefix}addu $2,$4,$9
    jr $ra
    {prefix}addiu $2,$2,100
.Ldefault:
    jr $ra
    move $2,$4
.section .rodata,"a",@progbits
.p2align {shift}
.Ltable:
    {directive} .Lfirst
    {directive} .Lsecond
"""
    assembly.write_text(code)
    opts = ("--signature", "switch_slot=1")
    word = "__UINT32_TYPE__" if o32 else "__UINT64_TYPE__"
    harness = f"#define WORD {word}\n" + """
typedef WORD U;
U switch_slot(U);
static int check(void){
    return switch_slot(0)!=10 || switch_slot(1)!=111+sizeof(U) || switch_slot(2)!=2 || switch_slot((U)-1)!=(U)-1;
}
"""
    compare(work, arch, pic, assembly, opts, harness)
    if o32:
        guard = "    sltiu $2,$4,2\n    beq $zero,$2,.Ldefault\n    nop"
        assembly.write_text(code.replace(guard, "    andi $4,$4,1"))
        masked = harness.replace("switch_slot(2)!=2 || switch_slot((U)-1)!=(U)-1",
                                 "switch_slot(2)!=10 || switch_slot((U)-1)!=115")
        compare(work, arch, pic, assembly, opts, masked)
    for invalid, error in (
        (code.replace("    sltiu $2,$4,2", "    addiu $2,$zero,1\n    beql $4,$zero,.Ldefault\n    sltiu $2,$4,2"),
         "requires a matching unsigned bounds check"),
        (code.replace(f"    nop\n    {prefix}sll", f"    {prefix}addiu $4,$4,1\n    {prefix}sll"),
         "requires a matching unsigned bounds check"),
        (code + f".data\n.globl escaped\nescaped:\n{absolute_word} .Ltable\n",
         "exposes the storage of a translated jump table"),
    ):
        assembly.write_text(invalid)
        result = subprocess.run((TOOL, assembly, "--from", arch, *opts, "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or error not in result.stderr:
            raise AssertionError(result.stderr)


def upstream(work):
    fixture = llvm_source("Mips/2010-07-20-Switch.ll", "c2a543e0ec8bbf82845f6a90242e283ecfede6b97eddf8c1273b9b52ee1538a1")
    source = work / "llvm-switch.ll"
    source.write_text(fixture.replace("@main()", "@llvm_switch(i32 %selector)").replace("store volatile i32 2,", "store volatile i32 %selector,"))
    harness = """
typedef __UINT32_TYPE__ U;
U llvm_switch(U);
static int check(void) {
    static const U expected[]={1,2,0,3,4,4};
    for(U i=0;i<sizeof(expected)/sizeof(*expected);i++) if(llvm_switch(i)!=expected[i]) return 1;
    return llvm_switch((U)-1)!=4;
}
"""
    for arch in O32_ARCHES:
        for pic in (False, True):
            assembly = work / f"llvm-{arch}-{'pic' if pic else 'abs'}.s"
            clang(arch, "-O0", "-Wno-override-module", "-S", source, "-o", assembly, mips_pic=pic)
            compare(work, arch, pic, assembly, ("--signature", "llvm_switch=1"), harness)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--o32", action="store_true", help="test both MIPS32 O32 byte orders")
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse a pinned LLVM O32 switch fixture")
    config = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-switch-") as tmp:
        work = Path(tmp)
        for arch in (O32_ARCHES if config.o32 else MIPS):
            for pic in (False, True):
                for optimization in ("-O2", "-O3", "-Os"):
                    check_compiler(work, arch, pic, optimization)
                check_compiler(work, arch, pic, "-O0")
                check_delay_slot(work, arch, pic)
            if config.o32:
                check_compiler(work, arch, True, "-O2", large=True)
        if config.llvm_upstream:
            upstream(work)
            print("Passed all cases and the default edge of the pinned LLVM O32 fixture.")
    abi = "O32" if config.o32 else "N64"
    targets = len(O32_DESTINATIONS) if config.o32 else len(TARGETS)
    print(f"Passed Clang {abi} switches at -O0, -O2, -O3 and -Os on {targets} targets in both relocation modes and byte orders.")
    print("Passed hand-written dispatch delays and relocation/guard rejection tests.")
