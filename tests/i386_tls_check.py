"""Translate the GNU i386 ELF TLS models and exercise native per-thread storage."""

import argparse
from pathlib import Path
import re
import subprocess
import tempfile

from check import TOOL, clang, run
from i386_check import DESTINATIONS
from tls_native import TLS_FP_CHECK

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
#ifndef ASMX_TLS_INTEGER_ONLY
static _Thread_local double accumulator=0.5;
#endif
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
#ifndef ASMX_TLS_INTEGER_ONLY
double step_tls_fp(double x){accumulator+=x;return accumulator;}
#endif
"""

TLS_WORD = """
#if defined(ASMX_TLS_BIG_ENDIAN) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
# define TLS_WORD(value) __builtin_bswap32(value)
#else
# define TLS_WORD(value) (value)
#endif
"""

HARNESS = TLS_WORD + TLS_FP_CHECK + """
#include <pthread.h>

_Thread_local unsigned foreign=TLS_WORD(1000);
extern _Thread_local unsigned counter;
unsigned step_tls(unsigned),indexed_tls(unsigned),read_tls_pointer(void);
double step_tls_fp(double);

struct state { unsigned id, result; };
static void *thread(void *argument){
    struct state *state=argument;
    unsigned id=state->id;
    if(TLS_WORD(counter)!=7 || TLS_WORD(foreign)!=1000 || read_tls_pointer()!=7) state->result=1;
    if(indexed_tls(1)!=2 || indexed_tls(7)!=0) state->result=2;
    foreign=TLS_WORD(TLS_WORD(foreign)+100*id);
    if(step_tls(id)!=1009+101*id || step_tls(2)!=1013+101*id) state->result=3;
    if(TLS_WORD(counter)!=9+id || read_tls_pointer()!=TLS_WORD(counter)) state->result=4;
    if(TLS_FP_DIFFERENT(step_tls_fp, id, id+0.5) || TLS_FP_DIFFERENT(step_tls_fp, 2.0, id+2.5)) state->result=9;
    return 0;
}
int main(void){
    struct state a={11,0}, b={17,0};
    pthread_t first, second;
    foreign=TLS_WORD(113);
    if(step_tls(3)!=125 || indexed_tls(2)!=3 || TLS_FP_DIFFERENT(step_tls_fp, 3.0, 3.5)) return 5;
    if(pthread_create(&first,0,thread,&a) || pthread_create(&second,0,thread,&b)) return 6;
    if(pthread_join(first,0) || pthread_join(second,0)) return 7;
    if(a.result || b.result || TLS_WORD(counter)!=10 || TLS_WORD(foreign)!=113 || step_tls(2)!=129) return 8;
    return read_tls_pointer()!=12 || TLS_FP_DIFFERENT(step_tls_fp, 1.0, 4.5);
}
"""

LATE_HARNESS = TLS_FP_CHECK + """
#include <dlfcn.h>
#include <pthread.h>

static pthread_barrier_t ready;
static unsigned (*step)(unsigned);
static unsigned (*read_counter)(void);
#ifndef ASMX_TLS_INTEGER_ONLY
static double (*step_fp)(double);
#endif

static void *thread(void *argument){
    unsigned *result=argument;
    pthread_barrier_wait(&ready);
    *result=read_counter()!=7 || step(4)!=1013 || read_counter()!=11 || TLS_FP_DIFFERENT(step_fp, 6.0, 6.5);
    return 0;
}

int main(int argc,char **argv){
    unsigned result=0;
    pthread_t other;
    if(argc!=2 || pthread_barrier_init(&ready,0,2) || pthread_create(&other,0,thread,&result)) return 1;
    void *library=dlopen(argv[1],RTLD_NOW|RTLD_LOCAL);
    if(!library) return 2;
    step=dlsym(library,"step_tls");
    read_counter=dlsym(library,"read_tls_pointer");
    if(!step || !read_counter) return 3;
#ifndef ASMX_TLS_INTEGER_ONLY
    step_fp=dlsym(library,"step_tls_fp");
    if(!step_fp) return 3;
#endif
    pthread_barrier_wait(&ready);
    if(read_counter()!=7 || step(3)!=1012 || TLS_FP_DIFFERENT(step_fp, 1.0, 1.5)) return 4;
    if(pthread_join(other,0) || result || read_counter()!=10 || TLS_FP_DIFFERENT(step_fp, 2.0, 3.5)) return 5;
    return dlclose(library)!=0;
}
"""

INTEGER_OPTIONS = ("--signature", "step_tls=1", "--signature", "indexed_tls=1", "--signature", "read_tls_pointer=0",
                   "--extern-data", "foreign")
OPTIONS = (*INTEGER_OPTIONS, "--signature", "step_tls_fp=f64(f64)")


def target_run(work, name, target, harness, artifact, shared=False, late=False, big_endian=False, integer_only=False):
    binary = work / f"{name}-{target}.run"
    if target == "aarch64":
        compiler, runner = ["aarch64-linux-gnu-gcc"], ["qemu-aarch64", "-L", "/usr/aarch64-linux-gnu"]
    elif target == "i386":
        compiler, runner = ["gcc", "-m32"], ["qemu-i386"]
    else:
        compiler, runner = ["gcc"], []
    if big_endian:
        compiler.append("-DASMX_TLS_BIG_ENDIAN")
    if integer_only:
        compiler.append("-DASMX_TLS_INTEGER_ONLY")
    if shared or late:
        library = work / f"{name}-{target}.so"
        provider, consumer = work / "provider.c", work / "consumer.c"
        declaration = "_Thread_local unsigned foreign"
        definition = declaration + "=TLS_WORD(1000);"
        provider.write_text(TLS_WORD + definition + "\n")
        run(*compiler, "-shared", "-fPIC", "-Wl,-z,defs", provider, artifact, "-o", library)
        if late:
            consumer.write_text(LATE_HARNESS)
            run(*compiler, "-O2", "-pthread", consumer, "-ldl", "-o", binary)
            run("env", "GLIBC_TUNABLES=glibc.rtld.optional_static_tls=0", *runner, binary, library)
            return
        consumer.write_text(harness.read_text().replace(definition, "extern " + declaration + ";"))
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
    if gcc:
        build(work, harness, "global-dynamic", "tlsdesc", "-O2", gcc, run_cross, gnu2=True)
        build(work, harness, "global-dynamic", "tlsdesc", "-O0", gcc, run_cross, gnu2=True, check_objects=False)
        build(work, harness, "local-dynamic", "tlsdesc", "-O2", gcc, run_cross, gnu2=True, check_objects=False)
        build(work, harness, "local-dynamic", "tlsdesc", "-O0", gcc, run_cross, gnu2=True, check_objects=False)


def build(work, harness, mode, relocation, optimization, gcc, run_cross, no_plt=False, check_objects=True, gnu2=False):
    stem = ("gcc" if gcc else "clang") + f"-{mode}-{optimization[1:]}" + ("-no-plt" if no_plt else "")
    if gnu2:
        stem += "-gnu2"
    source, assembly = work / f"{stem}.c", work / f"{stem}.s"
    source.write_text(SOURCE)
    flags = (optimization, "-fPIC", f"-ftls-model={mode}", *(("-fno-plt",) if no_plt else ()), "-S", source, "-o", assembly)
    if gcc:
        dialect = ("-mtls-dialect=gnu2",) if gnu2 else ()
        run("gcc", "-m32", "-fno-ipa-stack-alignment", "-fno-ipa-ra", *dialect, *flags)
    else:
        clang("i386", *flags)
    relocations = (relocation, "tlscall") if gnu2 else (relocation,)
    assembly_text = assembly.read_text().lower()
    if any("@" + name not in assembly_text for name in relocations):
        raise AssertionError(f"missing compiler TLS relocation in {assembly.name}")
    check_shared = optimization == "-O2" and not no_plt and (gnu2 or mode == "global-dynamic")
    if run_cross:
        original = work / f"{stem}-original.o"
        clang("i386", "-c", assembly, "-o", original)
        if gnu2:
            entries = subprocess.check_output(("llvm-readelf", "--relocations", "--wide", original), text=True)
            symbol = "_TLS_MODULE_BASE_" if mode == "local-dynamic" else "counter"
            if any(not re.search(rf"\b{kind}\b[^\n]*\b{symbol}$", entries, re.M)
                   for kind in ("R_386_TLS_GOTDESC", "R_386_TLS_DESC_CALL")):
                raise AssertionError(f"missing paired GNU2 relocations for {symbol} in {original.name}")
        target_run(work, stem + "-original", "i386", harness, original)
        if check_shared:
            target_run(work, stem + "-original-shared", "i386", harness, original, shared=True)
            if gnu2:
                target_run(work, stem + "-original-late", "i386", harness, original, late=True)
    for target in (*DESTINATIONS, "thumbv7") if check_objects else ("x86_64", "i386", "aarch64"):
        artifact = work / f"{stem}-{target}.o"
        run(TOOL, assembly, "--from", "i386", *OPTIONS, "--target", target, "--emit", "obj", "-o", artifact)
        symbols = subprocess.check_output(("llvm-readelf", "--symbols", "--wide", artifact), text=True)
        if any(not re.search(rf"(?m)\bTLS\b[^\n]*\s{re.escape(name)}$", symbols) for name in ("counter", "foreign")):
            raise AssertionError(f"missing target TLS symbols in {artifact.name}")
        if target == "x86_64" or run_cross and target in {"aarch64", "i386"}:
            target_run(work, stem, target, harness, artifact)
            if check_shared:
                target_run(work, stem + "-shared", target, harness, artifact, shared=True)
                if gnu2:
                    target_run(work, stem + "-late", target, harness, artifact, late=True)

    if gnu2:
        wrong = work / f"{stem}-wrong.s"
        for pattern, replacement, error in (
            (r"(call\s+\*)[^\s@]+(@TLSCALL)", r"\1other\2", "requires a matching descriptor"),
            (r"(call\s+\*[^\s@]+@TLSCALL)", r"xorl %ebx,%ebx\n\t\1", "requires a GOT base in ebx"),
        ):
            wrong.write_text(re.sub(pattern, replacement, assembly.read_text(), count=1))
            result = subprocess.run((TOOL, wrong, "--from", "i386", *OPTIONS, "--emit", "ir"),
                                    capture_output=True, text=True)
            if result.returncode == 0 or error not in result.stderr:
                raise AssertionError(result.stderr)


def rejected(work):
    source = work / "bad-tls.s"
    for body, error in (
        ("movl %gs:4,%eax\nretl", "unsupported i386 GS operand"),
        ("movl $0,%edx\nmovl %gs:(%edx),%eax\nretl", "no matching i386 TLS relocation"),
        ("subl $12,%esp\ncalll ___tls_get_addr@PLT\naddl $12,%esp\nretl", "requires a descriptor"),
        ("subl $12,%esp\ncall *x@TLSCALL(%eax)\naddl $12,%esp\nretl", "requires a matching descriptor"),
        ("leal x@TLSDESC(%eax),%eax\nretl", "requires a GOT base"),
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
    if options.gcc:
        print("Passed GCC GNU2 TLSDESC source and shared-library cases.")
    print("Passed threaded TLS execution on " + ("x86-64, i386, and AArch64." if options.cross_libc else "x86-64."))
