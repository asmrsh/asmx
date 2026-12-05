"""Run x86-64 multiplication and paired division on the original and translated targets."""

import argparse
from pathlib import Path
from random import Random
import re
import resource
import signal
from subprocess import CalledProcessError
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from x64_carry_check import harness
from x86_avx_check import TARGETS, translate
from x86_avx_float_check import llvm_source
from x86_packed_convert_check import Cases


FORMS = ((8, "b", "%r10b"), (16, "w", "%r10w"), (32, "l", "%r10d"), (64, "q", "%r10"))
U64 = (1 << 64) - 1


def emit(rows, name, *body):
    rows.extend((f".globl {name}", f"{name}:", *body, "ret"))


def division_vectors(width, signed):
    mask = (1 << width) - 1
    low = -(1 << (width - 1)) if signed else 0
    high = low + mask
    edge = (low, low + 1, -1 if signed else 1, 0, 1, 2, high - 1, high)
    random = Random(1064 + width + signed)
    yield from ((q, d, 0) for q in edge for d in edge if d)
    for _ in range(512):
        d = random.randrange(low, high + 1) or 1
        q = random.randrange(low, high + 1)
        rem = random.randrange(abs(d))
        if q * d < 0:
            rem = -rem
        yield q, d, rem


def division_case(width, signed):
    mask = (1 << width) - 1
    seed = 0x890123ABCDEF0000
    rows = []
    for q, d, r in division_vectors(width, signed):
        dividend = q * d + r
        lo, hi = dividend & mask, (dividend >> width) & mask
        if width == 8:
            a, b, expected_a, expected_b = seed | lo | hi << 8, seed, seed | (q & 255) | (r & 255) << 8, seed
        else:
            preserved = seed if width == 16 else 0
            a, b = lo | preserved, hi | preserved
            expected_a, expected_b = (q & mask) | preserved, (r & mask) | preserved
        rows.append("{" + ",".join(f"0x{value & U64:x}UL" for value in (a, d & mask, b, expected_a, expected_b)) + "}")
    return f"""
    static const u64 cases[][5]={{
        {",\n        ".join(rows)}
    }};
    for(unsigned i=0;i<sizeof(cases)/sizeof(*cases);i++){{
        const u64 *t=cases[i];
        unsigned char out[16];
        FUNCTION(out,t[0],t[1],t[2]);
        if(read_le(out,8)!=t[3] || read_le(out+8,8)!=t[4]) return {width//8 + signed};
    }}
"""


def multiplication_case(width, signed):
    mask = (1 << width) - 1
    high = ("(u64)(product>>WIDTH)&mask")
    fit = "full!=(wide_s)signed_bits(low,WIDTH)" if signed else "hi!=0"
    check = ("read_le(out,8)!=((seed&~0xffffUL)|((hi<<8)|low)) || read_le(out+8,8)!=seed" if width == 8 else
             "read_le(out,8)!=((seed&~mask)|low) || read_le(out+8,8)!=((seed&~mask)|hi)" if width == 16 else
             "read_le(out,8)!=low || read_le(out+8,8)!=hi")
    return f"""
    #define WIDTH {width}
    const u64 mask=0x{mask:x}UL,sign=1UL<<(WIDTH-1),seed=0x76543210beef0000UL;
    const u64 edge[]={{0,1,2,sign-1,sign,sign+1,mask}};
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<7;j++){{
        u64 a=i<7?edge[i]:vectors[i]&mask,b=edge[j];
        wide_s full=signed_bits(a,WIDTH)*signed_bits(b,WIDTH);
        wide_u product={"(wide_u)full" if signed else "(wide_u)a*b"};
        u64 low=(u64)product&mask,hi={high};
        unsigned overflow={fit};
        unsigned char out[18];
        FUNCTION(out,(seed&~mask)|a,b,seed);
        if({check} || out[16]!=overflow || out[17]!=overflow) return {20+width//8+signed};
    }}
    #undef WIDTH
"""


def handwritten(work):
    suite, rows = Cases(), [".text"]
    signature = ("ptr", "u64", "u64", "u64")
    for width, suffix, operand in FORMS:
        for signed in (False, True):
            for root in ("mul", "div"):
                mnemonic = ("i" if signed else "") + root + suffix
                name = "case_" + mnemonic
                flags = (["setc %r8b", "seto %r9b", "movb %r8b,16(%rdi)", "movb %r9b,17(%rdi)"]
                         if root == "mul" else [])
                emit(rows, name, "movq %rsi,%rax", "movq %rdx,%r10", "movq %rcx,%rdx", f"{mnemonic} {operand}",
                     "movq %rax,(%rdi)", "movq %rdx,8(%rdi)", *flags)
                check = multiplication_case(width, signed) if root == "mul" else division_case(width, signed)
                suite.add(name, "void", signature, check)

    emit(rows, "truncated_product", "movq %rsi,%rax", "imulw $-3,(%rdx),%ax", "seto %r8b",
         "movq %rax,(%rdi)", "movb %r8b,8(%rdi)", "movq %rsi,%rax", "imulq $-7,%rax",
         "setc %r8b", "movq %rax,9(%rdi)", "movb %r8b,17(%rdi)")
    suite.add("truncated_product", "void", ("ptr", "u64", "ptr"), """
    for(unsigned i=0;i<COUNT;i++){
        unsigned char out[18], mem[2]={0,0x80};
        FUNCTION(out,vectors[i],mem);
        wide_s product=signed_bits(vectors[i],64)*(-7);
        if(read_le(out,8)!=((vectors[i]&~0xffffUL)|0x8000) || out[8]!=1 ||
           read_le(out+9,8)!=(u64)product || out[17]!=(product!=signed_bits((u64)product,64))) return 34;
    }
""")
    emit(rows, "signed_prepare", "movq %rdi,%rax", "cbtw", "cwtl", "cltq", "cqto", "xorq %rdx,%rax")
    suite.add("signed_prepare", "u64", ("u64",), """
    for(unsigned i=0;i<COUNT;i++){
        u64 x=vectors[i]&255;
        if(FUNCTION(vectors[i])!=(x&128 ? 255-x : x)) return 35;
    }
""")
    emit(rows, "memory_div", "movq %rdi,%rax", "movq %rdx,%r8", "cqto", "idivq (%rsi,%r8,8)")
    suite.add("memory_div", "u64", ("u64", "ptr", "u64"), """
    unsigned char p[16]={5,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0};
    if(FUNCTION((u64)-37,p,0)!=(u64)-7 || FUNCTION((u64)-37,p,1)!=(u64)-12) return 36;
""")
    emit(rows, "shift_flags", "movq %rsi,%rax", "shlq $1,%rax", "setc %r8b", "seto %r9b",
         "setz %r10b", "sets %r11b", "setp %dl", "movq %rax,(%rdi)", "movb %r8b,8(%rdi)",
         "movb %r9b,9(%rdi)", "movb %r10b,10(%rdi)", "movb %r11b,11(%rdi)", "movb %dl,12(%rdi)")
    suite.add("shift_flags", "void", ("ptr", "u64", "u64"), """
    for(unsigned i=0;i<COUNT;i++){
        u64 a=vectors[i], result=a<<1;
        unsigned c=a>>63, s=result>>63;
        unsigned char out[13];
        FUNCTION(out,a,0);
        if(read_le(out,8)!=result || out[8]!=c || out[9]!=(c^s) ||
           out[10]!=(result==0) || out[11]!=s || out[12]!=even_parity(result&255)) return 37;
    }
""")
    emit(rows, "shift_edges", "cmpq %rdi,%rdi", "stc", "movq %rdi,%rax", "shrl $32,%eax",
         "setc %r8b", "setz %r9b", "movq %rax,(%rsi)", "movb %r8b,8(%rsi)", "movb %r9b,9(%rsi)",
         "sarb $31,%al", "setc %r8b", "movb %r8b,10(%rsi)")
    suite.add("shift_edges", "void", ("u64", "ptr"), """
    for(unsigned i=0;i<COUNT;i++){
        unsigned char out[11];
        FUNCTION(vectors[i],out);
        if(read_le(out,8)!=(u32)vectors[i] || out[8]!=1 || out[9]!=1 ||
           out[10]!=((vectors[i]>>7)&1)) return 38;
    }
""")
    asm = work / "muldiv.s"
    asm.write_text("\n".join(rows)+"\n")
    translate(work, asm, suite.signatures, harness(suite), runner=())


def faults(work):
    # Trap signals are target-specific. The original must report native #DE.
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    for name, initialize in (
        ("zero", ("xorl %edx,%edx", "movl $1,%eax", "xorl %ecx,%ecx", "divq %rcx")),
        ("overflow", ("movl $1,%edx", "xorl %eax,%eax", "movl $1,%ecx", "divq %rcx")),
        ("signed_overflow", ("movabsq $0x8000000000000000,%rax", "cqto", "movq $-1,%rcx", "idivq %rcx")),
    ):
        asm = work / f"{name}.s"
        rows = [".text"]
        emit(rows, "fault", *initialize)
        asm.write_text("\n".join(rows)+"\n")
        body = "u64 fault(void); static int check(void){fault();return 0;}"

        def expect(arch, side, source):
            try:
                executable(work, arch, name + "-" + side + "-" + arch, body, source)
            except CalledProcessError as error:
                if error.returncode >= 0 or side == "original" and error.returncode != -signal.SIGFPE:
                    raise
            else:
                raise AssertionError(f"{name} unexpectedly returned on {side} {arch}")

        expect("x86_64", "original", asm)
        for target in TARGETS:
            obj = work / f"{name}-{target}.o"
            run(TOOL, asm, "--from", "x86_64", "--signature", "fault=u64()", "--emit", "obj",
                "--target", target, "-o", obj)
            expect(target, "translated", obj)


def upstream(work):
    source = llvm_source("divrem", "b2422a21f46f13cfe48ebd3ed9409ed09c5bd7bc7165a42f80bed541c0c52ee7",
                         filename="divrem.ll")
    suite, ir = Cases(), []
    for width, _, _ in FORMS:
        size = width // 8
        for signed in (False, True):
            name = ("si" if signed else "ui") + str(width)
            body = re.search(rf"^define void @{name}\([^\n]+\{{\n.*?^}}", source, re.M | re.S)[0]
            if width < 32:
                # The test API passes the same low operand bits via a supported i32 argument.
                header, rest = body.split("\n", 1)
                body = header.replace(f"i{width} %x, i{width} %y", "i32 %wide_x, i32 %wide_y")
                body += f"\n  %x = trunc i32 %wide_x to i{width}\n  %y = trunc i32 %wide_y to i{width}\n" + rest
            ir.append(body)
            typ = "u64" if width == 64 else "u32"
            x = f"signed_bits(vectors[i]&mask,{width})" if signed else "vectors[i]&mask"
            y = f"signed_bits(vectors[j]&mask,{width})" if signed else "vectors[j]&mask"
            # Divide using a target-native signed/unsigned 64-bit C reference.
            native_type = "long" if signed else "u64"
            skip = f"(x==(-((wide_s)1<<{width-1})) && y==-1)" if signed else "0"
            suite.add(name, "void", (typ, typ, "ptr", "ptr"), f"""
    const u64 mask=0x{((1 << width) - 1):x}UL;
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<COUNT;j++){{
        {native_type} x={x},y={y};
        if(!y || {skip}) continue;
        unsigned char q[8],r[8];
        FUNCTION(vectors[i],vectors[j],q,r);
        if(read_le(q,{size})!=((u64)(x/y)&mask) || read_le(r,{size})!=((u64)(x%y)&mask)) return {40 + size};
    }}
""")
    fixture = work / "divrem.ll"
    fixture.write_text("\n".join(ir) + "\n")
    asm = fixture.with_suffix(".s")
    clang("x86_64", "-O2", "-S", "-Wno-override-module", fixture, "-o", asm)
    translate(work, asm, suite.signatures, harness(suite), runner=())
    print(f"Passed {len(suite.signatures)} pinned LLVM X86 division and remainder fixtures across seven targets.")
    source = llvm_source("i128-mul", "de44f756c318f2bce75b6b6392af42b76f9752e1e9c6e402daed33e42dfe34b2",
                         filename="i128-mul.ll")
    fixture = work / "i128-mul.ll"
    fixture.write_text(re.search(r"^define i64 @foo\([^\n]+\{\n.*?^}", source, re.M | re.S)[0] + "\n")
    asm = fixture.with_suffix(".s")
    clang("x86_64", "-O2", "-S", "-mno-bmi2", "-Wno-override-module", fixture, "-o", asm)
    suite = Cases()
    suite.add("foo", "u64", ("u64", "u64"), """
    for(unsigned i=0;i<COUNT;i++) for(unsigned j=0;j<COUNT;j++)
        if(FUNCTION(vectors[i],vectors[j])!=((wide_u)vectors[i]*vectors[j]>>64)) return 49;
""")
    translate(work, asm, suite.signatures, harness(suite), runner=())
    print("Passed the pinned LLVM X86 high product fixture across seven targets.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="reuse pinned LLVM division and remainder fixtures")
    options = parser.parse_args()
    with TemporaryDirectory(prefix="asmx-x64-muldiv-") as temp:
        work = Path(temp)
        handwritten(work)
        faults(work)
        print("Passed x86-64 multiply flags, paired division and divide faults across seven targets.")
        if options.llvm_upstream:
            upstream(work)
