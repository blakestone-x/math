#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_BIN:=lean}"
"$LEAN_BIN" --version
"$LEAN_BIN" --version | grep -F '4.30.0-rc1'
"$LEAN_BIN" --version | grep -F '714601b'
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp"
"$LEAN_BIN" -j1 -o "$tmp/PanseB3.olean" PanseB3.lean | tee "$tmp/source.log"
"$LEAN_BIN" -j1 CheckPanseB3.lean | tee "$tmp/check.log"
for log in "$tmp/source.log" "$tmp/check.log"; do
  test "$(grep -c '^.Panse\..* depends on axioms:' "$log")" = 18
  if grep -E 'warning:|error:|sorryAx|native_decide' "$log"; then exit 1; fi
  sed -n 's/.*depends on axioms: \[\(.*\)\]/\1/p' "$log" |
    tr ',' '\n' | sed 's/^ *//;s/ *$//' |
    grep -vE '^(propext|Classical.choice|Quot.sound)$' && exit 1 || true
done
diff -u "$tmp/source.log" "$tmp/check.log"
echo 'PASS: 18 declarations, matching source/import axiom reports'
