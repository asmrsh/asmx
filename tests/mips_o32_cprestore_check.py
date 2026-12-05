"""Verify O32 PIC assembler-generated GP spills, delays and restores."""

from pathlib import Path
import re
import subprocess
from tempfile import TemporaryDirectory

from check import TOOL, clang, executable, run
from mips_o32_check import ARCHES, DESTINATIONS


HARNESS = r"""
typedef __UINT32_TYPE__ U;
U probe(U);
_Alignas(4) unsigned char seed[4] = {0, BIG ? 0x34 : 0x56, 0x12, BIG ? 0x56 : 0x34};
#if defined(__mips__) && _MIPS_SIM == 1
__asm__(".text\n.set push\n.set noreorder\n.globl helper\n.type helper,@function\n"
        "helper:\naddu $2,$4,$4\njr $ra\nmove $gp,$zero\n.size helper,.-helper\n.set pop\n");
#else
U helper(U x){return 2*x;}
#endif
static int check(void){
    U value = BIG ? 0x00341256u : 0x34125600u;
    for(U i=0;i<COUNT;i++){
        U x=(U)vectors[i];
        if(probe(x)!=2*x+value+DELTA) return 1;
    }
    return 0;
}
"""


def assembly_text(kind):
    allocate = "addiu $sp,$sp,-24"
    release = "jr $ra\naddiu $sp,$sp,24"
    offset = 16
    call = {
        "named": "jal helper\naddiu $2,$2,4",
        "reorder": ".set reorder\njal helper\naddiu $2,$2,4\n.set noreorder",
        "register": "lw $25,%call16(helper)($gp)\njal $25\naddiu $2,$2,4",
        "two-registers": ("lw $25,%call16(helper)($gp)\n.reloc .Lcall,R_MIPS_JALR,helper\n.Lcall:\n"
                          "jal $ra,$25\naddiu $2,$2,4"),
        "explicit": "lw $25,%call16(helper)($gp)\njalr $25\naddiu $4,$4,2\nlw $gp,16($sp)",
        "large": "jal helper\naddiu $2,$2,4",
    }[kind]
    if kind == "large":
        allocate = "addiu $sp,$sp,-16384\naddiu $sp,$sp,-16408"
        release = "addiu $sp,$sp,16384\njr $ra\naddiu $sp,$sp,16408"
        offset = 32768
    return f"""
.abicalls
.text
.set noreorder
.globl probe
.type probe,@function
.ent probe
probe:
.cpload $25
{allocate}
sw $ra,20($sp)
.cprestore {offset}
{call}
lw $8,%got(seed)($gp)
lw $8,0($8)
addu $2,$2,$8
lw $ra,20($sp)
{release}
.end probe
.size probe,.-probe
"""


def arguments(arch, assembly):
    options = ["--from", arch, "--signature", "probe=1", "--extern", "helper=1", "--extern-data", "seed"]
    for line, text in enumerate(assembly.read_text().splitlines(), 1):
        if re.match(r"jalr?\s+\$", text) and not text.startswith("jal $ra,"):
            options += ["--indirect", f"{line}=1"]
    return options


def verify_assembler(work, arch, assembly, kind):
    artifact = work / f"{assembly.stem}-native.o"
    clang(arch, "-c", assembly, "-o", artifact, mips_pic=True)
    dump = subprocess.check_output(("llvm-objdump", "-d", "--no-show-raw-insn", "--no-print-imm-hex", artifact), text=True)
    instructions = re.findall(r"(?m)^\s*[0-9a-f]+:\s+([^\n]+)", dump)
    [call] = [i for i, inst in enumerate(instructions) if inst.startswith("jalr")]
    expected_slot = "addiu" if kind == "explicit" else "nop"
    if not instructions[call + 1].startswith(expected_slot):
        raise ValueError(f"{arch} {kind}: assembler delay slot changed")
    if kind not in {"explicit", "large"} and not re.match(r"lw\s+\$gp, 16\(\$sp\)", instructions[call + 2]):
        raise ValueError(f"{arch} {kind}: assembler omitted the GP reload")
    return artifact


def verify_case(work, arch, kind):
    assembly = work / f"{arch}-{kind}.s"
    assembly.write_text(assembly_text(kind))
    options = arguments(arch, assembly)
    body = f"#define BIG {int(arch == 'mips')}\n#define DELTA 4\n" + HARNESS
    original = verify_assembler(work, arch, assembly, kind)
    executable(work, arch, assembly.stem + "-original", body, original, mips_pic=True)
    for target in DESTINATIONS:
        obj = work / f"{assembly.stem}-{target}.o"
        run(TOOL, assembly, *options, "--target", target, "--emit", "obj", "-o", obj)
        executable(work, "armv7" if target == "thumbv7" else target, obj.stem, body, obj,
                   runner=("qemu-arm", "-cpu", "cortex-a15") if target in {"armv7", "thumbv7"} else None,
                   mips_pic=target in (*ARCHES, "mips64", "mips64el"))


def tls_macro(work, arch):
    assembly = work / f"{arch}-tls-jal.s"
    assembly.write_text("""
.abicalls
.text
.set noreorder
.globl counter_value
.type counter_value,@function
.ent counter_value
counter_value:
    .cpload $25
    addiu $sp,$sp,-24
    sw $ra,20($sp)
    .cprestore 16
    addiu $4,$gp,%tlsgd(counter)
    jal __tls_get_addr
    lw $2,0($2)
    lw $ra,20($sp)
    jr $ra
    addiu $sp,$sp,24
.end counter_value
.size counter_value,.-counter_value
.section .tdata,"awT",@progbits
.p2align 2
.type counter,@tls_object
counter:
    .word 12345
.size counter,4
""")
    obj = assembly.with_suffix(".o")
    run(TOOL, assembly, "--from", arch, "--signature", "counter_value=0", "--target", "x86_64",
        "--emit", "obj", "-o", obj)
    harness = assembly.with_suffix(".c")
    harness.write_text("unsigned counter_value(void); int main(void){return counter_value()!=12345;}\n")
    executable_path = work / assembly.stem
    clang("x86_64", "-fuse-ld=lld", harness, obj, "-o", executable_path)
    run(executable_path)


def reject_invalid(work, arch):
    for kind, old, new, diagnostic in (
        ("named", ".cprestore 16", ".cprestore 17", b"aligned stack offset"),
        ("named", ".cprestore 16", ".cprestore 16\nsw $4,16($sp)", b"no matching high part"),
        ("named", ".cprestore 16", ".cprestore 16\n.frame $sp,24,$ra", b".cprestore"),
        ("explicit", "lw $gp,16($sp)", "nop", b"no matching high part"),
    ):
        assembly = work / f"{arch}-invalid.s"
        assembly.write_text(assembly_text(kind).replace(old, new))
        result = subprocess.run([TOOL, assembly, *arguments(arch, assembly), "--emit", "ir"], capture_output=True)
        if result.returncode != 1 or diagnostic not in result.stderr:
            raise ValueError(f"{arch} {kind}: expected {diagnostic!r}, got {result.stderr!r}")


if __name__ == "__main__":
    with TemporaryDirectory(prefix="asmx-o32-cprestore-check-") as directory:
        work = Path(directory)
        for arch in ARCHES:
            for kind in ("named", "reorder", "register", "two-registers", "explicit", "large"):
                verify_case(work, arch, kind)
            reject_invalid(work, arch)
            tls_macro(work, arch)
    print(f"Passed six O32 PIC GP save/restore forms in both byte orders on {len(DESTINATIONS)} Linux targets.")
