#!/usr/bin/env python3
"""Compare the four SPARC V8 ELF TLS models across architectures."""

import argparse
from pathlib import Path
import resource
from shutil import which
import subprocess
from tempfile import TemporaryDirectory

from check import clang, run
from sparc_tls_check import LATE_LOAD, PTHREADS, SOURCE, SPARC, TARGETS, arguments, run_sparc, upstream, word_harness

ARCH = "sparc"
ALL_TARGETS = (*TARGETS, ARCH)


def compiler(work, linker):
    source, threads = work / "compiler.c", work / "threads.c"
    source.write_text(SOURCE)
    threads.write_text(word_harness(PTHREADS, 32))
    for opt in ("O0", "O2"):
        asm = work / f"tls-{opt}.s"
        clang(ARCH, f"-{opt}", "-fPIC", "-S", source, "-o", asm)
        text = asm.read_text()
        for relocation in ("%tle_hix22(", "%tie_ld(", "%tldm_call(", "%tgd_call("):
            if relocation not in text:
                raise AssertionError(f"SPARC V8 compiler did not emit {relocation}")
        original = work / "original.o"
        clang(ARCH, "-fPIC", "-c", asm, "-o", original)
        run_sparc(work, linker, original, arch=ARCH, width=32)
        for target in ALL_TARGETS:
            obj = work / f"tls-{target}.o"
            run(*arguments(ARCH), asm, "--target", target, "--emit", "obj", "-o", obj)
            if target == "x86_64":
                binary = work / "threads.run"
                clang("x86_64", "-pthread", threads, obj, "-o", binary)
                run(binary)
            elif target in {ARCH, SPARC}:
                run_sparc(work, linker, obj, arch=target, width=32)
    return asm


def roundtrip(work, asm, linker):
    rebuilt, obj = work / "rebuilt.s", work / "rebuilt.o"
    run(*arguments(ARCH), asm, "--target", ARCH, "-o", rebuilt)
    run(*arguments(ARCH), rebuilt, "--target", ARCH, "--emit", "obj", "-o", obj)
    run_sparc(work, linker, obj, arch=ARCH, width=32)


def late_load(work):
    source, binary, shared = work / "late.c", work / "late.run", work / "late.so"
    source.write_text(word_harness(LATE_LOAD, 32))
    clang("x86_64", "-shared", work / "tls-x86_64.o", "-o", shared)
    clang("x86_64", "-DLATE_LOAD=1", "-pthread", "-Wl,--export-dynamic", source, "-ldl", "-o", binary)
    run(binary, shared)


def reject_mismatched_ie(work, asm):
    invalid = asm.read_text().replace("%tie_add(external_ie)", "%tie_add(external_gd)", 1)
    path = work / "mismatched-ie.s"
    path.write_text(invalid)
    result = subprocess.run([*arguments(ARCH), path, "--emit", "ir"], capture_output=True, text=True)
    if result.returncode == 0 or "no matching TLS sequence" not in result.stderr:
        raise AssertionError(result.stderr)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--llvm-upstream", action="store_true", help="exercise the pinned LLVM TLS fixture")
    parser.add_argument("--sparc-linker", default=which("sparc64-linux-gnu-ld") or which("sparc-linux-gnu-ld"),
                        help="GNU ld supporting both SPARC ELF emulations")
    options = parser.parse_args()
    if not options.sparc_linker:
        parser.error("SPARC32 TLS execution requires GNU ld with elf32_sparc and elf64_sparc emulations")
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    with TemporaryDirectory(prefix="asmx-sparc32-tls-") as directory:
        work = Path(directory)
        asm = compiler(work, options.sparc_linker)
        roundtrip(work, asm, options.sparc_linker)
        late_load(work)
        reject_mismatched_ie(work, asm)
        if options.llvm_upstream:
            upstream(work, ARCH)
    print(f"Passed all four SPARC V8 TLS models for {len(ALL_TARGETS)} target object formats.")
