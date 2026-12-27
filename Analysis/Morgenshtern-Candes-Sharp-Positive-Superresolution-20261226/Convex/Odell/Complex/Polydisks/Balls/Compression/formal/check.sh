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
    for file in "$work/Cubic.lean" "$work/Cubic.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir/Cubic.lean" "$work/Cubic.lean"
(cd "$work"; sha256sum Cubic.lean)
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/Cubic.olean" "$work/Cubic.lean" | tee "$work/audit"
test -s "$work/Cubic.olean"
test "$(grep -c '^theorem ' "$work/Cubic.lean")" -eq 9
test "$(grep -c '^#print axioms ' "$work/Cubic.lean")" -eq 9
for name in contact cubic_error even_pair signed_triple moving centered_product exterior exterior_slack phase; do
    grep -Fxq "'CubicContact.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work/Cubic.lean" "$work/audit"; then
    exit 1
fi
