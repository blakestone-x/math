#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum RankTwo.lean|cut -d' ' -f1)" = 3ff3955b47acab5ec9ff285ceef6abecf8b4679d92f2c308329a9c0c1f710605
test "$(sha256sum CheckRankTwo.lean|cut -d' ' -f1)" = e8a66acd476b9f8b44212c70656587c08faf4f952e49eec197381aac6f36c041
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$build/RankTwo.olean" RankTwo.lean | tee "$build/source.log"
"$LEAN_BIN" -j1 CheckRankTwo.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 11
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 11
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 11 source reports and 11 matching fresh-import reports, standard axioms only.')
PY
