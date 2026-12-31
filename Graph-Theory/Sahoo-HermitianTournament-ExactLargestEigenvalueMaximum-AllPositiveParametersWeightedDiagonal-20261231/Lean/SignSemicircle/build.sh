#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum SignSemicircle.lean | cut -d' ' -f1)" = d2feb2046aee013a7b9bd433715ff6027bbb3c91899b3db6a7d115ae4e0dffb7
test "$(sha256sum CheckSignSemicircle.lean | cut -d' ' -f1)" = 1d1d58242fcf0932c88b9ef32ae96be1121b007c394a119c9a36df5d9479da17
test "$(sha256sum TournamentFold.lean | cut -d' ' -f1)" = e08b8953268a189d5abfd52c7b093d62f94b71004cdbc6a01b116dddef271642
test "$(sha256sum CheckTournamentFold.lean | cut -d' ' -f1)" = fa5f25ea5e11633758474e4db4089e295a7b65cb8fa2394baa5fed324920a6b1
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in SignSemicircle TournamentFold; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 33
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 33
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 33 source reports and 33 matching fresh-import reports; standard axioms only.')
PY
