#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 1 ]]; then
    echo 'usage: bash check.sh /path/to/mathlib4' >&2
    exit 2
fi
source_dir="$(cd "$(dirname "$0")" && pwd)"
cd "$1"
expected=58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf
revision="$(git rev-parse HEAD)"
if [[ "$revision" != "$expected" ]]; then
    printf 'Expected mathlib4 %s, found %s\n' "$expected" "$revision" >&2
    exit 1
fi
printf 'mathlib4 %s\n' "$revision"
version="$(lake env lean --version)"
printf '%s\n' "$version"
[[ "$version" == "Lean (version 4.37.1,"* ]]
work="$(mktemp -d)"
remove_build() {
    local entry
    for entry in "$work"/WeylRate.lean "$work"/WeylRate.olean "$work"/audit "$work"/expected; do
        if test -f "$entry"; then unlink "$entry"; fi
    done
    rmdir "$work"
}
trap remove_build EXIT
cp "$source_dir"/WeylRate.lean "$work/"
(cd "$work" && sha256sum WeylRate.lean)
export LEAN_PATH="$work"
lake env lean -DwarningAsError=true --root="$work" \
    -o "$work/WeylRate.olean" "$work/WeylRate.lean" | tee "$work/audit"
test -s "$work/WeylRate.olean"
for declaration in grid_gap between_powers interpolate summable_majorant \
    grid_tail ae_grid ae_power_saving mean_to_pathwise eventual_mean_to_pathwise; do
    printf "'WeylRate.%s' depends on axioms: [propext, Classical.choice, Quot.sound]\n" "$declaration"
done > "$work/expected"
diff -u "$work/expected" "$work/audit"
test "$(grep -c '^#print axioms ' "$work/WeylRate.lean")" -eq 9
if grep -En 'sorry|admit|^axiom |^opaque |^unsafe |native_decide|^set_option ' \
    "$work/WeylRate.lean" "$work/audit"; then
    exit 1
fi
printf 'Verified nine declarations with the expected axiom lists.\n'
