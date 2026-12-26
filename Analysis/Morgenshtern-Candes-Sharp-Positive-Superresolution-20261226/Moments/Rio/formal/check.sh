#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
    echo 'usage: bash check.sh /path/to/mathlib4' >&2
    exit 2
fi
source_dir="$(cd "$(dirname "$0")"; pwd)"
cd "$1"
revision=58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
test "$(git rev-parse HEAD)" = "$revision"
git rev-parse HEAD
lake env lean --version
work="$(mktemp -d)"
clean_path_check() {
    local file
    for file in "$work/Counter.lean" "$work/Counter.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir/Counter.lean" "$work/Counter.lean"
(cd "$work"; sha256sum Counter.lean)
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/Counter.olean" "$work/Counter.lean" | tee "$work/audit"
test -s "$work/Counter.olean"
test "$(grep -c '^theorem ' "$work/Counter.lean")" -eq 18
test "$(grep -c '^#print axioms ' "$work/Counter.lean")" -eq 18
for name in mass_pos probability moments error cancel node_nonnegative test_bound \
            gaps_nonempty Z_bound costs_nonempty endpoint_empty far plan_bound \
            Wpow_bound strict_gap counterexample Z_nonnegative failed_bound; do
    grep -Fxq "'LineTen.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work/Counter.lean" "$work/audit"; then
    exit 1
fi
