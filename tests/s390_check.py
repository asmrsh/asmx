"""Execute original and translated Linux s390x modules."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ROOT, TOOL, clang, executable, run
from power_check import TARGETS


HARNESS = """
u64 mix(u64,u64,u64);
u64 sum(const unsigned char *,u64,u64);
u64 choose(u64,u64,u64,u64,u64,u64,u64);
u64 shift(u64,u64,u64);
u64 invoke(u64,u64,u64,u64,u64,u64,u64);
u64 callback(u64 (*)(u64,u64),u64,u64);
u64 tail_call(u64 (*)(u64,u64),u64,u64);
u64 update(u64);
extern unsigned char tally[8], writes[8], external[8];
_Alignas(8) unsigned char external[8] = {1,2,3,4,5,6,7,8};
static void encode(unsigned char *p,u64 n) {
    for (unsigned i=0;i<8;++i) p[7-i]=n>>(8*i);
}
static u64 decode(const unsigned char *p) {
    u64 n=0;
    for (unsigned i=0;i<8;++i) n=(n<<8)|p[i];
    return n;
}
u64 ext(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g) {
    return (a^b)+(c^d)+e*f+g;
}
u64 cb(u64 a,u64 b) { return a*7-b*3; }
static int check(void) {
    u64 tally_value=7;
    for (unsigned i=0;i<COUNT;++i) {
        u64 a=vectors[i], b=vectors[(i+4)%COUNT], c=vectors[(i+11)%COUNT];
        if (mix(a,b,c)!=(((a+b)*c)^a)) return 1;
        if (choose(a,b,c,0,5,6,7)!=(a<b?11:7+c)) return 2;
        if (shift(a,b,c)!=((a>>(b&63))^(c<<(b&63)))) return 3;
        if (invoke(a,b,c,4,5,6,7)!=ext(a,b,c,4,5,6,7)+a) return 4;
        if (callback(cb,a,b)!=cb(a,b)+a || tail_call(cb,a,b)!=cb(a,b)) return 5;
        _Alignas(8) unsigned char input[COUNT*8];
        u64 expected=a;
        for (unsigned j=0;j<COUNT;++j) {
            u64 v=vectors[(i+j)%COUNT];
            encode(input+8*j,v);
            expected=v<expected ? expected+v : expected^v;
        }
        if (sum(input,COUNT,a)!=expected || sum(input,0,a)!=a) return 6;
        tally_value+=a;
        if (update(a)!=(tally_value^0x0102030405060708ULL)
                || decode(tally)!=tally_value || decode(writes)!=i+1) return 7;
    }
    return 0;
}
"""


def compiler_module(work):
    source = work / "z.c"
    source.write_text("""
typedef __UINT64_TYPE__ U;
U mix(U x,U y,U a) { return ((x+y)*a)^x; }
U sum(const U *v,U n,U bias) {
    for (U i=0;i<n;i++) { U k=v[i]; if (k<bias) bias+=k; else bias^=k; }
    return bias;
}
U choose(U a,U b,U c,U d,U e,U f,U g) { return a<b ? f+e : g+c; }
U shift(U a,U b,U c) { return (a>>(b&63))^(c<<(b&63)); }
extern U ext(U,U,U,U,U,U,U);
U invoke(U a,U b,U c,U d,U e,U f,U g) { return ext(a,b,c,d,e,f,g)+a; }
U callback(U (*cb)(U,U),U x,U y) { return cb(x,y)+x; }
U tail_call(U (*cb)(U,U),U x,U y) { return cb(x,y); }
extern U external;
U tally=7, writes;
U update(U x) { ++writes; tally+=x; return tally^external; }
""")
    asm = work / "compiler.s"
    clang("s390x", "-O2", "-fno-vectorize", "-fno-unroll-loops", "-S", source, "-o", asm)
    callback_lines = [i for i, line in enumerate(asm.read_text().splitlines(), 1)
                      if re.fullmatch(r"\s*(?:basr\s+%r14,\s*%r\d+|br\s+%r[0-9])", line)]
    assert len(callback_lines) == 2
    options = ["--extern", "ext=7", "--extern-data", "external"]
    for name, count in (("mix", 3), ("sum", 3), ("choose", 7), ("shift", 3),
                        ("invoke", 7), ("callback", 3), ("tail_call", 3), ("update", 1)):
        options.extend(("--signature", f"{name}={count}"))
    for line in callback_lines:
        options.extend(("--indirect", f"{line}=2"))
    executable(work, "s390x", "compiler-original", HARNESS, asm)
    for target in TARGETS:
        artifact = work / f"compiler-{target}.o"
        run(TOOL, asm, "--from", "s390x", *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, HARNESS, artifact)


def condition_codes(work):
    asm = work / "conditions.s"
    functions = {"add_signed": "agr", "sub_signed": "sgr", "add_logical": "algr", "sub_logical": "slgr"}
    asm.write_text(".text\n" + "".join(f"""
.globl {name}
{name}:
    {op} %r2,%r3
    brc 8,.L{name}_zero
    brc 4,.L{name}_one
    brc 2,.L{name}_two
    lghi %r2,3
    br %r14
.L{name}_two:
    lghi %r2,2
    br %r14
.L{name}_one:
    lghi %r2,1
    br %r14
.L{name}_zero:
    lghi %r2,0
    br %r14
.size {name},.-{name}
""" for name, op in functions.items()) + """
.globl count_down
count_down:
    lghi %r0,0
    cgije %r2,0,.Lend
.Ltop:
    aghi %r0,2
    brctg %r2,.Ltop
.Lend:
    lgr %r2,%r0
    br %r14
.globl conditional
conditional:
    clgr %r2,%r3
    locghe %r2,0(%r4)
    br %r14
.globl minimum
minimum:
    clgr %r2,%r3
    locgrhe %r2,%r3
    br %r14
""")
    harness = """
u64 conditional(u64,u64,const unsigned char *), minimum(u64,u64);
u64 add_signed(u64,u64), sub_signed(u64,u64), add_logical(u64,u64), sub_logical(u64,u64), count_down(u64);
static int check(void) {
    for (unsigned i=0;i<COUNT;++i) for (unsigned j=0;j<COUNT;++j) {
        u64 x=vectors[i], y=vectors[j], a=x+y, s=x-y, sign=1ULL<<63;
        u64 add=(~(x^y)&(x^a)&sign)?3:a&sign?1:a?2:0;
        u64 sub=((x^y)&(x^s)&sign)?3:s&sign?1:s?2:0;
        if (add_signed(x,y)!=add || sub_signed(x,y)!=sub) return 1;
        if (minimum(x,y)!=(x<y?x:y)) return 4;
        if (add_logical(x,y)!=(2*(a<x)+(a!=0)) || sub_logical(x,y)!=(2*(x>=y)+(s!=0))) return 2;
    }
    for (u64 n=0;n<42;n++) if (count_down(n)!=2*n) return 3;
    const unsigned char data[8]={0x11,0x22,0x33,0,0,0,0,0};
    if (conditional(0,1,data)!=0 || conditional(1,0,data)!=0x1122330000000000ULL) return 5;
    return 0;
}
"""
    original = work / "cc-original.o"
    clang("s390x", "-march=z13", "-c", asm, "-o", original)
    executable(work, "s390x", "cc-original", harness, original)
    for target in TARGETS:
        artifact = work / f"cc-{target}.o"
        options = [part for name in functions for part in ("--signature", f"{name}=2")]
        run(TOOL, asm, "--from", "s390x", *options, "--signature", "count_down=1",
            "--signature", "conditional=3", "--signature", "minimum=2", "--source-march", "z13", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def portable_roundtrip(work):
    asm = work / "portable-s390x.s"
    run(TOOL, ROOT / "examples/mix.pa", "--target", "s390x", "-o", asm)
    harness = """
u64 mix(u64,u64);
static int check(void) {
    for (unsigned i=0;i<COUNT;++i) for (unsigned j=0;j<COUNT;++j)
        if (mix(vectors[i],vectors[j])!=((vectors[i]*vectors[j])^vectors[i])) return 1;
    return 0;
}
"""
    executable(work, "s390x", "portable-original", harness, asm)
    for target in TARGETS:
        artifact = work / f"portable-{target}.o"
        run(TOOL, asm, "--from", "s390x", "--args", "2", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def relocated_pointers(work):
    asm = work / "pointer.s"
    asm.write_text("""
.text
.globl fetch
fetch:
    lgrl %r1,slot
    lg %r2,0(%r1)
    br %r14
.data
.p2align 3
slot:
    .quad data_word
data_word:
    .quad 0x1122334455667788
""")
    harness = """
u64 fetch(void);
static int check(void) { return fetch()!=0x1122334455667788ULL; }
"""
    executable(work, "s390x", "pointer-original", harness, asm)
    for target in ("s390x", "powerpc64"):
        artifact = work / f"pointer-{target}.o"
        run(TOOL, asm, "--from", "s390x", "--args", "0", "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)
    result = subprocess.run((TOOL, asm, "--from", "s390x", "--args", "0", "--target", "x86_64"),
                            capture_output=True, text=True)
    if result.returncode == 0 or "require a 64-bit big-endian target" not in result.stderr:
        raise AssertionError(result.stderr)


def rejected(work):
    source = work / "invalid.s"
    for body, diagnostic in (
        ("je .Lreturn\n.Lreturn:", "undefined register"),
        ("lg %r2,160(%r15)", "outside the private frame"),
        ("lgr %r2,%r15", "unsupported use of source stack address"),
        ("lgr %r15,%r2", "source stack pointer requires an unambiguous frame address"),
        ("aghi %r15,-8\nstmg %r14,%r15,120(%r15)\nlmg %r14,%r15,120(%r15)",
         "cannot save an adjusted z/Architecture stack pointer"),
        ("""stmg %r14,%r15,112(%r15)
            aghi %r15,-224
            la %r1,176(%r15)
            nill %r1,65520
            stg %r2,0(%r1)
            lghi %r3,100
            stg %r3,176(%r15)
            lg %r2,0(%r1)
            lmg %r14,%r15,336(%r15)""", "stack realignment changes the identity of a stack slot"),
        ("lghi %r6,1", "modified callee-saved registers"),
        ("lghi %r14,1", "return without restoring the source link register"),
        ("lgr %r2,%r14", "undefined register r14"),
        ("stg %r14,112(%r15)\nlr %r14,%r2\nlgr %r2,%r14\nlg %r14,112(%r15)", "undefined register r14"),
        ("stg %r14,112(%r15)\nlghi %r14,1\nlg %r14,112(%r15)\nlgr %r2,%r14", "undefined register r14"),
        ("""stg %r14,112(%r15)
            lr %r14,%r2
            risbg %r14,%r2,32,39,0
            jl .Ldone
            .Ldone:
            lg %r14,112(%r15)""", "undefined register $s390_cc"),
        ("stmg %r13,%r15,96(%r15)", "invalid z/Architecture register save slot"),
        ("br %r2", "requires --indirect"),
    ):
        source.write_text(f".globl f\nf:\n{body}\nbr %r14\n")
        result = subprocess.run((TOOL, source, "--from", "s390x", "--args", "1", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise AssertionError((body, diagnostic, result.returncode, result.stderr))


def link_scratch(work):
    asm = work / "link-scratch.s"
    asm.write_text("""
.text
.globl merge
merge:
    stg %r14,112(%r15)
    lgr %r14,%r3
    risbg %r14,%r2,32,63,0
    jnl .Ldone
    lcgr %r14,%r14
.Ldone:
    lgr %r2,%r14
    lg %r14,112(%r15)
    br %r14
""")
    harness = """
u64 merge(u64,u64);
static int check(void) {
    if (merge(0x123456789abcdef0ULL,0x1111111122222222ULL)!=0x111111119abcdef0ULL) return 1;
    if (merge(0x123456789abcdef0ULL,0xeeeeeeef22222222ULL)!=0x1111111065432110ULL) return 2;
    return 0;
}
"""
    executable(work, "s390x", "link-scratch-original", harness, asm)
    for target in ("x86_64", "s390x", "aarch64", "riscv64"):
        artifact = work / f"link-scratch-{target}.o"
        run(TOOL, asm, "--from", "s390x", "--signature", "merge=2", "--target", target,
            "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def realigned_stack(work):
    asm = work / "realigned-stack.s"
    asm.write_text("""
.text
.globl roundtrip
roundtrip:
    stmg %r11,%r15,88(%r15)
    aghi %r15,-224
    lgr %r11,%r15
    lgr %r4,%r15
    aghik %r4,%r4,-32
    lay %r1,192(%r4)
    nill %r1,65504
    lgr %r15,%r4
    stg %r2,0(%r1)
    lg %r2,384(%r11)
    xg %r2,0(%r1)
    lmg %r11,%r15,312(%r11)
    br %r14
""")
    harness = """
u64 roundtrip(u64,u64,u64,u64,u64,u64);
static int check(void) {
    for (unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i], b=vectors[COUNT-1-i];
        if (roundtrip(a,0,0,0,0,b)!=(a^b)) return 1;
    }
    return 0;
}
"""
    executable(work, "s390x", "realigned-stack-original", harness, "-march=z196", asm)
    for target in ("x86_64", "s390x", "aarch64", "riscv64"):
        artifact = work / f"realigned-stack-{target}.o"
        run(TOOL, asm, "--from", "s390x", "--source-march", "z196", "--signature", "roundtrip=6",
            "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-s390-") as temp:
        work = Path(temp)
        compiler_module(work)
        condition_codes(work)
        portable_roundtrip(work)
        relocated_pointers(work)
        link_scratch(work)
        realigned_stack(work)
        rejected(work)
    print("Passed 28 s390x translations, original QEMU executions, and 15 rejection cases.")
