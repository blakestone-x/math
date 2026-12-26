#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
    echo 'usage: bash check.sh /path/to/mathlib4' >&2
    exit 2
fi
src="$(cd "$(dirname "$0")"; pwd)"
cd "$1"
rev=58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
test "$(git rev-parse HEAD)" = "$rev"
git rev-parse HEAD
lake env lean --version

work="$(mktemp -d)"
names=(Odell Greedy Model Representation Counterexample Blocks Registers OrdinalQuotient)
remove_test_artifacts() {
    local name file
    for name in "${names[@]}"; do
        for file in "$work/$name.lean" "$work/$name.olean" "$work/$name.log"; do
            if test -f "$file"; then unlink "$file"; fi
        done
    done
    rmdir "$work"
}
trap remove_test_artifacts EXIT
export LEAN_PATH="$work"
for name in "${names[@]}"; do
    cp "$src/$name.lean" "$work/"
    (cd "$work"; sha256sum "$name.lean")
    lake env lean -DwarningAsError=true --root="$work" \
        -o "$work/$name.olean" "$work/$name.lean" | tee "$work/$name.log"
    test -s "$work/$name.olean"
    test "$(grep -c '^theorem ' "$work/$name.lean")" -eq \
         "$(grep -c '^#print axioms ' "$work/$name.lean")"
    while read -r decl; do
        grep -Fxq "'$decl' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/$name.log"
    done < <(awk '/^#print axioms / {print $3}' "$work/$name.lean")
done
test "$(grep -h '^#print axioms ' "$work"/*.lean | sort -u | wc -l)" -eq 83
grep -Fxq "'Predictor.odellOrdinal' depends on axioms: [propext, Classical.choice, Quot.sound]" \
    "$work/OrdinalQuotient.log"
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work"/*.lean "$work"/*.log; then
    exit 1
fi
