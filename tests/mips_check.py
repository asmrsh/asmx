"""Compare both MIPS64 N64 byte orders against their translated programs."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from check import TOOL, UPSTREAM, clang, executable, run, upstream_fixtures
from loong_check import TARGETS as EXISTING_TARGETS

MIPS = ("mips64", "mips64el")
TARGETS = (*EXISTING_TARGETS, *MIPS)


def compare(work, arch, source, options, harness, targets=TARGETS):
    executable(work, arch, f"{source.stem}-original", harness, source)
    for target in targets:
        artifact = work / f"{source.stem}-{target}.o"
        run(TOOL, source, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, harness, artifact)


def compiler_module(work, arch):
    source, asm = work / "compiler.c", work / f"compiler-{arch}.s"
    source.write_text("""
typedef __UINT64_TYPE__ U;
U mix(U a,U b,U c){return (a+b)*c^(a>>3)^b;}
U scan(const U *a,U n,U x){for(U i=0;i<n;i++){if(a[i]<x)x+=a[i];else x^=a[i];}return x;}
__attribute__((noinline))
U wide(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j){return (a^i)+(b^j)+g+h;}
extern U helper(U,U,U,U,U,U,U,U,U,U);
U forward(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j){return helper(a,b,c,d,e,f,g,h,i,j)+a;}
U local(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j){return wide(a,b,c,d,e,f,g,h,i,j)^a;}
U callback(U (*fn)(U,U),U a,U b){return fn(a,b)+a;}
typedef __INT64_TYPE__ I;
U unsigned_quotient(U a,U b){return a/b;}
I signed_remainder(I a,I b){return a%b;}
""")
    clang(arch, "-O2", "-fno-vectorize", "-fno-unroll-loops", "-S", source, "-o", asm)
    indirect, = (i for i, raw in enumerate(asm.read_text().splitlines(), 1) if re.fullmatch(r"\s*jalr\s+\$25", raw))
    options = [arg for name, count in (("mix", 3), ("scan", 3), ("wide", 10), ("local", 10), ("forward", 10),
                                      ("callback", 3), ("unsigned_quotient", 2), ("signed_remainder", 2))
               for arg in ("--signature", f"{name}={count}")]
    options += ["--extern", "helper=10", "--indirect", f"{indirect}=2"]
    compare(work, arch, asm, options, f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + """
u64 mix(u64,u64,u64),scan(const void*,u64,u64);
u64 callback(u64(*)(u64,u64),u64,u64);
u64 wide(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 forward(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 local(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 unsigned_quotient(u64,u64);
long long signed_remainder(long long,long long);
u64 helper(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return 5*a+3*b+c+d+e+f+g+h+2*i+7*j;
}
static u64 cb(u64 a,u64 b){return a^25*b;}
static int check(void) {
    for (unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i], b=vectors[(i+1)%COUNT], c=vectors[(i+2)%COUNT];
        u64 expected=(a^9)+(b^10)+15;
        if (mix(a,b,c)!=(((a+b)*c)^(a>>3)^b)) return 1;
        if (wide(a,b,c,4,5,6,7,8,9,10)!=expected || local(a,b,c,4,5,6,7,8,9,10)!=(expected^a)) return 2;
        if (forward(a,b,c,4,5,6,7,8,9,10)!=helper(a,b,c,4,5,6,7,8,9,10)+a) return 3;
        if (callback(cb,a,b)!=cb(a,b)+a) return 4;
        if (unsigned_quotient(a,b|1)!=a/(b|1) || signed_remainder(-(long long)(a>>1),-19)!=-(long long)(a>>1)%-19)
            return 6;
    }
    _Alignas(8) unsigned char data[8*COUNT];
    u64 result=17;
    for (unsigned i=0;i<COUNT;i++) {
        for (unsigned j=0;j<8;j++) data[8*i+j]=(unsigned char)(vectors[i]>>(8*(SOURCE_BIG?7-j:j)));
        result = vectors[i]<result ? result+vectors[i] : result^vectors[i];
    }
    if (scan(data,COUNT,17)!=result || scan(data,0,17)!=17) return 5;
    return 0;
}
""")


def hand_module(work, arch):
    asm = work / f"delay-{arch}.s"
    asm.write_text("""
.text
.set noreorder
.set nomacro
.globl predicate
predicate:
    beqz $a0,.Lzero
    daddiu $a0,$a0,1
    jr $ra
    daddiu $v0,$a0,100
.Lzero:
    jr $ra
    daddiu $v0,$a0,10
.globl annul
annul:
    beql $a0,$zero,.Ltake
    ld $v0,0($a1)
    jr $ra
    daddiu $v0,$zero,23
.Ltake:
    jr $ra
    nop
.globl sampled_target
sampled_target:
    move $t9,$a0
    move $a0,$a1
    jr $t9
    move $t9,$zero
.globl high_signed
high_signed:
    dmult $a0,$a1
    jr $ra
    mfhi $v0
.globl high_unsigned
high_unsigned:
    dmultu $a0,$a1
    jr $ra
    mfhi $v0
.globl word_sign
word_sign:
    addu $v0,$a0,$a1
    jr $ra
    sll $v0,$v0,0
.globl memory_word
memory_word:
    lhu $v0,0($a0)
    sb $a1,4($a0)
    jr $ra
    sh $a1,2($a0)
""")
    indirect, = (i for i, line in enumerate(asm.read_text().splitlines(), 1) if line.strip() == "jr $t9")
    counts = dict(predicate=1, annul=2, sampled_target=2, high_signed=2, high_unsigned=2, word_sign=2, memory_word=2)
    options = tuple(arg for name, count in counts.items() for arg in ("--signature", f"{name}={count}"))
    compare(work, arch, asm, (*options, "--indirect", f"{indirect}=1"), f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + """
u64 predicate(u64),annul(u64,const void*),sampled_target(u64(*)(u64),u64);
u64 high_signed(u64,u64),high_unsigned(u64,u64),word_sign(u64,u64),memory_word(void*,u64);
static u64 square(u64 a){return a*a+904;}
static int check(void) {
    if (predicate(0)!=11 || predicate(2)!=103 || predicate(~0ULL)!=100) return 1;
    _Alignas(8) const unsigned char input[]={1,2,3,4,5,6,7,8};
    u64 value = SOURCE_BIG ? 0x0102030405060708ULL : 0x0807060504030201ULL;
    if (annul(0,input)!=value || annul(1,(void*)0)!=23) return 2;
    for (unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i], b=vectors[COUNT-1-i];
        unsigned __int128 product=(unsigned __int128)a*b;
        __int128 signed_product=(__int128)(long long)a*(long long)b;
        if (sampled_target(square,a)!=square(a)) return 3;
        if (high_unsigned(a,b)!=(u64)(product>>64) || high_signed(a,b)!=(u64)(signed_product>>64)) return 4;
        if (word_sign(a,b)!=(u64)(long long)(int)(unsigned)(a+b)) return 5;
    }
    _Alignas(8) unsigned char bytes[]={0x80,0x11,0,0,0};
    if (memory_word(bytes,0xabcdeULL)!=(SOURCE_BIG?0x8011:0x1180)
        || bytes[2]!=(SOURCE_BIG?0xbc:0xde) || bytes[3]!=(SOURCE_BIG?0xde:0xbc) || bytes[4]!=0xde) return 6;
    return 0;
}
""")


def rejected(work):
    asm = work / "bad-mips.s"
    for code, expected in (
        ("jr $ra\nnop", ".set noreorder"),
        (".set noreorder\njr $ra", "missing MIPS delay slot"),
        (".set noreorder\njr $ra\n.Lslot:\nnop", "expected a single instruction"),
        (".set noreorder\njr $ra\nb f\nnop", "expected a single instruction"),
        (".set noreorder\njr $ra\ndli $v0,0x123456780000", "multi-instruction immediate"),
        (".set noreorder\njr $ra\nld $v0,65536($a0)", "signed 16-bit offset"),
        (".set noreorder\njal f\nsd $ra,0($sp)\njr $ra\nnop", "opaque link register"),
        (".set noreorder\njal f\nnop\njr $ra\nnop", "without restoring the source link register"),
        (".set noreorder\nmove $s0,$a0\njr $ra\nmove $v0,$s0", "modified callee-saved"),
        (".set noreorder\njr $t9\nmove $v0,$a0", "requires --indirect"),
        (".set noreorder\nlui $t0,%highest(one)\ndaddiu $t0,$t0,%higher(one)\ndsll $t0,$t0,16\n"
         "daddiu $t0,$t0,%hi(one)\ndsll $t0,$t0,16\njr $ra\ndaddiu $v0,$t0,%lo(two)\n.data\n"
         "one:\n.8byte 1\ntwo:\n.8byte 2", "low relocation has no matching high part"),
    ):
        asm.write_text(f".text\n.globl f\nf:\n{code}\n")
        result = subprocess.run((TOOL, asm, "--from", "mips64el", "--args", "1", "--emit", "ir"),
                                text=True, capture_output=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError((code, result.returncode, result.stderr))


def data_module(work, arch):
    source, asm = work / "data.c", work / f"data-{arch}.s"
    source.write_text("""
typedef __UINT64_TYPE__ U;
U value=0x1122334455667788;
static U zeroed;
static const U table[]={1,7,11,17};
extern const unsigned char foreign[8];
U update(U step){value+=step;return value;}
U add_zero(U delta){zeroed+=delta;return zeroed;}
U lookup(U index){return table[index];}
const U *pointer(void){return (const U*)table;}
U byte_at(U i){return foreign[i];}
""")
    clang(arch, "-O2", "-S", source, "-o", asm)
    options = ("--signature", "update=1", "--signature", "add_zero=1", "--signature", "lookup=1",
               "--signature", "pointer=0", "--signature", "byte_at=1", "--extern-data", "foreign")
    compare(work, arch, asm, options, f"#define SOURCE_BIG {int(arch == 'mips64')}\n" + """
const unsigned char foreign[]={3,5,8,13,21,34,55,89};
u64 update(u64),add_zero(u64),lookup(u64),byte_at(u64);
const unsigned char *pointer(void);
static int check(void){
    if (update(1)!=0x1122334455667789ULL || update(0xff)!=0x1122334455667888ULL) return 1;
    if (add_zero(2)!=2 || add_zero(17)!=19) return 2;
    const unsigned char *data=pointer();
    const u64 expected[]={1,7,11,17};
    for (unsigned i=0;i<4;i++) {
        if (lookup(i)!=expected[i] || data[i*8+(SOURCE_BIG?7:0)]!=expected[i]) return 3;
    }
    for (unsigned i=0;i<8;i++) if (byte_at(i)!=foreign[i]) return 4;
    return 0;
}
""")
    source.write_text("""
typedef __UINT64_TYPE__ U;
static U stored=0x123456789abcdef0;
U *volatile handle=&stored;
U pointed(U v){*handle^=v; return *handle;}
""")
    pointers = work / f"pointers-{arch}.s"
    clang(arch, "-O2", "-S", source, "-o", pointers)
    same_order = ("mips64", "s390x", "powerpc64") if arch == "mips64" else tuple(
        target for target in TARGETS if target not in {"mips64", "s390x", "powerpc64"})
    compare(work, arch, pointers, ("--signature", "pointed=1"), """
u64 pointed(u64);
static int check(void){return pointed(1)!=0x123456789abcdef1ULL || pointed(1)!=0x123456789abcdef0ULL;}
""", same_order)
    other = "mips64el" if arch == "mips64" else "mips64"
    reversed_order = subprocess.run((TOOL, pointers, "--from", arch, "--target", other,
                                     "--signature", "pointed=1", "--emit", "ir"), capture_output=True, text=True)
    if reversed_order.returncode == 0 or "source data pointer relocations require" not in reversed_order.stderr:
        raise AssertionError(reversed_order.stderr)


def roundtrip(work, arch):
    source = work / "roundtrip.pa"
    source.write_text("""
.func combine(a,b,c)
    add x, a, b
    mul y, x, c
    xor z, a, y
    ret z
""")
    asm = work / f"roundtrip-{arch}.s"
    artifact = work / f"roundtrip-{arch}-aarch64.o"
    run(TOOL, source, "--target", arch, "--emit", "asm", "-o", asm)
    run(TOOL, asm, "--from", arch, "--signature", "combine=3", "--target", "aarch64", "--emit", "obj", "-o", artifact)
    harness = """
u64 combine(u64,u64,u64);
static int check(void){
    for (unsigned i=0;i<COUNT;i++) {
        u64 a=vectors[i], b=vectors[COUNT-1-i];
        if (combine(a,b,37)!=(a^((a+b)*37))) return 1;
    }
    return 0;
}
"""
    executable(work, arch, asm.stem, harness, asm)
    executable(work, "aarch64", artifact.stem, harness, artifact)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="download the pinned LLVM integer fixtures")
    opts = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-mips-") as tmp:
        work = Path(tmp)
        for arch in MIPS:
            compiler_module(work, arch)
            hand_module(work, arch)
            data_module(work, arch)
            roundtrip(work, arch)
        rejected(work)
        if opts.llvm_upstream:
            with urlopen(UPSTREAM, timeout=20) as response:
                raw = response.read()
            for arch in MIPS:
                upstream_fixtures(work, raw, arch)
            print("Passed 20 pinned LLVM functions per MIPS source byte order and four targets.")
    print("Passed 15 MIPS64 functions from each byte order on nine targets and 11 rejection checks.")
    print("Passed five relocated-data functions per byte order on nine targets, same-endian data pointers, and two round-trips.")
