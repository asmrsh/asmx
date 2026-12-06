#!/bin/sh
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd) || exit
compiler="$root/build/asmx"
case "$(uname -s)" in
    MINGW*|MSYS*) compiler="$compiler.exe" ;;
esac
if [ -x "$compiler" ]; then
    ASMX_REFERENCE_FALLBACK=1 "$compiler" "$@"
    status=$?
    [ "$status" -ne 125 ] && exit "$status"
fi
exec python3 "$root/asmx_reference.py" "$@"
