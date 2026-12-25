# Peng–Steele 2016 all-n permutation Bellman concavity: actual Lean 4.19 kernel verification

Date: 2026-12-25 UTC. Private source: `/agent_notes/Peng-Steele-2016-Permutation-Optimal-Bellman-Concavity-Lean419-20261225.lean`, exactly 14023 bytes, SHA256 `847888ab2820e47c83d2df5de6b5ee16aec8ff6d63aba8743b4132edc6b6555d`.

Mathematical source exact 8893 bytes SHA256 `7a15dc8495eddc8205db30b5996671f73bcf9b61a82f5f2dace2ba870f390444`: Peng-Steele-2016-Random-Permutation-Optimal-Online-Mean-Concavity-Review-20261225.tex. Primary Peng–Steele, Proc AMS 144 (2016), pp.4973–4982 DOI 10.1090/proc/13104 Eq(7) and final §6 paragraph p4981.

## Exact formal scope

```lean
PengSteele.bellman_div_concavity (v : ℕ → ℝ)
  (hb : ∀ (n : ℕ), v (n+1) =
    (List.map (fun k => max (v n) (1+v k)) (List.range (n+1))).sum / (↑n+1))
  (n : ℕ) : v (n+2)-v (n+1) ≤ v (n+1)-v n
```

This is Eq(7) exactly on n+1 eligible ranks, with list reverse rank k=n+1-j. No monotonicity, positivity, threshold, finite search, or other concavity premise. Even the assumption v(0)=0 is unnecessary (translation symmetry). Both strict and zero last-gain cases verified. `valid_posGains` checks for each n the complete invariant for actual positive gains: n+1>0, list size≤n+1, every gain lies in (0,1], pairwise successive gaps at least current increment (indeed all ordered pair gaps), and list length × increment + min(head,last-positive-gain in source ordering)≥1. Real filtering converts exactly to positive parts. `gainList_succ` and `filter_shift` prove list updates from values, `step_sum` exact sum, `step_inc` exact numeric recurrence, `numeric_high`/`numeric_low` both inductive invariant cases, `valid_step` complete induction step, `bellman_implies_gain` exact max identity underlying Eq(7). `bellman_concavity` is same theorem under denominator-cleared source recurrence.

**Scope limit:** Probabilistic sequential uniform-permutation optimal control model to exact classical Bellman Eq(7) is cited and proved mathematically in source but not separately modeled in Lean. Threshold asymptotic, martingale CLT and asymptotic variance corollaries are not formalized. Accurate label: all-n Bellman concavity theorem Lean-verified; model reduction and asymptotics separately mathematical. No external peer review or priority inferred.

## Actual compiler and reproducibility

Official Lean 4.19.0 x86_64 release commit 6caaee842e94. Mathlib git commit c44e0c8ee63ca166450922a373c7409c5d26b00b. This is the same existing pinned temporary project from Arlotto–Steele analytic proof, not claiming a clean public checkout yet.

Create lean-toolchain: `leanprover/lean4:v4.19.0`; lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```

Install dependencies with `MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`. Restore only imported modules `lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.Deriv Mathlib.Tactic.Linarith Mathlib.Tactic.Ring` (existing cache from Arlotto–Steele includes these). Write exact file as PengSteele.lean. Then execute
```
sha256sum PengSteele.lean
lake env lean -o PengSteele.olean PengSteele.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import PengSteele
#check PengSteele.bellman_div_concavity
#print axioms PengSteele.bellman_div_concavity
#print axioms PengSteele.bellman_concavity
#print axioms PengSteele.valid_posGains
EOF
```
Actual both exit0. Source compilation printed three axiom checks; independent process imported compiled module and checked exact theorem plus all three axiom reports. Output each `[propext, Classical.choice, Quot.sound]`. No sorry/admit/new axioms; no unresolved proof goals. One harmless linter warning line119 unnecessary sequential tactic focus. No public edits performed.


Independent root replay: actual exact source SHA and Mathlib pin, OLEAN compile exit0. First root fresh import used unqualified theorem name and failed as expected; corrected namespace PengSteele then isolated import/axiom checks exit0. All standard axioms only. Actual statement inspected. No probabilistic reduction/CLT formalization claim.
