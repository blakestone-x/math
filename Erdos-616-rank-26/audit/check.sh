#!/bin/sh
# Supply a source path only if the verifier is not immediately above audit/.
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
src=${1:-"$here/../replay.cpp"}
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
trap 'exit 1' HUP INT TERM
# Use every definition preceding the verifier's main function verbatim.
sed '/^int main()[[:space:]]*{/,$d' "$src" > "$build/test.cpp"
cat "$here/tests.cpp" >> "$build/test.cpp"
"${CXX:-c++}" -O2 -std=c++17 -Wall -Wextra -pedantic \
    -fsanitize=undefined -fno-sanitize-recover=undefined \
    "$build/test.cpp" -o "$build/test"
"$build/test"
