#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout with built import dependencies}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
python3 generate_certificates.py --check
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
mkdir -p "$build/oleans" "$build/logs"
export LEAN_PATH="$build/oleans:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in ArslanTwo ArslanDualRows ArslanCert ArslanCoverage; do
  "$LEAN_BIN" -j1 -o "$build/oleans/$module.olean" "$module.lean" >"$build/logs/$module.log" 2>&1 || { cat "$build/logs/$module.log"; exit 1; }
done
export LEAN_BIN build
# Independent tables are intentionally separate for bounded parallel checking.
# Change ARSLAN_JOBS only according to local memory limits.
cat data-modules.txt | xargs -P"${ARSLAN_JOBS:-3}" -I{} sh -c '"$LEAN_BIN" -j1 -o "$build/oleans/$1.olean" "$1.lean" >"$build/logs/$1.log" 2>&1 || { cat "$build/logs/$1.log"; exit 1; }' _ {}
for module in ArslanAllMake ArslanAllMin ArslanSharp; do
  "$LEAN_BIN" -j1 -o "$build/oleans/$module.olean" "$module.lean" >"$build/logs/$module.log" 2>&1 || { cat "$build/logs/$module.log"; exit 1; }
done
for module in $(cat all-modules.txt); do cat "$build/logs/$module.log"; done | tee "$build/source.log"
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
COUNT=$(grep -c '^#print axioms' Check.lean)
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = "$COUNT"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = "$COUNT"
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" "$COUNT" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
log=open(sys.argv[1]).read(); count=int(sys.argv[2])
reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
none=re.findall(r"'([^']+)' does not depend on any axioms",log)
assert len(reports)+len(none)==count,(len(reports),len(none))
assert len({x for x,_ in reports}.union(none))==count
for decl,names in reports:
    assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, (decl,names)
print(f'PASS: {count} source reports and {count} matching fresh-import reports; standard axioms only.')
PY
