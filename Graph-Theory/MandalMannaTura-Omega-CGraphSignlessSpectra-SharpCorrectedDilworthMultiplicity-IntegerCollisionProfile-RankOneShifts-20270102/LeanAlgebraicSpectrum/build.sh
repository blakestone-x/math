#!/usr/bin/env bash
set -euo pipefail
: "${MATHLIB_ROOT:?Set pinned Mathlib checkout}"
: "${LEAN_BIN:?Set pinned Lean binary}"
cd "$(dirname "$0")"
MATHLIB_ROOT="$(realpath "$MATHLIB_ROOT")"
LEAN_BIN="$(realpath "$LEAN_BIN")"
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
"$LEAN_BIN" --version | tee /dev/stderr | grep -q 'version 4.30.0-rc1'
sha256sum -c SOURCE-SHA256.txt
BASELINE_DIR="$(realpath "${BASELINE_DIR:-../LeanExactQuotientBounds}")"
test "$(sha256sum "$BASELINE_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = 1e0757d80248d86d9f2eb8e229027e43a2c550b483371ac4986106414f848eab
(cd "$BASELINE_DIR" && sha256sum -c SOURCE-SHA256.txt)
GRAPH_DIR="$(realpath "${GRAPH_DIR:-../LeanExactGraphCorrespondence}")"
test "$(sha256sum "$GRAPH_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = 1939cd77f6dfe49db738a46143d7261401b6f69de9a5c56b1b5578edbeca2610
(cd "$GRAPH_DIR" && sha256sum -c SOURCE-SHA256.txt)
PROFILE_DIR="$(realpath "${PROFILE_DIR:-../LeanRankOneProfile}")"
test "$(sha256sum "$PROFILE_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = abdb2d0de5bc1b32db14f92348f644833d7bcf151a70e31302967c65e604e926
(cd "$PROFILE_DIR" && sha256sum -c SOURCE-SHA256.txt)
FULL_DIR="$(realpath "${FULL_DIR:-../LeanFullGraphNonlocal}")"
test "$(sha256sum "$FULL_DIR/SOURCE-SHA256.txt" | cut -d\  -f1)" = 0614ffe31da7e07fb38260709b3c1a05fba34a7580b9175bef20f217d4d346d0
(cd "$FULL_DIR" && sha256sum -c SOURCE-SHA256.txt)
build="$(mktemp -d)"
trap 'rm -rf "$build"' EXIT
export LEAN_PATH="$build:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
for module in $(cat "$BASELINE_DIR/modules.txt"); do
  (cd "$BASELINE_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/baseline.log"
done
(cd "$BASELINE_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/baseline-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/baseline.log")" = 36
diff -u "$build/baseline.log" "$build/baseline-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/baseline.log" "$build/baseline-check.log"; then exit 1; fi
for module in $(cat "$GRAPH_DIR/modules.txt"); do
  (cd "$GRAPH_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/graph.log"
done
(cd "$GRAPH_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/graph-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/graph.log")" = 24
diff -u "$build/graph.log" "$build/graph-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/graph.log" "$build/graph-check.log"; then exit 1; fi
for module in $(cat "$PROFILE_DIR/modules.txt"); do
  (cd "$PROFILE_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/profile.log"
done
(cd "$PROFILE_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/profile-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/profile.log")" = 12
diff -u "$build/profile.log" "$build/profile-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/profile.log" "$build/profile-check.log"; then exit 1; fi
for module in $(cat "$FULL_DIR/modules.txt"); do
  (cd "$FULL_DIR" && "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean") | tee -a "$build/full.log"
done
(cd "$FULL_DIR" && "$LEAN_BIN" -j1 Check.lean) | tee "$build/full-check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/full.log")" = 21
diff -u "$build/full.log" "$build/full-check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/full.log" "$build/full-check.log"; then exit 1; fi
for module in $(cat modules.txt); do
  "$LEAN_BIN" -j1 -o "$build/$module.olean" "$module.lean" | tee -a "$build/source.log"
done
"$LEAN_BIN" -j1 Check.lean | tee "$build/check.log"
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/source.log")" = 34
test "$(grep -c 'depends on axioms\|does not depend on any axioms' "$build/check.log")" = 34
diff -u "$build/source.log" "$build/check.log"
if grep -Ei 'warning:|error:|sorryAx|Lean.ofReduceBool|native_decide' "$build/source.log" "$build/check.log"; then exit 1; fi
python3 - "$build/source.log" "$build/baseline.log" "$build/graph.log" "$build/profile.log" "$build/full.log" <<'PY'
import sys,re
allowed={'propext','Classical.choice','Quot.sound'}
for path, expected in [(sys.argv[1],34),(sys.argv[2],36),(sys.argv[3],24),(sys.argv[4],12),(sys.argv[5],21)]:
    log=open(path).read()
    reports=re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]",log,re.S)
    none=re.findall(r"'([^']+)' does not depend on any axioms",log)
    assert len(reports)+len(none)==expected
    assert len({x for x,_ in reports}.union(none))==expected
    for decl,names in reports:
        assert set(x.strip() for x in names.split(',') if x.strip()) <= allowed,(decl,names)
print('PASS: 36 quotient, 24 graph, 12 rank profile, 21 full graph and 34 new source/fresh-import matching reports; standard axioms only.')
PY
