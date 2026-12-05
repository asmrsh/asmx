"""Translate the GNU i386 ELF TLS models and exercise native per-thread storage."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS

MODELS = {
    "local-exec": "ntpoff",
    "initial-exec": "gotntpoff",
    "global-dynamic": "tlsgd",
    "local-dynamic": "tlsldm",
}
SOURCE = """
extern _Thread_local unsigned foreign;
_Thread_local unsigned counter=7;
static _Thread_local unsigned scratch;
static _Thread_local double accumulator=0.5;
unsigned step_tls(unsigned n){
    counter+=n;
    scratch+=2;
    return counter+scratch+foreign;
}
unsigned indexed_tls(unsigned n){
    static _Thread_local volatile unsigned a[8]={1,2,3};
    return a[n];
}
unsigned read_tls_pointer(void){
    unsigned *pointer=&counter;
    __asm__("" : "+r"(pointer));
    return *pointer;
}
double step_tls_fp(double x){accumulator+=x;return accumulator;}
"""

HARNESS = """
#include <pthread.h>

_Thread_local unsigned foreign=1000;
extern _Thread_local unsigned counter;
unsigned step_tls(unsigned),indexed_tls(unsigned),read_tls_pointer(void);
double step_tls_fp(double);

struct state { unsigned id, result; };
static void *thread(void *argument){
    struct state *state=argument;
    unsigned id=state->id;
    if(counter!=7 || foreign!=1000 || read_tls_pointer()!=7) state->result=1;
    if(indexed_tls(1)!=2 || indexed_tls(7)!=0) state->result=2;
    foreign+=100*id;
    if(step_tls(id)!=1009+101*id || step_tls(2)!=1013+101*id) state->result=3;
    if(counter!=9+id || read_tls_pointer()!=counter) state->result=4;
    if(step_tls_fp(id)!=id+0.5 || step_tls_fp(2.0)!=id+2.5) state->result=9;
    return 0;
}
int main(void){
    struct state a={11,0}, b={17,0};
    pthread_t first, second;
    foreign=113;
    if(step_tls(3)!=125 || indexed_tls(2)!=3 || step_tls_fp(3.0)!=3.5) return 5;
    if(pthread_create(&first,0,thread,&a) || pthread_create(&second,0,thread,&b)) return 6;
    if(pthread_join(first,0) || pthread_join(second,0)) return 7;
    if(a.result || b.result || counter!=10 || foreign!=113 || step_tls(2)!=129) return 8;
    return read_tls_pointer()!=12 || step_tls_fp(1.0)!=4.5;
}
"""

OPTIONS = ("--signature", "step_tls=1", "--signature", "indexed_tls=1", "--signature", "read_tls_pointer=0",
           "--signature", "step_tls_fp=f64(f64)", "--extern-data", "foreign")


def target_run(work, name, target, harness, artifact, shared=False):
    binary = work / f"{name}-{target}.run"
    if target == "aarch64":
        compiler, runner = ["aarch64-linux-gnu-gcc"], ["qemu-aarch64", "-L", "/usr/aarch64-linux-gnu"]
    elif target == "i386":
        compiler, runner = ["gcc", "-m32"], ["qemu-i386"]
    else:
        compiler, runner = ["gcc"], []
    if shared:
        library = work / f"{name}-{target}.so"
        provider, consumer = work / "provider.c", work / "consumer.c"
        declaration = "_Thread_local unsigned foreign"
        provider.write_text(declaration + "=1000;\n")
        consumer.write_text(harness.read_text().replace(declaration + "=1000;", "extern " + declaration + ";"))
        run(*compiler, "-shared", "-fPIC", "-Wl,-z,defs", provider, artifact, "-o", library)
        run(*compiler, "-O2", "-pthread", consumer, library, "-o", binary)
    else:
        run(*compiler, "-O2", "-pthread", harness, artifact, "-o", binary)
    run(*runner, binary)


def compiler_matrix(work, run_cross, gcc):
    harness = work / "pthread.c"
    harness.write_text(HARNESS)
    for mode, relocation in MODELS.items():
        build(work, harness, mode, relocation, "-O2", gcc, run_cross)
        build(work, harness, mode, relocation, "-O0", gcc, run_cross, check_objects=False)
    build(work, harness, "global-dynamic", "tlsgd", "-O2", gcc, run_cross, no_plt=True, check_objects=False)


def build(work, harness, mode, relocation, optimization, gcc, run_cross, no_plt=False, check_objects=True):
    stem = ("gcc" if gcc else "clang") + f"-{mode}-{optimization[1:]}" + ("-no-plt" if no_plt else "")
    source, assembly = work / f"{stem}.c", work / f"{stem}.s"
    source.write_text(SOURCE)
    flags = (optimization, "-fPIC", f"-ftls-model={mode}", *(("-fno-plt",) if no_plt else ()), "-S", source, "-o", assembly)
    if gcc:
        run("gcc", "-m32", "-fno-ipa-stack-alignment", "-fno-ipa-ra", *flags)
    else:
        clang("i386", *flags)
    if "@" + relocation not in assembly.read_text().lower():
        raise AssertionError(f"missing compiler TLS relocation in {assembly.name}")
    if run_cross:
        original = work / f"{stem}-original.o"
        clang("i386", "-c", assembly, "-o", original)
        target_run(work, stem + "-original", "i386", harness, original)
        if mode == "global-dynamic" and optimization == "-O2" and not no_plt:
            target_run(work, stem + "-original-shared", "i386", harness, original, shared=True)
    for target in (*DESTINATIONS, "thumbv7") if check_objects else ("x86_64", "i386", "aarch64"):
        artifact = work / f"{stem}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
        symbols = subprocess.check_output(("llvm-readelf", "--symbols", "--wide", artifact), text=True)
        if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{re.escape(name)}$", symbols) for name in ("counter", "foreign")):
            raise AssertionError(f"missing target TLS symbols in {artifact.name}")
        if target == "x86_64" or run_cross and target in {"aarch64", "i386"}:
            target_run(work, stem, target, harness, artifact)
            if mode == "global-dynamic" and optimization == "-O2" and not no_plt:
                target_run(work, stem + "-shared", target, harness, artifact, shared=True)


def rejected(work):
    source = work / "bad-tls.s"
    for body, error in (
        ("movl %gs:4,%eax\nretl", "unsupported i386 GS operand"),
        ("movl $0,%edx\nmovl %gs:(%edx),%eax\nretl", "no matching i386 TLS relocation"),
        ("subl $12,%esp\ncalll ___tls_get_addr@PLT\naddl $12,%esp\nretl", "requires a descriptor"),
        ("movl %gs:0,%eax\nretl", "undefined register eax"),
    ):
        source.write_text(f".text\n.globl wrong\nwrong:\n{body}\n")
        result = subprocess.run((TOOL, source, "--from", "i386", "--args", "0", "--emit", "ir"),
                                capture_output=True, text=True)
        if result.returncode == 0 or error not in result.stderr:
            raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--gcc", action="store_true", help="include GCC-generated i386 input")
    parser.add_argument("--cross-libc", action="store_true", help="run threaded tests on i386 and AArch64 libc as well as x86-64")
    options = parser.parse_args()
    with tempfile.TemporaryDirectory(prefix="asmx-i386-tls-") as directory:
        work = Path(directory)
        compiler_matrix(work, options.cross_libc, gcc=False)
        if options.gcc:
            compiler_matrix(work, options.cross_libc, gcc=True)
        rejected(work)
    print("Passed four GNU TLS models and GOT resolver calls. Native target TLS objects verified on twelve Linux targets.")
    print("Passed threaded TLS execution on " + ("x86-64, i386, and AArch64." if options.cross_libc else "x86-64."))
