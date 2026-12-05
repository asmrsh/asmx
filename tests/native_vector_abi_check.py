"""Check by-value native vector translation for SysV AMD64 and AAPCS64."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from power_check import TARGETS
from s390_vector_abi_check import HARNESS, SOURCE, module_options


EXTRA_SOURCE = """
W mix_bank(float f,W a,double g,W b) {
    unsigned n=(int)f+(int)g;
    return (a-b)^(W){n,n,n,n};
}
W aligned(W a,W b,W c,W d,W e,W f,W g,W h,float x,W ninth) {
    unsigned k=(int)x;
    return (a+b+c+d+e+f+g+h)^ninth^(W){k,k,k,k};
}
"""
EXTRA_HARNESS = """
W mix_bank(float,W,double,W);
W aligned(W,W,W,W,W,W,W,W,float,W);
static int check(void) {
    int status=check_module();
    if (status) return status;
    for (unsigned n=0;n<COUNT;n++) {
        W a=sample(n), b=sample(n+1), c=sample(n+2), d=sample(n+3), e=sample(n+4);
        W f=sample(n+5), g=sample(n+6), h=sample(n+7), i=sample(n+8);
        if (!same(mix_bank(-3.75f,a,12.625,b),(a-b)^(W){9,9,9,9})) return 7;
        if (!same(aligned(a,b,c,d,e,f,g,h,2.25f,i),(a+b+c+d+e+f+g+h)^i^(W){2,2,2,2})) return 8;
    }
    return 0;
}
"""


def compiler_module(work, source_arch):
    source = work / f"vectors-{source_arch}.c"
    source.write_text(SOURCE + EXTRA_SOURCE)
    asm = work / f"compiler-{source_arch}.s"
    clang(source_arch, "-O2", "-S", source, "-o", asm)
    pattern = (r"\s*(?:callq?|jmpq?)\s+\*%[a-z0-9]+" if source_arch == "x86_64"
               else r"\s*(?:blr|br)\s+x\d+")
    callback_lines = [i for i, raw in enumerate(asm.read_text().splitlines(), 1)
                      if re.fullmatch(pattern, re.split(r"#|//", raw)[0].rstrip())]
    if len(callback_lines) != 2:
        raise AssertionError(callback_lines)
    options = module_options(callback_lines)
    options += ["--signature", "mix_bank=i32x4(f32,i32x4,f64,i32x4)",
                "--signature", "aligned=i32x4(" + ",".join(["i32x4"] * 8 + ["f32", "i32x4"]) + ")"]
    harness = HARNESS.replace("static int check(void)", "static int check_module(void)") + EXTRA_HARNESS
    executable(work, source_arch, f"original-{source_arch}", harness, asm)
    for target in TARGETS:
        artifact = work / f"compiler-{source_arch}-{target}.o"
        run(TOOL, asm, "--from", source_arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        flags = ("-march=z13",) if target == "s390x" else ()
        executable(work, target, artifact.stem, harness, artifact, *flags)


def alias_checks(work):
    source = work / "aliases.s"
    source.write_text("""
.text
.globl scalar
scalar:
    movaps %xmm0,%xmm2
    movss %xmm2,%xmm0
    retq
.globl scalar_lane
scalar_lane:
    subq $8,%rsp
    callq vector_result
    addq $8,%rsp
    retq
""")
    options = ("--signature", "scalar=f32(f32)", "--signature", "scalar_lane=f32()",
               "--extern", "vector_result=f32x4()")
    harness = """
typedef float F __attribute__((vector_size(16)));
float scalar(float),scalar_lane(void);
F vector_result(void) { return (F){2.125f,5.75f,-4.5f,7.0f}; }
static int check(void) { return scalar(-1.25f)!=-1.25f || scalar_lane()!=2.125f; }
"""
    executable(work, "x86_64", "alias-original", harness, source)
    artifact = work / "alias-aarch64.o"
    run(TOOL, source, "--from", "x86_64", *options, "--target", "aarch64", "--emit", "obj", "-o", artifact)
    executable(work, "aarch64", "alias-aarch64", harness, artifact)


def lane_operations(work, arch):
    routines = {
        "x86_64": """
.globl construct
construct:
    pinsrq $1,%rdi,%xmm0
    retq
.globl replace_lane
replace_lane:
    vpinsrd $2,%edi,%xmm0,%xmm1
    movaps %xmm1,%xmm0
    retq
.globl get_lane
get_lane:
    pextrd $3,%xmm0,%eax
    retq
""",
        "aarch64": """
.globl construct
construct:
    mov v0.d[1],x0
    ret
.globl replace_lane
replace_lane:
    mov v0.s[2],w0
    ret
.globl get_lane
get_lane:
    mov w0,v0.s[3]
    ret
.globl transfer
transfer:
    mov v0.d[0],v0.d[1]
    dup v0.2d,v0.d[0]
    ret
.globl scalar_extract
scalar_extract:
    mov d0,v0.d[1]
    ret
.globl clear_upper
clear_upper:
    mov v0.8b,v0.8b
    ret
""",
    }
    source = work / f"lanes-{arch}.s"
    source.write_text(".text\n" + routines[arch])
    options = ["--signature", "construct=i64x2(f64,u64)", "--signature", "replace_lane=i32x4(i32x4,u64)",
               "--signature", "get_lane=u64(i32x4)"]
    vector_checks = ""
    declarations = ""
    if arch == "aarch64":
        options += ["--signature", "transfer=i64x2(i64x2)", "--signature", "scalar_extract=f64(f64x2)",
                    "--signature", "clear_upper=i64x2(i64x2)"]
        declarations = "Q transfer(Q),clear_upper(Q); double scalar_extract(D);"
        vector_checks = """
        Q t=transfer((Q){11,29});
        if(t[0]!=29 || t[1]!=29 || scalar_extract((D){1.25,4.75})!=4.75) return 4;
        t=clear_upper((Q){17,91});
        if(t[0]!=17 || t[1]) return 5;
"""
    else:
        options.extend(("--source-march", "haswell"))
    harness = """
typedef u64 Q __attribute__((vector_size(16)));
typedef unsigned W __attribute__((vector_size(16)));
typedef double D __attribute__((vector_size(16)));
Q construct(double,u64);
W replace_lane(W,u64);
u64 get_lane(W);
""" + declarations + """
static int check(void) {
    Q pair=construct(1.0,0xfedcba8761234500ULL);
    if(pair[0]!=0x3ff0000000000000ULL || pair[1]!=0xfedcba8761234500ULL) return 1;
    W original={23,41,59,79}, changed=replace_lane(original,0xabcd0123);
    if(changed[0]!=23 || changed[1]!=41 || changed[2]!=0xabcd0123 || changed[3]!=79) return 2;
    if(get_lane(original)!=79) return 3;
""" + vector_checks + """
    return 0;
}
"""
    runner = ("qemu-x86_64", "-cpu", "max") if arch == "x86_64" else None
    executable(work, arch, f"lanes-{arch}-original", harness, source, runner=runner)
    target = "aarch64" if arch == "x86_64" else "x86_64"
    artifact = work / f"lanes-{arch}-{target}.o"
    run(TOOL, source, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
    executable(work, target, artifact.stem, harness, artifact)


def rejected(work):
    for arch, source_code, register in (
        ("x86_64", "callq f\naddq $8,%rsp\nretq", "xmm0_hi"),
        ("aarch64", "stp x29,x30,[sp,#-16]!\nbl f\nldp x29,x30,[sp],#16\nret", "v0_hi"),
    ):
        source = work / f"invalid-{arch}.s"
        prefix = "subq $8,%rsp\n" if arch == "x86_64" else ""
        source.write_text(f".text\n.globl bad\nbad:\n{prefix}{source_code}\n")
        result = subprocess.run((TOOL, source, "--from", arch, "--signature", "bad=i32x4(i32x4)",
                                 "--extern", "f=f64()", "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or f"undefined register {register}" not in result.stderr:
            raise AssertionError((arch, result.returncode, result.stderr))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-native-vector-abi-") as temp:
        work = Path(temp)
        for arch in ("x86_64", "aarch64"):
            compiler_module(work, arch)
            lane_operations(work, arch)
        alias_checks(work)
        rejected(work)
    print("Passed 15 native vector ABI translations, original executions, and 2 rejection cases.")
