#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum UenoPath.lean | cut -d' ' -f1)" = 0a47039cdde67a9f4143c984369c06ec920e0d9859210d4d6965cd0cc271e7e7
test "$(sha256sum CheckUenoPath.lean | cut -d' ' -f1)" = c4b7d2e76d8a003cc893fadf18e7b3acc9151144051c418e2400e84082169525
test "$(sha256sum UenoBoundary.lean | cut -d' ' -f1)" = cac17fe944a275e6257fb9d776d51543a330ee75c795c9fe56219a94b35e2613
test "$(sha256sum CheckUenoBoundary.lean | cut -d' ' -f1)" = 2b2393922d8caf8fd4803a1164caeae6bc5e8970d21db8dbdf951963d02e9f82
test "$(sha256sum UenoSeed111.lean | cut -d' ' -f1)" = 7a7b30811cc0909cebeae80a7625de3c6259ab2ef4ba53e0d944c1d513bad7d9
test "$(sha256sum CheckUenoSeed111.lean | cut -d' ' -f1)" = c19f89caabeeccc00e48ea394ede75157b0acca3b005318987f99da91cd19638
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in UenoPath UenoBoundary UenoSeed111; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 90
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 90
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 90 source reports and 90 matching fresh-import reports; standard axioms only.')
PY
