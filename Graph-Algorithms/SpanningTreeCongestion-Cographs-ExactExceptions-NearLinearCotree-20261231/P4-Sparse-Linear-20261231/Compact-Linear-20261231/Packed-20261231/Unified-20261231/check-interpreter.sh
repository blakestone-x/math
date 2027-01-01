#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
exe=${1:-}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp ./*.lean lean-toolchain "$tmp/"
cd "$tmp"
export LEAN_PATH="$tmp"
lean --version | grep 'version 4\.19\.0,'
for m in Colors Assign Scan Path Forward Exit Buckets Gap Bounds Codec Density Aligned Hidden Nested Windows Schedule Resources Linear Intervals PackedPath Word History Seams Records Issue Lookup Envelope Sparse Transition Interpreter Charges CompileTree Measured Independent Threshold Optimize Exposure Cache Runner;do
    echo "Checking $m"
    lean -DwarningAsError=true -c "$m.c" -o "$m.olean" "$m.lean" | tee "$m.log"
    if grep -E 'sorryAx|Lean\.ofReduceBool|Lean\.trustCompiler' "$m.log";then exit 1;fi
done
grep -Fx "'Compact.marked_correct' depends on axioms: [propext, Classical.choice, Quot.sound]" Forward.log
grep -F "Compact.Packed.packed_correct" PackedPath.log
grep -F "Compact.Packed.linear_time" Linear.log
grep -F "Compact.Packed.word_pay" Word.log
grep -F "Compact.Engine.checked" Measured.log
grep -F "Compact.Engine.input_correct" Independent.log
grep -F "Compact.Engine.minimum" Optimize.log
grep -F "Compact.Engine.solved" Cache.log
grep -F "Compact.Engine.each_probe" Cache.log
if [[ -n "$exe" ]]; then
    [[ "$exe" = /* ]] || { echo "Supply an absolute output path" >&2; exit 2; }
    for src in *.c; do leanc -O2 -c "$src" -o "${src%.c}.o"; done
    leanc -o "$exe" ./*.o
fi
echo PASS
