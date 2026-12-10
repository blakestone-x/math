#!/usr/bin/env bash
# Clean, no-Mathlib replay of the actual-word defect certificate.
set -euo pipefail
lean_bin="$(command -v -- "${LEAN_BIN:-lean}" 2>/dev/null || command -v lean)"
lean_bin="$(cd -- "$(dirname -- "$lean_bin")" && pwd)/$(basename -- "$lean_bin")"
cd -- "$(dirname -- "$0")"
version="$("$lean_bin" --version)"
printf '%s\n' "$version"
case "$version" in *"version 4.24.0"*797c613eb9b6d4ec95db23e3e00af9ac6657f24b*) ;; *)
  printf 'Expected official Lean 4.24.0 (797c613eb9b6d4ec95db23e3e00af9ac6657f24b).\n' >&2
  exit 2 ;;
esac
test "$(git hash-object dependencies/CountingTree.lean)" = c5405f8226172e48878d44cfbce16e236b1791e1
cache="$(mktemp -d "${TMPDIR:-/tmp}"/a202062-primitive.XXXXXX)"
trap 'rm -f -- "$cache/CountingTree.olean" "$cache/PrimitiveDefect.olean"; rmdir -- "$cache"' EXIT
export LEAN_PATH="$cache"
timeout 90s "$lean_bin" -j1 -o "$cache/CountingTree.olean" dependencies/CountingTree.lean
timeout 90s "$lean_bin" -j1 -o "$cache/PrimitiveDefect.olean" PrimitiveDefect.lean
