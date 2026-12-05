"""Execute original and translated PowerPC64 ELFv2 leaf functions in both byte orders."""

from pathlib import Path
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run

POWER = ("powerpc64le", "powerpc64")
TARGETS = (*ARCHES, "s390x", *POWER)


def compare(work, source, architecture, args, harness, *options):
    variant = source.stem
    if architecture == "powerpc64":
        harness = "#define SOURCE_BIG\n" + harness
    executable(work, architecture, variant + "-original", harness, source)
    for target in TARGETS:
        artifact = work / f"{variant}-{target}.o"
        signature = ("--args", str(args)) if args is not None else ()
        run(TOOL, source, "--from", architecture, *signature, *options, "--target", target, "--emit", "obj", "-o", artifact)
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


def compiler_calls(work, architecture):
    source = work / "power-calls.c"
    source.write_text("""
typedef __UINT64_TYPE__ u64;
extern u64 helper(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
__attribute__((noinline)) u64 combine(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return (a+i)*(b^j)+c-d+e*f+g*h;
}
u64 caller(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return combine(a,b,c,d,e,f,g,h,i,j)+helper(j,i,h,g,f,e,d,c,b,a);
}
""")
    asm = work / f"{architecture}-calls.s"
    clang(architecture, "-O2", "-S", source, "-o", asm)
    harness = """
u64 caller(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 helper(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return (a-j)^(b*i+c*h+d*g+e*f);
}
static int check(void) {
    for (unsigned k=0;k<COUNT;++k) {
        u64 a=vectors[k], b=vectors[(k+5)%COUNT], i=vectors[(k+13)%COUNT], j=vectors[(k+20)%COUNT];
        u64 expected = (a+i)*(b^j)+41 + ((j-a)^(i*b+6+10+12));
        if (caller(a,b,1,2,3,4,5,6,i,j)!=expected) return 1;
    }
    return 0;
}
"""
    compare(work, asm, architecture, None, harness, "--signature", "caller=10", "--signature", "combine=10",
            "--extern", "helper=10")


def tail_and_recursion(work, architecture):
    asm = work / f"{architecture}-routes.s"
    asm.write_text("""
.abiversion 2
.text
.globl recurse
recurse:
    cmpdi 3,0
    beqlr
    mflr 0
    stdu 1,-32(1)
    std 0,48(1)
    addi 3,3,-1
    bl recurse
    ld 0,48(1)
    mtlr 0
    addi 1,1,32
    addi 3,3,3
    blr
.size recurse, .-recurse
.globl tail
tail:
    cmpdi 3,0
    bne 0,recurse
    li 3,9
    blr
.size tail, .-tail
.globl wide_tail
wide_tail:
    ld 11,96(1)
    addi 11,11,17
    std 11,96(1)
    b wide_sink
.size wide_tail, .-wide_tail
""")
    harness = """
u64 tail(u64);
u64 wide_tail(u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 wide_sink(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i) {
    return a*b+c*d+e*f+g*h+i;
}
static int check(void) {
    for (unsigned k=0;k<COUNT;++k) {
        if (tail(k)!=(k ? 3*k : 9)) return 1;
        if (wide_tail(1,2,3,4,5,6,7,8,vectors[k])!=vectors[k]+117) return 2;
    }
    return 0;
}
"""
    compare(work, asm, architecture, None, harness, "--signature", "recurse=1", "--signature", "tail=1",
            "--signature", "wide_tail=9", "--extern", "wide_sink=9")


def call_rejections(work):
    source = work / "invalid-power-call.s"
    setup = "mflr 0\nstdu 1,-32(1)\nstd 0,48(1)\n"
    finish = "ld 0,48(1)\nmtlr 0\naddi 1,1,32\nblr"
    cases = (
        ("bl absent\nblr", (), "requires a signature"),
        ("bl g\nblr", ("g=1",), "requires a 32-byte linkage area"),
        ("stdu 1,-32(1)\nbl g\naddi 1,1,32\nblr", ("g=1",), "without restoring the source link register"),
        ("mflr 3\nblr", (), "return address or preserved register used as ordinary data"),
        ("mtlr 3\nblr", (), "requires the saved return address"),
        (setup+"std 3,-8(1)\nbl g\nld 3,-8(1)\n"+finish, ("g=1",), "uninitialized stack data"),
        (setup+"bl g\nadd 3,3,4\n"+finish, ("g=1",), "undefined register r4"),
        ("b g\n", ("g=9",), "outside the private frame or incoming arguments"),
    )
    for body, externals, expected in cases:
        source.write_text(f".abiversion 2\nf:\n{body}\n")
        options = [part for contract in externals for part in ("--extern", contract)]
        failure = subprocess.run([TOOL, source, "--from", "powerpc64le", "--args", "8", *options, "--emit", "ir"],
                                 capture_output=True, text=True)
        if failure.returncode != 1 or expected not in failure.stderr:
            raise RuntimeError(f"expected {expected!r} for {body!r}, got {failure.stderr!r}")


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
            compiler_calls(work, architecture)
            tail_and_recursion(work, architecture)
        rejection_cases(work)
        call_rejections(work)
    print("Passed 72 PowerPC64 ELFv2 translations from both byte orders and 18 rejection checks.")
