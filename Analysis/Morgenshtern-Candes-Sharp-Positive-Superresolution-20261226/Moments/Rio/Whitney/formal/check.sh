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
    for file in "$work/Bellman.lean" "$work/Bellman.olean" "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir/Bellman.lean" "$work/Bellman.lean"
(cd "$work"; sha256sum Bellman.lean)
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/Bellman.olean" "$work/Bellman.lean" | tee "$work/audit"
test -s "$work/Bellman.olean"
test "$(grep -c '^theorem ' "$work/Bellman.lean")" -eq 11
test "$(grep -c '^#print axioms ' "$work/Bellman.lean")" -eq 11
for name in budget subtract commute invariant common candidate bounded upperGap \
            oneStep lowerGap bellman; do
    grep -Fxq "'WhitneyBellman.$name' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work/Bellman.lean" "$work/audit"; then
    exit 1
fi
