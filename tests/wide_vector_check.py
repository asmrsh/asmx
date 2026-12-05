"""Exercise portable 256-bit vector operations and their Linux C ABI boundaries."""

from pathlib import Path
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from loong_check import TARGETS

SOURCE = """
.extern external(a:i32x8,n:u64,b:i32x8) -> i32x8
.extern observe(a:i32x8) -> void
.func packed(a:i32x8,b:i32x8) -> i32x8
    vadd.i32x8 sum, a, b
    vshuffle.i32x8 shuffled, sum, b, 15, 2, 7, 8, 1, 12, 0, 4
    vextract.i32x8 first, shuffled, 0
    vinsert.i32x8 result, shuffled, first, 6
    ret result
.func bridge(a:i32x8,b:i32x8,n:u64) -> i32x8
    call inner, packed, a, b
    call outer, external, inner, n, a
    call_void observe, outer
    vxor.i32x8 output, outer, b
    ret output
.func repeated(a:i32x8,b:i32x8,n:u64) -> i32x8
    vsplat.i32x8 init, 0
    mov i, 0
    vadd.i32x8 value, init, a
loop:
    call next, external, value, i, b
    vadd.i32x8 value, next, init
    add i, i, 1
    ult again, i, n
    br again, loop
    ret value
.func nine(a:i32x8,b:i32x8,c:i32x8,d:i32x8,e:i32x8,f:i32x8,g:i32x8,h:i32x8,i:i32x8,n:u64) -> i32x8
    vsplat.i32x8 amount, n
    vxor.i32x8 x, a, h
    vadd.i32x8 y, i, amount
    vsub.i32x8 z, x, y
    ret z
.func floats(a:f64x4,b:f64x4) -> f64x4
    vmul.f64x4 result, a, b
    ret result
.func memory_copy(out:u64,input:u64) -> void
    vload.i8x32 value, input, 1
    vstore.i8x32 out, 3, value
    ret
.func zero(a:i16x16) -> i16x16
    vshl.i16x16 shifted, a, 16
    ret shifted
"""

HARNESS = """
typedef unsigned W __attribute__((vector_size(32)));
typedef double D __attribute__((vector_size(32)));
typedef unsigned short H __attribute__((vector_size(32)));
W packed(W,W), bridge(W,W,u64), repeated(W,W,u64);
W nine(W,W,W,W,W,W,W,W,W,u64);
D floats(D,D);
H zero(H);
void memory_copy(unsigned char *,const unsigned char *);
static volatile unsigned seen;
void observe(W a) { seen=a[6]; }
W external(W a,u64 n,W b) {
    return (a^b)+(W){n,n+1,n+2,n+3,n+4,n+5,n+6,n+7};
}
static int equal(W a,W b) {
    for (unsigned k=0;k<8;k++) if (a[k]!=b[k]) return 0;
    return 1;
}
static int check(void) {
    for (unsigned i=0;i<COUNT;i++) {
        W a={(unsigned)vectors[i],3,5,7,11,13,17,19}, b={23,29,31,37,41,43,47,53};
        W s=a+b, expected={b[7],s[2],s[7],b[0],s[1],b[4],b[7],s[4]};
        if (!equal(packed(a,b),expected)) return 1;
        W t=external(expected,9,a);
        if (!equal(bridge(a,b,9),t^b) || seen!=t[6]) return 2;
        W value=a;
        for (unsigned j=0;j<11;j++) value=external(value,j,b);
        if (!equal(repeated(a,b,11),value)) return 3;
        if (!equal(nine(a,a,a,a,a,a,a,b,s,13),(a^b)-s-(W){13,13,13,13,13,13,13,13})) return 4;
    }
    D a={1.5,-2.0,3.25,2.0}, b={2.0,-2.5,4.0,0.25}, c=floats(a,b);
    for (unsigned i=0;i<4;i++) if (c[i]!=a[i]*b[i]) return 5;
    unsigned char input[40], out[40]={0};
    for (unsigned i=0;i<40;i++) input[i]=(unsigned char)(23+7*i);
    memory_copy(out,input);
    for (unsigned i=0;i<40;i++) if (out[i]!=(i>=3 && i<35?input[i-2]:0)) return 6;
    H z=zero((H){1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,0xffff});
    for (unsigned i=0;i<16;i++) if (z[i]) return 7;
    return 0;
}
"""


def check_portable(work):
    source = work / "wide.pa"
    source.write_text(SOURCE)
    for target in TARGETS:
        artifact = work / f"portable-wide-{target}.o"
        run(TOOL, source, "--target", target, "--emit", "obj", "-o", artifact)
        flags = {"s390x": ("-march=z13",), "x86_64": ("-march=haswell",)}.get(target, ())
        runner = ("qemu-x86_64", "-cpu", "max") if target == "x86_64" else None
        executable(work, target, artifact.stem, HARNESS, artifact, *flags, runner=runner)
    bad = subprocess.run((TOOL, source, "--target", "x86_64", "--march", "x86-64", "--emit", "ir"),
                         text=True, capture_output=True)
    if bad.returncode == 0 or "require an AVX-capable CPU" not in bad.stderr:
        raise AssertionError(bad.stderr)


def check_loongarch(work):
    source, asm = work / "wide.c", work / "wide-la64.s"
    source.write_text("""
typedef unsigned W __attribute__((vector_size(32)));
typedef unsigned S __attribute__((vector_size(16)));
typedef double D __attribute__((vector_size(32)));
W native_add(W a,unsigned long n,W b) {return a+b+(W){n,n,n,n,n,n,n,n};}
unsigned long native_extract(W a) {return a[7];}
D native_fp(D a,D b) {return a*b;}
S native_small(W a) {return __builtin_shufflevector(a,a,1,3,7,4);}
""")
    clang("loongarch64", "-march=la664", "-fno-stack-protector", "-O2", "-S", source, "-o", asm)
    body = asm.read_text()
    # These routines pass the existing argument copies and result buffer through to the callee.
    asm.write_text("""
.text
.globl native_local
native_local:
    b native_add
.globl native_external
native_external:
    addi.d $sp,$sp,-16
    st.d $ra,$sp,8
    bl target_external
    ld.d $ra,$sp,8
    addi.d $sp,$sp,16
    ret
.globl native_external_tail
native_external_tail:
    b target_external
""" + body)
    options = [flag for name in ("native_add", "native_local", "native_external", "native_external_tail")
               for flag in ("--signature", f"{name}=i32x8(i32x8,u64,i32x8)")]
    options += ["--signature", "native_extract=u64(i32x8)", "--signature", "native_fp=f64x4(f64x4,f64x4)",
                "--signature", "native_small=i32x4(i32x8)", "--extern", "target_external=i32x8(i32x8,u64,i32x8)"]
    harness = """
typedef unsigned W __attribute__((vector_size(32)));
typedef unsigned S __attribute__((vector_size(16)));
typedef double D __attribute__((vector_size(32)));
W native_add(W,u64,W), native_local(W,u64,W), native_external(W,u64,W), native_external_tail(W,u64,W);
u64 native_extract(W);
D native_fp(D,D);
S native_small(W);
W target_external(W a,u64 n,W b) {
    return (a-b)^(W){n,n+1,n+2,n+3,n+4,n+5,n+6,n+7};
}
static int equal(W a,W b) {
    for (unsigned i=0;i<8;i++) if (a[i]!=b[i]) return 0;
    return 1;
}
static int check(void) {
    for (unsigned i=0;i<COUNT;i++) {
        W a={(unsigned)vectors[i],3,5,7,11,13,17,(unsigned)(0x80000000ULL+i)}, b={23,29,31,37,41,43,47,53};
        W expected=a+b+(W){9,9,9,9,9,9,9,9};
        if (!equal(native_add(a,9,b),expected) || !equal(native_local(a,9,b),expected)) return 1;
        W ext=target_external(a,13,b);
        if (!equal(native_external(a,13,b),ext) || !equal(native_external_tail(a,13,b),ext)) return 2;
        if (native_extract(a)!=a[7]) return 3;
        S sm=native_small(a);
        if (sm[0]!=a[1] || sm[1]!=a[3] || sm[2]!=a[7] || sm[3]!=a[4]) return 4;
    }
    D p={1.5,-2.0,3.25,2.0}, q={2.0,-2.5,4.0,0.25}, r=native_fp(p,q);
    for (unsigned i=0;i<4;i++) if (r[i]!=p[i]*q[i]) return 5;
    return 0;
}
"""
    executable(work, "loongarch64", "original-native-wide", harness, asm, "-march=la664")
    for target in TARGETS:
        artifact = work / f"native-wide-{target}.o"
        run(TOOL, asm, "--from", "loongarch64", "--source-march", "la664", *options,
            "--target", target, "--emit", "obj", "-o", artifact)
        flags = {"s390x": ("-march=z13",), "x86_64": ("-march=haswell",)}.get(target, ())
        runner = ("qemu-x86_64", "-cpu", "max") if target == "x86_64" else None
        executable(work, target, artifact.stem, harness, artifact, *flags, runner=runner)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-wide-") as temporary:
        work = Path(temporary)
        check_portable(work)
        check_loongarch(work)
    print("Passed seven portable and seven native LoongArch64 256-bit vector functions on seven targets and an AVX ABI rejection.")
