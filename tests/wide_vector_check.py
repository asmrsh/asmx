"""Exercise portable 256-bit vector operations and their Linux C ABI boundaries."""

from pathlib import Path
import re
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


def check_callbacks(work):
    asm = work / "wide-callbacks.s"
    asm.write_text("""
.text
.globl wide_call
wide_call:
    addi.d $sp,$sp,-16
    st.d $ra,$sp,8
    st.d $s0,$sp,0
    move $s0,$a0
    move $t0,$a1
    move $a1,$a2
    move $a2,$a3
    move $a3,$a4
    jirl $ra,$t0,0
    xvld $xr0,$s0,0
    xvldi $xr1,2049
    xvadd.w $xr0,$xr0,$xr1
    xvst $xr0,$s0,0
    ld.d $s0,$sp,0
    ld.d $ra,$sp,8
    addi.d $sp,$sp,16
    ret
.globl wide_tail
wide_tail:
    move $t0,$a1
    move $a1,$a2
    move $a2,$a3
    move $a3,$a4
    jr $t0
.globl wide_registers
wide_registers:
    addi.d $sp,$sp,-16
    st.d $ra,$sp,0
    move $t0,$a0
    move $a0,$a1
    move $a1,$a2
    move $a2,$a3
    move $a3,$a4
    move $a4,$a5
    move $a5,$a6
    move $a6,$a7
    ld.d $a7,$sp,16
    jirl $ra,$t0,0
    ld.d $ra,$sp,0
    addi.d $sp,$sp,16
    ret
.globl wide_stack
wide_stack:
    addi.d $sp,$sp,-16
    st.d $ra,$sp,8
    move $t0,$a0
    move $a0,$a1
    move $a1,$a2
    move $a2,$a3
    move $a3,$a4
    move $a4,$a5
    move $a5,$a6
    move $a6,$a7
    ld.d $a7,$sp,16
    ld.d $t1,$sp,24
    st.d $t1,$sp,0
    jirl $ra,$t0,0
    ld.d $ra,$sp,8
    addi.d $sp,$sp,16
    ret
""")
    calls = [index for index, line in enumerate(asm.read_text().splitlines(), 1)
             if line.strip() in {"jirl $ra,$t0,0", "jr $t0"}]
    wide = "i32x8(i32x8,u64,i32x8)"
    reg = "f64(" + ",".join(["u64"] * 7 + ["i32x8", "f64"]) + ")"
    stack = "u64(" + ",".join(["u64"] * 8 + ["i32x8"]) + ")"
    signatures = [("wide_call", wide), ("wide_tail", wide), ("wide_registers", reg), ("wide_stack", stack)]
    options = [flag for name, ty in signatures for flag in ("--signature", f"{name}={ty.replace('(', '(u64,', 1)}")]
    options += [flag for line, ty in zip(calls, (wide, wide, reg, stack), strict=True)
                for flag in ("--indirect", f"{line}={ty}")]
    harness = """
typedef unsigned W __attribute__((vector_size(32)));
typedef W (*Callback)(W,u64,W);
typedef double (*RegisterCallback)(u64,u64,u64,u64,u64,u64,u64,W,double);
typedef u64 (*StackCallback)(u64,u64,u64,u64,u64,u64,u64,u64,W);
W wide_call(Callback,W,u64,W), wide_tail(Callback,W,u64,W);
double wide_registers(RegisterCallback,u64,u64,u64,u64,u64,u64,u64,W,double);
u64 wide_stack(StackCallback,u64,u64,u64,u64,u64,u64,u64,u64,W);
static W vector_cb(W a,u64 n,W b) {
    return (a^b)+(W){n,n+1,n+2,n+3,n+4,n+5,n+6,n+7};
}
static double float_cb(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,W v,double x) {
    return a+2*b+3*c+4*d+5*e+6*f+7*g+v[6]+x;
}
static u64 stack_cb(u64 a,u64 b,u64 c,u64 d,u64 e,u64 f,u64 g,u64 h,W v) {
    return a+2*b+3*c+4*d+5*e+6*f+7*g+8*h+v[7];
}
static int check(void) {
    for (unsigned i=0;i<COUNT;i++) {
        W a={(unsigned)vectors[i],3,5,7,11,13,17+i,19+i}, b={23,29,31,37,41,43,47,53};
        W expected=vector_cb(a,9,b), called=wide_call(vector_cb,a,9,b), tailed=wide_tail(vector_cb,a,9,b);
        for (unsigned j=0;j<8;j++) if (called[j]!=expected[j]+1 || tailed[j]!=expected[j]) return 1;
        if (wide_registers(float_cb,1,2,3,4,5,6,7,a,0.625)!=140.625+a[6]) return 2;
        if (wide_stack(stack_cb,1,2,3,4,5,6,7,8,a)!=204+a[7]) return 3;
    }
    return 0;
}
"""
    executable(work, "loongarch64", "original-wide-callbacks", harness, asm, "-march=la664")
    for target in TARGETS:
        artifact = work / f"wide-callbacks-{target}.o"
        run(TOOL, asm, "--from", "loongarch64", "--source-march", "la664", *options,
            "--target", target, "--emit", "obj", "-o", artifact)
        flags = {"s390x": ("-march=z13",), "x86_64": ("-march=haswell",)}.get(target, ())
        runner = ("qemu-x86_64", "-cpu", "max") if target == "x86_64" else None
        executable(work, target, artifact.stem, harness, artifact, *flags, runner=runner)


def check_compiler_frame(work):
    source, asm = work / "wide-frame.c", work / "wide-frame.s"
    source.write_text("""
typedef unsigned W __attribute__((vector_size(32)));
typedef __UINT64_TYPE__ U;
typedef W (*CB)(W,U,W);
W compiler_callback(CB fn,W a,U n,W b) {
    W result=fn(a+(W){1,2,3,4,5,6,7,8},n,b);
    return result^(W){11,22,33,44,55,66,77,88};
}
W compiler_external(W a,U n,W b) {
    extern W target_external(W,U,W);
    W result=target_external(a,n,b);
    result[7]+=n+1;
    return result;
}
U compiler_local(CB fn,W a,U n,W b) {
    W result=fn(a,n,b);
    return (U)result[7]+result[0];
}
""")
    clang("loongarch64", "-march=la664", "-fno-stack-protector", "-O2", "-S", source, "-o", asm)
    generated = asm.read_text()
    assert "bstrins.d\t$sp, $zero, 4, 0" in generated
    asm.write_text("""
.text
.globl compiler_shifted
compiler_shifted:
    addi.d $sp,$sp,-16
    st.d $ra,$sp,8
    bl compiler_callback
    ld.d $ra,$sp,8
    addi.d $sp,$sp,16
    ret
""" + generated)
    calls = [index for index, line in enumerate(asm.read_text().splitlines(), 1)
             if line.lstrip().startswith("jirl") and "$a4" in line]
    assert len(calls) == 2
    options = ["--signature", "compiler_callback=i32x8(u64,i32x8,u64,i32x8)",
               "--signature", "compiler_shifted=i32x8(u64,i32x8,u64,i32x8)",
               "--signature", "compiler_external=i32x8(i32x8,u64,i32x8)",
               "--signature", "compiler_local=u64(u64,i32x8,u64,i32x8)",
               "--extern", "target_external=i32x8(i32x8,u64,i32x8)"]
    options += [arg for index in calls for arg in ("--indirect", f"{index}=i32x8(i32x8,u64,i32x8)")]
    harness = """
typedef unsigned W __attribute__((vector_size(32)));
typedef W (*CB)(W,u64,W);
W compiler_callback(CB,W,u64,W), compiler_shifted(CB,W,u64,W), compiler_external(W,u64,W);
u64 compiler_local(CB,W,u64,W);
W target_external(W a,u64 n,W b) {return (a^b)+(W){n,n+1,n+2,n+3,n+4,n+5,n+6,n+7};}
static int check(void) {
    for (unsigned i=0;i<COUNT;i++) {
        W a={(unsigned)vectors[i],3,5,7,11,13,17+i,19+i}, b={23,29,31,37,41,43,47,53};
        W expected=target_external(a+(W){1,2,3,4,5,6,7,8},9,b)^(W){11,22,33,44,55,66,77,88};
        W plain=compiler_callback(target_external,a,9,b), shifted=compiler_shifted(target_external,a,9,b);
        W ext=compiler_external(a,11,b), ext_expected=target_external(a,11,b);
        ext_expected[7]+=12;
        W local=target_external(a,13,b);
        for (unsigned j=0;j<8;j++) {
            if (plain[j]!=expected[j] || shifted[j]!=expected[j]) return 1;
            if (ext[j]!=ext_expected[j]) return 2;
        }
        if (compiler_local(target_external,a,13,b)!=(u64)local[7]+local[0]) return 3;
    }
    return 0;
}
"""
    executable(work, "loongarch64", "original-wide-frame", harness, asm, "-march=la664")
    for target in TARGETS:
        artifact = work / f"wide-frame-{target}.o"
        translation = (TOOL, asm, "--from", "loongarch64", "--source-march", "la664", *options, "--target", target)
        run(*translation, "--emit", "obj", "-o", artifact)
        flags = {"s390x": ("-march=z13",), "x86_64": ("-march=haswell",)}.get(target, ())
        runner = ("qemu-x86_64", "-cpu", "max") if target == "x86_64" else None
        executable(work, target, artifact.stem, harness, artifact, *flags, runner=runner)
        if target == "x86_64":
            # The target assembler must also accept the emitted literal-pool labels.
            assembly = artifact.with_suffix(".s")
            run(*translation, "--emit", "asm", "-o", assembly)
            executable(work, target, artifact.stem + "-from-assembly", harness, assembly, *flags, runner=runner)
    original = asm.read_text()
    broken, count = re.subn(r"(?m)^\s*xvst\s+\$xr\d+,\s*\$sp,\s*32[^\n]*$", "    nop", original, count=1)
    assert count == 1
    asm.write_text(broken)
    result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--source-march", "la664", *options, "--emit", "ir"),
                            capture_output=True, text=True)
    if result.returncode == 0 or "uninitialized LoongArch vector input" not in result.stderr:
        raise AssertionError(result.stderr)


def rejected_frame(work):
    asm = work / "misplaced-frame.s"
    asm.write_text("""
.text
.globl f
f:
    addi.d $sp,$sp,-64
    st.d $fp,$sp,56
    st.d $a0,$sp,16
    addi.d $fp,$sp,64
    bstrins.d $sp,$zero,4,0
    ld.d $a0,$sp,16
    addi.d $sp,$fp,-64
    ld.d $fp,$sp,56
    addi.d $sp,$sp,64
    ret
""")
    result = subprocess.run((TOOL, asm, "--from", "loongarch64", "--args", "1", "--emit", "ir"),
                            capture_output=True, text=True)
    if result.returncode == 0 or "stack realignment changes the identity of a stack slot" not in result.stderr:
        raise AssertionError(result.stderr)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-wide-") as temporary:
        work = Path(temporary)
        check_portable(work)
        check_loongarch(work)
        check_callbacks(work)
        check_compiler_frame(work)
        rejected_frame(work)
    print("Passed seven portable and seven native LoongArch64 256-bit vector functions on seven targets and an AVX ABI rejection.")
    print("Passed four LoongArch64 256-bit vector callback and tail-call cases on seven targets.")
    print("Passed four LoongArch64 aligned-frame cases on seven targets and two frame rejection checks.")
