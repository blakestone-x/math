#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
: "${LEAN_BIN:=lean}"
: "${MATHLIB_ROOT:?point to Mathlib checkout}"
"$LEAN_BIN" --version
"$LEAN_BIN" --version | grep -F '4.30.0-rc1'
"$LEAN_BIN" --version | grep -F '714601b'
test "$(git -C "$MATHLIB_ROOT" rev-parse HEAD)" = a090f46da78e9af11fee348cd7ee47bf8dd219d2
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp:$MATHLIB_ROOT/.lake/build/lib/lean:$(find "$MATHLIB_ROOT/.lake/packages" -type d -path '*/.lake/build/lib/lean' | paste -sd:)"
"$LEAN_BIN" -j1 -o "$tmp/DiversityCap.olean" DiversityCap.lean | tee "$tmp/source.log"
"$LEAN_BIN" -j1 CheckDiversityCap.lean | tee "$tmp/check.log"
"$LEAN_BIN" -j1 -o "$tmp/DiversityHypergraph.olean" DiversityHypergraph.lean | tee "$tmp/hypergraph-source.log"
"$LEAN_BIN" -j1 CheckDiversityHypergraph.lean | tee "$tmp/hypergraph-check.log"
"$LEAN_BIN" -j1 -o "$tmp/DiversityRepresentation.olean" DiversityRepresentation.lean | tee "$tmp/representation-source.log"
"$LEAN_BIN" -j1 CheckDiversityRepresentation.lean | tee "$tmp/representation-check.log"
for module in DiversityClusters DiversityContraction DiversityUnweighted; do
  "$LEAN_BIN" -j1 -o "$tmp/$module.olean" "$module.lean" | tee "$tmp/$module-source.log"
  "$LEAN_BIN" -j1 "Check$module.lean" | tee "$tmp/$module-check.log"
done
for stem in "" hypergraph- representation- DiversityClusters- DiversityContraction- DiversityUnweighted-; do
  case "$stem" in "") expected=27;; hypergraph-) expected=56;; representation-) expected=7;; DiversityClusters-) expected=23;; DiversityContraction-) expected=24;; DiversityUnweighted-) expected=10;; esac
  for type in source check; do
    log="$tmp/$stem$type.log"
    test "$(grep -Ec '^.Diversity(Cap|Hypergraph)\..*(depends on axioms:|does not depend on any axioms)' "$log")" = "$expected"
    if grep -E 'warning:|error:|sorryAx|native_decide' "$log"; then exit 1; fi
    sed -n 's/.*depends on axioms: \[\(.*\)\]/\1/p' "$log" |
      tr ',' '\n' | sed 's/^ *//;s/ *$//' |
      grep -vE '^(propext|Classical.choice|choice|Quot.sound)$' && exit 1 || true
  done
  diff -u "$tmp/${stem}source.log" "$tmp/${stem}check.log"
done
echo 'PASS: 147 declarations, matching source/import axiom reports'
