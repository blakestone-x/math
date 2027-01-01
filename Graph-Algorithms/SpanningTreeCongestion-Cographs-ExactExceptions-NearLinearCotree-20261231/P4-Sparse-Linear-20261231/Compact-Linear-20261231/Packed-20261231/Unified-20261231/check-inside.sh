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
for m in Colors Assign Scan Path Forward Exit Buckets Gap Bounds Codec Density Aligned Hidden Nested Windows Schedule Resources Linear Intervals PackedPath Word History Seams Records Issue Lookup Envelope Sparse Transition Interpreter Charges CompileTree Measured Independent Threshold Optimize Exposure Cache Tariff Transfer Dyadic Span Narrow Survey Adjacent Bracket Sweep EndToEnd Preparation Catalog Book Indexed Limits Concise WordCore Direct CellSafety StreamRAM ExecuteRAM RadixRAM PacketCode Portion TileRAM Lower DirectoryCost Raw Fuse Uniform CacheTree JumpRun JumpSearch Reprice Refine LinearBuild ProbeCost Boundary Phase Repair Alternating Pivot Stress SlotWord WordJump Metered RootWindow RootPacket RootSupply RootFold FlowKey RootMemo RootSearch RootBill KeyBill InsidePay Deficit BandState BandExit LiftTail ClipBands InteriorKey InsideRAM ProjectI ReturnI NormI JumpPlan VisitTree SearchI InsideBound TagBill CompileBill RopeTower SeedRope CutRope RopeInvariant RopeBudget RopeRun Splice WordBank InsideCLI;do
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
grep -Fx "'Compact.Engine.full_schedule' depends on axioms: [propext, Classical.choice, Quot.sound]" EndToEnd.log
grep -Fx "'Compact.Engine.indexed_schedule' depends on axioms: [propext, Classical.choice, Quot.sound]" Indexed.log
grep -Fx "'Compact.Engine.compact_schedule' depends on axioms: [propext, Classical.choice, Quot.sound]" Concise.log
grep -Fx "'Compact.Engine.clique_obstruction' depends on axioms: [propext, Classical.choice, Quot.sound]" Limits.log
grep -F "Compact.Machine.priced_pay" ExecuteRAM.log
grep -F "Compact.Machine.memo_execute" Portion.log
grep -F "Compact.Machine.project_exact" TileRAM.log
grep -F "Compact.Machine.scalar_obstruction" Lower.log
grep -F "Compact.Machine.across_search" DirectoryCost.log
grep -F "Compact.Machine.cached_raw" Raw.log
grep -F "Compact.Jump.adaptive_ok" JumpSearch.log
grep -F "Compact.Jump.quick_optimal" LinearBuild.log
grep -F "Compact.Jump.solved_jump" Pivot.log
grep -F "Compact.Jump.no_constant" Stress.log
grep -F "Compact.Jump.word_optimal" WordJump.log
grep -F "Compact.Jump.exact_but_superlinear" Metered.log
grep -F "Compact.Jump.soundKey" FlowKey.log
grep -F "Compact.Jump.verified" RootSearch.log
grep -F "Compact.Jump.actual_prices" RootBill.log
grep -F "Compact.Jump.footprint" KeyBill.log
grep -F "Compact.Inside.interior_key" InteriorKey.log
grep -F "Compact.Inside.normalized" NormI.log
grep -F "Compact.Inside.redOut_ok" ReturnI.log
grep -F "Compact.Inside.solvedTree" VisitTree.log
grep -F "Compact.Inside.exactI" SearchI.log
grep -Fx "'Compact.Inside.linear_directory' depends on axioms: [propext, Classical.choice, Quot.sound]" InsideBound.log
grep -F "Compact.Inside.miss_eval" TagBill.log
grep -F "Compact.Inside.barrier" CompileBill.log
grep -F "Compact.Ropes.priced" RopeRun.log
grep -F "Compact.Inside.word_run" WordBank.log
if [[ -n "$exe" ]]; then
    [[ "$exe" = /* ]] || { echo "Supply an absolute output path" >&2; exit 2; }
    for src in *.c; do leanc -O1 -c "$src" -o "${src%.c}.o"; done
    leanc -o "$exe" ./*.o
fi
echo PASS
