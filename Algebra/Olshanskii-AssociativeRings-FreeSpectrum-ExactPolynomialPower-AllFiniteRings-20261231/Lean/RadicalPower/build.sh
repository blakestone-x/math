#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set MATHLIB_ROOT to pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set LEAN_BIN to pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
test "$(sha256sum RadicalPath.lean | cut -d' ' -f1)" = d88c4ae5df43788927b36a9e64fc9044e7f4e8111e656d53e7682eaf454f1561
test "$(sha256sum CheckRadicalPath.lean | cut -d' ' -f1)" = ad8802b325bbeaa7d5ae91d54b537257cd45430517f2a1463eeeae340448d413
test "$(sha256sum RadicalPower.lean | cut -d' ' -f1)" = 0b7281425139d54bf3bfe4ae073b32ceb3c704cba53fa0ced7c113251a33b3eb
test "$(sha256sum CheckRadicalPower.lean | cut -d' ' -f1)" = 34f008a4d9fdd62055754a3273ee67cafc4b59cc5e94a6a8be34bb43b1f85a1d
test "$(sha256sum RadicalPowerCRT.lean | cut -d' ' -f1)" = f4124166846527297eac019849de3935ca9dc422bb68c658d3131fd67f508b2d
test "$(sha256sum CheckRadicalPowerCRT.lean | cut -d' ' -f1)" = 1eceba080310e15dd466ee70b414f7bf6a83de86121f74810c36bc2a3475d550
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in RadicalPath RadicalPower RadicalPowerCRT; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee -a "$build/check.log"
done
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 71
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 71
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for line in open(sys.argv[1]):
    if 'depends on axioms:' in line:
        names=re.search(r'\[(.*?)\]',line).group(1)
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed, line
print('PASS: 71 source reports and 71 matching fresh-import reports; standard axioms only.')
PY
