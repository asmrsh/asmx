#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$root"
compiler=./build/asmx
host=$(uname -m)
case "$host" in arm64) host=aarch64 ;; esac
compiler_arch=${ASMX_BUILD_ARCH:-$host}
case "$compiler_arch" in arm64) compiler_arch=aarch64 ;; esac
case "$(uname -s)" in
    Darwin) host_os=macos ;;
    MINGW*|MSYS*) host_os=windows ;;
    *) host_os=linux ;;
esac
compiler_os=${ASMX_BUILD_OS:-$host_os}
runner=
if [ "$compiler_arch" != "$host" ]; then
    compiler="./build/asmx-$compiler_arch"
    runner="qemu-$compiler_arch"
fi
if [ "$compiler_os" = windows ]; then
    if [ "$host_os" = windows ] && [ "$compiler_arch" = "$host" ]; then
        compiler=./build/asmx.exe
    elif [ -n "${ASMX_WINDOWS_RUNNER:-}" ]; then
        compiler="./build/asmx-$compiler_arch-windows.exe"
        runner=$ASMX_WINDOWS_RUNNER
    else
        printf 'Set ASMX_WINDOWS_RUNNER or run this test on Windows.\n' >&2
        exit 1
    fi
elif [ "$compiler_os" != "$host_os" ]; then
    printf 'Run the self-compilation test on the compiler target operating system.\n' >&2
    exit 1
fi

compile_input() {
    if [ -z "$runner" ]; then
        "$compiler" "$@"
    else
        "$runner" "$compiler" "$@"
    fi
}

tmp=$(mktemp -d build/.self-host.XXXXXX)
trap 'rm -rf "$tmp"' EXIT
trap 'exit 1' HUP INT TERM

if [ "$compiler_os" = windows ]; then
    compile_input examples/mix.pa --target "$compiler_arch-w64-windows-gnu" --emit obj -o "$tmp/mix.o"
    if [ -z "$runner" ]; then
        windows_cc=${CC:-cc}
    else
        case "$compiler_arch" in
            x86_64) windows_cc=${CC:-x86_64-w64-mingw32-gcc} ;;
            *) windows_cc=${CC:-$compiler_arch-w64-mingw32-clang} ;;
        esac
    fi
    printf '%s\n' 'unsigned long long mix(unsigned long long, unsigned long long);' \
        'int main(void) { return mix(7, 11) != 74; }' |
        "$windows_cc" -x c - -x none "$tmp/mix.o" -o "$tmp/mix.exe"
    if [ -z "$runner" ]; then "$tmp/mix.exe"; else "$runner" "$tmp/mix.exe"; fi
    printf 'Self-compiled objects passed on Windows %s.\n' "$compiler_arch"
    exit 0
fi

if [ "$compiler_os" = macos ]; then
    if [ "$compiler_arch" != "$host" ]; then
        printf 'Run the macOS self-compilation test on the compiler target host.\n' >&2
        exit 1
    fi
    for arch in x86_64 aarch64; do
        compile_input examples/mix.pa --target "$arch-apple-macos11" --emit obj -o "$tmp/mix-$arch.o"
    done
    printf '%s\n' 'unsigned long mix(unsigned long, unsigned long);' \
        'int main(void) { return mix(7, 11) != 74; }' |
        cc -x c - -x none "$tmp/mix-$host.o" -o "$tmp/mix"
    "$tmp/mix"
    printf 'Self-compiled objects passed on macOS %s.\n' "$host"
    exit 0
fi

for source in x86_64 aarch64 riscv64; do
    sed "s/\.func mix(/.func ${source}_mix(/" examples/mix.pa > "$tmp/$source.pa"
    compile_input "$tmp/$source.pa" --target "$source" --emit asm -o "$tmp/$source.s"
done

for source in x86_64 aarch64 riscv64; do
    awk '
        $1 == "callq" || $1 == "blr" || ($1 == "jalr" && $2 == "ra,") { call = NR }
        ($1 == "jmp" && $2 ~ /^\*/) || $1 == "br" || ($1 == "jalr" && $2 == "zero,") { tail = NR }
        END { if (!call || !tail) exit 1; print call, tail }
    ' "tests/native_indirect-$source.s" > "$tmp/$source-callback.lines"
done
for source in x86_64 aarch64 riscv64; do
    sed "s/bias_bytes/${source}_bias/g" "examples/native/bias_bytes-$source.s" > "$tmp/$source-bias.s"
    sed "s/call_pair/${source}_pair/g; s/step/${source}_step/g" \
        "examples/native/call_pair-$source.s" > "$tmp/$source-pair.s"
done

tls_sources='x86_64 x86_64-gd x86_64-ie x86_64-ld x86_64-desc aarch64 riscv64'
for source in mips mipsel; do
    sed -E "s/(asmx_mips_(scalar|delay|memory|add|sub|check))/\1_$source/g" \
        tests/native_scalar-mips.s > "$tmp/$source.s"
done
for arch in x86_64 aarch64 riscv64 riscv32 s390x; do
    for source in src/*.pa; do
        module=${source##*/}
        compile_input "$source" --target "$arch" --emit obj -o "$tmp/${module%.pa}.o"
    done
    compile_input src/identifier-bootstrap.s --from x86_64 --args 1 \
        --target "$arch" --emit obj -o "$tmp/bootstrap.o"
    compile_input tests/portable_fixture.pa --target "$arch" --emit obj -o "$tmp/fixture.o"
    compile_input tests/native_contract-x86_64.s --from x86_64 \
        --signature 'asmx_call_mutate=void(ptr,u32)' --extern 'asmx_mutate=void(ptr,u32)' \
        --signature 'asmx_native_cmov_word=u64(u32,u32,u64)' \
        --signature 'asmx_native_cmov_parity=u64(f64,f64,u64,u64)' \
        --signature 'asmx_native_set_below=u64(u64,u64)' \
        --target "$arch" --emit obj -o "$tmp/native-contract.o"
    compile_input tests/native_division-x86_64.s --from x86_64 \
        --signature 'asmx_native_div_word=u64(u32,u32)' \
        --signature 'asmx_native_div_unsigned=u64(u64,u64,u64,ptr)' \
        --signature 'asmx_native_div_signed=u64(u64,u64,u64,ptr)' \
        --target "$arch" --emit obj -o "$tmp/native-x86-division-$arch.o"
    compile_input tests/native_float-aarch64.s --from aarch64 \
        --signature 'asmx_native_float=f64(f32,f64,u32)' \
        --signature 'asmx_native_flags=u32(f32,f32,u32)' \
        --signature 'asmx_native_overflow=u32(u32)' \
        --signature 'asmx_native_a64_call=f32(f32,u32)' \
        --extern 'asmx_float_transform=f32(f32,u32)' \
        --target "$arch" --emit obj -o "$tmp/native-float.o"
    set --
    sse_input=tests/native_float-x86_64.s
    if [ "$arch" = riscv32 ]; then
        # The freestanding image has no compiler runtime for __floatdisf.
        sse_input="$tmp/native-float32.s"
        sed '/^\.globl asmx_native_sse_from_long/,$d' tests/native_float-x86_64.s > "$sse_input"
    else
        set -- --signature 'asmx_native_sse_from_long=f32(u64)'
    fi
    compile_input "$sse_input" --from x86_64 \
        --signature 'asmx_native_sse=f64(f32,f64,ptr)' \
        --signature 'asmx_native_sse_call=f32(f32,u32)' \
        --signature 'asmx_native_sse_to_long=u64(f64)' \
        --signature 'asmx_native_sse_to_word=u64(ptr)' \
        --signature 'asmx_native_sse_from_word=f64(ptr)' \
        --signature 'asmx_native_sse_compare=u32(f64,ptr)' "$@" \
        --extern 'asmx_float_transform=f32(f32,u32)' \
        --target "$arch" --emit obj -o "$tmp/native-sse.o"
    compile_input tests/native_float-riscv64.s --from riscv64 \
        --signature 'asmx_native_rv_mix=f64(f32,f64,u32)' \
        --signature 'asmx_native_rv_unbox=u64(u64)' \
        --signature 'asmx_native_rv_convert=u32(f32)' \
        --signature 'asmx_native_rv_memory=f32(ptr,f32)' \
        --signature 'asmx_native_rv_call=f32(f32,u32)' \
        --extern 'asmx_float_transform=f32(f32,u32)' \
        --target "$arch" --emit obj -o "$tmp/native-rv-float.o"
    for source in $tls_sources; do
        case "$source" in riscv*) fixture=riscv ;; *) fixture=$source ;; esac
        compile_input "tests/native_tls-$fixture.s" --from "${source%%-*}" \
            --signature 'asmx_tls_read=u32()' --signature 'asmx_tls_read_next=u32()' \
            --signature 'asmx_tls_write=void(u32,u32)' --signature 'asmx_tls_read_blank=u32()' \
            --signature 'asmx_tls_read_external=u32()' --extern-data tls_external \
            --signature 'asmx_tls_pointer=ptr()' \
            --target "$arch" --emit obj -o "$tmp/tls-$source-$arch.o"
    done
    compile_input tests/native_data-x86_64.s --from x86_64 \
        --signature 'asmx_data_change=u64(u64)' --signature 'asmx_data_load_sse=f64()' \
        --signature 'asmx_data_offset=u32()' \
        --signature 'asmx_data_x86_external=0' --extern-data asmx_external_counter \
        --signature 'asmx_x86_indexed_data=u32(ptr,u64,u32)' \
        --signature 'asmx_x86_lea_without_base=u64(u64)' --signature 'asmx_x86_lea_word=u64(u64,u64)' \
        --signature 'asmx_data_pointer=ptr()' --target "$arch" --emit obj -o "$tmp/native-x86-data.o"
    compile_input tests/native_data-aarch64.s --from aarch64 \
        --signature 'asmx_data_a64=1' --signature 'asmx_data_a64_fp=f64()' \
        --signature 'asmx_data_a64_external=0' --extern-data asmx_external_counter \
        --target "$arch" --emit obj -o "$tmp/native-a64-data.o"
    compile_input tests/native_simd-x86_64.s --from x86_64 \
        --signature 'asmx_native_packed_add=void(ptr,ptr,ptr)' \
        --signature 'asmx_native_packed_wide=void(ptr,ptr)' \
        --signature 'asmx_native_packed_zero=void(ptr,ptr)' \
        --signature 'asmx_native_packed_mix=void(ptr,ptr)' \
        --signature 'asmx_native_packed_sat=void(ptr,ptr,ptr)' \
        --target "$arch" --emit obj -o "$tmp/native-simd.o"
    compile_input tests/native_simd-aarch64.s --from aarch64 \
        --signature 'asmx_native_neon_add=void(ptr,ptr,ptr)' \
        --signature 'asmx_native_neon_scalar=void(ptr,ptr)' \
        --target "$arch" --emit obj -o "$tmp/native-neon.o"
    compile_input tests/native_data-riscv64.s --from riscv64 \
        --signature 'asmx_data_rv=1' --signature 'asmx_data_rv_external=0' \
        --signature 'asmx_data_rv_absolute=0' --extern-data asmx_external_counter \
        --target "$arch" --emit obj -o "$tmp/native-rv-data.o"
    compile_input tests/native_atomic-aarch64.s --from aarch64 --source-march armv8.1-a \
        --signature 'asmx_atomic_add_arm=u32(ptr,u32)' \
        --signature 'asmx_atomic_cas_arm=u32(ptr,u32,u32)' \
        --signature 'asmx_atomic_store_arm=void(ptr,u32)' \
        --signature 'asmx_atomic_read_arm=u32(ptr)' \
        --signature 'asmx_atomic_retry_arm=u32(ptr,u32)' \
        --target "$arch" --emit obj -o "$tmp/native-a64-atomic.o"
    compile_input tests/native_atomic-riscv64.s --from riscv64 --source-march rv64gc_zacas \
        --signature 'asmx_atomic_add_rv=u64(ptr,u32)' \
        --signature 'asmx_atomic_cas_rv=u64(ptr,u32,u32)' \
        --signature 'asmx_atomic_retry_rv=u64(ptr,u32)' \
        --target "$arch" --emit obj -o "$tmp/native-rv-atomic.o"
    if [ "$arch" = riscv32 ]; then
        sed '/^\.globl asmx_atomic_x86_branch/,$d' tests/native_atomic-x86_64.s > "$tmp/native-atomic32.s"
        compile_input "$tmp/native-atomic32.s" --from x86_64 \
            --signature 'asmx_atomic_x86_byte=u64(ptr,u64)' \
            --target "$arch" --emit obj -o "$tmp/native-x86-atomic.o"
    else
        compile_input tests/native_atomic-x86_64.s --from x86_64 \
            --signature 'asmx_atomic_x86_byte=u64(ptr,u64)' \
            --signature 'asmx_atomic_x86_branch=u32(ptr,u64,u64)' \
            --target "$arch" --emit obj -o "$tmp/native-x86-atomic.o"
    fi
    for source in x86_64 aarch64 riscv64; do
        compile_input "$tmp/$source.s" --from "$source" --args 2 \
            --target "$arch" --emit obj -o "$tmp/$source-mix.o"
    done
    for source in x86_64 aarch64 riscv64; do
        compile_input "$tmp/$source-bias.s" --from "$source" --args 3 \
            --target "$arch" --emit obj -o "$tmp/$source-bias.o"
        compile_input "$tmp/$source-pair.s" --from "$source" \
            --signature "${source}_pair=u64(u32, u64)" \
            --signature "${source}_step=u64(u32, u64)" \
            --target "$arch" --emit obj -o "$tmp/$source-pair.o"
    done
    for source in x86_64 aarch64 riscv64; do
        set --
        case "$source" in
            x86_64) suffix=x86; set -- --signature 'asmx_native_stack_x86=u64(u32)' ;;
            aarch64) suffix=arm; set -- --signature 'asmx_native_stack_arm=u64(u32)' ;;
            riscv64) suffix=rv; set -- --signature 'asmx_native_stack_rv=u64(u32)' ;;
        esac
        read -r line tail_line < "$tmp/$source-callback.lines"
        compile_input "tests/native_indirect-$source.s" --from "$source" \
            --signature "asmx_native_pointer_$suffix=u64(ptr,u32)" \
            --signature "asmx_native_tail_$suffix=u64(ptr,u32)" \
            --signature "asmx_native_forward_$suffix=u64(u32)" \
            "$@" \
            --extern 'asmx_callback=u64(u32)' \
            --indirect "$line=u64(u32)" --indirect "$tail_line=u64(u32)" \
            --target "$arch" --emit obj -o "$tmp/$source-callback.o"
    done
    set --
    if [ "$arch" = x86_64 ]; then
        set -- -mstackrealign
    fi
    if [ "$arch" != riscv32 ]; then
        set -- "$@" -DASMX_NATIVE_ATOMIC64_TEST
    fi
    case "$arch" in
        x86_64|aarch64|riscv64)
            compile_input tests/native_data_reloc-x86_64.s --from x86_64 \
                --signature 'asmx_reloc_probe=ptr()' --extern-data asmx_external_counter \
                --target "$arch" --emit obj -o "$tmp/native-data-reloc.o"
            set -- "$@" -DASMX_NATIVE_RELOC_TEST "$tmp/native-data-reloc.o"
            ;;
    esac
    compile_input tests/native_integer-aarch64.s --from aarch64 \
        --signature 'asmx_a64_quotient=2' --signature 'asmx_a64_upper=2' \
        --signature 'asmx_a64_long_add=3' --target "$arch" --emit obj -o "$tmp/native-a64-int.o"
    compile_input tests/native_integer-riscv64.s --from riscv64 \
        --signature 'asmx_rv_quotient=2' --signature 'asmx_rv_rem=2' \
        --signature 'asmx_rv_upper=2' --target "$arch" --emit obj -o "$tmp/native-rv-int.o"
    set -- "$@" "$tmp/native-a64-int.o" "$tmp/native-rv-int.o"
    compile_input tests/native_pair-riscv32.s --from riscv32 \
        --signature 'asmx_rv32_pair_add=u64(u64,u64)' \
        --signature 'asmx_rv32_pair_middle=u64(u32,u64,u32)' \
        --signature 'asmx_rv32_memory_change=u32(ptr,u32)' \
        --target "$arch" --emit obj -o "$tmp/native-rv32-pair.o"
    set -- "$@" "$tmp/native-rv32-pair.o"
    for source in mips mipsel; do
        compile_input "$tmp/$source.s" --from "$source" \
            --signature "asmx_mips_scalar_$source=u32(u32,u32,u32)" \
            --signature "asmx_mips_delay_$source=u32(u32,u32,u32)" \
            --signature "asmx_mips_memory_$source=u32(ptr,u32)" \
            --signature "asmx_mips_add_$source=u32(u32,u32)" \
            --signature "asmx_mips_sub_$source=u32(u32,u32)" \
            --signature "asmx_mips_check_$source=u32(u32,u32)" \
            --target "$arch" --emit obj -o "$tmp/$source-scalar-$arch.o"
        set -- "$@" "$tmp/$source-scalar-$arch.o"
    done
    compile_input tests/native_scalar-sparcv9.s --from sparcv9 \
        --signature 'asmx_sparc_leaf=u64(u64,u64)' \
        --signature 'asmx_sparc_window=u64(u64,u64,u64)' \
        --signature 'asmx_sparc_branch=u64(u64,u64)' \
        --signature 'asmx_sparc_memory=u64(ptr,u64)' \
        --signature 'asmx_sparc_invoke=u64(u64,u64)' \
        --signature 'asmx_sparc_single=f32(f32,f32)' \
        --signature 'asmx_sparc_double=f64(f64,u32,ptr)' \
        --signature 'asmx_sparc_compare=u64(f64,f64)' \
        --signature 'asmx_sparc_convert=f32(f64)' \
        --signature 'asmx_sparc_fp_invoke=f64(f64,f32)' \
        --extern 'asmx_sparc_external=u64(u64,u64)' \
        --extern 'asmx_sparc_external_fp=f64(f64,f32)' \
        --target "$arch" --emit obj -o "$tmp/native-sparc.o"
    set -- "$@" "$tmp/native-sparc.o"
    for source in src/*.pa; do
        module=${source##*/}
        case "$module" in
            identifier.pa|abi.pa|atomic.pa|call.pa|cli.pa|compile_symbols.pa|compiler.pa|control.pa|data.pa|driver.pa|floating.pa|function.pa|graph_host.pa|n64_abi.pa|host_io.pa|main.pa|native_arm_packed.pa|native_arm_tls.pa|native_atomic.pa|native_contract.pa|native_elf_data.pa|native_header.pa|native_lift.pa|native_mips_o32.pa|native_reloc_data.pa|native_reservation.pa|native_rv32_pointer.pa|native_rv_address.pa|native_rv_float.pa|native_sparc.pa|native_stack.pa|native_x86_packed.pa|native_x86_tls.pa|os_codegen.pa|process.pa|registers.pa|scalar.pa|sdk.pa|symbols.pa|vector_abi.pa|verify.pa) ;;
            *) set -- "$@" "$tmp/${module%.pa}.o" ;;
        esac
    done
    case "$arch" in
        aarch64|riscv64|s390x)
            compile_input tests/vector_abi.pa --target "$arch" --emit obj -o "$tmp/abi.o"
            vector_callback=$(awk '$1 == "callq" && $2 == "*%rdi" { print NR }' tests/native_simd_abi-x86_64.s)
            compile_input tests/native_simd_abi-x86_64.s --from x86_64 \
                --signature 'asmx_native_vector_delta=i32x4(i32x4,i32x4)' \
                --signature 'asmx_native_vector_sum=i32x8(i32x8,i32x8)' \
                --signature 'asmx_native_vector_call=i32x4(i32x4,i32x4)' \
                --signature 'asmx_native_vector_callback=i32x4(ptr,i32x4,i32x4)' \
                --signature 'asmx_native_vector_tail=i32x4(i32x4,i32x4)' \
                --indirect "$vector_callback=i32x4(i32x4,i32x4)" \
                --target "$arch" --emit obj -o "$tmp/native-simd-abi.o"
            compile_input tests/native_simd_abi-aarch64.s --from aarch64 \
                --signature 'asmx_native_neon_delta=i32x4(i32x4,i32x4)' \
                --signature 'asmx_native_neon_call=i32x4(i32x4,i32x4)' \
                --target "$arch" --emit obj -o "$tmp/native-neon-abi.o"
            set -- "$@" -DASMX_VECTOR_ABI_TEST "$tmp/abi.o" "$tmp/native-simd-abi.o" "$tmp/native-neon-abi.o"
            if [ "$arch" = s390x ]; then
                set -- "$@" -march=z13
            fi
            ;;
    esac
    for identifier in identifier bootstrap; do
        clang "$@" --no-default-config --target="$arch-linux-gnu" -fuse-ld=lld \
            -nostdlib -static -ffreestanding -fno-stack-protector -O2 \
            tests/self_host.c "$tmp/$identifier.o" \
            "$tmp/fixture.o" "$tmp/x86_64-mix.o" "$tmp/aarch64-mix.o" "$tmp/riscv64-mix.o" \
            "$tmp/x86_64-bias.o" "$tmp/aarch64-bias.o" "$tmp/riscv64-bias.o" \
            "$tmp/x86_64-pair.o" "$tmp/aarch64-pair.o" "$tmp/riscv64-pair.o" \
            "$tmp/x86_64-callback.o" "$tmp/aarch64-callback.o" "$tmp/riscv64-callback.o" \
            "$tmp/native-contract.o" "$tmp/native-x86-division-$arch.o" \
            "$tmp/native-float.o" "$tmp/native-sse.o" "$tmp/native-rv-float.o" \
            "$tmp/native-x86-data.o" "$tmp/native-a64-data.o" "$tmp/native-rv-data.o" \
            "$tmp/native-simd.o" "$tmp/native-neon.o" \
            "$tmp/native-a64-atomic.o" "$tmp/native-rv-atomic.o" "$tmp/native-x86-atomic.o" \
            -o "$tmp/check"
        if [ "$arch" = "$host" ]; then
            "$tmp/check"
        else
            "qemu-$arch" "$tmp/check"
        fi
    done
    printf '%s\n' "Self-compiled modules passed on $arch"
done

cc tests/native_trap.c "$tmp/mips-scalar-$host.o" "$tmp/mipsel-scalar-$host.o" \
    "$tmp/native-x86-division-$host.o" -o "$tmp/trap-test"
(ulimit -c 0; "$tmp/trap-test")

for source in $tls_sources; do
    cc -pthread tests/native_tls.c "$tmp/tls-$source-$host.o" -o "$tmp/tls"
    "$tmp/tls"
    if [ "$host" != aarch64 ] && command -v aarch64-linux-gnu-gcc >/dev/null; then
        aarch64-linux-gnu-gcc -static -pthread tests/native_tls.c \
            "$tmp/tls-$source-aarch64.o" -o "$tmp/tls-arm"
        qemu-aarch64 "$tmp/tls-arm"
    fi
done
cc -pthread -rdynamic tests/native_tls_late.c -ldl -o "$tmp/tls-late"
for model in gd ld desc; do
    cc -shared "$tmp/tls-x86_64-$model-$host.o" -o "$tmp/tls-$model.so"
    "$tmp/tls-late" "$tmp/tls-$model.so"
done
cat >"$tmp/tls-invalid.s" <<'ASM'
.text
.globl invalid_tls
.type invalid_tls,@function
invalid_tls:
    subq $8, %rsp
    leaq local_tls@TLSLD(%rip), %rdi
    callq __tls_get_addr@PLT
    movl tls_external@DTPOFF(%rax), %eax
    addq $8, %rsp
    ret
.section .tdata,"awT",@progbits
.type local_tls,@tls_object
local_tls:
    .long 0
.size local_tls,4
ASM
if compile_input "$tmp/tls-invalid.s" --from x86_64 --signature 'invalid_tls=u32()' \
    --extern-data tls_external --emit ir >"$tmp/tls-invalid.log" 2>&1; then
    printf 'The local-dynamic sequence accepted an external symbol.\n' >&2
    exit 1
fi

for target in i386 mips mipsel; do
    source=mipsel
    set --
    case "$target" in
        mips) source=mips ;;
    esac
    case "$target" in
        mips*) set -- -mabicalls -fno-pic -G0 ;;
    esac
    compile_input tests/native_reloc32-mips.s --from "$source" --signature 'asmx_reloc32=0' \
        --target "$target" --emit obj -o "$tmp/reloc32.o"
    clang "$@" --no-default-config --target="$target-linux-gnu" -fuse-ld=lld \
        -nostdlib -static -Wl,-e,_start -ffreestanding -fno-stack-protector -O2 \
        tests/native_reloc.c "$tmp/reloc32.o" -o "$tmp/reloc32"
    (ulimit -c 0; "qemu-$target" "$tmp/reloc32")
done

for route in sparcv9:s390x mips64:s390x mips64el:x86_64; do
    source=${route%:*}
    target=${route#*:}
    case "$source" in mips*) fixture=mips ;; *) fixture=$source ;; esac
    compile_input "tests/native_reloc64-$fixture.s" --from "$source" --signature 'asmx_reloc64=0' \
        --target "$target" --emit obj -o "$tmp/reloc64.o"
    clang --no-default-config --target="$target-linux-gnu" -fuse-ld=lld \
        -nostdlib -static -Wl,-e,_start -ffreestanding -fno-stack-protector -O2 \
        tests/native_reloc.c "$tmp/reloc64.o" -o "$tmp/reloc64"
    if [ "$target" = "$host" ]; then
        (ulimit -c 0; "$tmp/reloc64")
    else
        (ulimit -c 0; "qemu-$target" "$tmp/reloc64")
    fi
done

for arch in mips64 mips64el; do
    triple="$arch-linux-gnuabi64"
    compile_input tests/vector_abi_n64.pa --target "$triple" --emit obj -o "$tmp/abi-n64.o"
    clang --no-default-config --target="$triple" -fuse-ld=lld -mno-abicalls -fno-pic -G0 \
        -nostdlib -static -Wl,-e,_start -ffreestanding -fno-stack-protector -O2 \
        tests/vector_abi_n64.c "$tmp/abi-n64.o" -o "$tmp/check"
    "qemu-$arch" "$tmp/check"
    printf '%s\n' "N64 vector calls passed on $arch"
done

for target in i386-linux-gnu armv7-linux-gnueabihf thumbv7-linux-gnueabihf \
    loongarch64-linux-gnu powerpc64le-linux-gnu powerpc64-linux-gnu \
    mips-linux-gnu mipsel-linux-gnu mips64-linux-gnuabi64 mips64el-linux-gnuabi64 \
    sparc64-linux-gnu aarch64-apple-darwin \
    x86_64-pc-windows-msvc aarch64-pc-windows-msvc wasm32-wasip1; do
    for module in src/*.pa runtime/host/*.pa; do
        compile_input "$module" --target "$target" --emit obj -o "$tmp/target.o"
    done
    compile_input tests/portable_fixture.pa --target "$target" --emit obj -o "$tmp/fixture.o"
    printf '%s\n' "Cross-compiled compiler and portable runtime modules for $target"
done

"$root/tests/os_test.sh"
