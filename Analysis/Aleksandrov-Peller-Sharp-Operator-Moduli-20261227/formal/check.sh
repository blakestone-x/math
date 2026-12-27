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
    for file in "$work"/*.lean "$work"/*.olean "$work/audit"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_path_check EXIT
cp "$source_dir"/*.lean "$work"
(cd "$work"; sha256sum *.lean)
export LEAN_PATH="$work"
for unit in Binary Extension MatrixTest LogScale; do
    lake env lean -DwarningAsError=true --root="$work" \
        -o "$work/$unit.olean" "$work/$unit.lean" | tee -a "$work/audit"
    test -s "$work/$unit.olean"
done
grep -Fxq "'Separated.sharp_log_lower' depends on axioms: [propext, Classical.choice, Quot.sound]" "$work/audit"
test "$(grep -hc '^#print axioms ' "$work"/*.lean | awk '{s+=$1} END{print s}')" -eq 20
test "$(grep -c "^'Separated\\." "$work/audit")" -eq 20
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work"/*.lean "$work/audit"; then
    exit 1
fi
