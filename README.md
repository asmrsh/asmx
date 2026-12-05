# asmx

Write assembly-like code once and compile it for different CPUs. asmx can also lift supported native assembly into LLVM IR and emit optimized assembly or linkable object files for another architecture.

## Use

Requires Python 3.10+ and Clang with the desired LLVM backends. Run these commands from this repository.

```sh
./asmx examples/bias_bytes.pa --target aarch64 -o /tmp/bias-arm.s
./asmx examples/bias_bytes.pa --target riscv64 --emit obj -o /tmp/bias-rv.o
./asmx examples/native/bias_bytes-aarch64.s --from aarch64 --args 3 --target x86_64 -o /tmp/bias-x86.s
./asmx examples/native/bias_bytes-riscv64.s --from riscv64 --args 3 --emit ir
```

Target aliases select Linux triples. Full triples such as `s390x-linux-gnu` and `powerpc64le-linux-gnu` go directly to Clang. Output uses the selected target's assembler syntax, object format, and calling convention. Link objects with the corresponding target toolchain.

## Portable source

[The byte-processing example](examples/bias_bytes.pa) loops over an array, updates the bytes in place, and returns their original sum. It also defines a second function that calls the first twice.

Each file can define multiple functions with `.func name(arguments)`. Arguments, virtual registers, and return values are 64-bit integers. Operands accept register names, decimal literals, and hexadecimal literals. A `#` starts a comment.

| Syntax | Behavior |
| --- | --- |
| `mov dst, value` | Copies a value. |
| `add sub mul and or xor` | Take a destination and two inputs. Arithmetic wraps modulo 2⁶⁴. |
| `shl lshr ashr` | Take a destination, value, and count. Use the low six bits of the count. |
| `mov32` or a `32` suffix on an arithmetic, bitwise, or shift instruction | Operates on the low 32 bits and zero-extends the result. Use `32s` to sign-extend instead. Shifts use the low five bits of the count. |
| `eq ne slt sle sgt sge ult ule ugt uge` | Compare two inputs and produce 0 or 1. The `s` and `u` prefixes select signed and unsigned comparisons. |
| `load8 load16 load32 load64 dst, base, displacement` | Read an integer from a valid byte address. Short loads zero-extend. Use `load8s`, `load16s`, or `load32s` to sign-extend. |
| `store8 store16 store32 store64 base, displacement, value` | Write the low bits of the value at a valid byte address. |
| `label:`, `jmp label`, `br value, label`, `brz value, label` | Define labels and jump unconditionally, on nonzero, or on zero. Conditional branches fall through otherwise. |
| `call dst, function, argument...` | Calls a function in the same file and stores its result. |
| `ret value` | Returns from the current function. |

Addresses are passed as integers. In C, use `uint64_t` arguments and convert a pointer with `(uint64_t)(uintptr_t)ptr`. Memory operations take byte offsets, permit unaligned addresses, and use little-endian byte order even on big-endian targets. Use valid, non-volatile memory owned by the caller.

## Native input

The source calling convention supplies the input registers and return register. The translated output uses asmx's `uint64_t` interface. Pass the source register argument count with `--args`.

| Source | Scope | Register arguments |
| --- | --- | --- |
| x86-64 Linux, AT&T syntax | Selected integer instructions, 32-bit operations, base-plus-offset memory, comparisons and direct branches | 0–6 |
| AArch64 Linux | Selected integer instructions, 32-bit operations, base-plus-offset memory, comparisons and direct branches | 0–8 |
| RV64 Linux | Selected integer instructions, sign-extending word operations, base-plus-offset memory, comparisons and direct branches | 0–8 |
| ARMv7 Linux, ARM state | SLEIGH lifting of straight-line 32-bit register and immediate arithmetic | 0–4 |

The first three input modes accept a single leaf function with local branches, multiple returns, and loops. For native examples that read and update an array, see [examples/native](examples/native). Implicit reads of undefined registers and conditional branches that depend on unsupported flag updates are rejected. Native calls, stack-frame translation, indirect branches, vector instructions, floating-point instructions, and system calls are outside the current input subset. Generated assembly may use instructions the corresponding input mode cannot lift.

ARMv7 assembly is assembled to machine code and lifted using Ghidra's SLEIGH through pypcode. The backend currently accepts one ARM-state leaf function ending in `bx lr`. It consumes the low 32 bits of each argument and zero-extends the 32-bit result. It requires llvm-readelf and llvm-objcopy alongside Clang.

```sh
uv --no-cache run --no-project --with pypcode==4.1.0 python ./asmx \
    examples/native/mix-armv7.s --from armv7 --args 4 --target riscv64
```

## Local verification

The test driver uses Clang, LLD, llvm-readelf, and QEMU user-mode on an x86-64 Linux host. Run it with qemu-aarch64, qemu-riscv64, and qemu-s390x installed. The optional SLEIGH tests also use qemu-arm and llvm-objcopy.

```sh
python3 tests/check.py
python3 tests/check.py --llvm-upstream
uv --no-cache run --no-project --with pypcode==4.1.0 python tests/check.py --llvm-upstream --sleigh
```

The LLVM tests use a SHA-256-checked copy of the [upstream RV64 ALU fixture](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/alu64.ll). They compare translated functions against objects compiled directly from the upstream LLVM IR. Pass `--llvm-file` with a local copy of that fixture to run offline.

SLEIGH tests cover ARMv7 translation and independently check the masked shift counts and return encodings of x86-64, AArch64, and RV64 machine code. [SLEIGH and p-code reference](https://ghidra.re/ghidra_docs/languages/index.html)
