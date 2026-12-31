#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned built Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean executable}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum --check <<'HASHES'
979cb95ca146b81fc338d41f12299a2117ee85de271f6aa9e2be22014f87238e  WeightedRows.lean
ca04aac3a6e4089a59490c339099a1d6e61c02b1bb7b4476d061541871420c8d  CheckWeightedRows.lean
e75e5823d0f0997b897d9f8e04c575720df1d42fcb5e1580e8e15288c145e3a1  WeightedTransfer.lean
7364ea0e751a744e9f5a76ec08e853a22c9c27d504bb402fa6a4d896a21fa9e0  CheckWeightedTransfer.lean
977996e44a0797d1a58ee6d24200e35699b1743039d4f264696519df2574b6de  RankOneRows.lean
d290545cbdbedaf0ce9bd9e3cc390a378dc593122e0f1e99046c89d2656e5b79  CheckRankOneRows.lean
HASHES
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in WeightedRows WeightedTransfer RankOneRows; do
    "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee "$build/$module-source.log"
    "$LEAN_BIN" -j1 "Check$module.lean" | tee "$build/$module-check.log"
    diff -u "$build/$module-source.log" "$build/$module-check.log"
done
python3 - "$build" <<'PY'
import pathlib,re,sys
p=pathlib.Path(sys.argv[1])
allowed={'propext','Classical.choice','Quot.sound'}
for module,n in [('WeightedRows',84),('WeightedTransfer',16),('RankOneRows',26)]:
    lines=(p/(module+'-source.log')).read_text().splitlines()
    assert len(lines)==n
    for line in lines:
        if 'does not depend on any axioms' in line: continue
        m=re.search(r'depends on axioms: \[(.*?)\]',line)
        assert m and set(x.strip() for x in m.group(1).split(',') if x.strip())<=allowed,line
print('PASS: 126 source reports + 126 matching fresh-import reports, standard axioms only.')
PY
