# asmx

Write assembly-like code once and compile it for different CPUs. asmx can also lift supported native assembly into LLVM IR and emit optimized assembly or linkable object files for another architecture.

## Use

Requires Python 3.10+ and Clang with the desired LLVM backends. Run these commands from this repository.

```sh
./asmx examples/bias_bytes.pa --target aarch64 -o /tmp/bias-arm.s
./asmx examples/bias_bytes.pa --target riscv64 --emit obj -o /tmp/bias-rv.o
./asmx examples/native/bias_bytes-aarch64.s --from aarch64 --args 3 --target x86_64 -o /tmp/bias-x86.s
./asmx examples/native/bias_bytes-riscv64.s --from riscv64 --args 3 --emit ir
./asmx examples/native/call_pair-riscv64.s --from riscv64 --signature call_pair=2 --signature step=2 --target aarch64
```

Target aliases select Linux triples. Full triples such as `s390x-linux-gnu` and `powerpc64le-linux-gnu` go directly to Clang. Output uses the selected target's assembler syntax, object format, and calling convention. Link objects with the corresponding target toolchain.

## Portable source

[The byte-processing example](examples/bias_bytes.pa) loops over an array, updates the bytes in place, and returns their original sum. It also defines a second function that calls the first twice.

Each file can define multiple functions with `.func name(arguments)`. Arguments and results default to `u64`. Use `.func mix(scale:f32, value:f64) -> f64` for a typed scalar boundary. The supported scalar types are `u64`, `f32`, and `f64`. Virtual registers hold integer values or floating-point bit patterns. Operands accept register names, decimal integer literals, and hexadecimal bit patterns. A `#` starts a comment.

Declare data before the functions. `.const name, "text"` defines read-only UTF-8 bytes. `.data name, 1, 2, 255` defines writable bytes. Either directive accepts a quoted string or a list of byte values. `.zero name, count` reserves that many zero-initialized writable bytes. Strings have no implicit NUL byte.

| Syntax | Behavior |
| --- | --- |
| `mov dst, value` | Copies a value. |
| `addr dst, symbol` | Takes the address of a module symbol. Data symbols accept an optional byte offset such as `buffer + 8`. |
| `add sub mul and or xor` | Take a destination and two inputs. Arithmetic wraps modulo 2⁶⁴. |
| `shl lshr ashr` | Take a destination, value, and count. Use the low six bits of the count. |
| `mov32` or a `32` suffix on an arithmetic, bitwise, or shift instruction | Operates on the low 32 bits and zero-extends the result. Use `32s` to sign-extend instead. Shifts use the low five bits of the count. |
| `eq ne slt sle sgt sge ult ule ugt uge` | Compare two inputs and produce 0 or 1. The `s` and `u` prefixes select signed and unsigned comparisons. |
| `fadd.f32`, `fsub.f64`, `fmul.f64`, `fdiv.f32` | Floating arithmetic. Use an explicit `.f32` or `.f64` suffix. |
| `fneg.f64`, `fabs.f64`, `sqrt.f32`, `fma.f64` | Floating negation, absolute value, square root, and fused multiply-add. |
| `fpext.f64`, `fptrunc.f32`, `sitofp.f64`, `uitofp.f32`, `fptosi.f64`, `fptoui.f32` | Convert between scalar float widths or between integer and float. Portable float-to-integer conversions truncate toward zero, saturate on overflow, and return zero for NaN. |
| `fcmpeq.f64`, `fcmplt.f32`, `fcmple.f64`, `select dst, cond, yes, no` | Ordered floating comparisons and conditional selection. A NaN makes the ordered comparison false. |
| `load8 load16 load32 load64 dst, base, displacement` | Read an integer from a valid byte address. Short loads zero-extend. Use `load8s`, `load16s`, or `load32s` to sign-extend. |
| `store8 store16 store32 store64 base, displacement, value` | Write the low bits of the value at a valid byte address. |
| `label:`, `jmp label`, `br value, label`, `brz value, label` | Define labels and jump unconditionally, on nonzero, or on zero. Conditional branches fall through otherwise. |
| `switch value, default, case, label, ...` | Jump to the label for the matching 64-bit constant or to the default label. |
| `call dst, function, argument...` | Calls a local or declared external function and stores its result. |
| `call_void function, argument...` | Calls a local or declared external function with a `void` result. |
| `ret value` | Returns from the current function. |
| `ret` | Returns from a function declared with `-> void`. |

Addresses are passed as integers. In C, use `uint64_t` arguments and convert a pointer with `(uint64_t)(uintptr_t)ptr`. Memory operations take byte offsets, permit unaligned addresses, and use little-endian byte order even on big-endian targets. Use valid, non-volatile memory owned by the caller.

Vector instructions use a shape such as `.i8x16`, `.i32x2`, `.i32x4`, or `.f64x2`. Shapes describe 64 or 128 bits. `vload dst, base, displacement` and `vstore base, displacement, src` transfer 128 bits by default. Add a 64-bit shape to transfer eight bytes. Lane zero starts at the lowest byte address. Use `vadd.i32x4 dst, a, b` for lane-wise wrapping integer addition and `vadd.f32x4 dst, a, b` for lane-wise floating addition. `vsplat`, `vextract`, `vinsert`, and `vshuffle` broadcast, read, replace, and reorder lanes. Shuffle indices start at zero and index the concatenation of the two input vectors.

A portable function can pass vectors by value through the target C ABI.

```text
.func add_words(a:i32x4, b:i32x4) -> i32x4
    vadd.i32x4 result, a, b
    ret result
```

Signatures in `.func` and `.extern` accept the 128-bit shapes `i8x16`, `i16x8`, `i32x4`, `i64x2`, `f32x4`, and `f64x2`, as well as the 256-bit shapes `i8x32`, `i16x16`, `i32x8`, `i64x4`, `f32x8`, and `f64x4`. A C caller can use `typedef unsigned words __attribute__((vector_size(32)));` for `i32x8`. Vector signatures can target Linux x86-64, AArch64, RV64, s390x, LoongArch64, and both PowerPC64 byte orders with ELFv2. Bind the target explicitly when exporting IR for a native caller. RV64 and LoongArch64 use the C ABI's `i128` representation for 128-bit vectors. The x86-64 256-bit ABI requires AVX and defaults to Haswell. The other listed targets pass 256-bit values using memory copies and a hidden return pointer.

## Portable OS interface

Use the `os_*` instructions in `.pa` source to call the target operating system. The compiler binds them to POSIX libc, Win32, or WASI Preview 1 at build time. It emits only the selected backend and can inline the small wrappers. For example, with a constant stream and length, a POSIX write lowers directly to a call to `write`. A Win32 write uses `WriteFile` and translates its result into the same interface.

| Syntax | Behavior |
| --- | --- |
| `os_std dst, stream` | Gets a borrowed handle for `@stdin` (0), `@stdout` (1), or `@stderr` (2). Returns `-1` for an invalid selector or an unavailable Win32 handle. |
| `os_open dst, path, mode` | Opens a file using a NUL-terminated UTF-8 path and returns an owned handle or `-1`. Modes are `@read` (0, existing file), `@truncate` (1, create or replace contents), and `@append` (2, create or append). Paths follow target filesystem syntax and limits. |
| `os_read dst, handle, buffer, length` | Reads into a writable buffer. Returns the number of bytes read, zero at EOF or for a successful zero-length read, or `-1` on failure. |
| `os_write dst, handle, buffer, length` | Writes from a readable buffer. Returns the number of bytes written or `-1` on failure. |
| `os_sync dst, handle` | Requests that the OS flush pending writes for an open file. Returns 0 or `-1`. |
| `os_close dst, handle` | Releases an owned handle. Returns 0 or `-1`. |
| `os_alloc dst, length` | Allocates uninitialized heap memory. Returns its address or 0 on failure or a zero-length request. |
| `os_free dst, address` | Releases an address returned by `os_alloc`. Zero is accepted as a no-op. Returns 0 or `-1`. |
| `os_pid dst`, `os_page_size dst` | Returns the current process ID or the page size in bytes. |
| `os_env dst, name, buffer, capacity` | Looks up a NUL-terminated name. Returns the size of the value including its NUL, or `-1` if unavailable. Copies only if the buffer is large enough. Capacity 0 queries the size. Win32 converts between UTF-8 and UTF-16 and accepts names up to 255 UTF-16 code units. POSIX uses the environment's native bytes. |
| `os_monotonic_ms dst` | Returns a monotonic reading in milliseconds, or `-1` on failure. Only differences between readings within a process are meaningful. Clock resolution and suspend behavior depend on the backend. |
| `os_sleep dst, milliseconds` | Sleeps for the requested duration and returns 0, or `-1` if interrupted, invalid, or unsuccessful. Valid durations are 0 through 2³¹−1 milliseconds. |
| `os_random dst, buffer, length` | Fills up to 256 bytes from the system random source. Returns 0 on success or `-1` on failure. A failed call can leave a partial result. |
| `os_run dst, path` | Starts the specified executable with its path as the program name and no additional arguments, then waits. Returns the low eight bits of its exit code, or `-1` for a directly reported launch or wait error or POSIX signal termination. POSIX can also report a late launch failure as child exit status 127. [POSIX spawn semantics](https://www.man7.org/linux/man-pages/man3/posix_spawn.3p.html) |
| `os_tcp_connect dst, ipv4, port`, `os_tcp_listen dst, ipv4, port, backlog` | Open a connected socket or a listener. An address such as `0x7f000001` represents 127.0.0.1. Listening on port 0 asks the OS to assign a port. Returns an owned socket or `-1`. |
| `os_tcp_port dst, handle`, `os_tcp_accept dst, handle` | Gets a socket's local port or accepts a connection as a new owned socket. Returns `-1` on failure. |
| `os_tcp_send dst, handle, buffer, length`, `os_tcp_recv dst, handle, buffer, length` | Blocking send or receive using a connected socket. Returns the transferred byte count, zero for EOF on receive, or `-1`. Handles and partial transfers follow the same ownership rules as file I/O. |
| `os_tcp_close dst, handle` | Releases a socket. Returns 0 or `-1`. |
| `os_exit status` | Terminates the process with the low eight bits of the status. This instruction ends control flow. |

Handles are opaque values. Zero can be a valid handle. Keep borrowed standard handles open, close each owned handle once, and discard it after attempting to close it. Use the TCP instructions with socket handles. Each synchronous read, write, send, or receive accepts at most 2³¹−1 bytes and can transfer fewer bytes. Check the returned count when a full transfer matters. Interrupts, console processing, file sharing, and permission checks follow target OS behavior.

```sh
./asmx examples/os_io.pa --target aarch64-linux-gnu --emit obj -o /tmp/echo-linux.o
./asmx examples/os_io.pa --target arm64-apple-darwin --emit obj -o /tmp/echo-macos.o
./asmx examples/os_io.pa --target x86_64-pc-windows-msvc --emit obj -o /tmp/echo-windows.obj
./asmx examples/os_io.pa --target x86_64-unknown-freebsd --emit obj -o /tmp/echo-freebsd.o
./asmx examples/os_io.pa --target wasm32-wasip1 --emit obj -o /tmp/echo-wasi.o
```

The object exports `echo_block` under the target C ABI. Link it with a caller and the target's system libraries. POSIX uses libc, including libSystem on Darwin. Windows desktop builds use Kernel32 and add Ntdll for file sync, Bcrypt for randomness, or Ws2_32 for TCP when those operations are used. [The file example](examples/os_file.pa) shows ownership and write counts. `--emit ir` without a target emits declarations for the portable interface. Include `--target` to inspect the bound and optimized IR.

WASI Preview 1 objects link with wasi-libc. Grant preopened directories in the host runtime to make paths there available to `os_open`. The compiler diagnoses `os_pid`, `os_run`, and `os_tcp_*` for the built-in WASI backend. It also diagnoses process launch on Haiku and Fuchsia, and monotonic clocks on POSIX targets whose clock ABI the compiler has no binding for. Fuchsia file I/O and TCP also require FDIO. [WASI Preview 1](https://wasi.dev/releases/wasi-p1) · [wasi-libc](https://github.com/WebAssembly/wasi-libc) · [Fuchsia libc and FDIO](https://fuchsia.dev/fuchsia-src/concepts/kernel/libc)

For a freestanding target or a custom runtime, use `--os-runtime external`. Supply the used `asmx_os_*` symbols yourself. Each symbol uses the operation's inputs as 64-bit integer arguments under the target C ABI and returns a 64-bit integer. `asmx_os_exit` takes the status and must terminate without returning. Apply the same table semantics in your provider.

Use `.extern operation(arg1, arg2)` before the functions in a portable source file to call a platform adapter you supply. Implement the same symbol for each target in native assembly or another language and link it with the generated object. External functions use the target C ABI. Declare floating parameters and results with the same syntax as for `.func`.

### Process and filesystem SDK instructions

The operations below compile against the target SDK headers and link into the generated object. They require Clang and a compatible `llvm-link`. Use `--os-sysroot PATH` when Clang cannot discover a cross sysroot. Windows can use MinGW's SDK or a configured Windows SDK. Other OS instructions can still compile without the SDK headers. `--os-runtime external` keeps the same assembly ABI for a caller-supplied implementation.

| Syntax | Behavior |
| --- | --- |
| `os_spawn dst, path, arguments, count, stdio` | Starts a UTF-8 executable path directly. `arguments` points to `count` little-endian 64-bit addresses of NUL-terminated UTF-8 arguments after the executable name. Both may be 0 for no arguments. `stdio` is 0 to inherit standard streams, or points to three little-endian 64-bit file handles in stdin, stdout, stderr order. An all-ones handle inherits that stream. Returns an owned process handle or `-1`. |
| `os_wait dst, process` | Waits for and consumes a process handle. Returns the low eight bits of the exit code, or `-1` for a failed wait or a POSIX signal termination. A late POSIX exec failure can appear as exit status 127. |
| `os_process_terminate dst, process` | Requests immediate termination and returns 0 or `-1`. The caller still owns the process handle and must wait on it. |
| `os_seek dst, handle, offset, origin` | Seeks by a signed byte offset from `@start` (0), `@current` (1), or `@end` (2). Returns the new offset or `-1`. |
| `os_stat dst, path, record`, `os_fstat dst, handle, record` | Write three little-endian 64-bit fields to a 24-byte record. Offsets 0, 8, and 16 hold the type, size in bytes, and signed Unix modification time in seconds. Type 1 is a regular file, 2 a directory, 3 a symbolic link, and 4 another object. Path metadata follows symlinks. Returns 0 or `-1`. |
| `os_mkdir dst, path`, `os_rmdir dst, path`, `os_unlink dst, path`, `os_rename dst, from_path, to_path` | Create a directory, remove an empty directory, unlink a file, or rename a filesystem object. Returns 0 or `-1`. Permissions and rename replacement follow the OS. |
| `os_dir_open dst, path`, `os_dir_next dst, iterator, buffer, capacity`, `os_dir_close dst, iterator` | Open, read, and close an owned directory iterator. Next returns the required name size including NUL, 0 at end, or `-1` on error. A zero or short buffer leaves the entry pending for a retry. Names omit `.` and `..`. POSIX returns the filename bytes and Win32 converts names to UTF-8. Close returns 0 or `-1`. |

The child inherits its environment and working directory. Windows serializes arguments using the C runtime argv convention and restricts explicit stream inheritance to the three selected handles. On POSIX, other descriptors retain their normal close-on-exec behavior. Wait on each owned process once and coordinate any termination with its waiter. Serialize reads from each directory iterator. WASI Preview 1 provides the filesystem operations where the host grants the required preopened paths. It diagnoses these process instructions at compile time. [Windows process creation](https://learn.microsoft.com/en-us/windows/win32/procthread/creating-processes) · [POSIX spawn semantics](https://www.man7.org/linux/man-pages/man3/posix_spawn.3p.html)

## Native input

The source calling convention supplies the input registers, stack arguments, and return register. For one all-integer function, pass its total argument count with `--args`. For several all-integer functions, repeat `--signature name=count`. For a typed boundary, use `--signature 'mix=f64(f32,f64,u64)'`. The same type syntax works with `--extern` and `--indirect`. Typed output uses the target C ABI for `float`, `double`, `uint32_t`, and `uint64_t`. Portable source, i386, x86-64, AArch64, RV32, RV64, and LoongArch64 accept explicit `u32` types. x86-64, AArch64, LoongArch64, and both RISC-V source modes accept `ptr`. x86-64 System V, AArch64, and RV64 LP64D each use eight floating argument registers before applying their scalar fallback rules. RV64 can pass excess floating arguments through unused integer registers before using the stack.

| Source | Scope | Register arguments |
| --- | --- | --- |
| x86-64 Linux, AT&T syntax | Selected integer operations, locked atomics, base-plus-offset memory, comparisons, direct branches, and calls | 0–6 |
| AArch64 Linux | Selected integer and scalar FP instructions, LSE atomics, NEON, ELF relocations and TLS, direct branches, and calls | 0–8 |
| RV64 Linux, LP64D | Selected integer and scalar F/D operations, ELF relocations and TLS, relative jump tables, atomics, and calls | a0–a7 and fa0–fa7, then stack |
| RV32 Linux, ILP32D | 32-bit integer and M-extension operations, scalar F/D, ELF relocations and TLS, relative jump tables, atomics, calls, and callbacks | a0–a7 and fa0–fa7, then stack |
| Intel386 Linux, AT&T syntax | Scalar integers, x87 floating point, SSE/SSE2, fixed stack frames, calls, callbacks, jump tables, ELF32 data references, and GNU TLS | XMM0–XMM2 for vectors, then stack. Scalar arguments use the stack. |
| MIPS64 Linux, N64, both byte orders | Scalar integer, hard-float, and MSA instructions, delay slots, atomics, calls, callbacks, absolute and PIC/GOT relocations, jump tables, and GNU TLS | a0–a7 or f12–f19 by position, aligned GPR pairs for vectors, then stack |
| LoongArch64 Linux, LP64D | Scalar integers and floating point, atomics, LSX and LASX, calls, callbacks, ELF relocations and TLS | a0–a7, fa0–fa7, then stack |
| ARMv7 Linux, ARM and Thumb states | SLEIGH lifting of integer and scalar VFP operations, predicated instructions, direct calls and branches, memory, fixed stack frames, and ELF TLS | r0–r3 and s0–s15/d0–d7, then stack |
| Linux s390x | Scalar and 128-bit vector operations, condition codes, indexed memory, fixed frames, calls, callbacks, and PC-relative data | r2–r6 and f0/f2/f4/f6, then stack |
| PowerPC64 Linux, little- and big-endian ELFv2 | SLEIGH lifting of integer and scalar floating-point functions, condition-register branches, count-register loops, memory, fixed stack frames, calls and callbacks | r3–r10, f1–f13, then stack |

x86-64, AArch64, RV64, and RV32 input modes accept local branches, loops, direct calls, and tail calls. The converter checks source stack alignment and balance, stack-slot initialization, caller-saved register clobbers, and restoration of callee-saved registers and return addresses. It supports access through the stack pointer or an established frame pointer within a fixed frame or the declared incoming argument slots. Outgoing stack arguments at a call must be initialized. Tail calls can reuse the incoming argument slots. Selected x86-64 XMM moves can copy argument pairs between stack slots. See [examples/native](examples/native) for array processing and calls across functions.

Use `--extern library=2` to call a two-argument function supplied by a separate target object or library. Include `--indirect 27=2` for a callback call or tail call on line 27 of the native input. Pass the address of a valid target-ABI function with the declared argument count. Callback addresses read from memory follow the input's little-endian representation. For example, a callback slot must store the target pointer value in eight little-endian bytes.

Native data sections can contain initialized bytes, zero-fill storage, and absolute 64-bit pointers to data or function entries. References include x86-64 RIP-relative and GOT forms, AArch64 page and low relocations, and RV64 absolute, PC-relative, and GOT pairs. Use `--extern-data symbol` for a data definition supplied at link time. Source data bytes retain their little-endian representation. Absolute pointer initializers require a 64-bit little-endian target. For unbound LLVM IR with pointer initializers, use the same target restriction when compiling the IR yourself.

For RV32, numeric shorthand uses `u32` arguments and results. Explicit `u64` values use the ILP32D pair of 32-bit registers, including the split case with a high word on the stack. Excess floating arguments follow the integer ABI. Use `ptr` for a native pointer, for example `--signature 'sum=u32(ptr,u32)'`. RV32 pointer arguments, resolved symbol addresses, and fixed stack spills can carry a full target pointer. Pointers encoded in source-visible memory still occupy four bytes. ELF32 absolute pointer initializers require a 32-bit little-endian target. [RISC-V calling convention](https://docs.riscv.org/reference/abi/riscv-cc-procedure-calling-convention.html)

RV32 and RV64 translate aligned atomic operations on coherent RAM. Both support word AMOs, compiler-generated LR/SC retry loops, and memory fences. RV64 also supports doubleword forms. The lifter checks that LR and SC use one stable address and that both paths of any guarded update are independent of previous attempts. It models SC with a weak compare-exchange on the value read by LR. A write that restores the same value can succeed under that model, so use this translation for retrying atomic updates whose correctness depends on the value. Naturally aligned scalar memory accesses preserve their access width and the source's little-endian byte layout on big-endian targets. [RISC-V A extension](https://docs.riscv.org/reference/isa/v20240411/unpriv/a-st-ext.html)

Pass `--source-march rv64gc_zabha_zacas` or `rv32gc_zabha_zacas` to enable byte and halfword AMOs and single-register AMOCAS. Register-pair AMOCAS, standalone reservations, memory-mapped I/O fences, and instruction-cache synchronization are outside the supported subset.

Linux x86-64 ELF input supports local-exec, initial-exec, global-dynamic, and local-dynamic TLS from Clang and GCC, including GNU2 TLS descriptors and GOT-indirect resolver calls. The translator checks that each offset reaches a matching thread pointer, descriptor, or module base and emits target-native accesses to `.tdata`, `.tbss`, and declared external TLS symbols. A local-dynamic reference assumes the variable belongs to the same source ELF module. Fixed stack access also supports the System V 128-byte red zone. A call invalidates bytes in the caller's red zone. Arbitrary FS offsets and absolute TLS address initializers are outside this subset. [AMD64 System V ABI](https://refspecs.linuxfoundation.org/elf/x86_64-abi-0.99.pdf)

x86-64 translates locked scalar arithmetic and logic, BTS/BTR/BTC, memory XCHG, XADD, CMPXCHG, CMPXCHG8B, and CMPXCHG16B. The locked updates use sequentially consistent LLVM atomics and preserve the source's little-endian layout. Status flags use the actual value read by the atomic instruction. Byte and word register writes preserve the other bits, and a successful 32-bit CMPXCHG leaves the full accumulator unchanged. Aligned scalar RAM loads and stores use acquire and release ordering. MFENCE, LFENCE, SFENCE, and Clang's red-zone locked fence idiom are supported for memory ordering. The subset requires naturally aligned atomic operands in coherent RAM. It excludes split locks, HLE and transactional prefixes, and the speculation-control effects of fences. Some targets require an atomic runtime for 128-bit operations. [Intel architecture manual](https://cdrdv2-public.intel.com/868140/253666-089-sdm-vol-2a.pdf#page=312)

Linux AArch64 ELF input supports local-exec TPREL pairs, initial-exec GOT offsets, TLSDESC calls, and traditional global-dynamic and local-dynamic resolver calls. The translator checks matching relocation halves, the descriptor and resolver registers at each `blr`, and arithmetic involving `TPIDR_EL0`. GCC section anchors keep their offsets within the TLS block. A traditional local-dynamic reference assumes the variable belongs to the same source ELF module. GCC `-mtls-dialect=trad` input and compact TLS address sequences require `aarch64-linux-gnu-as` for relocation validation. These forms emit target-native TLS for `.tdata`, `.tbss`, and declared external symbols. Runtime thread-pointer writes and absolute TLS address initializers are outside this subset. [Arm ELF ABI](https://github.com/ARM-software/abi-aa/blob/main/aaelf64/aaelf64.rst)

For AArch64 atomics, use `--source-march armv8.1-a` for LSE or `armv8.3-a` for LDAPR. The lifter supports byte, halfword, word, and doubleword LSE read-modify-write, SWP, CAS, the store aliases that discard the old value, and 64- and 128-bit CASP. It also supports LDAR, LDAPR, STLR, and named DMB barriers on coherent RAM. The target retains source memory widths and little-endian bytes. LDAR, STLR, and atomic updates with both acquire and release semantics use sequentially consistent LLVM operations, since Arm compilers use those same instructions for sequentially consistent C atomics. The subset covers naturally aligned accesses through a general-purpose base register. Device-memory barriers remain outside the subset. [Arm atomic instructions](https://support.arm.com/documentation/ddi0487/mb/-Part-C-The-AArch64-Instruction-Set/-Chapter-C3-A64-Instruction-Set-Overview/-C3-2-Loads-and-stores/-C3-2-17-Atomic-instructions?lang=en)

For Armv8.0-A code without LSE, ASMX translates matched scalar LDXR/STXR and pair LDXP/STXP sequences, including their acquire and release forms, compiler-generated compare failures, CLREX, and forward control-flow joins. Every conditional store must be reached from one exclusive load of the same width and through an unchanged address register. The lowering uses a weak compare-exchange on the observed value. It can succeed after another write restores that same value, and a 128-bit pair load uses a single atomic observation. The subset covers value-based compare-exchange and updates with their source retry paths. For 128-bit operations, use a target CPU with native support or link the atomic runtime required by the target compiler. Tested freestanding examples use `--march x86-64-v2` on x86-64 and `--march pwr8` on PowerPC64. [Arm atomics ABI](https://github.com/ARM-software/abi-aa/blob/main/atomicsabi64/atomicsabi64.rst)

Linux RV32 and RV64 ELF input support the local-exec TPREL sequence, the initial-exec GOT sequence, and the shared global-dynamic and local-dynamic resolver sequence. Both also support the TLSDESC dialect, including leaf functions that use `t0` as the resolver link register. ASMX checks that low relocations name the matching `auipc` anchor or TPREL symbol and that the descriptor and resolver reach the same call site. TLS symbols become target-native `.tdata`, `.tbss`, and declared external TLS. Thread-pointer writes and absolute TLS address initializers are outside this subset. [RISC-V ELF psABI](https://riscv-non-isa.github.io/riscv-elf-psabi-doc/)

Linux LoongArch64 ELF input supports local-exec, initial-exec, and the traditional global-dynamic and local-dynamic sequences, as well as TLSDESC. It accepts Clang's normal, medium, and extreme code models and checks the split relocations, GOT entries, and resolver registers before emitting target-native TLS. The traditional LoongArch64 local-dynamic relocation uses the same symbol-specific resolver semantics as global-dynamic. Writes to `$tp` and absolute TLS address initializers are outside this subset. [LoongArch ELF psABI](https://loongson.github.io/LoongArch-Documentation/LoongArch-ELF-ABI-EN.html)

LoongArch64 translates word and doubleword AMOs, signed and unsigned min/max, masked byte and halfword LL/SC loops, and DBAR fences for coherent RAM. Use `--source-march la664` for AMCAS, native byte and halfword exchange and add, LLACQ/SCREL, and SC.Q. Every conditional store must have a matching exclusive load with a stable address and displacement. The supported 128-bit compiler sequence reads the second word at offset eight after LL.D and commits both words with SC.Q. ASMX models the read as a single atomic observation and uses weak compare-exchange to implement SC, so another write that restores the observed value can still allow success. Aligned accesses retain the source byte order and narrow AMOs sign-extend the value returned to the source register. Some targets require an atomic runtime for 128-bit values. IBAR, device-memory synchronization, and raw reservation state remain outside this subset. [LoongArch Reference Manual](https://loongson.github.io/LoongArch-Documentation/LoongArch-Vol1-EN.html)

For x86-64 and AArch64, scalar floating arguments and 128-bit vectors share the first eight SIMD argument registers. Overflow vectors occupy 16-byte-aligned stack slots. A vector result uses XMM0 on x86-64 or V0 on AArch64. Use a signature such as `--signature 'mix=i32x4(f32,i32x4,f64,i32x4)'` and the same type syntax for direct calls, external calls, and callbacks.

The native lifter recognizes guarded Clang jump tables on x86-64, AArch64, RV32, and RV64. It checks the unsigned range guard, the source table encoding and relocations, and the local destinations. The target compiler chooses its own switch layout. Supported formats include x86-64 absolute and relative tables, AArch64 compact and signed word tables, and RISC-V relative tables.

Scalar floating translation covers selected SSE, AArch64 FP, and RISC-V F/D operations, including arithmetic, comparisons, moves, and conversions. It targets the default floating environment. Exception flags, traps, arbitrary rounding-mode changes, exact cross-ISA NaN payload propagation, and extended precision are outside the current contract. Aggregate and variadic ABI layouts, dynamic stack allocation, other forms of indirect control flow, and native system calls are also outside the current input subset. Native unwind directives are accepted for common compiler output, with unwind behavior outside the conversion contract.

SIMD translation covers selected SSE and 128-bit VEX instructions, AArch64 NEON operations on 64- and 128-bit vectors, RVV operations with a statically known 128-bit active width, and selected s390x and MIPS MSA 128-bit instructions. RVV input uses an unmasked `vsetivli` configuration with `m1,ta,ma`. Use `--source-march` to pass an explicit ISA to the source assembler and `--target riscv64 --march rv64gcv` to enable RVV in the target backend. Vector kernels can pass buffers through scalar addresses and use a `void` result, for example `--signature 'mix=void(u64,u64,u64)'`. Wider x86 vectors, RVV masks and runtime vector lengths are outside this subset. Direct vector argument and return signatures are available for portable source and i386, x86-64 System V, AArch64 AAPCS64, s390x, LoongArch64, and MIPS64 N64 native input.

ARMv7 assembly is assembled to machine code and lifted using Ghidra's SLEIGH through pypcode. `--from armv7` defaults to ARM state and honors `.thumb` or `.code 16`. Use `--from thumbv7` for Thumb source without a mode directive and `--target thumbv7` to emit Thumb-2 code. The Thumb frontend decodes both 16-bit and 32-bit instructions and preserves IT block conditions. The lifter supports loops, `bx lr` or stack-restored returns, and fixed frames with `push` and `pop`, `sp` adjustments, spill slots, and `r7` or `r11` frame pointers. It checks stack alignment, slot initialization, and saved register restoration.

Use `--args` for one integer function or repeat `--signature name=count` for a module. Use `--extern name=count` for a direct call supplied by a separate target object. The source ABI consumes the low 32 bits of integer arguments in r0–r3 and four-byte integer stack slots. Integer parameters and results use `uint64_t` at the target boundary. Typed declarations such as `--signature 'mix=f64(f32,f64,f32,u64)'` use the ARM hard-float convention for source floats. The allocator fills s0–s15/d0–d7, backfills skipped single registers when allowed, and places overflow doubles on eight-byte-aligned stack slots. Floating arguments and results use the target `float` and `double` ABI.

Named `bl`, named `blx`, and branches to other declared functions support direct, recursive, conditional, and tail calls. ARM and Thumb functions can coexist in one input module. Mode switches inside a function, dynamic frames, escaped stack addresses, PC-relative data, indirect calls and jumps, and the soft-float and variadic ABI variants are outside this input subset.

Scalar VFP translation covers single- and double-precision arithmetic, moves, comparisons through `vmrs APSR_nzcv, fpscr`, conversions, and fixed stack spills. It preserves the overlapping S and D registers, including the callee-saved VFP registers. `vfma` and related instructions use fused arithmetic, while `vmla` preserves separate rounding. The backend uses the default floating environment. Targets without native fused instructions may require linking a math library to resolve the emitted `fma` or `fmaf` call.

Use `--arm-memory` for byte, halfword, and word transfers, including supported `ldrd`, `strd`, `ldm`, and `stm` forms. This appends a `uint64_t` backing buffer address after the declared arguments of every translated function and external adapter. Source ARM addresses are unsigned 32-bit byte offsets from this base, so they keep ARM's arithmetic and can refer to target buffers above 4 GiB. For example, an input argument in `r0` used as a pointer receives `0` to access the buffer start. The caller supplies valid backing storage and follows the source instruction's alignment requirements. Loads and stores use little-endian ARM byte order across all targets.

ARMv7 and Thumb input support classic ELF32 local-exec, initial-exec, global-dynamic, and local-dynamic TLS. ASMX reads the relocation and addend from each TLS literal pool, checks the PC at GOT references, and accepts both the hardware thread-pointer read and `__aeabi_read_tp`. Local-dynamic offsets must name TLS variables defined in the input module. Translated pointers keep their target width in registers and fixed word-sized spills. The destination TLS symbols use the target ABI. GCC's GNU2 TLSDESC branch relocations and the inline `.tlsdescseq` forms work in ARM and Thumb state. Thumb inline markers use 16-bit instructions. A function can branch around a TLS literal pool within its body. ARM state accepts explicit `.reloc` annotations for `R_ARM_TLS_LE12`, `R_ARM_TLS_LDO12`, and `R_ARM_TLS_IE12GP` on supported immediate loads and stores. [Arm ELF32 ABI](https://github.com/ARM-software/abi-aa/blob/main/aaelf32/aaelf32.rst) · [Arm Runtime ABI](https://github.com/ARM-software/abi-aa/blob/main/rtabi32/rtabi32.rst)

```sh
uv --no-cache run --no-project --with pypcode==4.1.0 python ./asmx \
    examples/native/mix-armv7.s --from armv7 --args 4 --target riscv64
```

Use `--from powerpc64le` or `--from powerpc64` with `--args` for a PowerPC64 ELFv2 integer function. Repeat `--signature name=count` for a module and `--extern name=count` for calls to functions supplied by another target object. Big-endian assembly must declare `.abiversion 2`. The lifter supports scalar integer operations, selections, label branches, CTR loops, conditional returns, indexed and updating loads and stores, and fixed SP-relative frames. It checks ELFv2 linkage space, initialized stack arguments, recovery of the saved link register, and the lifetime of the volatile storage below SP. The incoming stack slots begin at SP + 96. The ninth positional argument occupies the first slot when passed in memory. Memory reads and writes preserve the source byte order on every target. Both PowerPC64 target aliases emit ELFv2. A full target triple uses Clang's default ABI for that triple.

Use typed signatures such as `--signature 'mix=f32(f32,u64,f64)'` for fixed-arity scalar floating-point functions. The frontend uses ELFv2 positional integer slots, f1–f13 for floating-point arguments, f1 for floating-point results, and byte-order-specific stack slots. It supports scalar arithmetic, fused multiply-add, floating comparisons including unordered branches, integer conversions, and classic scalar loads and stores. Memory operands can use TOC-relative symbols. The floating-point subset assumes the default non-trapping round-to-nearest environment and binary32-representable operands for single-precision arithmetic. FPSCR access, floating-point record forms, exact NaN payload preservation, and variadic signatures are outside this subset.

Named `bl` calls can target functions inside the module or external declarations. Branches to other declared functions lower as tail calls and may be conditional. Use `--indirect LINE=COUNT` or `--indirect 'LINE=void(u64)'` for a callback through CTR, including conditional forms of `bctrl` and `bctr`. The lifter verifies that CTR and r12 hold the same callback address along every incoming path. The callback address must point to a function using the target ABI. A callback that returns can clobber r2. To continue accessing TOC-relative symbols, save and restore r2 through the ELFv2 slot at `24(r1)`.

The frontend accepts the usual Clang ELFv2 global entry prologue. It lifts D-form and DS-form TOC relocations, paired `@toc@ha` and `@toc@l` operands, and full-width address loads from the GOT or relocated slots in `.toc`. The lifter checks the relocation type and symbol produced by the source assembler and verifies each high/low pair across control flow. Use `--extern-data name` for a data symbol supplied at target link time. Its contents follow the source byte order. Initialized data and zero-fill sections can cross byte orders. Absolute pointer initializers in ordinary data sections require a 64-bit target with the same byte order. TOC offsets exposed as ordinary integers, computed local jumps, ELFv1, and vector instructions are outside this source subset.

PowerPC64 ELFv2 input supports local-exec, initial-exec, global-dynamic, and local-dynamic TLS in either byte order. ASMX checks TPREL and DTPREL pairs, the GOT entry and indexed `@tls` operand, and both relocations on a marked `__tls_get_addr` call. It lowers the resulting accesses to native TLS on the target. Local-dynamic references assume the variables share one source ELF module. Direct writes to the thread pointer and absolute TLS address initializers are outside this subset. [Power ELFv2 ABI](https://kib.kiev.ua/x86docs/POWER/ABI/leabi-20170510.pdf)

### Linux Intel386

Use `--from i386` for Linux System V AT&T assembly and `--target i386` for Linux ELF32 output. To generate compatible input with Clang, use `--target=i386-linux-gnu -march=i686` and select `-fPIC` or `-fno-pic -fno-pie`. An integer argument count denotes `u32` arguments and a `u32` result. Use `--signature 'mix=u64(u64,u32)'` for mixed-width interfaces. Each argument uses four or eight bytes on the stack. A 32-bit result uses EAX and a 64-bit result uses EDX:EAX. Direct calls, tail calls, and callbacks use the same signature syntax. Compiler-private calling conventions are outside this subset. For GCC, `-fno-ipa-stack-alignment -fno-ipa-ra` keeps the stack alignment and volatile-register assumptions of the declared ABI. [Intel386 System V ABI](https://refspecs.linuxfoundation.org/elf/abi386-4.pdf#page=43)

The integer subset covers arithmetic, signed and unsigned division, condition codes, byte and halfword accesses, scaled memory operands, and fixed stack frames. It tracks stack addresses copied through general-purpose registers and checks the referenced slots on every reachable path. It also supports Clang's stack realignment up to the 16-byte Linux call boundary. Frame addresses must stay inside the function and use constant displacements. Memory operations preserve little-endian byte order. Data references include absolute symbol addresses and indexed access to initialized and zero-filled ELF32 data. Declare link-time data symbols with `--extern-data`.

PIC input supports Clang's call-and-pop sequence, GCC's defined get-PC thunks, `@GOT` and `@GOTOFF` data references, and calls through PLT or GOT entries. ASMX checks that the GOT base reaches each relocation, including transfers through other registers and fixed private stack slots. Target symbol addresses can exceed 4 GiB when used directly or held in supported register operations. Pointers that pass through 32-bit source memory or the function interface still have to fit in 32 bits. [Intel386 ELF relocations](https://raw.githubusercontent.com/wiki/hjl-tools/x86-psabi/intel386-psABI-draft.pdf#page=39)

ASMX accepts guarded absolute and GOT-relative switch tables from Clang and GCC. The lifter checks the unsigned bounds test, the ELF32 relocations, and the case labels before lowering to an LLVM switch. Absolute data and function-pointer initializers occupy four bytes and require a 32-bit little-endian target, including when compiling unbound LLVM IR. [ELF32 relocation format](https://refspecs.linuxfoundation.org/elf/elfspec.pdf#page=36)

GNU i386 thread-local storage supports local-exec, initial-exec, global-dynamic, and local-dynamic access, including GCC's `-mtls-dialect=gnu2` TLSDESC calls. ASMX validates the GOT, source thread pointer, and resolver descriptor where required, then emits target-native TLS for `.tdata`, `.tbss`, and ELF symbols declared with `--extern-data`. A local-dynamic reference assumes the referenced variable belongs to the same source ELF module. Target TLS pointers retain their full width in registers and through matching four-byte spills in the private frame. Numeric arguments, results, and pointers stored in guest memory still use the declared source width. Arbitrary GS offsets and absolute TLS address initializers are outside this subset. [GNU ELF TLS models](https://www.uclibc.org/docs/tls.pdf#page=19) · [GNU2 TLSDESC call convention](https://gnu.googlesource.com/gcc/+/46bf8d1d5d8c460188738b0e8c41841a014cb819/gcc/config/i386/i386.md)

Use signatures such as `--signature 'mix=f64(f64,f32,u32)'` for x87 functions. Scalar floating arguments occupy four or eight bytes on the source stack and results use ST(0). For Clang input, add `-mno-sse -mno-sse2`. The lifter tracks the eight x87 registers and checks stack depth across branches, returns, and calls. The bundled [Berkeley SoftFloat runtime](runtime/softfloat/README.md) retains extended precision through arithmetic, comparisons, and ten-byte loads and stores. Select `--target` for x87 and install a compatible `llvm-link` alongside Clang. The emitted object includes the runtime. The source subset assumes the default x87 rounding environment and covers basic arithmetic, square root, moves, flag comparisons, conditional moves, and selected signed integer transfers. Direct, indirect, and tail calls to a function in the same input module preserve the extended ST(0) result. Exported entry points, external functions, and calls redirected by the dynamic linker use the declared `f32` or `f64` target ABI. Control and status word access, exception flags and traps, and a `long double` public ABI are outside this subset. Include the [SoftFloat license](runtime/softfloat/COPYING.txt) with redistributed generated objects that contain the runtime. [Intel x87 architecture manual](https://cdrdv2-public.intel.com/825743/325462-sdm-vol-1-2abcd-3abcd-4.pdf#page=220)

Compile Clang input with `-msse2 -mfpmath=sse` for scalar SSE, or use `-msse2` for packed integer and floating-point vectors. The lifter supports selected packed arithmetic, saturating arithmetic, lane shuffles, masks, shifts, scalar floating operations and conversions, and aligned and unaligned moves through the eight XMM registers. Scalar floating returns still use ST(0). With a signature such as `--signature 'mix=i32x4(i32x4,i32x4)'`, the first three 128-bit vectors use XMM0 through XMM2, later vectors use 16-byte-aligned stack slots, and vector results use XMM0. These signatures also support callbacks and output to i386, ARMv7, and Thumb-2. i386 vector output requires an SSE2 target CPU. MXCSR state changes, MMX, and wider vectors are outside this subset. [Intel386 vector calling convention](https://uclibc.org/docs/psABI-i386.pdf#page=12)

### Linux s390x

Use `--from s390x` with `--args` for integer functions or typed signatures such as `--signature 'mix=f32(f32,u64,f64)'` for fixed-arity scalar functions. The ABI uses r2–r6 for integer parameters and f0/f2/f4/f6 for floating parameters. Stack arguments start at SP + 160, with f32 values right-justified in eight-byte slots. The frontend validates fixed frame sizes, callee-saved register spills, and the restoration of r14. Named calls use `brasl` and named tail calls use `j` or `jg`. Indirect calls and tails through `basr` and `br` use `--indirect LINE=COUNT` and expect target-ABI function pointers. Use `--source-march z13` to assemble instructions for that source CPU level.

Ordinary memory and data sections keep their big-endian byte order on every target. Conditional loads require a valid readable address because a source CPU may check the address even when the condition is false. Supported data references include `larl`, scalar PC-relative loads and stores, and `lgrl symbol@GOT`. Declared external symbols can be supplied at link time. As with big-endian PowerPC64, absolute data pointer initializers require a 64-bit big-endian target. Scalar binary floating point covers arithmetic, fused multiply-add and multiply-subtract, square root, comparisons, memory, and integer conversions. It assumes the default binary floating-point environment and excludes floating-point control-register effects and exception traps. Packed SIMD includes integer and binary floating-point arithmetic, fused multiply-add, comparisons, shifts, element access, bit selection, and byte permutations. Vector loads, stores, and stack spills preserve both element order and big-endian bytes. The frontend tracks the shared bits of FPRs and vector registers 0–15. Use `--source-march z15` for z15 code. Hexadecimal floating-point arithmetic, variable-arity calls, dynamic stack allocation, and arbitrary indirect jumps are outside the s390x source subset.

Linux s390x input supports local-exec, initial-exec, global-dynamic, and local-dynamic TLS. ASMX reads relocated offsets from private ELF literal pools, validates thread-pointer reconstruction through access registers `%a0` and `%a1`, and checks the descriptor in `%r2` and GOT base in `%r12` at `__tls_get_offset` calls. Local-dynamic references assume the variables share one source ELF module. GNU `@GOTNTPOFF` operands and `:tls_load:` markers require `s390x-linux-gnu-as`. Target-native TLS keeps the source's big-endian data layout, including for symbols declared with `--extern-data`. [s390x TLS ABI](https://www.uclibc.org/docs/tls.pdf#page=16)

For by-value vectors, declare signatures such as `--signature 'add_words=i32x4(i32x4,i32x4)'`. The hardware vector ABI uses v24, v26, v28, v30, v25, v27, v29, and v31 for arguments, eight-byte-aligned 16-byte stack slots for overflow, and v24 for returns. Direct calls, external functions, tail calls, and callbacks accept the same typed signatures. The source and target default to z13 when a hardware vector signature requires an s390x CPU. Select a newer CPU when the source instructions require one.

### Linux LoongArch64

Use `--from loongarch64` for LA64 assembly and `--target loongarch64` to generate Linux LP64D assembly or objects. Source signatures support `u64`, `f32`, and `f64`, with `void` for procedures. The LP64D floating arguments use `$fa0`–`$fa7`, followed by available general-purpose argument registers and stack slots. The frontend supports fixed stack frames, signed and unsigned branches, scalar memory operations, and LSX full-register memory moves used by Clang to copy stack arguments. It supports named calls and tail calls, including Clang's paired `%call36` sequence, and line-numbered `--indirect` signatures for callbacks. [LoongArch ELF ABI](https://loongson.github.io/LoongArch-Documentation/LoongArch-ELF-ABI-EN.html)

Scalar floating-point support includes arithmetic, fused operations, square root, comparisons and condition branches, signed integer conversions, memory access, and callee-saved FPRs. It assumes the default floating-point environment.

LSX and LASX support includes 128-bit and 256-bit vector loads and stores, integer arithmetic and saturation, shifts, comparisons, logical operations, shuffles, lane transfers, floating-point arithmetic, and signed and unsigned conversions. LASX byte shuffles and several other operations run independently in each 128-bit half, while `xvperm.w` and `xvpermi.d/q` select across the full register. The frontend shares the low register bits with LSX and scalar floating point, preserving the LASX upper half on LSX writes as documented for hardware. QEMU clears the upper half for some LSX instructions, so the hardware preservation check uses an explicit expected result on translated code. Use `--source-march la664` for LASX sources. Floating-point control-register effects and variable-arity calls remain outside the source subset. [GCC LASX intrinsic reference](https://gcc.gnu.org/onlinedocs/gcc-14.1.0/gcc/LoongArch-ASX-Vector-Intrinsics.html) [LoongArch SIMD register behavior](https://jia.je/unofficial-loongarch-software-optimization-guide/microarchitecture/vector/)

Declare 128-bit vectors passed by value with signatures such as `--signature 'add_words=i32x4(i32x4,i32x4)'`. With the LP64D C calling convention, these vectors use two consecutive general-purpose argument registers when available. If only a7 is available, the low half goes in a7 and the high half goes on the stack. A vector passed entirely on the stack is 16-byte aligned. Results use a0 and a1. Direct calls, external functions, tail calls, and callbacks accept the same typed signatures.

LoongArch64 by-value 256-bit source signatures such as `i32x8(i32x8,i32x8)` expose a typed interface on the output target. The source uses pointers to the input copies and a hidden result pointer. For callbacks, declare the callback's logical signature with `--indirect LINE=SIGNATURE` and pass a target-ABI function pointer. Named calls and callbacks can use Clang's 32-byte stack realignment and pass addresses of private vector argument and result buffers in integer registers. The frontend checks both permitted entry alignments and requires the same stack objects to be accessed in each case. General stack-address escape and arbitrary dynamic stack allocation remain outside the source subset. [Clang LoongArch ABI lowering](https://clang.llvm.org/doxygen/CodeGen_2Targets_2LoongArch_8cpp_source.html)

For data, the frontend recognizes PC-relative and GOT high/low relocations and checks that the high part reaches the corresponding low part. Initialized and zero-filled data, external data, and absolute pointer initializers are supported. Memory preserves the source's little-endian byte order. Absolute pointer initializers require a 64-bit little-endian target.

### Linux MIPS64

Use `--from mips64` for big-endian N64 or `--from mips64el` for little-endian N64. The same names select output targets. The source frontend accepts Release 2 scalar code and Release 5 MSA code. Compile Clang input with `-march=mips64r2 -mabi=64 -fPIC` for position-independent code or `-march=mips64r2 -mabi=64 -mno-abicalls -fno-pic -G0` for non-PIC code. Use `-march=mips64r5 -mmsa` for MSA. Scalar parameter slots use a0–a7 or f12–f19 according to each argument's position and type, then the stack. Integer results use v0 and scalar floating-point results use f0. [N64 calling convention](https://www.dyncall.org/pub/dyncall/dyncall/file/b104c5beec8b/doc/manual/callconvs/callconv_mips64.tex)

Use `.set noreorder` with an explicit instruction after each supported control transfer. A branch tests the original operands, then the delay instruction runs. For branch-likely instructions, the slot runs only when the branch is taken. Calls take their arguments after the slot, while indirect calls and tail jumps sample the function pointer before it. Declare those function pointers with `--indirect LINE=SIGNATURE`. Supported integer instructions include word and doubleword arithmetic, HI/LO multiplication and division, bitfield operations, shifts, conditionals, and scalar memory. [MIPS architecture manual](https://s3-eu-west-1.amazonaws.com/downloads-mips/documents/MD00083-2B-MIPS64INT-AFP-06.01.pdf)

Ordinary loads and stores preserve the source byte order. The frontend recognizes Clang's contiguous `%highest`, `%higher`, and `%hi` prefix and checks every matching `%lo` use. Absolute pointer initializers require a 64-bit target with the same byte order.

The eight Release 2 partial word and doubleword loads and stores support immediate displacements, including accesses through fixed stack and frame pointers. Each load merges the selected bytes into the operand and sign-extends word results. Each store updates the selected bytes in memory. A complementary load pair may start with a previously undefined destination when both instructions together replace the full value. [MIPS64 instruction manual](https://faculty.kfupm.edu.sa/COE/mudawar/coe501/tools_manuals/MIPS64_Vol2.pdf#page=195)

For shared memory, ASMX preserves aligned MIPS loads and stores as single-width LLVM atomics. It lowers full `sync` barriers to sequentially consistent fences and checks that `ll/sc` and `lld/scd` retry loops use a stable address and recompute each attempt without other memory access. The checked forms cover Clang's word and doubleword updates and masked byte and halfword updates. The lowered atomics retain the source byte order, including across big- and little-endian targets. Hardware reservation state and nonzero `sync` subtypes are outside this subset. [LLVM atomic instructions guide](https://llvm.googlesource.com/llvm-project/%2B/refs/heads/release/23.x/llvm/docs/Atomics.md)

For PIC input, ASMX recognizes Clang's GOT base setup, including its split form and fixed stack spills, and the stack-offset form of `.cpsetup` and `.cpreturn`. It supports local page relocations, global data and function addresses, and the high/low relocations emitted by `-mxgot`. It verifies that an `R_MIPS_JALR` hint agrees with the function address in register $25 before lowering that call or tail jump. Use `--extern-data` for external data, `--extern` for external functions, and `--indirect` for callback signatures. ASMX compiles output from PIC input as position-independent code and preserves local function binding. [LLVM MIPS assembler implementation](https://llvm.org/docs/doxygen/MipsTargetStreamer_8cpp_source.html)

MIPS64 N64 input supports Clang's local-exec, initial-exec, global-dynamic, and local-dynamic TLS in both byte orders. ASMX checks the high and low relocations, validates N64 GOT addresses, and reads the descriptor in `$4` after the resolver call's delay slot executes. It emits target-native TLS for `.tdata`, `.tbss`, and external TLS declarations while preserving source byte order. Both regular and large GOT forms use the `R_MIPS_JALR` hint for `__tls_get_addr`. Local-dynamic references assume the variable belongs to the same source ELF module. [LLVM MIPS64 TLS relocation tests](https://github.com/llvm/llvm-project/blob/main/lld/test/ELF/mips-tls-64.s)

ASMX recognizes Clang's bounds-checked switches with eight-byte absolute entries or N64 `.gpdword` PIC entries. It verifies table entry relocations in the assembled source object, then lowers the dispatch to local branches. The selector is sampled before the jump delay slot, and the slot runs before entering the chosen case. [LLVM N64 relocation tests](https://sources.debian.org/src/llvm-toolchain-17/1%3A17.0.6-22/lld/test/ELF/mips-64-rels.s)

The scalar hard-float frontend supports single- and double-precision arithmetic, conversions, indexed and displacement-based loads and stores, transfers between register files, condition-code branches and moves, and saving callee-preserved FPRs on the stack. Release 2 multiply-add uses separate product and sum rounding. Floating-point translation assumes the default rounding environment, with target-native NaN payload and exception behavior. Soft-float signatures, access to FCSR or MSACSR, register-based `.cpsetup`, and general indirect jumps remain outside the supported subset.

MSA translation covers selected 128-bit integer and floating-point arithmetic, saturation, comparisons, shifts, logical instructions, shuffles, and lane transfers. Memory operations preserve the source byte order of each lane for their given `.b`, `.h`, `.w`, or `.d` format, and scalar FPR writes invalidate the unspecified upper bits of the matching vector register. By-value vector arguments use an even-aligned pair of general-purpose argument slots or a 16-byte stack slot. Vector results use v0 and v1. These signatures work for direct calls, external functions and callbacks, and when targeting either N64 byte order from portable assembly. [MIPS64 MSA instruction set](https://s3-eu-west-1.amazonaws.com/downloads-mips/documents/MD00868-1D-MSA64-AFP-01.12.pdf)

## Local verification

The test driver uses Clang, LLD, llvm-readelf, and QEMU user-mode on an x86-64 Linux host. Run it with qemu-aarch64, qemu-riscv64, and qemu-s390x installed. The optional SLEIGH tests also use qemu-arm and llvm-objcopy.

```sh
python3 tests/check.py
python3 tests/check.py --llvm-upstream
uv --no-cache run --no-project --with pypcode==4.1.0 python tests/check.py --llvm-upstream --sleigh
```

The OS matrix checks object generation and imported symbols across 23 target triples, then runs file I/O, heap, environment, clocks, entropy, child process, and loopback TCP tests on Linux. Pass a Wine executable to run the same contract against a linked Windows executable. A wasi-libc sysroot and Node.js enable the WASI Preview 1 runtime test.

```sh
python3 tests/os_check.py
python3 tests/os_check.py --wine /usr/bin/wine
python3 tests/os_check.py --wasi-sysroot /usr/share/wasi-sysroot
```

The SDK tests cover argument quoting, standard-stream redirection, wait and termination, large seek offsets, metadata layout, and retryable directory reads.

```sh
python3 tests/os_sdk_check.py
python3 tests/os_sdk_check.py --aarch64 --i686
python3 tests/os_sdk_check.py --wine /usr/bin/wine --wasi-sysroot /usr/share/wasi-sysroot
```

The LLVM tests use a SHA-256-checked copy of the [upstream RV64 ALU fixture](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/alu64.ll). They compare translated functions against objects compiled directly from the upstream LLVM IR. Pass `--llvm-file` with a local copy of that fixture to run offline.

Run `python3 tests/rv32_check.py --llvm-upstream` for RV32 ILP32D. It runs Clang's optimized and unoptimized PIC and absolute-addressing input against the original RV32 binaries and six Linux targets. Cases include register pairs, floating and pointer arguments on the stack, callbacks, divide-by-zero and overflow, jump tables, reassembled RV64 output, and RV64 source cross-compiled to RV32. The optional flag executes the [pinned LLVM RV32 ALU fixture](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/alu32.ll).

Run `python3 tests/rv_atomic_check.py --llvm-upstream` for RV32 and RV64 atomic translation. The suite checks Clang's optimized and unoptimized assembly, byte and halfword updates, Zabha and Zacas, x86-64 thread contention, and release/acquire publication. The optional LLVM cases execute original RISC-V binaries and translations on x86-64, AArch64, s390x, and big-endian PowerPC64. [Atomic RMW](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/atomic-rmw.ll) · [Compare-exchange](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/atomic-cmpxchg.ll) · [Discarded AMO results](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/RISCV/atomic-rmw-discard.ll)

Run `python3 tests/a64_atomic_check.py --llvm-upstream` for AArch64 atomics. The suite executes original and translated Clang binaries with LSE and with Armv8.0-A exclusive instructions. It tests scalar and 64-bit pair operations on seven targets and 128-bit pairs on AArch64, x86-64, s390x, and big-endian PowerPC64. The optional LLVM cases cover four scalar widths, ordering variants, discarded results, acquire loads, and 128-bit compare-exchange. [LLVM LSE fixture](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/AArch64/atomic-ops-lse.ll) · [LLVM LDAPR fixture](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/AArch64/atomic-ops-ldapr.ll) · [LLVM 128-bit atomics fixture](https://github.com/llvm/llvm-project/blob/98500fc6776b5c9abd0fa49177239e57c5322f2a/llvm/test/CodeGen/AArch64/arm64-atomic-128.ll)

Run `python3 tests/x64_atomic_check.py --llvm-upstream` for x86-64 atomics. The suite compares original and translated Clang output on seven targets, with 128-bit pair comparisons on four of them. It also checks status flags, partial registers, signed bit offsets, RIP-relative addresses, thread contention, and acquire/release publication. The optional LLVM run compiles the same architecture-independent RMW and compare-exchange fixtures used by the RISC-V suite through x86-64 and compares the translated results on four other targets.

The native call tests include hand-written assembly and ordinary Clang output that saves registers, calls a function, and tail-calls another function. They compare execution on each of the three 64-bit architectures. Negative tests cover unbalanced frames, invalid restore slots, and volatile register use after a call.

Run `python3 tests/native_stack_check.py` to execute functions with ten integer arguments, frame-pointer-relative parameter loads, wide callbacks, and tail calls that overwrite an incoming argument slot. The test runs across x86-64, AArch64, RV64 and big-endian s390x targets.

Run `python3 tests/native_link_check.py` to test separate-library symbol resolution and register or memory callbacks on four Linux targets. The same script links the translated code as a Windows DLL and a macOS dylib, using llvm-nm, llvm-readobj, lld-link, and ld64.lld for the additional format and link checks.

Run `python3 tests/native_data_check.py` to exercise compiler-generated data access, relocated data and function pointers, and native or portable data across byte orders. The script also checks Windows DLL and macOS dylib linking with exported data.

Run `python3 tests/native_switch_check.py` to execute Clang jump-table modules and portable switches on x86-64, AArch64, RV64, and s390x. The tests cover multiple tables in one module, sparse cases, default paths, and invalid guards.

Run `python3 tests/native_float_check.py` to verify mixed scalar ABI calls, floating stack overflow arguments, comparison branches with NaN, and source-specific conversion results on four Linux targets. The script also links typed floating code into a Windows DLL and a macOS dylib.

Run `python3 tests/native_vector_check.py` to translate Clang-generated SSE, NEON, and RVV kernels to x86-64, AArch64, RV64, and s390x. It verifies the numerical results and lane byte order, checks the output for RVV arithmetic with llvm-objdump, and runs that output on QEMU with RVV enabled.

SLEIGH tests execute original ARM and Thumb programs and their translations, including compiler-generated loops, flag-dependent instructions, IT blocks, guest-memory updates, and seven-argument functions with fixed frames. They also independently check the masked shift counts and return encodings of x86-64, AArch64, and RV64 machine code. Run `uv run --no-project --with pypcode==4.1.0 python tests/arm_call_check.py` for module calls, separate-library calls, recursion, ARM/Thumb interworking, and tail calls with stack arguments. [SLEIGH and p-code reference](https://ghidra.re/ghidra_docs/languages/index.html)

Run `uv run --no-project --with pypcode==4.1.0 python tests/arm_tls_check.py --cross-libc` for ARM and Thumb TLS. It checks the original relocations and TLS symbols on twelve Linux targets, compares original and translated executables under QEMU, and runs code assembled from both ARM-to-Thumb and Thumb-to-ARM output. The libc cases check threads and late shared-library loading on x86-64, i386, and AArch64.

Run `uv run --no-project --with pypcode==4.1.0 python tests/arm_tls_desc_check.py` for descriptor calls, inline sequences, literal pools inside functions, and the three instruction relocations. The optional `--gnu-as`, `--gnu-gcc`, `--gnu-ld`, and `--sysroot` arguments run GNU2 source libraries and their translations through the ARM glibc loader under QEMU. The sysroot must contain `usr/arm-linux-gnueabihf`. The instruction-relocation cases inspect their original ELF objects and execute the generated output. GNU ld 2.44 and LLD reject these relocations during source linking.

Run `uv run --no-project --with pypcode==4.1.0 python tests/arm_float_check.py` to verify mixed hard-float calls, stack overflow arguments, aliasing, NaN comparisons, saturating conversions, and fused rounding. The x86-64 fused-arithmetic cases use qemu-x86_64 with the `max` CPU model.

Run `python3 tests/loong_check.py` with qemu-loongarch64 for original and translated LA64 execution. It covers Clang-generated calls and callbacks, stack parameters, signed word arithmetic, compiler-generated PIC data, and portable assembly round-tripping through LoongArch64.

Run `python3 tests/loong_atomic_check.py --llvm-upstream` with qemu-loongarch64 for original and translated LA64 atomics. It covers `la464` and `la664` compiler output, seven scalar targets, four 128-bit targets, threaded contention, and fenced publication. The optional LLVM run compiles the shared RMW and compare-exchange fixtures for both source CPU models, then compares each translated result on four other targets.

Run `python3 tests/loong_float_check.py` to compare original LP64D floating-point functions with translations on seven Linux architectures. It covers mixed arguments, stack forwarding, preserved FPRs, NaN comparisons, and fused arithmetic.

Run `python3 tests/loong_lsx_check.py --llvm-upstream` to compare Clang-generated and hand-written LSX kernels on seven Linux architectures. The optional flag downloads pinned LLVM intrinsic fixtures for addition, saturation, and dynamic shuffles.

Run `python3 tests/loong_lasx_check.py --llvm-upstream` for the corresponding LASX comparisons. The suite also covers cross-half permutations, overlapping registers, and private 32-byte vector spills across calls.

Run `python3 tests/loong_vector_abi_check.py` to check LP64D by-value vectors on seven Linux architectures. It exercises mixed signatures, split register and stack arguments, stack forwarding, callbacks, tail calls, and a round-trip through LoongArch64 assembly.

Run `python3 tests/wide_vector_check.py` to check 256-bit portable and LoongArch64 source signatures with C callers on seven Linux targets. It covers cross-half shuffles, typed external calls, callbacks, tail calls, both incoming stack alignments, and private 32-byte vector argument and result buffers.

Run `python3 tests/mips_check.py --llvm-upstream` with qemu-mips64 and qemu-mips64el to compare both N64 byte orders on nine Linux targets. It covers delay-slot ordering, branch annulment, integer and stack arguments, callbacks, relocated data, and portable assembly round-trips. The optional flag reuses pinned LLVM integer fixtures.

Run `python3 tests/mips_pic_check.py` to exercise both MIPS byte orders and both GOT sizes on nine Linux targets. It compares native and translated execution, links Linux shared libraries with text relocations disabled, runs the x86-64 libraries through the dynamic loader, and checks Windows x86-64/ARM64 and macOS ARM64 library linking and exports.

Run `python3 tests/mips_float_check.py --llvm-upstream` to compare Clang-generated mixed integer and floating-point code in both PIC modes with original execution. Hand-written COP1 cases cover delay slots, register transfers, indexed memory, and floating-point rounding boundaries. The optional flag reuses a pinned LLVM MIPS arithmetic fixture.

Run `python3 tests/mips_tls_check.py --cross-libc` for the four MIPS64 TLS models at `-O0` and `-O2`, including large-GOT input at `-O2`. It checks source relocations, symbol types on twelve Linux targets, QEMU execution for both input byte orders and for reassembled output in the opposite byte order, and thread-local values in executables and late-loaded shared libraries on x86-64, i386, and AArch64.

Run `python3 tests/mips_switch_check.py` to compare absolute and PIC switches from both N64 byte orders on nine Linux targets, including unoptimized frame-pointer code, scheduled delay slots, default entries inside the table, and nonzero case ranges.

Run `python3 tests/mips_unaligned_check.py --llvm-upstream` to compare packed C fields and individual partial memory operations in both byte orders on nine Linux targets. It exercises each alignment, fixed frames, and delay slots. The optional LLVM fixture tests a word copy with every source and destination alignment, including overlap.

Run `python3 tests/mips_atomic_check.py --llvm-upstream` to compare the N64 atomic source forms across ten Linux targets, including ARMv7. The test runs contention and release/acquire publication on x86-64 and optionally reuses LLVM's signed and unsigned atomic min/max fixture.

Run `python3 tests/mips_msa_check.py --llvm-upstream` to compare both source byte orders on nine Linux targets. The test uses QEMU's I6400 CPU for original MSA execution, checks by-value vector calls and portable round-trips, and optionally reuses LLVM's MSA bitcast fixture.

Run `python3 tests/i386_check.py --llvm-upstream --gcc` to compare Clang- and GCC-generated i386 integer code on eleven Linux targets. It also checks switch dispatch, ELF32 pointer initializers, PLT and GOT calls, stack realignment, frame-address copies across branches, and a portable assembly round-trip. The PIC tests exercise symbol addresses above 4 GiB and load x86-64 shared objects. The optional `--llvm-upstream` flag compiles pinned LLVM integer fixtures to i386 and translates them to four targets. The optional `--gcc` flag enables the GCC cases.

Run `python3 tests/i386_x87_check.py --gcc` for the x87 execution matrix on eleven Linux targets. It checks compiler-generated scalar arithmetic and calls, intermediate results that distinguish x87 precision from binary64, 80-bit spills, and integer conversions. It also verifies excess precision through local calls and dynamic symbol replacement on x86-64. The optional `--gcc` flag adds GCC-generated input.

Run `python3 tests/i386_simd_check.py --llvm-upstream` for scalar SSE, packed SSE2, PIC data references, vector calls, and stack spills. The optional flag compiles pinned LLVM SSE2 mask and shift fixtures to i386 assembly and compares their execution across the vector targets.

Run `python3 tests/i386_tls_check.py --gcc --cross-libc` to check the four GNU TLS models, native TLS symbols on twelve Linux targets, and independent thread-local state in executables and shared libraries on x86-64, i386, and AArch64. The optional GCC cases include GNU2 global-dynamic and local-dynamic descriptors at `-O0` and `-O2`, along with shared libraries loaded after a worker thread starts. The cross-libc runs require i386 multilib and an AArch64 Linux sysroot with GCC and QEMU.

Run `python3 tests/x64_tls_check.py --gcc --cross-libc` for the corresponding x86-64 input matrix. It checks the source ELF relocation types, optimized and unoptimized compiler output, GOT-indirect resolver calls, GNU2 descriptors, and TLS state in shared libraries loaded after a thread starts.

Run `python3 tests/a64_tls_check.py --gcc --cross-libc` for the AArch64 TLS matrix. It checks ELF relocations from Clang and both GCC dialects, verifies native TLS symbols on twelve output architectures, and compares executable and late-loaded shared-library behavior. The GCC cases also run an explicit traditional module-base and DTPREL sequence.

Run `python3 tests/rv_tls_check.py --cross-libc` for the RV64 TLS matrix. Pass `--arch riscv32` to run the RV32 matrix. It checks Clang's traditional and TLSDESC output and native TLS symbols on twelve Linux targets. Original and translated RV64 executables run under QEMU with two TLS blocks and a freestanding single-module resolver. The libc cases use real threads and late-loaded shared libraries on x86-64 and, with `--cross-libc`, on i386 and AArch64.

Run `python3 tests/loong_tls_check.py --cross-libc` for the LoongArch64 TLS matrix. To also execute the original extreme initial-exec and TLSDESC cases, pass `--gnu-ld /path/to/loongarch64-linux-gnu-ld`. These cases require the wide relocations implemented by GNU ld. Original and translated LoongArch64 executables use the freestanding single-module harness. The i386, x86-64, and AArch64 libc cases cover threads and late-loaded shared libraries.

Run `python3 tests/s390_check.py` with qemu-s390x to compare original compiler-generated s390x and condition-code cases with translations to six target architectures. It also compiles a portable example to s390x assembly and feeds that output back into the translator.

Run `python3 tests/s390_tls_check.py --cross-libc` for the s390x TLS matrix. It verifies ELF relocation types, tests both original and translated s390x code with two TLS blocks under QEMU, and checks threading and late shared-library loading on x86-64, i386, and AArch64. The GNU marker case runs when `s390x-linux-gnu-as` is installed.

Run `python3 tests/s390_float_check.py` to compare z10 and z13 Clang output and hand-written binary floating-point cases with six target architectures. It covers mixed register and stack arguments, typed direct calls and callbacks, partial FPR writes, fused arithmetic, and conversion rounding modes.

Run `python3 tests/s390_vector_check.py` to compare Clang-generated z15 and hand-written vector code with its translations to six target architectures. It covers lane ordering, byte shuffles, condition codes, FPR aliases, runtime lane indices, and vector stack spills.

Run `python3 tests/native_vector_abi_check.py` to compare Clang-generated x86-64 and AArch64 vector ABI modules on seven Linux target architectures. It also covers SSE and NEON element access, mixed scalar and vector registers, aligned stack arguments, and vector results from external calls and callbacks.

Run `python3 tests/s390_vector_abi_check.py` to exercise native vector ABI calls from independently compiled C, inspect the s390x ELF hardware-vector attribute with GNU readelf, and compile a typed portable function both directly and through s390x assembly.

Run `uv run --no-project --with pypcode==4.1.0 python tests/power_check.py` to execute Clang-generated PowerPC64 ELFv2 functions and their translations in both byte orders. It uses qemu-ppc64le and qemu-ppc64 and covers CTR loops, stack frames, ten-argument calls, recursion, tail calls, and byte-order checks.

Run `uv run --no-project --with pypcode==4.1.0 python tests/power_float_check.py` to compare original ELFv2 floating-point functions with translations to six target architectures. It exercises mixed and wide argument lists, direct calls and callbacks, callee-saved FPRs, fused arithmetic, comparisons, conversions, and both source byte orders.

Run `uv run --no-project --with pypcode==4.1.0 python tests/power_data_check.py` to exercise PowerPC64 TOC and GOT access to initialized, zero-filled, and external data. The script checks invalid relocation paths and links Windows and macOS libraries with exported data from both source byte orders.

Run `uv run --no-project --with pypcode==4.1.0 python tests/power_tls_check.py --cross-libc` for PowerPC64 TLS. It verifies ELF relocation types and target TLS symbols on twelve Linux targets, runs original and translated PowerPC64 code under QEMU in both byte orders, and compares threaded executables and late-loaded shared libraries on x86-64, i386, and AArch64.

Run `uv run --no-project --with pypcode==4.1.0 python tests/power_indirect_check.py` for callback calls and tail calls in both ELFv2 byte orders. It covers stack arguments, callback addresses held in data, void callbacks, and restoration of r2 before TOC access.

## License

asmx is available under the [MIT License](LICENSE). Berkeley SoftFloat is distributed under its [own license](runtime/softfloat/COPYING.txt).
