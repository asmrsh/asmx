"""Exercise the four SPARC V9 TLS models and compare isolated TLS instances."""

import argparse
from pathlib import Path
import re
import resource
import subprocess
from tempfile import TemporaryDirectory

from check import EXIT, TOOL, clang, run
from power_s390_muldiv_check import llvm_source
from sparc_check import SPARC, TARGETS
from tls_native import TLS_LAYOUT


MODELS = {"le": "count", "ie": "external_ie", "ld": "own_ld", "gd": "external_gd"}
EXTERNAL = ("external_ie", "external_gd")
SOURCE = r"""
typedef unsigned long U;
_Thread_local U count __attribute__((tls_model("local-exec"))) = 11;
extern _Thread_local U external_ie __attribute__((tls_model("initial-exec")));
static _Thread_local U own_ld __attribute__((tls_model("local-dynamic")));
extern _Thread_local U external_gd __attribute__((tls_model("global-dynamic")));
#define MODEL(name, variable) \
    U change_##name(U amount) { return variable += amount; } \
    U *address_##name(void) { return &variable; }
MODEL(le, count)
MODEL(ie, external_ie)
MODEL(ld, own_ld)
MODEL(gd, external_gd)
"""
VALUE_CHECK = """
typedef __UINT64_TYPE__ U;
#if __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
# define WORD(x) (x)
#else
# define WORD(x) __builtin_bswap64(x)
#endif
_Thread_local U external_ie = WORD(23), external_gd = WORD(31);
#define DECLARE(name) U change_##name(U); U *address_##name(void);
DECLARE(le)
DECLARE(ie)
DECLARE(ld)
DECLARE(gd)
#if LATE_LOAD
static U (*changes[4])(U);
static U *(*addresses[4])(void);
#else
static U (*const changes[])(U) = {change_le, change_ie, change_ld, change_gd};
static U *(*const addresses[])(void) = {address_le, address_ie, address_ld, address_gd};
#endif
static const U initial[] = {11, 23, 0, 31};
static int check(U prior, U amount) {
    if(addresses[1]() != &external_ie || addresses[3]() != &external_gd) return 1;
    for(unsigned i=0; i<4; ++i) {
        U *p=addresses[i]();
        if(WORD(*p)!=initial[i]+prior) return 2+i;
        if(changes[i](amount)!=initial[i]+prior+amount) return 6+i;
        if(addresses[i]()!=p || WORD(*p)!=initial[i]+prior+amount) return 10+i;
    }
    return 0;
}
"""
PTHREADS = VALUE_CHECK + """
#include <pthread.h>
static void *worker(void *unused) {
    if(check(0, 19) || check(19, 5)) return (void *)1;
    return 0;
}
int main(void) {
    pthread_t first, second;
    void *a, *b;
    if(check(0, 3)) return 1;
    if(pthread_create(&first, 0, worker, 0) || pthread_create(&second, 0, worker, 0)) return 2;
    if(pthread_join(first, &a) || pthread_join(second, &b) || a || b) return 3;
    return check(3, 11);
}
"""
LATE_LOAD = VALUE_CHECK + """
#include <dlfcn.h>
#include <pthread.h>
static pthread_barrier_t ready, loaded;
static void *worker(void *unused) {
    pthread_barrier_wait(&ready);
    pthread_barrier_wait(&loaded);
    if(check(0, 19) || check(19, 5)) return (void *)1;
    return 0;
}
int main(int argc, char **argv) {
    if(argc!=2) return 1;
    pthread_t thread;
    void *status;
    if(pthread_barrier_init(&ready, 0, 2) || pthread_barrier_init(&loaded, 0, 2)
       || pthread_create(&thread, 0, worker, 0)) return 2;
    pthread_barrier_wait(&ready);
    void *module=dlopen(argv[1], RTLD_NOW);
    if(!module) return 3;
    const char *const change_names[]={"change_le", "change_ie", "change_ld", "change_gd"};
    const char *const address_names[]={"address_le", "address_ie", "address_ld", "address_gd"};
    for(unsigned i=0; i<4; ++i) {
        changes[i]=dlsym(module, change_names[i]);
        addresses[i]=dlsym(module, address_names[i]);
        if(!changes[i] || !addresses[i]) return 4;
    }
    if(check(0, 3)) return 5;
    pthread_barrier_wait(&loaded);
    if(pthread_join(thread, &status) || status || check(3, 11)) return 6;
    return dlclose(module);
}
"""
SPARC_RUNTIME = VALUE_CHECK + """
extern const unsigned char tls_image[], tls_image_end[], tls_memory_end[], tls_alignment[];
static unsigned char instances[2][256] __attribute__((aligned(64)));
static void activate(unsigned char *p, unsigned long size) {
    __asm__ volatile ("mov %0, %%g7" : : "r"(p+size) : "memory");
}
static void quit(unsigned code) {
    EXIT
    __builtin_unreachable();
}
void _start(void) {
    unsigned long count=(unsigned long)tls_image_end-(unsigned long)tls_image;
    unsigned long size=(unsigned long)tls_memory_end-(unsigned long)tls_image;
    unsigned long align=(unsigned long)tls_alignment;
    size=(size+align-1)&-align;
    if(size>sizeof instances[0] || size<count) quit(14);
    for(unsigned k=0;k<2;++k) {
        for(unsigned long i=0;i<count;++i) instances[k][i]=tls_image[i];
        for(unsigned long i=count;i<size;++i) instances[k][i]=0;
    }
    activate(instances[0], size);
    unsigned status=check(0, 3);
    if(status) quit(status);
    activate(instances[1], size);
    status=check(0, 19);
    if(status) quit(status);
    activate(instances[0], size);
    quit(check(3, 11));
}
"""


def arguments(arch=SPARC):
    contracts = [arg for model in MODELS for arg in ("--signature", f"change_{model}=1",
                                                     "--signature", f"address_{model}=ptr()")]
    data = [arg for symbol in EXTERNAL for arg in ("--extern-data", symbol)]
    return [TOOL, "--from", arch, *contracts, *data]


def lift(source, output, *options):
    run(*arguments(), *options, source, "-o", output)


def upstream(work, arch=SPARC):
    fixture = "SPARC/tls.ll"
    source = work / "llvm-tls.ll"
    source.write_text(llvm_source(fixture, "e937b903992e12e157cfc9006c4c8c154ae29d00b0efe2b427c39421873c9b61"))
    for mode in ("-fno-pic", "-fPIC"):
        assembly, ir = work / "llvm-tls.s", work / "llvm-tls-lifted.ll"
        clang(arch, "-Wno-override-module", "-S", "-O2", mode, source, "-o", assembly)
        run(TOOL, "--from", arch, "--emit", "ir", "--signature", "test_tls_local=u32()",
            "--signature", "test_tls_extern=u32()", "--extern-data", "extern_symbol", assembly, "-o", ir)
        body = ir.read_text()
        for symbol in ("local_symbol", "extern_symbol"):
            if f"call ptr @llvm.threadlocal.address.p0(ptr @{symbol})" not in body:
                raise ValueError(f"lost {symbol} in LLVM TLS fixture ({mode})")


def rejected(work, assembly):
    def replace_once(pattern, substitute):
        modified, count = re.subn(pattern, substitute, assembly, count=1)
        if not count:
            raise ValueError(f"missing SPARC TLS test sequence {pattern}")
        return modified

    cases = (
        (replace_once(r"%tgd_call\(external_gd\)", "%tgd_call(external_ie)"), "no matching TLS sequence"),
        (replace_once(r"%tle_lox10\(count\)", "%tle_lox10(own_ld)"), "no matching TLS sequence"),
        (replace_once(r"%tldo_add\(own_ld\)", "%tldo_add(external_ie)"), "requires a TLS definition"),
        (replace_once(r"(\s+call\s+__tls_get_addr),\s*%tgd_call\(external_gd\)", r"\1"),
         "requires a matching call relocation"),
        (replace_once(r"(%g7,\s*#ignore\s*\n)", r"\1mov %g0, %g7\n"), "cannot be overwritten"),
    )
    for invalid, diagnostic in cases:
        source = work / "invalid.s"
        source.write_text(invalid)
        result = subprocess.run([*arguments(), "--emit", "ir", source], capture_output=True, text=True)
        if result.returncode == 0 or diagnostic not in result.stderr:
            raise ValueError(f"expected {diagnostic!r}, got {result.stderr.strip()!r}")


def word_harness(template, width):
    return template.replace("__UINT64_TYPE__", f"__UINT{width}_TYPE__").replace("bswap64", f"bswap{width}")


def run_sparc(work, linker, *objects, arch=SPARC, width=64):
    harness, layout, binary = (work / filename for filename in ("freestanding.c", "tls.ld", "sparc.run"))
    harness.write_text(word_harness(SPARC_RUNTIME, width).replace("    EXIT", "    " + EXIT[arch]))
    layout.write_text(TLS_LAYOUT)
    clang(arch, f"--ld-path={linker}", "-nostdlib", "-static", "-fno-pic", "-ffreestanding", "-O2",
          "-Wl,-e,_start", f"-Wl,-T,{layout}", harness, *objects, "-o", binary)
    run("qemu-sparc" if arch == "sparc" else "qemu-sparc64", binary)


def compiler_cases(work, linker, compiler=None):
    source, host = work / "compiler.c", work / "threads.c"
    source.write_text(SOURCE)
    host.write_text(PTHREADS)
    for opt in ("-O0", "-O2"):
        assembly = work / "compiler.s"
        if compiler:
            run(compiler, "-fPIC", opt, "-S", source, "-o", assembly)
        else:
            clang(SPARC, "-fPIC", opt, "-S", source, "-o", assembly)
        code = assembly.read_text()
        # GCC at -O0 also uses the general-dynamic resolver for the local TLS symbol.
        dynamic_local = "tgd_call(own_ld)" if compiler and opt == "-O0" else "tldm_call(own_ld)"
        expected = ("%tle_hix22(", "%tie_ldx(", "%tgd_call(external_gd)", "%" + dynamic_local)
        if not all(part in code for part in expected):
            raise ValueError("compiler did not exercise the expected TLS models")
        for target in TARGETS if opt == "-O2" else ("x86_64", SPARC):
            obj = work / f"{target}.o"
            lift(assembly, obj, "--target", target, "--emit", "obj")
            if target == "x86_64":
                binary = work / "threads.run"
                run("clang", "--no-default-config", "-pthread", host, obj, "-o", binary)
                run(binary)
            if target == SPARC and linker:
                original = work / "original.o"
                inputs = (assembly,) if compiler else (opt, source)
                clang(SPARC, "-fPIC", "-c", *inputs, "-o", original)
                run_sparc(work, linker, original)
                run_sparc(work, linker, obj)
    return assembly


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true")
    parser.add_argument("--gcc", help="optional SPARC64 GNU compiler for a second TLS matrix")
    parser.add_argument("--sparc-linker", help="GNU SPARC64 linker for optional native execution under QEMU")
    args = parser.parse_args()
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-sparc-tls-") as directory:
        work = Path(directory)
        assembly = compiler_cases(work, args.sparc_linker)
        rejected(work, assembly.read_text())
        late, binary, shared = (work / name for name in ("late.c", "late.run", "late.so"))
        late.write_text(LATE_LOAD)
        run("clang", "--no-default-config", "-shared", work / "x86_64.o", "-o", shared)
        run("clang", "--no-default-config", "-DLATE_LOAD=1", "-pthread", "-Wl,--export-dynamic", late, "-ldl", "-o", binary)
        run(binary, shared)
        rebuilt, lifted = work / "roundtrip.s", work / "roundtrip.ll"
        lift(assembly, rebuilt, "--target", SPARC, "--emit", "asm")
        lift(rebuilt, lifted, "--emit", "ir")
        if args.gcc:
            compiler_cases(work, args.sparc_linker, args.gcc)
        if args.llvm_upstream:
            upstream(work)
    print("SPARC V9 LE, IE, LD and GD TLS objects passed for " + ", ".join(TARGETS))


if __name__ == "__main__":
    main()
