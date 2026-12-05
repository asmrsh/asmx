"""Compare linked MIPS O32 position-independent code with its translation."""

from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from mips_o32_check import ARCHES, DESTINATIONS


SOURCE = r"""
typedef __UINT32_TYPE__ U;
extern const unsigned char foreign[];
extern U helper(U);
static volatile U saved = 0xfa013579U;
static const U table[] = { 7, 11, 17 };
U exchange(U val) { U old = saved; saved = val; return old; }
U lookup(U i) { return table[i]; }
U outside(U i) { return helper(i + foreign[i & 3]) ^ saved; }
static __attribute__((noinline)) U inner(U x) { return x + saved; }
U local_call(U x) { return inner(x) ^ x; }
U (*address(void))(U) { return helper; }
U callback(U (*fn)(U), U x) { return fn(x) + saved; }
__asm__(".text\n.set push\n.set noreorder\n.globl read_cpload\n.type read_cpload,@function\nread_cpload:\n"
        ".cpload $25\nlw $2,%got(saved)($gp)\njr $ra\nlw $2,%lo(saved)($2)\n"
        ".size read_cpload,.-read_cpload\n.set pop\n");
"""

HARNESS = """
typedef __UINT32_TYPE__ U;
const unsigned char foreign[]={3,5,8,13};
U exchange(U),lookup(U),outside(U),local_call(U),read_cpload(void),callback(U (*)(U),U);
U (*address(void))(U);
U helper(U x){return 3*x+19;}
static U twice(U x){return 2*x;}
static int check(void){
    if (read_cpload()!=0xfa013579U || exchange(101)!=0xfa013579U || read_cpload()!=101) return 1;
    if (lookup(0)!=7 || lookup(1)!=11 || lookup(2)!=17) return 2;
    if (address()!=helper) return 3;
    for (unsigned i=0;i<COUNT;i++){
        U x=(U)vectors[i];
        if (outside(x)!=(helper(x+foreign[x&3])^101)) return 4;
        if (callback(twice,x)!=twice(x)+101 || local_call(x)!=((x+101)^x)) return 5;
    }
    return 0;
}
"""


def translated_execution(work, arch, assembly, options):
    for target in DESTINATIONS:
        artifact = work / f"{assembly.stem}-to-{target}.o"
        run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        runner = ("qemu-arm", "-cpu", "cortex-a15") if target in {"armv7", "thumbv7"} else None
        executable(work, "armv7" if target == "thumbv7" else target, artifact.stem,
                   HARNESS, artifact, runner=runner, mips_pic=target in (*ARCHES, "mips64", "mips64el"))
        if target in (*ARCHES, "x86_64"):
            shared = artifact.with_suffix(".so")
            clang(target, "-fuse-ld=lld", "-shared", "-nostdlib", "-Wl,-z,text", artifact, "-o", shared,
                  mips_pic=target in ARCHES)
            symbols = subprocess.check_output(("llvm-readelf", "--dyn-syms", shared), text=True)
            if not re.search(r"\blocal_call$", symbols, re.MULTILINE) or re.search(r"\binner$", symbols, re.MULTILINE):
                raise ValueError(f"{shared.stem}: library changed function visibility")
            if target == "x86_64":
                runner_c = shared.with_suffix(".c")
                runner_c.write_text("#define COUNT 4\nstatic const __UINT64_TYPE__ vectors[]={0,1,0xffffffffffffffffULL,99};\n"
                                    + HARNESS + "int main(void){return check();}\n")
                dynamic = shared.with_suffix(".dynamic")
                clang(target, "-fuse-ld=lld", "-O2", runner_c, shared, "-o", dynamic)
                run(dynamic)


def check_module(work, arch, opt, large):
    mode = f"{arch}-{opt}-{'large' if large else 'small'}"
    source = work / f"{mode}.c"
    assembly = source.with_suffix(".s")
    source.write_text(SOURCE)
    clang(arch, f"-{opt}", *(("-mxgot",) if large else ()), "-S", source, "-o", assembly, mips_pic=True)
    code = assembly.read_text()
    callback = code.split("\ncallback:", 1)[1].split("\n\t.end", 1)[0]
    [line] = [i for i, statement in enumerate(callback.splitlines(), code.split("\ncallback:", 1)[0].count("\n") + 2)
              if re.match(r"\s*jalr\s", statement)]
    contracts = ("exchange=1", "lookup=1", "outside=1", "local_call=1", "inner=1", "address=ptr()",
                 "callback=u32(ptr,u32)", "read_cpload=0")
    options = tuple(arg for contract in contracts for arg in ("--signature", contract))
    options += ("--extern", "helper=1", "--extern-data", "foreign", "--indirect", f"{line}=1")
    executable(work, arch, f"{mode}-original", HARNESS, assembly, mips_pic=True)
    translated_execution(work, arch, assembly, options)
    if not large and opt == "O2":
        wrong_gp = re.sub(r"(?m)^(\s*lui\s+\$\d+, %hi\(_gp_disp\))$", r"\tnop\n\1", code, count=1)
        touches_home = re.sub(r"(\ninner:.*?%lo\(_gp_disp\)\n)", r"\1\tsw $4,0($sp)\n", code, count=1, flags=re.S)
        for kind, modified, expected in (
            ("bad-gp", wrong_gp, b"_gp_disp requires an adjacent HI16/LO16 pair"),
            ("home-area", touches_home, b"outgoing stack arguments exceed the private frame"),
        ):
            invalid = work / f"{mode}-{kind}.s"
            invalid.write_text(modified)
            result = subprocess.run([TOOL, invalid, "--from", arch, *options[:-1], f"{line + 1}=1", "--emit", "ir"],
                                    capture_output=True)
            if result.returncode != 1 or expected not in result.stderr:
                raise ValueError(f"{invalid.stem}: expected rejection for {expected!r}: {result.stderr!r}")


if __name__ == "__main__":
    with TemporaryDirectory(prefix="asmx-o32-pic-check-") as temp:
        for arch in ARCHES:
            for opt in ("O0", "O2"):
                for large in (False, True):
                    check_module(Path(temp), arch, opt, large)
        print(f"Passed both O32 byte orders, regular and large GOTs, at -O0 and -O2 on {len(DESTINATIONS)} targets.")
        print("Linked PIC objects into O32 and x86-64 shared libraries and ran the x86-64 libraries.")
