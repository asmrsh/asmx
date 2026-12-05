"""Differential tests for x86-64 LOCK, XCHG, CMPXCHG, and flags."""

import argparse
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import tempfile
from urllib.request import urlopen

from a64_atomic_check import HARNESS, SIGNATURES, SOURCE, THREADS
from check import TOOL, UPSTREAM, clang, executable, run
from rv_atomic_check import BYTES, llvm_harness

TARGETS = ("x86_64", "aarch64", "riscv64", "s390x", "powerpc64", "mips64", "loongarch64")
WIDE_TARGETS = TARGETS[:2] + ("s390x", "powerpc64")
WIDE_CPU = {"x86_64": "x86-64-v2", "powerpc64": "pwr8"}


def options(signatures):
    return ["--from", "x86_64", *(item for name, contract in signatures.items()
                                for item in ("--signature", f"{name}={contract}"))]


def matrix(work, asm, signatures, harness, targets=TARGETS, cpus=None):
    executable(work, "x86_64", asm.stem + "-original", harness, asm)
    for target in targets:
        flags = ("--march", cpus[target]) if cpus and target in cpus else ()
        obj = work / f"{asm.stem}-{target}.o"
        run(TOOL, asm, *options(signatures), "--target", target, *flags, "--emit", "obj", "-o", obj)
        executable(work, target, obj.stem, harness, obj)


def compiler_sequences(work):
    source = work / "atomics.c"
    source.write_text(SOURCE)
    for optimization in ("-O0", "-O2"):
        asm = work / f"atomics{optimization}.s"
        clang("x86_64", optimization, "-S", source, "-o", asm)
        matrix(work, asm, SIGNATURES, HARNESS)
        ir = subprocess.check_output([TOOL, asm, *options(SIGNATURES), "--emit", "ir"], text=True)
        for expected in ("atomicrmw add", "atomicrmw xchg", "cmpxchg ptr",
                         "fence seq_cst", "seq_cst seq_cst", "acquire, align 4", "release, align 4"):
            if expected not in ir:
                raise AssertionError(f"{asm.name} IR missing {expected}")
        threads = work / "threads.c"
        threads.write_text(THREADS)
        binary = work / (asm.stem + "-threads")
        clang("x86_64", "-O2", "-pthread", threads, work / f"{asm.stem}-x86_64.o", "-o", binary)
        subprocess.run([binary], check=True, timeout=30)


def handwritten(work):
    asm = work / "atomic-flags.s"
    asm.write_text(r"""
.text
.globl xadd_flags
xadd_flags:
    lock xaddb %sil,(%rdi)
    seto %al
    sets %ah
    setc %dl
    setp %dh
    movzwl %ax,%eax
    movzwl %dx,%edx
    shll $16,%edx
    orl %edx,%eax
    retq
.globl carry_and_neg
carry_and_neg:
    cmpl $1,%esi
    lock adcl $-1,(%rdi)
    setc %al
    movzbl %al,%ecx
    lock sbbl $0,(%rdi)
    lock negl (%rdi)
    setz %al
    movzbl %al,%eax
    shll $8,%eax
    orl %ecx,%eax
    retq
.globl update_bits
update_bits:
    lock btsl %esi,4(%rdi)
    setc %al
    movzbl %al,%eax
    lock btcl %esi,4(%rdi)
    lock btrl $1,(%rdi)
    retq
.globl calc
calc:
    lock
    addl $5,(%rdi,%rsi,4)
    lock; subl $3,(%rdi,%rsi,4)
    lock incl (%rdi,%rsi,4)
    lock decl (%rdi,%rsi,4)
    lock notl (%rdi,%rsi,4)
    lock xorl $1,(%rdi,%rsi,4)
    lock andl $0x7fffffff,(%rdi,%rsi,4)
    lock orl $0x80000000,(%rdi,%rsi,4)
    mfence
    lfence
    sfence
    retq
.globl cas_high
cas_high:
    movabsq $0xfedcba9800000003,%rax
    lock cmpxchgl %esi,(%rdi)
    retq
.globl xsym
xsym:
    movl %edi,%eax
    lock xaddl %eax,count(%rip)
    retq
.data
.p2align 2
count:
    .long 5
""")
    signatures = dict(xadd_flags="u32(ptr,u32)", carry_and_neg="u32(ptr,u32)", update_bits="u32(ptr,u32)",
                      calc="void(ptr,u64)", cas_high="u64(ptr,u32)", xsym="u32(u32)")
    harness = BYTES + """
unsigned xadd_flags(void*,unsigned),carry_and_neg(void*,unsigned),update_bits(void*,unsigned),xsym(unsigned);
u64 cas_high(void*,unsigned);
void calc(void*,u64);
static int check(void){
    _Alignas(8) byte p[8];
    encode(p,4,0x7f);
    if(xadd_flags(p,1)!=0x101 || decode(p,4)!=0x80) return 1;
    encode(p,4,0xff);
    if(xadd_flags(p,1)!=0x1010000 || decode(p,4)!=0) return 2;
    encode(p,4,1);
    if(carry_and_neg(p,0)!=0x101 || decode(p,4)!=0) return 3;
    encode(p,4,0); encode(p+4,4,7);
    if(update_bits(p,0xffffffffU)!=0 || decode(p,4)!=0 || decode(p+4,4)!=7) return 4;
    encode(p,4,0x80000002);
    if(update_bits(p,0xffffffffU)!=1 || decode(p,4)!=0 || decode(p+4,4)!=7) return 5;
    calc(p,1);
    if(decode(p,4)!=0 || decode(p+4,4)!=((~9U^1U)|0x80000000U)) return 6;
    encode(p,4,3);
    if(cas_high(p,10)!=0xfedcba9800000003ULL || decode(p,4)!=10) return 7;
    if(cas_high(p,11)!=10 || decode(p,4)!=10) return 8;
    if(xsym(7)!=5 || xsym(2)!=12) return 9;
    return 0;
}
"""
    matrix(work, asm, signatures, harness)


def pairs(work):
    for width, targets in ((8, TARGETS), (16, WIDE_TARGETS)):
        asm = work / f"pair-{width}.s"
        asm.write_text(f"""
.text
.globl pair_cas
pair_cas:
    pushq %rbx
    movq %rsi,%rax
    movq %rcx,%rbx
    movq %r8,%rcx
    lock cmpxchg{width}b (%rdi)
    xorq %rdx,%rax
    popq %rbx
    retq
""")
        harness = BYTES + f"#define WIDTH {width // 2}\n" + """
u64 pair_cas(void*,u64,u64,u64,u64);
static int check(void){
    _Alignas(16) byte p[16];
    for(unsigned i=0;i<COUNT;i++){
        u64 mask=WIDTH==4 ? 0xffffffffULL : ~0ULL;
        u64 a=vectors[i]&mask,b=vectors[COUNT-1-i]&mask,c=a^37,d=b^73;
        encode(p,WIDTH,a); encode(p+WIDTH,WIDTH,b);
        if(pair_cas(p,a,b^1,c,d)!=(a^b) || decode(p,WIDTH)!=a || decode(p+WIDTH,WIDTH)!=b) return 1;
        if(pair_cas(p,a,b,c,d)!=(a^b) || decode(p,WIDTH)!=c || decode(p+WIDTH,WIDTH)!=d) return 2;
    }
    return 0;
}
"""
        matrix(work, asm, {"pair_cas": "u64(ptr,u64,u64,u64,u64)"}, harness, targets, WIDE_CPU)


def invalid(work):
    asm = work / "bad-lock.s"
    for body, diagnostic in (
        ("lock addl %eax,%edi", "require a memory operand"),
        ("lock movl %esi,(%rdi)", "unsupported x86 LOCK instruction"),
        ("lock xaddq %rax,(%rsp)", "requires a general-purpose address register"),
        ("cmpxchgl %esi,(%rdi)", "requires LOCK for atomic translation"),
        ("movb $1,%al\nmovzbl %ah,%eax", "read of undefined register"),
        ("movb $1,%al\nmovq %rax,%rdi", "read of undefined register"),
    ):
        asm.write_text(f".text\n.globl bad\nbad:\n{body}\nretq\n")
        proc = subprocess.run([TOOL, asm, *options({"bad": "void(ptr,u32)"}), "--emit", "ir"],
                              capture_output=True, text=True)
        if proc.returncode == 0 or diagnostic not in proc.stderr:
            raise AssertionError(proc.stderr)


def llvm_atomic_fixtures(work):
    fixtures = {
        "atomic-rmw": "d68e2583c67d9261329350981a5ef0ec3f432ba114b2a4006375c2f2e3d1d4ab",
        "atomic-cmpxchg": "d0a1ac411d6754f45041c36bf2f941d04ade2a3832294a0ecd3aef9765004364",
        "atomic-rmw-discard": "b23602e24132d764e059355402651c9de99e73205eeb43a1842533917881ebcd",
    }
    definition = re.compile(r"^define (\w+) @(\w+)\(ptr %\w+(, [^)]*)?\)[^\n]*\n.*?^}", re.M | re.S)
    for name, digest in fixtures.items():
        with urlopen(f"{UPSTREAM.rsplit('/', 1)[0]}/{name}.ll", timeout=20) as response:
            data = response.read()
        if sha256(data).hexdigest() != digest:
            raise AssertionError(f"unexpected LLVM fixture hash for {name}")
        entries, signatures = [], {}
        source_text = data.decode()
        for match in definition.finditer(source_text):
            result, function, params = match.groups()
            width = int(re.search(r"\bi(8|16|32|64)\b", params or result)[1])
            count = params.count(",") + 1 if params else 1
            rmw = re.search(r"^\s*%\w+ = atomicrmw (\w+) ", match[0], re.M)
            entries.append((function, result, width, count, rmw[1] if rmw else None))
            kind = "u64" if width == 64 else "u32"
            arguments = ",".join(["ptr", *([kind] * (count - 1))])
            signatures[function] = f"{'void' if result == 'void' else kind}({arguments})"
        if not entries:
            raise AssertionError(f"no functions in {name}")

        def widen_result(match):
            result = match[1]
            if result not in {"i8", "i16"}:
                return match[0]
            # Match ASMX's u32 public return ABI while preserving the fixture's
            # exact memory width, operation and memory ordering.
            body = match[0].replace("define " + result, "define i32", 1)
            return re.sub(rf"^  ret {result} (%\w+)$",
                          rf"  %asmx_result = zext {result} \1 to i32\n  ret i32 %asmx_result", body, flags=re.M)

        source = work / f"llvm-{name}.ll"
        source.write_text(definition.sub(widen_result, source_text))
        yield name, source, signatures, llvm_harness(entries), len(entries)


def upstream(work):
    for name, source, signatures, harness, count in llvm_atomic_fixtures(work):
        asm = source.with_suffix(".s")
        clang("x86_64", "-Wno-override-module", "-O2", "-S", source, "-o", asm)
        matrix(work, asm, signatures, harness, ("aarch64", "riscv64", "s390x", "powerpc64"))
        print(f"Passed {count} pinned LLVM {name} functions compiled through x86-64.", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="compare pinned LLVM RMW and CAS fixtures")
    args = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-x64-atomic-check-") as tmp:
        work = Path(tmp)
        compiler_sequences(work)
        handwritten(work)
        pairs(work)
        invalid(work)
        print("Passed x86-64 scalar atomics, pair CAS, two threaded runs, and six negative cases.", flush=True)
        if args.llvm_upstream:
            upstream(work)
