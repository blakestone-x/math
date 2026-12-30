#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_BIN:=lean}"
: "${MATHLIB_ROOT:?point to pinned Mathlib checkout}"
"$LEAN_BIN" --version
"$LEAN_BIN" --version | grep -F '714601b'
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$tmp/UniformCut.olean" UniformCut.lean | tee "$tmp/source.log"
"$LEAN_BIN" -j1 CheckUniformCut.lean | tee "$tmp/check.log"
for type in source check; do
  log="$tmp/$type.log"
  test "$(grep -Ec '^.UniformCut\..*(depends on axioms:|does not depend on any axioms)' "$log")" = 35
  if grep -E 'warning:|error:|sorryAx|native_decide' "$log"; then exit 1; fi
  sed -n 's/.*depends on axioms: \[\(.*\)\]/\1/p' "$log" | tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -vE '^(propext|Classical.choice|choice|Quot.sound)$' && exit 1 || true
done
diff -u "$tmp/source.log" "$tmp/check.log"
echo 'PASS: 35 UniformCut declarations, matching source/import axiom reports'
