"""Run ELFv2 typed callbacks, with and without TOC state, in both byte orders."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang
from power_check import POWER, compare
from power_data_check import ENDIAN_HELPERS, execute


def sites(source, contracts):
    lines = [i for i, text in enumerate(source.read_text().splitlines(), 1)
             if re.fullmatch(r"b(?:ne|eq)?ctr(?:l)?", text.split("#")[0].strip())]
    return [part for line, contract in zip(lines, contracts, strict=True)
            for part in ("--indirect", f"{line}={contract}")]


def compiler_callbacks(work, arch):
    source = work / "power-callback.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
typedef U (*callback)(U,U,U,U,U,U,U,U,U,U);
volatile U count=0xbafedcba11223344ULL;
U invoke(callback f,U x) { return f(x,x+1,x+2,x+3,x+4,x+5,x+6,x+7,x+8,x+9)+count; }
""")
    asm = work / f"{arch}-callbacks.s"
    clang(arch, "-O2", "-S", source, "-o", asm)
    harness = ENDIAN_HELPERS + """
typedef u64 (*callback)(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 invoke(callback,u64);
extern unsigned char count[8];
u64 cb_sum(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return a + b + c + d + e + f + g + h + i + j;
}
u64 cb_mix(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return a*b - c*d + e*f - g*h + i*j;
}
static int check(void) {
    if (word(count)!=0xbafedcba11223344ULL) return 1;
    for (unsigned n=0;n<COUNT;++n) {
        u64 x=vectors[n], bias=vectors[(n+4)%COUNT];
        put_word(count,bias);
        if (invoke(cb_sum,x)!=10*x+45+bias) return 2;
        if (invoke(cb_mix,x)!=x*(x+1)-(x+2)*(x+3)+(x+4)*(x+5)-(x+6)*(x+7)+(x+8)*(x+9)+bias)
            return 3;
    }
    return 0;
}
"""
    compare(work, asm, arch, 2, harness, *sites(asm, ["10"]))


def conditional_routes(work, arch):
    asm = work / f"{arch}-conditional-ctr.s"
    asm.write_text("""
.abiversion 2
.text
.globl indirect_tail
.type indirect_tail,@function
indirect_tail:
    ld 11,112(1)
    cmpdi 3,0
    beq .Lcopy_first
    mtctr 11
    mr 12,11
    b .Lcall_ready
.Lcopy_first:
    mr 12,11
    mtctr 12
.Lcall_ready:
    ld 11,104(1)
    addi 11,11,7
    std 11,104(1)
    cmpdi 3,0
    beqctr
    add 3,3,4
    blr
.size indirect_tail,.-indirect_tail
.globl conditional
.type conditional,@function
conditional:
    mflr 0
    stdu 1,-32(1)
    std 2,24(1)
    std 0,48(1)
    mr 12,3
    mtctr 12
    mr 3,4
    cmpdi 4,0
    bnectrl
    ld 2,24(1)
    ld 0,48(1)
    mtlr 0
    addi 1,1,32
    addi 3,3,3
    blr
.size conditional,.-conditional
.globl call_void
.type call_void,@function
call_void:
    mflr 0
    stdu 1,-32(1)
    std 2,24(1)
    std 0,48(1)
    mr 12,3
    mtctr 12
    mr 3,4
    bctrl
    ld 2,24(1)
    ld 0,48(1)
    mtlr 0
    addi 1,1,32
    blr
.size call_void,.-call_void
""")
    harness = """
typedef u64 (*wide)(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 indirect_tail(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64,wide);
u64 conditional(u64 (*callback)(u64),u64);
void call_void(void (*callback)(u64),u64);
static volatile u64 observed;
u64 sum(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return a+b+c+d+e+f+g+h+i+j;
}
u64 times5(u64 n) {return n*5;}
void set(u64 n) {observed=n;}
static int check(void) {
    for (unsigned k=0;k<COUNT;++k) {
        u64 x=vectors[k];
        if (indirect_tail(0,1,2,3,4,5,6,7,8,x,sum)!=x+43) return 1;
        if (indirect_tail(1,2,3,4,5,6,7,8,9,x,sum)!=3) return 2;
        if (conditional(times5,x)!=(x ? 5*x+3 : 3)) return 3;
        call_void(set,x);
        if (observed!=x) return 4;
    }
    return 0;
}
"""
    compare(work, asm, arch, None, harness,
            "--signature", "indirect_tail=11", "--signature", "conditional=2", "--signature", "call_void=void(u64,u64)",
            *sites(asm, ["10", "1", "void(u64)"]))


def callback_data(work, arch):
    source = work / f"{arch}-callback-data.s"
    source.write_text("""
.abiversion 2
.text
.globl dispatch
.type dispatch,@function
dispatch:
.Lgep:
    addis 2,12,.TOC.-.Lgep@ha
    addi 2,2,.TOC.-.Lgep@l
.Llep:
.localentry dispatch,.Llep-.Lgep
    addis 12,2,slot@toc@ha
    ld 12,slot@toc@l(12)
    mtctr 12
    bctr
.size dispatch,.-dispatch
.globl step
.type step,@function
step:
    addi 3,3,29
    blr
.size step,.-step
.section .data.rel.ro,"aw",@progbits
.p2align 3
slot:
    .quad step
""")
    harness = """
u64 dispatch(u64);
static int check(void) {
    for (unsigned k=0;k<COUNT;++k)
        if (dispatch(vectors[k])!=vectors[k]+29) return 1;
    return 0;
}
"""
    same_order = ("powerpc64", "s390x") if arch == "powerpc64" else ("x86_64", "aarch64", "riscv64", "powerpc64le")
    execute(work, arch, source, harness, ("--signature", "dispatch=1", "--signature", "step=1", *sites(source, ["1"])),
            targets=same_order)


def rejected_callbacks(work):
    source = work / "bad-power-callback.s"
    base = "mflr 0\nstdu 1,-32(1)\nstd 0,48(1)\nmr 12,3\nmtctr 12\n"
    finish = "ld 0,48(1)\nmtlr 0\naddi 1,1,32\nblr"
    cases = (
        ("mr 12,3\nmtctr 12\nbctr", None, "requires --indirect"),
        ("mr 12,3\nmtctr 12\nli 12,7\nbctr", "1", "requires CTR and r12 to hold the same address"),
        ("mtctr 3\nbctr", "1", "requires CTR and r12 to hold the same address"),
        ("cmpdi 4,0\nbeq .Ljoin\nmr 12,3\nmtctr 12\n.Ljoin:\nbctr",
         "1", "requires CTR and r12 to hold the same address"),
        (base + "bctrl\nld 2,24(1)\n" + finish, "1", "stack slot does not hold the saved PowerPC64 TOC pointer"),
        (base + "bctrl\naddis 4,2,value@toc@ha\nld 4,value@toc@l(4)\nadd 3,3,4\n" + finish,
         "1", "TOC access requires restoring r2"),
        (base + "std 2,24(1)\nstd 3,24(1)\nbctrl\nld 2,24(1)\n" + finish,
         "1", "stack slot does not hold the saved PowerPC64 TOC pointer"),
        (base + "bctrl\n" + finish, "10", "stack access outside the private frame or incoming arguments"),
        (base + "bctrl\nadd 3,3,12\n" + finish, "1", "undefined register r12"),
        ("mr 12,3\nmtctr 12\nbctr", "void()", "tail call result type differs"),
    )
    for body, contract, expected in cases:
        source.write_text(f".abiversion 2\nf:\n{body}\n.data\n.p2align 3\nvalue:\n.quad 2\n")
        options = sites(source, [contract]) if contract is not None else []
        result = subprocess.run([TOOL, source, "--from", "powerpc64le", "--args", "2", *options, "--emit", "ir"],
                                capture_output=True, text=True)
        if result.returncode != 1 or expected not in result.stderr:
            raise RuntimeError(f"expected {expected!r} for {body!r}, got {result.stderr!r}")
    source.write_text("f:\nblr\n")
    result = subprocess.run([TOOL, source, "--from", "powerpc64le", "--args", "1", "--indirect", "2=0", "--emit", "ir"],
                            capture_output=True, text=True)
    if result.returncode != 1 or "does not match a PowerPC64 CTR call at line(s) 2" not in result.stderr:
        raise RuntimeError(f"expected unused signature diagnostic, got {result.stderr!r}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-power-indirect-") as temporary:
        work = Path(temporary)
        for architecture in POWER:
            compiler_callbacks(work, architecture)
            conditional_routes(work, architecture)
            callback_data(work, architecture)
        rejected_callbacks(work)
    print("Passed 30 PowerPC64 callback translations and 11 rejection checks.")
