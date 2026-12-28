#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
    echo 'usage: bash check.sh /path/to/mathlib4' >&2
    exit 2
fi
source_dir="$(cd "$(dirname "$0")" && pwd)"
cd "$1"
revision=58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
test "$(git rev-parse HEAD)" = "$revision"
git rev-parse HEAD
version="$(lake env lean --version)"
[[ "$version" == "Lean (version 4.37.1,"* ]]
printf '%s\n' "$version"

work="$(mktemp -d)"
clean_replay() {
    local file
    for file in "$work"/*.lean "$work"/*.olean "$work/audit" "$work/expected"; do
        if test -f "$file"; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap clean_replay EXIT
cp "$source_dir"/Range{Graph,Counts,Rotation,Degree,Trace,Two}.lean "$work"
(cd "$work" && sha256sum Range{Graph,Counts,Rotation,Degree,Trace,Two}.lean)
export LEAN_PATH="$work"
for unit in RangeGraph RangeCounts RangeRotation RangeDegree RangeTrace RangeTwo; do
    lake env lean -DwarningAsError=true --root="$work" \
        -o "$work/$unit.olean" "$work/$unit.lean" | tee -a "$work/audit"
    test -s "$work/$unit.olean"
done
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide' "$work"/*.lean "$work/audit"; then
    exit 1
fi
awk '/^theorem / {
    printf "\047ScalarRange.%s\047 depends on axioms: [propext, Classical.choice, Quot.sound]\n", $2
}' "$work"/Range{Graph,Counts,Rotation,Degree,Trace,Two}.lean > "$work/expected"
test "$(wc -l < "$work/expected")" -eq 32
diff -u "$work/expected" "$work/audit"
