"""Compare local N64 jump tables under PIC and absolute addressing."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from mips_check import MIPS, TARGETS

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
u64 dispatch(u64,u64),displaced(u64,u64);
u64 a(u64 v){return v^7;}
u64 b(u64 v){return v+23;}
u64 c(u64 v){return v*v;}
u64 d(u64 v){return 17*v;}
u64 e(u64 v){return v-11;}
u64 f(u64 v){return~v;}
static int check(void){
    for(unsigned i=0;i<COUNT;i++){
        u64 v=vectors[i];
        const u64 expected[]={a(v)+1,b(v)+2,c(v)+3,d(v)+4,e(v)+5,f(v)+6};
        for(unsigned j=0;j<6;j++){
            if(dispatch(j,v)!=expected[j]) return 1;
            if(displaced(41+j,v)!=(j==2 ? c(v)+43 : expected[j])) return 2;
        }
        if(dispatch(6,v)!=6 || dispatch(~0ULL,v)!=~0ULL) return 3;
        if(displaced(40,v)!=c(v)+40 || displaced(47,v)!=c(v)+47 || displaced(~0ULL,v)!=c(v)-1) return 4;
    }
    return 0;
}
"""

OPTIONS = ("--signature", "dispatch=2", "--signature", "displaced=2") + tuple(
    token for name in "abcdef" for token in ("--extern", f"{name}=1"))


def check_compiler(work, arch, pic, optimization):
    source, assembly = work / "switch.c", work / f"switch-{arch}-{'pic' if pic else 'abs'}-{optimization[1:]}.s"
    source.write_text(SOURCE)
    clang(arch, optimization, "-S", source, "-o", assembly, mips_pic=pic)
    text = assembly.read_text()
    directive = ".gpdword" if pic else ".8byte"
    if text.count(directive) < 12:
        raise AssertionError(f"expected two {directive} jump tables from Clang")
    executable(work, arch, assembly.stem + "-original", HARNESS, assembly, mips_pic=pic)
    for target in TARGETS:
        artifact = work / f"{assembly.stem}-{target}.o"
        run(TOOL, assembly, "--from", arch, *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, HARNESS, artifact, mips_pic=pic and target in MIPS)
    bad = work / f"{assembly.stem}-bad.s"
    wrong_limit = re.sub(r"(\bsltiu\s+\$\d+, \$\d+, )6\b", r"\g<1>7", text, count=1)
    if wrong_limit == text:
        raise AssertionError("missing Clang switch bounds check")
    bad.write_text(wrong_limit)
    result = subprocess.run((TOOL, bad, "--from", arch, *OPTIONS, "--emit", "ir"), capture_output=True, text=True)
    if result.returncode == 0 or "requires a matching unsigned bounds check" not in result.stderr:
        raise AssertionError(result.stderr)
    if optimization == "-O0" and pic:
        overwrite = re.sub(r"(\bsd\s+\$1, 0\(\$fp\)[^\n]*\n)", r"\1\tsw $zero, 4($fp)\n", text, count=1)
        if overwrite == text:
            raise AssertionError("expected a spilled GOT base in unoptimized PIC")
        bad.write_text(overwrite)
        result = subprocess.run((TOOL, bad, "--from", arch, *OPTIONS, "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or "no matching high part" not in result.stderr:
            raise AssertionError(result.stderr)


def check_delay_slot(work, arch, pic):
    mode = "pic" if pic else "abs"
    assembly = work / f"slot-{arch}-{mode}.s"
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
    dsll $9,$4,3
{address}
    jr $10
    daddiu $4,$4,10
.Lfirst:
    jr $ra
    daddu $2,$4,$9
.Lsecond:
    daddu $2,$4,$9
    jr $ra
    daddiu $2,$2,100
.Ldefault:
    jr $ra
    move $2,$4
.section .rodata,"a",@progbits
.p2align 3
.Ltable:
    {directive} .Lfirst
    {directive} .Lsecond
"""
    assembly.write_text(code)
    opts = ("--signature", "switch_slot=1")
    harness = """
u64 switch_slot(u64);
static int check(void){
    return switch_slot(0)!=10 || switch_slot(1)!=119 || switch_slot(2)!=2 || switch_slot(~0ULL)!=~0ULL;
}
"""
    executable(work, arch, assembly.stem + "-original", harness, assembly, mips_pic=pic)
    for target in TARGETS:
        artifact = work / f"{assembly.stem}-{target}.o"
        run(TOOL, assembly, "--from", arch, *opts, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact, mips_pic=pic and target in MIPS)
    for invalid, error in (
        (code.replace("    nop\n    dsll", "    daddiu $4,$4,1\n    dsll"), "requires a matching unsigned bounds check"),
        (code + ".data\n.globl escaped\nescaped:\n.8byte .Ltable\n", "exposes the storage of a translated jump table"),
    ):
        assembly.write_text(invalid)
        result = subprocess.run((TOOL, assembly, "--from", arch, *opts, "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or error not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-mips-switch-") as tmp:
        work = Path(tmp)
        for arch in MIPS:
            for pic in (False, True):
                for optimization in ("-O2", "-O3", "-Os"):
                    check_compiler(work, arch, pic, optimization)
                check_compiler(work, arch, pic, "-O0")
                check_delay_slot(work, arch, pic)
    print("Passed two Clang N64 switches on nine targets at -O2, -O3 and -Os in both byte orders and relocation modes.")
    print("Passed both unoptimized switch functions in both byte orders and relocation modes on nine targets.")
    print("Passed hand-written dispatch slots on nine targets and 26 negative cases.")
