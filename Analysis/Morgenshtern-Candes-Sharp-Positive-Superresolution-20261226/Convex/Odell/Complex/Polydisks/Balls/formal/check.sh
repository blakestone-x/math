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
    for file in "$work/Cap.lean" "$work/Cap.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir/Cap.lean" "$work/Cap.lean"
(cd "$work"; sha256sum Cap.lean)
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/Cap.olean" "$work/Cap.lean" | tee "$work/audit"
test -s "$work/Cap.olean"
test "$(grep -c '^theorem ' "$work/Cap.lean")" -eq 10
test "$(grep -c '^#print axioms ' "$work/Cap.lean")" -eq 10
for name in basic cut_cost cap_nonneg local_cost sum_const_real sum_loss exclude room interpolate feasible; do
    grep -Fxq "'ParabolicCap.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work/Cap.lean" "$work/audit"; then
    exit 1
fi
