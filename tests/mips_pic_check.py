"""Exercise the small N64 global offset table on both MIPS byte orders."""

from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, executable, run
from mips_check import MIPS, TARGETS

SOURCE = r"""
typedef __UINT64_TYPE__ U;
extern U helper(U);
extern const unsigned char foreign[];
U value=0x1122334455667788;
static const U hidden[]={7,11,17};
static volatile U saved=13;
U exchange(U x){U old=value;value=x;return old;}
U lookup(U i){return hidden[i];}
U foreign_byte(U i){return foreign[i];}
U call_external(U x){return helper(x)+value;}
static __attribute__((noinline)) U inner(U x){return x+saved;}
U call_local(U x){return inner(x)^x;}
U (*address(void))(U){return helper;}
U callback(U (*fn)(U),U x){return fn(x)+saved;}
__asm__(".text\n.set push\n.set noreorder\n.set noat\n.globl tail_external\ntail_external:\n"
        "lui $1,%hi(%neg(%gp_rel(tail_external)))\ndaddu $1,$1,$25\n"
        "daddiu $1,$1,%lo(%neg(%gp_rel(tail_external)))\nld $25,%call16(helper)($1)\n"
        ".reloc .Ltail_external,R_MIPS_JALR,helper\n.Ltail_external:\n"
        "jr $25\ndaddiu $4,$4,1\n.set pop\n"
        ".set push\n.set noreorder\n.globl stack_gp\nstack_gp:\n"
        "daddiu $sp,$sp,-16\n.cpsetup $25,8,stack_gp\nld $2,%got_disp(value)($gp)\n"
        "ld $2,0($2)\n.cpreturn\njr $ra\ndaddiu $sp,$sp,16\n.set pop\n");
"""

HARNESS = """
const unsigned char foreign[]={3,5,8,13};
u64 exchange(u64),lookup(u64),foreign_byte(u64),call_external(u64),call_local(u64),tail_external(u64);
u64 (*address(void))(u64);
u64 callback(u64(*)(u64),u64);
u64 stack_gp(void);
u64 helper(u64 x){return 3*x+19;}
static u64 twice(u64 x){return 2*x;}
static int check(void){
    if (exchange(7)!=0x1122334455667788ULL || exchange(101)!=7) return 1;
    if (lookup(0)!=7 || lookup(1)!=11 || lookup(2)!=17) return 2;
    if (foreign_byte(0)!=3 || foreign_byte(3)!=13) return 3;
    if (address()!=helper || stack_gp()!=101) return 4;
    for (unsigned i=0;i<COUNT;i++){
        u64 x=vectors[i];
        if (call_external(x)!=helper(x)+101 || tail_external(x)!=helper(x+1)) return 5;
        if (call_local(x)!=((x+13)^x) || callback(twice,x)!=twice(x)+13) return 6;
    }
    return 0;
}
"""


def link_other_formats(work, assembly, arch, options):
    provider = work / "provider.c"
    provider.write_text("const unsigned char foreign[]={3,5,8,13};\n"
                        "__UINT64_TYPE__ helper(__UINT64_TYPE__ x){return 3*x+19;}\n")
    for target in ("x86_64-windows-msvc", "aarch64-windows-msvc", "arm64-apple-macosx11.0"):
        tag = f"{assembly.stem}-{target}"
        obj, ext = work / f"{tag}.o", work / f"{tag}-provider.o"
        run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", obj)
        run("clang", "--no-default-config", f"--target={target}", "-O2", "-c", provider, "-o", ext)
        if "windows" in target:
            library = work / f"{tag}.dll"
            run("lld-link", "/dll", "/noentry", "/nodefaultlib", f"/out:{library}",
                "/export:call_local", "/export:exchange", obj, ext)
            symbols = subprocess.check_output(("llvm-readobj", "--coff-exports", library), text=True)
            exports, local = ("Name: call_local", "Name: exchange"), "Name: inner"
        else:
            library = work / f"{tag}.dylib"
            run("ld64.lld", "-dylib", "-arch", "arm64", "-platform_version", "macos", "11.0", "11.0",
                "-o", library, obj, ext)
            symbols = subprocess.check_output(("llvm-nm", "-P", "--defined-only", "--extern-only", library), text=True)
            exports, local = ("_call_local T", "_exchange T"), "_inner T"
        if not all(export in symbols for export in exports) or local in symbols:
            raise AssertionError(f"{tag}: linked library changed the public interface")


def check_module(work, arch, large):
    mode = "large" if large else "small"
    source, assembly = work / "pic.c", work / f"pic-{mode}-{arch}.s"
    source.write_text(SOURCE)
    flags = ["-mxgot"] if large else []
    clang(arch, "-O2", *flags, "-S", source, "-o", assembly, mips_pic=True)
    code = assembly.read_text()
    modes = ("%got_hi", "%got_lo", "%call_hi", "%call_lo") if large else ("%got_disp",)
    for spelling in (*modes, "%got_page", "%got_ofst", "%call16", "R_MIPS_JALR", "%gp_rel"):
        if spelling not in code:
            raise AssertionError(f"Clang PIC fixture lacked {spelling}")
    callback = False
    for line, statement in enumerate(code.splitlines(), 1):
        callback |= statement.startswith("callback:")
        if callback and re.match(r"\s*jalr\s+\$25", statement):
            break
    else:
        raise AssertionError("Clang PIC fixture lacked an indirect callback")
    counts = dict(exchange=1, lookup=1, foreign_byte=1, call_external=1, inner=1, call_local=1, address=0, callback=2,
                  tail_external=1, stack_gp=0)
    options = tuple(arg for name, count in counts.items() for arg in ("--signature", f"{name}={count}"))
    options += ("--extern", "helper=1", "--extern-data", "foreign", "--indirect", f"{line}=1")
    executable(work, arch, f"original-{mode}-{arch}", HARNESS, assembly, mips_pic=True)
    for target in TARGETS:
        artifact = work / f"pic-{mode}-{arch}-to-{target}.o"
        run(TOOL, assembly, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", artifact)
        executable(work, target, artifact.stem, HARNESS, artifact, mips_pic=target in MIPS)
        shared = artifact.with_suffix(".so")
        clang(target, "-fuse-ld=lld", "-shared", "-nostdlib", "-Wl,-z,text", artifact, "-o", shared,
              mips_pic=target in MIPS)
        symbols = subprocess.check_output(("llvm-readelf", "--dyn-syms", shared), text=True)
        if not re.search(r"\bcall_local$", symbols, re.MULTILINE) or re.search(r"\binner$", symbols, re.MULTILINE):
            raise AssertionError("the shared library did not preserve local function binding")
        if target == "x86_64":
            runner = shared.with_suffix(".c")
            runner.write_text("typedef __UINT64_TYPE__ u64;\n"
                              "static const u64 vectors[]={0,1,~0ULL,0x123456789abcdef0ULL};\n"
                              "#define COUNT (sizeof(vectors)/sizeof(*vectors))\n"
                              + HARNESS + "int main(void){return check();}\n")
            dynamic = shared.with_suffix(".dynamic")
            clang(target, "-fuse-ld=lld", "-O2", runner, shared, "-o", dynamic)
            run(dynamic)
    link_other_formats(work, assembly, arch, options)
    no_high = "no matching high part"
    mismatches = [("R_MIPS_JALR, helper", "R_MIPS_JALR, inner", no_high),
                  ("%gp_rel(exchange)", "%gp_rel(lookup)", no_high),
                  ("%got_ofst(hidden)", "%got_ofst(saved)", no_high),
                  ("daddiu\t$4, $4, 1", "move\t$25, $zero", "delay slot overwrites"),
                  (".cpsetup", "#.cpsetup", ".cpreturn requires")]
    if large:
        mismatches += [("%got_lo(value)", "%got_lo(foreign)", no_high), ("%call_lo(helper)", "%call_lo(inner)", no_high)]
    for old, new, expected in mismatches:
        if old not in code:
            raise AssertionError(f"missing negative test pattern {old}")
        bad = work / f"bad-{arch}.s"
        bad.write_text(code.replace(old, new))
        result = subprocess.run((TOOL, bad, "--from", arch, *options, "--emit", "ir"), capture_output=True, text=True)
        if result.returncode == 0 or expected not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="asmx-mips-pic-") as tmp:
        for arch in MIPS:
            for large in (False, True):
                check_module(Path(tmp), arch, large)
    print("Passed ten MIPS64 PIC functions with both GOT sizes and byte orders on nine targets.")
    print("Linked 36 Linux and 12 Windows/macOS libraries and passed 24 rejection checks.")
    print("Ran four translated shared libraries through the x86-64 dynamic loader.")
