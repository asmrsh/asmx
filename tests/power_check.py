"""Execute original and translated PowerPC64 ELFv2 leaf functions in both byte orders."""

from pathlib import Path
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run

POWER = ("powerpc64le", "powerpc64")
TARGETS = (*ARCHES, "s390x", *POWER)


def compare(work, source, architecture, args, harness):
    variant = source.stem
    if architecture == "powerpc64":
        harness = "#define SOURCE_BIG\n" + harness
    executable(work, architecture, variant + "-original", harness, source)
    for target in TARGETS:
        artifact = work / f"{variant}-{target}.o"
        run(TOOL, source, "--from", architecture, "--args", str(args), "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, f"{variant}-{target}", harness, artifact)


def compiler_loop(work, architecture, unroll):
    source = work / "power-loop.c"
    source.write_text("""
typedef __UINT64_TYPE__ u64;
u64 loop(u64 *v,const u64 *a,u64 n,u64 seed) {
    u64 sum=seed;
    for (u64 i=0;i<n;i++) {
        u64 x=a[i];
        v[i]=(x^seed)+i;
        if (x<seed) sum+=x;
    }
    return sum;
}
""")
    asm = work / f"{architecture}-loop-{'unrolled' if unroll else 'simple'}.s"
    flags = [] if unroll else ["-fno-unroll-loops"]
    clang(architecture, "-O2", "-fno-vectorize", "-fno-slp-vectorize", *flags, "-S", source, "-o", asm)
    harness = """
u64 loop(unsigned char *, const unsigned char *, u64, u64);
static void encode(unsigned char *p, u64 value) {
    for (unsigned i=0; i<8; ++i) {
#ifdef SOURCE_BIG
        p[7-i] = (unsigned char)(value >> (8*i));
#else
        p[i] = (unsigned char)(value >> (8*i));
#endif
    }
}
static int check(void) {
    _Alignas(16) unsigned char input[136], output[136];
    unsigned char expected[8];
    for (unsigned trial=0; trial<COUNT; ++trial) {
        u64 seed=vectors[trial];
        unsigned count=trial%18;
        u64 sum=seed;
        for (unsigned i=0;i<17;++i) {
            u64 value=vectors[(trial+3*i+1)%COUNT];
            encode(input+8*i,value);
            if (i<count && value<seed) sum+=value;
        }
        if (loop(output,input,count,seed)!=sum) return 1;
        for (unsigned i=0;i<count;++i) {
            u64 value=vectors[(trial+3*i+1)%COUNT];
            encode(expected,(value^seed)+i);
            for (unsigned byte=0;byte<8;++byte)
                if (expected[byte]!=output[8*i+byte]) return 2;
        }
    }
    return 0;
}
"""
    compare(work, asm, architecture, 4, harness)


def scalar_edges(work, architecture):
    source = work / f"{architecture}-scalar.s"
    source.write_text("""
.abiversion 2
.text
.globl mix
mix:
    cmpdi 5,-1
    beqlr
    stdu 1,-48(1)
    std 14,32(1)
    std 3,16(1)
    lbz 14,16(1)
    mullw. 3,3,4
    blt 0,.Lnegative
    sld 3,3,5
    b .Ldone
.Lnegative:
    mulld 3,3,4
    srw 3,3,5
.Ldone:
    xor 3,3,14
    ld 14,32(1)
    addi 1,1,48
    blr
""")
    harness = """
u64 mix(u64,u64,u64);
static int check(void) {
    const unsigned amounts[] = {0,1,31,32,33,63,64,65,127,128,255};
    for (unsigned i=0;i<COUNT;++i) {
        u64 a=vectors[i], b=vectors[(i+11)%COUNT];
        if (mix(a,b,~0ULL)!=a) return 3;
        long long product=(long long)(int)a*(int)b;
#ifdef SOURCE_BIG
        u64 byte=a>>56;
#else
        u64 byte=a&255;
#endif
        for (unsigned s=0;s<sizeof(amounts)/sizeof(*amounts);++s) {
            unsigned n=amounts[s], count=n & (product<0 ? 63 : 127);
            u64 expected=product;
            if (product<0) {
                unsigned word=(unsigned)((u64)product*b);
                expected=count<32 ? word >> count : 0;
            } else {
                expected=count<64 ? expected << count : 0;
            }
            if (mix(a,b,n)!=(expected^byte)) return 1;
        }
    }
    return 0;
}
"""
    compare(work, source, architecture, 3, harness)


def stack_arguments(work, architecture):
    source = work / "power-stack.c"
    source.write_text("""
typedef __UINT64_TYPE__ u64;
u64 wide(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return (a+i)*(b^j)+c-d+e*f+g*h;
}
""")
    asm = work / f"{architecture}-wide.s"
    clang(architecture, "-O2", "-S", source, "-o", asm)
    harness = """
u64 wide(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
static int check(void) {
    for (unsigned k=0;k<COUNT;++k) {
        u64 a=vectors[k], b=vectors[(k+5)%COUNT], i=vectors[(k+13)%COUNT], j=vectors[(k+20)%COUNT];
        if (wide(a,b,1,2,3,4,5,6,i,j)!=(a+i)*(b^j)+41) return 1;
    }
    return 0;
}
"""
    compare(work, asm, architecture, 10, harness)


def rejection_cases(work):
    source = work / "invalid-power.s"
    cases = (
        ("mr 3,2\nblr", "unsupported PowerPC64 register r2"),
        ("bso 1f\n1:\nblr", "summary-overflow condition is unsupported"),
        ("cmpd 2,3,4\nblr", "modified callee-saved registers: cr2"),
        ("cmpd 0,3,4\nmfcr 3\nblr", "unsupported PowerPC64 condition register read"),
        ("ld 3,-296(1)\nblr", "outside the private frame"),
        ("std 3,-32(1)\nstdu 1,-32(1)\nld 3,0(1)\naddi 1,1,32\nblr", "uninitialized stack data"),
        ("stdu 1,-32(1)\nblr", "unbalanced source stack"),
        ("b 0\nblr", "direct branches require a local label"),
        ("mtctr 3\nbctr", "unsupported SLEIGH operation BRANCHIND"),
    )
    for body, expected in cases:
        source.write_text(f".abiversion 2\nf:\n{body}\n")
        failure = subprocess.run([TOOL, source, "--from", "powerpc64le", "--args", "2", "--emit", "ir"],
                                 capture_output=True, text=True)
        if failure.returncode != 1 or expected not in failure.stderr:
            raise RuntimeError(f"expected {expected!r} for {body!r}, got {failure.stderr!r}")
    source.write_text("f:\nblr\n")
    failure = subprocess.run([TOOL, source, "--from", "powerpc64", "--args", "1", "--emit", "ir"],
                             capture_output=True, text=True)
    if failure.returncode != 1 or "requires .abiversion 2" not in failure.stderr:
        raise RuntimeError(f"expected an ELFv2 diagnostic, got {failure.stderr!r}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-power-test-") as temporary:
        work = Path(temporary)
        for architecture in POWER:
            compiler_loop(work, architecture, False)
            compiler_loop(work, architecture, True)
            scalar_edges(work, architecture)
            stack_arguments(work, architecture)
        rejection_cases(work)
    print("Passed 48 PowerPC64 ELFv2 translations from both byte orders and 10 rejection checks.")
