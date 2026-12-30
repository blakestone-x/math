#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_BIN:=lean}"
: "${MATHLIB_ROOT:?point to mathlib checkout}"
"$LEAN_BIN" --version
"$LEAN_BIN" --version | grep -F '4.30.0-rc1'
"$LEAN_BIN" --version | grep -F '714601b'
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$tmp/BarthLattice.olean" BarthLattice.lean | tee "$tmp/source.log"
"$LEAN_BIN" -j1 CheckBarthLattice.lean | tee "$tmp/check.log"
"$LEAN_BIN" -j1 -o "$tmp/BarthClasses.olean" BarthClasses.lean | tee "$tmp/classes-source.log"
"$LEAN_BIN" -j1 CheckBarthClasses.lean | tee "$tmp/classes-check.log"
"$LEAN_BIN" -j1 -o "$tmp/BarthLocalTable.olean" BarthLocalTable.lean | tee "$tmp/local-source.log"
"$LEAN_BIN" -j1 CheckBarthLocalTable.lean | tee "$tmp/local-check.log"
"$LEAN_BIN" -j1 -o "$tmp/BarthGamma.olean" BarthGamma.lean | tee "$tmp/gamma-source.log"
"$LEAN_BIN" -j1 CheckBarthGamma.lean | tee "$tmp/gamma-check.log"
"$LEAN_BIN" -j1 -o "$tmp/BarthIncidence.olean" BarthIncidence.lean | tee "$tmp/incidence-source.log"
"$LEAN_BIN" -j1 CheckBarthIncidence.lean | tee "$tmp/incidence-check.log"
"$LEAN_BIN" -j1 -o "$tmp/BarthSmall.olean" BarthSmall.lean | tee "$tmp/small-source.log"
"$LEAN_BIN" -j1 CheckBarthSmall.lean | tee "$tmp/small-check.log"
for log in "$tmp/source.log" "$tmp/check.log" "$tmp/classes-source.log" "$tmp/classes-check.log" "$tmp/local-source.log" "$tmp/local-check.log" "$tmp/gamma-source.log" "$tmp/gamma-check.log" "$tmp/incidence-source.log" "$tmp/incidence-check.log" "$tmp/small-source.log" "$tmp/small-check.log"; do
  case "$log" in *classes-*) expected=17;; *local-*) expected=28;; *gamma-*) expected=5;; *incidence-*) expected=23;; *small-*) expected=9;; *) expected=29;; esac
  test "$(grep -Ec '^.Barth\..*(depends on axioms:|does not depend on any axioms)' "$log")" = "$expected"
  if grep -E 'warning:|error:|sorryAx|native_decide' "$log"; then exit 1; fi
  sed -n 's/.*depends on axioms: \[\(.*\)\]/\1/p' "$log" |
    tr ',' '\n' | sed 's/^ *//;s/ *$//' |
    grep -vE '^(propext|Classical.choice|Quot.sound)$' && exit 1 || true
done
diff -u "$tmp/source.log" "$tmp/check.log"
diff -u "$tmp/classes-source.log" "$tmp/classes-check.log"
diff -u "$tmp/local-source.log" "$tmp/local-check.log"
diff -u "$tmp/gamma-source.log" "$tmp/gamma-check.log"
diff -u "$tmp/incidence-source.log" "$tmp/incidence-check.log"
diff -u "$tmp/small-source.log" "$tmp/small-check.log"
echo 'PASS: 111 declarations, matching source/import axiom reports'
