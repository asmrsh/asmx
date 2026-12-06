#!/bin/sh
set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$root"
host=$(uname -m)
compiler_arch=${ASMX_BUILD_ARCH:-$host}
compiler="$root/build/asmx"
if [ "$compiler_arch" != "$host" ]; then
    compiler="$compiler-$compiler_arch"
fi

compile() {
    if [ "$compiler_arch" = "$host" ]; then
        "$compiler" "$@"
    else
        "qemu-$compiler_arch" "$compiler" "$@"
    fi
}

tmp=$(mktemp -d "$root/build/.os-test.XXXXXX")
trap 'rm -rf "$tmp"' EXIT
trap 'exit 1' HUP INT TERM

input() {
    awk -v skip="$1" '
        BEGIN { count = split(skip, names, " "); for (i = 1; i <= count; ++i) omit[names[i]] = 1 }
        /^\.func / { name = $2; sub(/\(.*/, "", name); hide = name in omit }
        !hide { print }
    ' "$root/tests/os_fixture.pa"
    cat "$root/examples/os_io.pa" "$root/examples/os_file.pa"
}

input "" > "$tmp/full.pa"
input "run_process" > "$tmp/without-run.pa"
input "monotonic" > "$tmp/without-clock.pa"
input "identity run_process tcp_listen tcp_port tcp_connect tcp_accept tcp_close tcp_send tcp_recv" > "$tmp/wasi.pa"

linux=x86_64-linux-gnu
wasi=wasm32-wasip1
for target in \
    "$linux" aarch64-linux-gnu armv7-linux-gnueabihf riscv64-linux-gnu s390x-linux-gnu \
    x86_64-linux-android x86_64-apple-darwin aarch64-apple-darwin \
    x86_64-unknown-freebsd x86_64-unknown-netbsd x86_64-unknown-openbsd x86_64-unknown-dragonfly \
    x86_64-pc-solaris x86_64-unknown-haiku i386-unknown-hurd powerpc64-ibm-aix \
    x86_64-unknown-fuchsia x86_64-pc-cygwin x86_64-pc-windows-msvc aarch64-pc-windows-msvc \
    i686-pc-windows-msvc x86_64-w64-windows-gnu "$wasi"; do
    source="$tmp/full.pa"
    case "$target" in
        i386-unknown-hurd) source="$tmp/without-clock.pa" ;;
        x86_64-unknown-fuchsia|x86_64-unknown-haiku) source="$tmp/without-run.pa" ;;
        "$wasi") source="$tmp/wasi.pa" ;;
    esac
    compile "$source" --target "$target" --emit obj -o "$tmp/$target.o"
    llvm-nm -u "$tmp/$target.o" > "$tmp/symbols"
    case "$target" in
        *windows*)
            expected="ReadFile WriteFile CreateFileW GetStdHandle ExitProcess GetSystemInfo HeapAlloc NtFlushBuffersFile BCryptGenRandom"
            if rg -q '(^|[[:space:]])(write|fopen|getpagesize)$|chkstk' "$tmp/symbols"; then
                printf '%s\n' "Unexpected Windows imports for $target" >&2
                exit 1
            fi
            if [ "$target" = i686-pc-windows-msvc ]; then
                rg -Fq '__imp__WriteFile@20' "$tmp/symbols"
            fi
            ;;
        "$wasi")
            expected="__wasilibc_open_nomode"
            if rg -q 'getpid' "$tmp/symbols"; then exit 1; fi
            ;;
        *)
            expected="read write open _exit getpagesize malloc free fsync getenv poll"
            if rg -q 'WriteFile' "$tmp/symbols"; then exit 1; fi
            ;;
    esac
    for symbol in $expected; do
        if ! rg -Fq "$symbol" "$tmp/symbols"; then
            printf '%s\n' "Missing $symbol for $target" >&2
            exit 1
        fi
    done
done

compile "$tmp/full.pa" --emit ir -o "$tmp/unbound.ll"
rg -q 'declare i64 @asmx_os_write' "$tmp/unbound.ll"
if rg -q 'target triple =' "$tmp/unbound.ll"; then exit 1; fi
compile "$tmp/full.pa" --target "$linux" --emit ir -o "$tmp/bound.ll"
rg -q 'target triple =' "$tmp/bound.ll"
if rg -q '@WriteFile\(' "$tmp/bound.ll"; then exit 1; fi
sed -n '/^define .*@direct_output(/,/^}/p' "$tmp/bound.ll" > "$tmp/direct.ll"
rg -q '@write\(i32 1' "$tmp/direct.ll"
if rg -q ' br ' "$tmp/direct.ll"; then exit 1; fi

reject() {
    target=$1
    problem=$2
    cat > "$tmp/bad.pa"
    status=0
    compile "$tmp/bad.pa" --target "$target" > "$tmp/stdout" 2> "$tmp/stderr" || status=$?
    if [ "$status" -ne 1 ] || [ -s "$tmp/stdout" ] || ! rg -Fq "$problem" "$tmp/stderr"; then
        cat "$tmp/stderr" >&2
        printf '%s\n' "Expected $problem on $target" >&2
        exit 1
    fi
}

printf '.func f()\n os_exit 0\n ret 1\n' | reject "$linux" 'instruction after os_exit'
printf '.func f()\n os_write r, missing, 0, 1\n ret r\n' | reject "$linux" 'undefined register missing'
printf '.func f()\n os_exit 0\n' | reject wasm32-unknown-unknown 'no OS backend'
printf '.func f()\n os_pid pid\n ret pid\n' | reject "$wasi" 'os_pid is unavailable'
printf '.func f()\n os_tcp_listen result, 0x7f000001, 0, 4\n ret result\n' | reject "$wasi" 'is unavailable'
printf '.func f(path)\n os_run result, path\n ret result\n' | reject "$wasi" 'os_run is unavailable'
printf '.func asmx_os_exit()\n os_exit 0\n' | reject "$linux" 'conflicts with the portable OS ABI'
printf '.extern f(x)\n.func g()\n call value, f\n ret value\n' | reject "$linux" 'invalid call to f'
printf '.func g()\n ret 0\n.extern f(x)\n' | reject "$linux" 'must precede functions'
printf '.func write()\n os_std out, 1\n os_write r, out, 0, 0\n ret r\n' | reject "$linux" 'conflicts with an OS API'
printf '.func f(path, arguments, count, stdio)\n os_spawn result, path, arguments, count, stdio\n ret result\n' |
    reject "$wasi" 'os_spawn is unavailable'

compile "$tmp/full.pa" --target wasm32-unknown-unknown --os-runtime external --emit obj -o "$tmp/extern.o"
llvm-nm -u "$tmp/extern.o" > "$tmp/symbols"
rg -q 'asmx_os_write' "$tmp/symbols"
if rg -q 'WriteFile' "$tmp/symbols"; then exit 1; fi

cat > "$tmp/provider.s" <<'PROVIDER'
.text
.globl asmx_os_std, asmx_os_write, _start
asmx_os_std:
    movq %rdi, %rax
    ret
asmx_os_write:
    movl $1, %eax
    syscall
    testq %rax, %rax
    jns 1f
    movq $-1, %rax
1:
    ret
_start:
    leaq message(%rip), %rdi
    call send
    cmpq $4, %rax
    setne %dil
    movzbl %dil, %edi
    movl $60, %eax
    syscall
message:
    .ascii "asmx"
.section .note.GNU-stack,"",@progbits
PROVIDER
cat > "$tmp/provider.pa" <<'SOURCE'
.func send(buffer)
    os_std out, @stdout
    os_write count, out, buffer, 4
    ret count
SOURCE
compile "$tmp/provider.pa" --target "$linux" --os-runtime external --emit obj -o "$tmp/provider.o"
clang --no-default-config --target="$linux" -fuse-ld=lld -nostdlib -static \
    "$tmp/provider.s" "$tmp/provider.o" -o "$tmp/provider-check"
if [ "$host" = x86_64 ]; then
    "$tmp/provider-check" > "$tmp/provider-output"
else
    qemu-x86_64 "$tmp/provider-check" > "$tmp/provider-output"
fi
printf asmx > "$tmp/expected-provider"
cmp "$tmp/expected-provider" "$tmp/provider-output"

cat > "$tmp/asmx-child" <<'CHILD'
#!/bin/sh
exit 37
CHILD
chmod +x "$tmp/asmx-child"
clang --no-default-config -O2 tests/os_fixture.c "$tmp/$host-linux-gnu.o" -o "$tmp/os-check"
printf 'abc\000\r\n' > "$tmp/stdin"
printf 'abc' > "$tmp/expected-stderr"
printf 'abcde' > "$tmp/expected-file"
status=0
(cd "$tmp" && ASMX_OS_TEST_VALUE=测试 ASMX_OS_TEST_EMPTY= timeout 100 ./os-check < stdin > stdout 2> stderr) || status=$?
[ "$status" -eq 3 ]
cmp "$tmp/stdin" "$tmp/stdout"
cmp "$tmp/expected-stderr" "$tmp/stderr"
cmp "$tmp/expected-file" "$tmp/asmx-测试.dat"

mkdir "$tmp/sdk"
cat > "$tmp/sdk/asmx child" <<'CHILD'
#!/bin/sh
if [ "$#" -eq 1 ] && [ "$1" = --wait ]; then
    exec sleep 60
fi
printf '<%s>\n' "$@"
IFS= read -r line || exit 5
printf '%s\n' "$line"
printf 'err!' >&2
exit 37
CHILD
chmod +x "$tmp/sdk/asmx child"
compile tests/os_sdk_fixture.pa --target "$host-linux-gnu" --emit obj -o "$tmp/sdk/os-sdk.o"
llvm-nm -g --defined-only "$tmp/sdk/os-sdk.o" > "$tmp/symbols"
if rg -q 'asmx_os_' "$tmp/symbols"; then exit 1; fi
clang --no-default-config -O2 tests/os_sdk_fixture.c "$tmp/sdk/os-sdk.o" -o "$tmp/sdk/sdk-check"
(cd "$tmp/sdk" && timeout 100 ./sdk-check)

if [ "$host" != aarch64 ] && command -v aarch64-linux-gnu-gcc >/dev/null &&
    command -v qemu-aarch64 >/dev/null && [ -d /usr/aarch64-linux-gnu/include ]; then
    compile tests/os_sdk_fixture.pa --target aarch64-linux-gnu \
        --os-sysroot /usr/aarch64-linux-gnu --emit obj -o "$tmp/sdk/os-sdk-aarch64.o"
    aarch64-linux-gnu-gcc -static -O2 tests/os_sdk_fixture.c "$tmp/sdk/os-sdk-aarch64.o" -o "$tmp/sdk/sdk-aarch64"
    (cd "$tmp/sdk" && timeout 100 qemu-aarch64 ./sdk-aarch64)
fi

printf '%s\n' "OS lowering passed on 23 targets. Linux system and SDK bindings passed on $host."
