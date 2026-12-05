# asmx

Write an assembly-like function once and compile it to different CPU architectures. asmx also lifts a subset of existing native assembly into LLVM IR and uses Clang/LLVM to emit optimized assembly or linkable objects.

## Use

Requires Python 3.10+ and Clang with the desired LLVM backends. Run from this repository.

```sh
./asmx examples/mix.pa --target x86_64 -o /tmp/mix-x86.s
./asmx examples/mix.pa --target aarch64 -o /tmp/mix-arm.s
./asmx examples/mix.pa --target riscv64 --emit obj -o /tmp/mix-rv.o
./asmx /tmp/mix-arm.s --from aarch64 --args 2 --target riscv64 -o /tmp/mix-arm-to-rv.s
./asmx /tmp/mix-arm.s --from aarch64 --args 2 --emit ir
```

The built-in target aliases select Linux triples. Full target triples such as
`powerpc64le-linux-gnu` can be passed to Clang. Output uses the selected target's
assembler syntax, object format, and calling convention. An object can be linked
with the corresponding target toolchain.

## Portable source

```asm
.func mix(a, b)
    mul product, a, b
    xor result, product, a
    ret result
```

Each file defines one function. Parameters, virtual registers, and the return
value are 64-bit integers. Instructions put the destination first. Operands may
be registers, decimal literals, or hexadecimal literals. A `#` starts a comment.

- `mov dst, value` copies a value.
- `add sub mul and or xor` take a destination and two inputs. Arithmetic wraps modulo 2⁶⁴.
- `shl lshr ashr` take a destination, value, and count. Only the low six bits of the count are used.
- `slt ult` compare two values as signed or unsigned and produce 0 or 1.
- `ret value` returns the result.

## Native input

The native input modes accept one straight-line Linux ABI leaf function with
64-bit integer arguments and result. Pass the argument count with `--args`.
The x86-64 input uses AT&T syntax and accepts six register arguments. AArch64
and RV64 accept eight. The caller may observe the returned value. The converter
checks supported instruction encodings with Clang's integrated assembler and
rejects unsupported source or reads of undefined registers.

The supported subset covers register moves, selected immediate forms, integer
arithmetic, bitwise logic and shifts. RV64 additionally supports signed and
unsigned set-less-than. Branches, memory and stack accesses, subregister writes,
calls, SIMD, floating-point instructions, and syscalls are outside this subset.
Even a supported output target may emit instructions that this input subset
cannot lift.

## Local verification

The test driver uses Clang, LLD, llvm-readelf, and QEMU user-mode on an x86-64
Linux host. It executes each native input/output pair and checks an additional
PowerPC64 object header.

```sh
python3 tests/check.py
python3 tests/check.py --llvm-upstream
uv --no-cache run --no-project --with pypcode==4.1.0 python tests/check.py --llvm-upstream --sleigh
```

The LLVM tests use a SHA-256-checked copy of the [upstream RV64 ALU fixture](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/alu64.ll). They compare translated functions against objects compiled directly from the upstream LLVM IR. Pass `--llvm-file` with the same pinned file to run those tests offline.

The optional SLEIGH check also needs llvm-objcopy. It decodes actual machine
instructions through [pypcode](https://docs.angr.io/projects/pypcode/en/latest/)
and checks the shift and return semantics independently. SLEIGH describes the
source ISA, including register widths and side effects. A production p-code
frontend would still need to handle control flow, memory, and the source calling
convention before lowering into LLVM. [SLEIGH and p-code reference](https://ghidra.re/ghidra_docs/languages/index.html)
