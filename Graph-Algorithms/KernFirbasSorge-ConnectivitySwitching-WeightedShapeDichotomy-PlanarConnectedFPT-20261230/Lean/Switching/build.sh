#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_BIN:=lean}"
: "${MATHLIB_ROOT:?point to pinned Mathlib checkout}"
"$LEAN_BIN" --version | grep -F '714601b'
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in SwitchingLocal SwitchingGlobal SwitchingPath SwitchingCost SwitchingShape SwitchingConverse SwitchingExact SwitchingBaseline SwitchingBridge; do
  case "$module" in SwitchingLocal) expected=21;; SwitchingGlobal) expected=24;; SwitchingPath) expected=21;; SwitchingCost) expected=6;; SwitchingShape) expected=8;; SwitchingConverse) expected=21;; SwitchingExact) expected=6;; SwitchingBaseline) expected=16;; SwitchingBridge) expected=40;; esac
  "$LEAN_BIN" -j1 -o "$tmp/$module.olean" "$module.lean" | tee "$tmp/$module-source.log"
  "$LEAN_BIN" -j1 "Check$module.lean" | tee "$tmp/$module-check.log"
  for type in source check; do
    log="$tmp/$module-$type.log"
    test "$(grep -Ec '(depends on axioms:|does not depend on any axioms)' "$log")" = "$expected"
    if grep -E 'warning:|error:|sorryAx|native_decide' "$log"; then exit 1; fi
    sed -n 's/.*depends on axioms: \[\(.*\)\]/\1/p' "$log" | tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -vE '^(propext|Classical.choice|choice|Quot.sound)$' && exit 1 || true
  done
  diff -u "$tmp/$module-source.log" "$tmp/$module-check.log"
done
echo 'PASS: 163 declarations, matching source/import axiom reports'
