"""Verify ARM ELF32 TLS descriptors and instruction relocations."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from i386_tls_check import LATE_HARNESS, OPTIONS, SOURCE

ARCHES = ("armv7", "thumbv7")
ARM_FLAGS = {"armv7": "-marm", "thumbv7": "-mthumb"}

# The branch-over-pool layout follows the GNU ld-arm tls-gdesc-neg test.
DESCRIPTOR = """
.syntax unified
.eabi_attribute 28, 1
.text
{mode}
.globl probe
.type probe,%function
{entry}
probe:
    push {{r4,lr}}
    ldr r0,.Ldesc
    b .Lpc
.p2align 2
.Ldesc: .word word(tlsdesc) + (. - .Lpc + {mode_bit})
.Lpc:
{resolve}
    mrc p15,#0,r4,c13,c0,#3
    ldr r0,[r4,r0]
    pop {{r4,pc}}
.size probe, .-probe
.section .tdata,"awT",%progbits
.p2align 2
word:
    .long 91
other:
    .long 11
.section .note.GNU-stack,"",%progbits
"""

SHORT = """
.syntax unified
.text
.arm
.globl le12
.type le12,%function
le12:
    mrc p15,#0,r1,c13,c0,#3
.Lupdate:
    strb r0,[r1]
.Lle:
    ldr r0,[r1,#4]
    bx lr
    .reloc .Lupdate, R_ARM_TLS_LE12, word
    .reloc .Lle, R_ARM_TLS_LE12, word
.size le12, .-le12

.globl ldo12
.type ldo12,%function
ldo12:
    push {r4,lr}
    ldr r0,.Lmodule
.Lpc0:
    add r0,pc,r0
    bl __tls_get_addr
.Lldo:
    ldr r0,[r0,#4]
    pop {r4,pc}
    .reloc .Lldo, R_ARM_TLS_LDO12, word
.Lmodule:
    .word word(tlsldm) + (. - .Lpc0 - 8)
.size ldo12, .-ldo12

.globl ie12
.type ie12,%function
ie12:
    ldr r2,.Lgot
.Lpc1:
    add r2,pc,r2
.Lie:
    ldr r1,[r2]
    mrc p15,#0,r2,c13,c0,#3
    ldr r0,[r2,r1]
    bx lr
    .reloc .Lie, R_ARM_TLS_IE12GP, word
.Lgot:
    .word _GLOBAL_OFFSET_TABLE_-(.Lpc1+8)
.size ie12, .-ie12

.section .tdata,"awT",%progbits
.p2align 2
word:
    .long 7, 41
.section .note.GNU-stack,"",%progbits
"""


def translate(source, arch, target, output, options):
    run(TOOL, source, "--from", arch, *options, "--target", target, "--emit", "obj", "-o", output)


def require_relocations(artifact, names):
    entries = subprocess.check_output(("llvm-readelf", "-Wr", artifact), text=True)
    for name in names:
        if not re.search(rf"\b{name}\b", entries):
            raise AssertionError(f"{artifact.name} lacks {name}:\n{entries}")


def reject(source, arch, text, options, expected):
    source.write_text(text)
    result = subprocess.run((TOOL, source, "--from", arch, *options, "--emit", "ir"),
                            capture_output=True, text=True)
    if result.returncode == 0 or expected not in result.stderr:
        raise AssertionError(result.stderr)


def handwritten(work, linux):
    core, harness = work / "tls.s", work / "probe.c"
    harness.write_text("unsigned long probe(void);\nint main(void){return probe()!=91;}\n")
    options = ("--signature", "probe=0")
    for arch in ARCHES:
        thumb = arch == "thumbv7"
        add, load = ("add r0,pc", "ldr.n") if thumb else ("add r0,pc,r0", "ldr")
        inline = f".tlsdescseq word\n    {add}\n.tlsdescseq word\n    {load} r1,[r0,#4]\n.tlsdescseq word\n    blx r1"
        for style, resolve in (("call", "bl word(tlscall)"), ("inline", inline)):
            text = DESCRIPTOR.format(mode=".thumb" if thumb else ".arm", entry=".thumb_func" if thumb else "",
                                     mode_bit=int(thumb), resolve=resolve)
            name = f"{arch}-{style}"
            core.write_text(text)
            obj, binary = work / f"{name}-x64.o", work / f"{name}.run"
            translate(core, arch, "x86_64", obj, options)
            run("clang", harness, obj, "-o", binary)
            run(binary)
            if linux:
                assembler, check_library = linux
                original = work / f"{name}-source.o"
                run(assembler, "-march=armv7-a", core, "-o", original)
                instruction_reloc = ("R_ARM_THM_TLS_DESCSEQ16" if thumb else "R_ARM_TLS_DESCSEQ") if style == "inline" else (
                    "R_ARM_THM_TLS_CALL" if thumb else "R_ARM_TLS_CALL")
                require_relocations(original, ("R_ARM_TLS_GOTDESC", instruction_reloc))
                check_library(name + "-source", original)
                opposite = "armv7" if thumb else "thumbv7"
                recompiled = work / f"{name}-translated.o"
                translate(core, arch, opposite, recompiled, options)
                check_library(name + "-translated", recompiled, expect_desc=False)
            if not thumb and style == "call":
                reject(core, arch, text.replace("bl word(tlscall)", "blx word(tlscall)"), options,
                       "requires BL to the ARM trampoline")
            broken = text.replace("    b .Lpc\n", "    nop\n")
            reject(core, arch, broken, options, "falls through into a TLS literal pool")
            broken = text.replace("word(tlsdesc)", "other(tlsdesc)")
            reject(core, arch, broken, options, "requires the matching relocated descriptor")
            broken = text.replace(f".Lpc + {int(thumb)})", f".Lpc + {int(thumb) ^ 1})")
            reject(core, arch, broken, options, "wrong instruction address or mode")

    obj = work / "short-source.o"
    core.write_text(SHORT)
    clang("armv7", "-c", core, "-o", obj)
    require_relocations(obj, ("R_ARM_TLS_LE12", "R_ARM_TLS_LDO12", "R_ARM_TLS_IE12GP", "R_ARM_BASE_PREL"))
    options = ("--signature", "le12=1", "--signature", "ldo12=0", "--signature", "ie12=0")
    translated = work / "short-x64.o"
    translate(core, "armv7", "x86_64", translated, options)
    harness.write_text("unsigned long le12(unsigned long),ldo12(void),ie12(void);\n"
                       "int main(void){return ie12()!=7 || le12(23)!=41 || ldo12()!=41 || ie12()!=23;}\n")
    run("clang", harness, translated, "-o", work / "short.run")
    run(work / "short.run")
    reject(core, "armv7", SHORT.replace("ldr r0,[r1,#4]", "ldr r0,[r3,#4]", 1),
           options, "requires a proven tp base")
    reject(core, "armv7", SHORT.replace("ldr r1,[r2]", "str r1,[r2]", 1), options, "IE12GP requires LDR")


def make_native_loader(work, linker, sysroot, harness_text, provider_text=""):
    sysroot = sysroot.resolve()
    target = sysroot / "usr/arm-linux-gnueabihf"
    library_dir = target / "lib"
    link = (linker, f"--sysroot={sysroot}", "-L", library_dir)
    cflags = (f"--sysroot={sysroot}", "-isystem", target / "include", "-fPIC", "-O2")
    harness, executable = work / "loader.c", work / "loader"
    harness.write_text(harness_text)
    clang("armv7", *cflags, "-c", harness, "-o", work / "loader.o")
    run(*link, "--dynamic-linker", "/lib/ld-linux-armhf.so.3", library_dir / "crt1.o", library_dir / "crti.o",
        work / "loader.o", "-lc", library_dir / "crtn.o", "-o", executable)
    provider_objects = ()
    if provider_text:
        source, obj = work / "provider.c", work / "provider.o"
        source.write_text(provider_text)
        clang("armv7", *cflags, "-c", source, "-o", obj)
        provider_objects = (obj,)

    def check_library(name, obj, *, expect_desc=True):
        library = work / f"{name}.so"
        run(*link, "-shared", "-z", "defs", obj, *provider_objects, "-lc", "-o", library)
        if expect_desc:
            require_relocations(library, ("R_ARM_TLS_DESC",))
        subprocess.run(("env", "GLIBC_TUNABLES=glibc.rtld.optional_static_tls=0", "qemu-arm", "-L", target,
                        executable, library), cwd=work, check=True)

    return check_library


def gcc_matrix(work, gcc, assembler, native):
    source, assembly = work / "gcc-tls.c", work / "gcc-tls.s"
    source.write_text(SOURCE)
    for arch, flag in ARM_FLAGS.items():
        call = "R_ARM_THM_TLS_CALL" if arch == "thumbv7" else "R_ARM_TLS_CALL"
        for level in ("-O0", "-O2"):
            name = arch + level
            run(gcc, flag, "-march=armv7-a", "-mfpu=vfpv3-d16", "-fPIC", level,
                "-mtls-dialect=gnu2", "-S", source, "-o", assembly)
            original, output = work / f"{name}-source.o", work / f"{name}-translated.o"
            run(assembler, "-march=armv7-a", assembly, "-o", original)
            require_relocations(original, ("R_ARM_TLS_GOTDESC", call))
            native(name + "-source", original)
            translate(assembly, arch, arch, output, OPTIONS)
            native(name + "-translated", output, expect_desc=False)
            for target in (*DESTINATIONS, "thumbv7") if level == "-O2" else ("x86_64", "aarch64"):
                output = work / f"{name}-{target}.o"
                translate(assembly, arch, target, output, OPTIONS)
                exports = subprocess.check_output(("llvm-readelf", "-Ws", output), text=True)
                for symbol in ("counter", "foreign"):
                    if not re.search(rf"(?m)\bTLS\b[^\n]*\s{symbol}$", exports):
                        raise AssertionError(f"{output.name} lacks TLS symbol {symbol}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gnu-as")
    parser.add_argument("--gnu-gcc")
    parser.add_argument("--gnu-ld")
    parser.add_argument("--sysroot", type=Path, help="root containing usr/arm-linux-gnueabihf")
    args = parser.parse_args()
    if any((args.gnu_as, args.gnu_gcc, args.gnu_ld, args.sysroot)) and not all(
            (args.gnu_as, args.gnu_gcc, args.gnu_ld, args.sysroot)):
        parser.error("supply all four GNU toolchain and sysroot options for native tests")
    with tempfile.TemporaryDirectory(prefix="asmx-arm-tlsdesc-") as directory:
        work = Path(directory)
        linux = None
        if args.sysroot:
            check_library = make_native_loader(work, args.gnu_ld, args.sysroot, """
#include <dlfcn.h>
#include <stdio.h>
int main(int argc,char **argv){
    if(argc!=2)return 1;
    void *lib=dlopen(argv[1],RTLD_NOW|RTLD_LOCAL);
    if(!lib){fprintf(stderr,"%s\\n",dlerror());return 2;}
    unsigned (*probe)(void)=dlsym(lib,"probe");
    return !probe || probe()!=91 || dlclose(lib)!=0;
}
""")
            linux = args.gnu_as, check_library
        handwritten(work, linux)
        if args.sysroot:
            check_gcc = make_native_loader(work, args.gnu_ld, args.sysroot, LATE_HARNESS,
                                           "_Thread_local unsigned foreign=1000;\n")
            gcc_matrix(work, args.gnu_gcc, args.gnu_as, check_gcc)
    print("Passed ARM and Thumb descriptor calls, inline sequences, literal islands, and 12-bit TLS accesses.")
    if args.sysroot:
        print("Passed real ARM GNU2 TLS descriptors after dlopen and translation to twelve Linux targets.")
