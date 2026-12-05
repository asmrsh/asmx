"""Run original LA64 integer functions and their translated objects."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ROOT, TOOL, clang, executable, run
from power_check import TARGETS

TARGETS = (*TARGETS, "loongarch64")


def compiler_module(work):
    source = work / "module.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
U mix(U x,U y,U a){return ((x+y)*a)^x;}
U sum(const U *v,U n,U bias){
    for(U i=0;i<n;i++){U k=v[i];if(k<bias)bias+=k;else bias^=k;}
    return bias;
}
U stack_args(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j){return (a^i)+(b^j)+g+h;}
extern U ext(U,U,U,U,U,U,U,U,U,U);
U invoke(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j){return ext(a,b,c,d,e,f,g,h,i,j)+a;}
U callback(U(*p)(U,U),U a,U b){return p(a,b)+a;}
U tail_callback(U(*p)(U,U),U a,U b){return p(a,b);}
""")
    asm = work / "compiler.s"
    clang("loongarch64", "-O2", "-fno-vectorize", "-fno-unroll-loops", "-S", source, "-o", asm)
    options = [part for name, count in (("mix", 3), ("sum", 3), ("stack_args", 10), ("invoke", 10),
                                       ("callback", 3), ("tail_callback", 3))
               for part in ("--signature", f"{name}={count}")]
    options.extend(("--extern", "ext=10"))
    callback_lines = [i for i, raw in enumerate(asm.read_text().splitlines(), 1)
                      if re.fullmatch(r"\s*(?:jirl\s+\$(?:ra|zero),\s*\$(?!ra)[a-z0-9]+,\s*0|jr\s+\$(?!ra)[a-z0-9]+)",
                                      raw.split("#")[0].rstrip())]
    assert len(callback_lines) == 2, callback_lines
    for line in callback_lines:
        options.extend(("--indirect", f"{line}=2"))
    compare(work, asm, options, """
u64 mix(u64,u64,u64), sum(const unsigned char*,u64,u64);
u64 stack_args(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 invoke(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 callback(u64(*)(u64,u64),u64,u64),tail_callback(u64(*)(u64,u64),u64,u64);
u64 ext(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j){
    return a+b+3*c+d+e+f+g+h+5*i+11*j;
}
static u64 cb(u64 a,u64 b){return a*7-3*b;}
static int check(void) {
    _Alignas(8) unsigned char data[COUNT*8];
    for(unsigned i=0;i<COUNT;i++) {
        u64 x=vectors[i],y=vectors[(i+3)%COUNT],z=vectors[(i+9)%COUNT],expected=x;
        if(mix(x,y,z)!=(((x+y)*z)^x)) return 1;
        if(stack_args(x,y,3,4,5,6,7,8,z,x)!=((x^z)+(y^x)+15)) return 2;
        if(invoke(x,y,3,4,5,6,7,8,z,x)!=ext(x,y,3,4,5,6,7,8,z,x)+x) return 3;
        if(callback(cb,x,y)!=cb(x,y)+x || tail_callback(cb,x,y)!=cb(x,y)) return 4;
        for(unsigned j=0;j<COUNT;j++) {
            u64 v=vectors[(i+j)%COUNT];
            for(unsigned byte=0;byte<8;byte++) data[8*j+byte]=(unsigned char)(v>>(8*byte));
            expected=v<expected?expected+v:expected^v;
        }
        if(sum(data,COUNT,x)!=expected || sum(data,0,x)!=x) return 5;
    }
    return 0;
}
""")


def compare(work, asm, options, harness):
    executable(work, "loongarch64", asm.stem + "-original", harness, asm)
    for target in TARGETS:
        artifact = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, "--from", "loongarch64", *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def scalar_edges(work):
    asm = work / "edges.s"
    asm.write_text("""
.text
.globl scalar
scalar:
    sll.w $a2,$a0,$a1
    sra.d $a3,$a0,$a1
    bstrpick.d $a3,$a3,27,8
    alsl.d $a2,$a2,$a3,3
    li.d $a0,0xfedcba9876543210
    xor $a0,$a2,$a0
    jirl $zero,$ra,0
.globl indexed
indexed:
    ldx.h $a0,$a0,$a1
    ret
.globl frame_arg
frame_arg:
    addi.d $sp,$sp,-16
    st.d $fp,$sp,8
    addi.d $fp,$sp,16
    ld.d $a1,$fp,0
    add.d $a0,$a0,$a1
    ld.d $fp,$sp,8
    addi.d $sp,$sp,16
    ret
""")
    compare(work, asm, ("--signature", "scalar=2", "--signature", "frame_arg=9", "--signature", "indexed=2"), """
u64 scalar(u64,u64), frame_arg(u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 indexed(const unsigned char *,u64);
static int check(void) {
    _Alignas(2) unsigned char data[]={1,0,0,0x80};
    if(indexed(data,0)!=1 || indexed(data,2)!=(u64)-32768) return 3;
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<COUNT;j++) {
        u64 x=vectors[i],y=vectors[j];
        u64 a=(u64)(long long)(int)((unsigned)x<<(y&31));
        u64 b=(((long long)x>>(y&63))>>8)&0xfffff;
        if(scalar(x,y)!=(((a<<3)+b)^0xfedcba9876543210ULL)) return 1;
        if(frame_arg(x,0,0,0,0,0,0,0,y)!=x+y) return 2;
    }
    return 0;
}
""")


def roundtrip(work):
    asm = work / "portable.s"
    run(TOOL, ROOT / "examples/mix.pa", "--target", "loongarch64", "-o", asm)
    compare(work, asm, ("--args", "2"), """
u64 mix(u64,u64);
static int check(void) {
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<COUNT;j++)
        if(mix(vectors[i],vectors[j])!=((vectors[i]*vectors[j])^vectors[i])) return 1;
    return 0;
}
""")


def symbolic_data(work):
    source = work / "data.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
static U local=7;
U stored=11;
U counter;
extern U outside;
U update(U x) { local+=x; stored^=local; ++counter; return stored+outside; }
""")
    asm = work / "data.s"
    clang("loongarch64", "-O2", "-fPIC", "-S", source, "-o", asm)
    compare(work, asm, ("--args", "1", "--extern-data", "outside"), """
extern unsigned char stored[8], counter[8];
_Alignas(8) unsigned char outside[8]={0x11,0x22,0x33,0x44,0x55,0x66,0x77,0x88};
u64 update(u64);
static u64 word(const unsigned char *data) {
    u64 value=0;
    for (unsigned i=0;i<8;i++) value|=(u64)data[i]<<(8*i);
    return value;
}
static int check(void) {
    u64 local=7,value=11;
    for(unsigned i=0;i<COUNT;i++){
        local+=vectors[i];
        value^=local;
        if(update(vectors[i])!=value+0x8877665544332211ULL || word(stored)!=value || word(counter)!=i+1)
            return 1;
    }
    return 0;
}
""")


def pointers(work):
    asm = work / "pointers.s"
    asm.write_text("""
.text
.globl through
through:
    la.pcrel $a0,holder
    ld.d $a0,$a0,0
    ld.d $a0,$a0,0
    ret
.section .rodata,"a",@progbits
.p2align 3
holder:
    .dword payload+8
payload:
    .dword 0
    .dword 0x0123456789abcdef
""")
    harness = """
u64 through(void);
static int check(void) {return through()!=0x0123456789abcdefULL;}
"""
    executable(work, "loongarch64", "pointers-original", harness, asm)
    for target in ("loongarch64", "x86_64", "aarch64", "riscv64", "powerpc64le"):
        artifact = work / f"pointers-{target}.o"
        run(TOOL, asm, "--from", "loongarch64", "--args", "0", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)
    result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--args", "0", "--target", "s390x"),
                            capture_output=True, text=True)
    if result.returncode == 0 or "require a 64-bit little-endian target" not in result.stderr:
        raise AssertionError(result.stderr)


def rejected(work):
    asm = work / "bad.s"
    cases = (
        ("ld.d $a0,$sp,0", (), "outside the private frame"),
        ("jirl $ra,$a0,0", (), "requires --indirect"),
        ("pcaddu18i $ra,%call36(ext)\n.Lunexpected:\n jirl $ra,$ra,0", (), "adjacent matching jirl"),
        ("pcaddu18i $a0,%call36(ext)\n jirl $ra,$a0,0", ("--extern", "ext=1"), "overlaps a call argument"),
        ("addi.d $sp,$sp,-16\nbl ext\naddi.d $sp,$sp,16", ("--extern", "ext=1"), "without restoring"),
        ("move $s0,$a0", (), "modified callee-saved"),
        ("pcalau12i $t0,%pc_hi20(foo)\nld.d $a0,$t0,%pc_lo12(bar)",
         ("--extern-data", "foo", "--extern-data", "bar"), "no matching high part"),
        ("pcalau12i $t0,%got_pc_hi20(foo)\nst.d $a0,$t0,%got_pc_lo12(foo)",
         ("--extern-data", "foo"), "requires a full pointer load"),
    )
    for body, flags, diagnostic in cases:
        asm.write_text(f".text\n.globl bad\nbad:\n{body}\nret\n")
        result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--args", "1", "--emit", "ir", *flags),
                                capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError((body, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-loong-") as temp:
        work = Path(temp)
        compiler_module(work)
        scalar_edges(work)
        roundtrip(work)
        symbolic_data(work)
        pointers(work)
        rejected(work)
    print("Passed 33 LoongArch64 translations, original executions, and 9 rejection cases.")
