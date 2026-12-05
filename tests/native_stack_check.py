"""Exercise incoming, outgoing, and tail-call stack arguments from Clang assembly."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import ARCHES, TOOL, clang, executable, run


SOURCE = """
typedef unsigned long U;
typedef U (*wide_function)(U,U,U,U,U,U,U,U,U,U);
extern U outside_wide(U,U,U,U,U,U,U,U,U,U);

U through_library(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j) {
    return outside_wide(a,b,c,d,e,f,g,h,i,j) + 37;
}

__attribute__((noinline)) U weighted(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j) {
    return a + 2*b + 3*c + 4*d + 5*e + 6*f + 7*g + 8*h + 9*i + 10*j;
}
U fan(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j) {
    return weighted(j,a,i,b,h,c,g,d,f,e) ^ a;
}
U relay(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j) {
    return weighted(b,a,c,d,e,f,g,h,j,i);
}
U through_wide(wide_function fn,U a,U b,U c,U d,U e,U f,U g,U h,U i,U j) {
    return fn(a,b,c,d,e,f,g,h,i,j) ^ a;
}
"""

TAIL = {
    "x86_64": """
.globl forward_wide
.type forward_wide,@function
forward_wide:
    pushq %rbp
    movq %rsp, %rbp
    subq $16, %rsp
    movq 40(%rbp), %rax
    addq $44, %rax
    movq %rax, 40(%rbp)
    leave
    jmp weighted
.size forward_wide, .-forward_wide
""",
    "aarch64": """
.globl forward_wide
.type forward_wide,%function
forward_wide:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    ldr x8, [x29, #24]
    add x8, x8, #44
    str x8, [x29, #24]
    mov sp, x29
    ldp x29, x30, [sp], #16
    b weighted
.size forward_wide, .-forward_wide
""",
    "riscv64": """
.globl forward_wide
.type forward_wide,@function
forward_wide:
    addi sp, sp, -16
    sd s0, 0(sp)
    addi s0, sp, 16
    ld t0, 8(s0)
    addi t0, t0, 44
    sd t0, 8(s0)
    addi sp, s0, -16
    ld s0, 0(sp)
    addi sp, sp, 16
    tail weighted
.size forward_wide, .-forward_wide
""",
}

CHECK = """
u64 weighted(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 fan(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 relay(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 forward_wide(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 through_wide(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);
u64 through_library(u64,u64,u64,u64,u64,u64,u64,u64,u64,u64);

static u64 checksum(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,u64 i,u64 j) {
    return (a ^ b) + (c ^ d) + (e ^ f) + (g ^ h) + (i ^ j);
}

static int check(void) {
    for (unsigned k = 0; k < COUNT; ++k) {
        u64 a = vectors[k], b = vectors[(k+1)%COUNT], c = vectors[(k+2)%COUNT],
            d = vectors[(k+3)%COUNT], e = vectors[(k+4)%COUNT], f = vectors[(k+5)%COUNT],
            g = vectors[(k+6)%COUNT], h = vectors[(k+7)%COUNT], i = vectors[(k+8)%COUNT],
            j = vectors[(k+9)%COUNT];
        if (weighted(a,b,c,d,e,f,g,h,i,j) != a+2*b+3*c+4*d+5*e+6*f+7*g+8*h+9*i+10*j)
            return 1;
        if (fan(a,b,c,d,e,f,g,h,i,j) != ((j+2*a+3*i+4*b+5*h+6*c+7*g+8*d+9*f+10*e)^a))
            return 2;
        if (relay(a,b,c,d,e,f,g,h,i,j) != b+2*a+3*c+4*d+5*e+6*f+7*g+8*h+9*j+10*i)
            return 3;
        if (through_wide((u64)checksum,a,b,c,d,e,f,g,h,i,j) != (checksum(a,b,c,d,e,f,g,h,i,j)^a))
            return 4;
        if (forward_wide(a,b,c,d,e,f,g,h,i,j) != weighted(a,b,c,d,e,f,g,h,i,j+44))
            return 5;
        if (through_library(a,b,c,d,e,f,g,h,i,j) != (a^c^e^g^i) + (b^d^f^h^j) + 37)
            return 6;
    }
    return 0;
}
"""


def stack_matrix(work):
    source = work / "wide.c"
    source.write_text(SOURCE)
    provider = work / "provider.c"
    provider.write_text("""
typedef unsigned long U;
U outside_wide(U a,U b,U c,U d,U e,U f,U g,U h,U i,U j) {
    return (a^c^e^g^i) + (b^d^f^h^j);
}
""")
    targets = (*ARCHES, "s390x")
    providers = {}
    for target in targets:
        providers[target] = work / f"provider-{target}.o"
        clang(target, "-O2", "-c", provider, "-o", providers[target])
    indirect = {
        "x86_64": r"^\s*callq?\s+\*",
        "aarch64": r"^\s*blr\s+",
        "riscv64": r"^\s*jalr\s+",
    }
    for source_arch in ARCHES:
        assembly = work / f"wide-{source_arch}.s"
        clang(source_arch, "-O2", "-fno-omit-frame-pointer", "-S", source, "-o", assembly)
        raw = assembly.read_text()
        trailer = re.search(r'(?m)^\s*\.ident\b', raw)
        if not trailer:
            raise RuntimeError(f"{source_arch}: missing assembly trailer")
        raw = raw[:trailer.start()] + "\n" + TAIL[source_arch] + raw[trailer.start():]
        assembly.write_text(raw)
        sites = [index for index, line in enumerate(raw.splitlines(), 1) if re.match(indirect[source_arch], line)]
        if len(sites) != 1:
            raise RuntimeError(f"{source_arch}: expected one indirect wide call")
        executable(work, source_arch, f"original-wide-{source_arch}", CHECK, assembly, providers[source_arch])
        for target in targets:
            obj = work / f"wide-{source_arch}-{target}.o"
            run(TOOL, assembly, "--from", source_arch, "--signature", "weighted=10",
                "--signature", "fan=10", "--signature", "relay=10", "--signature", "through_wide=11",
                "--signature", "forward_wide=10", "--signature", "through_library=10",
                "--extern", "outside_wide=10", "--indirect", f"{sites[0]}=10", "--target", f"{target}-linux-gnu", "--emit", "obj", "-o", obj)
            executable(work, target, f"wide-{source_arch}-{target}", CHECK, obj, providers[target])


def rejected_stack(work):
    source = work / "invalid-wide.s"
    cases = (
        ("x86_64", 7, "f:\n movq (%rsp), %rax\n ret\n", (), "outside the private frame or incoming arguments"),
        ("x86_64", 6, "f:\n movq 8(%rsp), %rax\n ret\n", (), "outside the private frame or incoming arguments"),
        ("x86_64", 9, "f:\n movaps 16(%rsp), %xmm0\n movq 8(%rsp), %rax\n ret\n",
         (), "not 16-byte aligned"),
        ("aarch64", 8, "f:\n ldr x0, [sp]\n ret\n", (), "outside the private frame or incoming arguments"),
        ("riscv64", 8, "f:\n ld a0, 0(sp)\n ret\n", (), "outside the private frame or incoming arguments"),
        ("x86_64", 6, "f:\n subq $8, %rsp\n call wide\n addq $8, %rsp\n ret\n",
         ("--extern", "wide=7"), "uninitialized stack data"),
        ("x86_64", 6, "f:\n pushq %rdi\n call wide\n popq %rax\n ret\n",
         ("--extern", "wide=7"), "read of undefined register rax"),
        ("aarch64", 8, "f:\n b wide\n", ("--extern", "wide=9"), "outside the private frame or incoming arguments"),
        ("x86_64", 7, "f:\n pushq %rbp\n testq %rdi, %rdi\n jz .Lload\n movq %rsp, %rbp\n.Lload:\n"
                      " movq 16(%rbp), %rax\n popq %rbp\n ret\n", (), "no matching source frame pointer"),
    )
    for arch, argc, text, flags, expected in cases:
        source.write_text(text)
        failed = subprocess.run([TOOL, source, "--from", arch, "--args", str(argc), "--emit", "ir", *flags],
                                capture_output=True, text=True)
        if failed.returncode != 1 or failed.stdout or expected not in failed.stderr:
            raise RuntimeError(f"{arch}: unexpected stack diagnostic: {failed.stderr}")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-stack-test-") as temp:
        work = Path(temp)
        rejected_stack(work)
        stack_matrix(work)
    print("Passed 12 wide-argument translations and 9 source-stack rejection cases.")
