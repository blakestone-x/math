# Janson–Łuczak finite Bernoulli influence → even central moments — actual Lean
Date 2026-12-25 UTC. Exact source `/agent_notes/Janson-Luczak-Bernoulli-Influence-Uniform-Even-Moment-Lean419-20261225.lean` 31393 bytes SHA256 `a260e6deb01ca3d7dcc48c657bff1f13657f93bc266fbf6e7a49a5d12cf7f242`. Mathematical source exact10277B Janson-Luczak-Conjecture511-Subcritical-Susceptibility-Covariance-Polynomials-All-Moments-Review-20261225.tex. Primary Janson–Łuczak 2008 arXiv0806.0252 Conjecture5.11.

## Actual formal scope
**Complete generic finite Bernoulli reveal moment mechanism**: `raw_influence_all_moments` models N independent Bernoulli(p) edges explicitly as a list of all binary histories with exact product weights, p∈[0,1]. Given arbitrary real terminal observable F on histories and uniform raw paired influence 2r-th moment ≤C≥1 at every reveal, for every positive integer r,
E|F−EF|^(2r) ≤ (D·N p)^r+D·N p, D=2 C 2^(2r)(2r−1).
No graph/CLT assumption. Raw paired influence changes precisely the next bit, using the same future Bernoulli choices for both continuations; exact `pairedAbsMean` recurses over paired future histories. The past history law and raw influence averaging used in theorem are explicit. This yields the source form C'[(Np)^r+Np] with a concrete finite constant. Includes p=0 and r=1, N=0.

Major component theorems:
- `law_mass`: full finite Bernoulli history law has total mass one; `law_nonnegative` validates all weights.
- `centered_nodes`, `mean_terminal`, `terminal_function_all_moments`: exact conditional future expectations and Doob reveal centered state, D=(X−p)V, terminal true centered observable, actual finite recurrence under a uniform predictable-moment bound.
- `paired_conditional_jensen` and `predictable_le_raw_influence`: explicit paired-future recursion and convex even integer power prove the predictable absolute moment bounded by the raw influence moment, no hidden conditional expectation assumption.
- `step_expansion_no_linear` exact binomial sum, coefficient zero=1 and coefficient one=0; `coeff_bound` for all positive j absolute coefficient≤2p; `mixed_holder` genuine finite weighted Hölder with exponents (s−j)/s and j/s including j=s endpoint; `finite_even_step` exact expected reveal iteration bounds using real powers and moment upper bounds; `telescope_max` to whichever finite time attains maximum; `optimize` splits A≥1 from A≤1 and raises to integer r rigorously.
- `bernoulli_martingale_all_moments` independently stated for arbitrary predictable V and full explicit finite reveal law, no terminal observable needed.
- `component_merge_abs_bound` proves |(a+b)^k−a^k−b^k|≤(a+b)^k for a,b≥0 and positive integer k; `power_sum_bound` exact convexity bound (a+b)^k≤2^(k−1)(a^k+b^k).

**Scope limitation**: the graph-specific BFS domination by branching process, uniform component-size moments, identification of raw paired influence with graph merge sizes, joint CLT, uniform integrability of products and polynomial identity are still mathematical, not modeled in Lean. Do not label complete Janson–Łuczak Conj5.11 Lean-verified; the full generic finite Bernoulli influence-to-even-central-moment mechanism IS kernel verified. No novelty or external peer review inferred.

## Actual build and independent import
Official Lean 4.19.0 x86_64 release commit 6caaee842e94; pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; existing disposable pinned project. All imported modules available in selective cache (MeanInequalities, Convex.Mul, BigOperators.Ring.Finset, Linarith, Ring).
Set lean-toolchain `leanprover/lean4:v4.19.0` and lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; `lake exe cache get Mathlib.Analysis.MeanInequalities Mathlib.Analysis.Convex.Mul Mathlib.Algebra.BigOperators.Ring.Finset Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Place source as JansonLuczak.lean.
```
sha256sum JansonLuczak.lean
lake env lean -o JansonLuczak.olean JansonLuczak.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import JansonLuczak
#check JansonLuczak.raw_influence_all_moments
#check JansonLuczak.bernoulli_martingale_all_moments
#check JansonLuczak.finite_even_step
#check JansonLuczak.optimize
#check JansonLuczak.component_merge_abs_bound
#print axioms JansonLuczak.raw_influence_all_moments
#print axioms JansonLuczak.bernoulli_martingale_all_moments
#print axioms JansonLuczak.finite_even_step
#print axioms JansonLuczak.optimize
#print axioms JansonLuczak.component_merge_abs_bound
EOF
```
Both actual commands exit0; source 17 declarations and independent imported object 5 declarations each report exactly `[propext, Classical.choice, Quot.sound]`. Exact theorem statements printed including complete raw influence theorem. No sorry/admit/new axioms. Harmless linter warnings only. No public edits or clean public checkout claimed.


Independent root fresh local object compilation and import on official Lean4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0:

```
JLInfluence.lean:79:20: warning: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice
note: this linter can be disabled with `set_option linter.unnecessarySeqFocus false`
JLInfluence.lean:133:21: warning: this tactic is never executed
note: this linter can be disabled with `set_option linter.unreachableTactic false`
JLInfluence.lean:182:21: warning: this tactic is never executed
note: this linter can be disabled with `set_option linter.unreachableTactic false`
JLInfluence.lean:133:21: warning: 'ring' tactic does nothing
note: this linter can be disabled with `set_option linter.unusedTactic false`
JLInfluence.lean:182:21: warning: 'ring' tactic does nothing
note: this linter can be disabled with `set_option linter.unusedTactic false`
JLInfluence.lean:337:54: warning: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice
note: this linter can be disabled with `set_option linter.unnecessarySeqFocus false`
'JansonLuczak.component_merge_abs_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.power_sum_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.raw_influence_all_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.paired_conditional_jensen' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.predictable_le_raw_influence' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.terminal_function_all_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.centered_nodes' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.mean_terminal' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.law_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.node_step_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.bernoulli_martingale_all_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.finite_even_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.telescope_max' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.optimize' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.step_expansion_no_linear' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.even_step_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.mixed_holder' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.raw_influence_all_moments' depends on axioms: [propext, Classical.choice, Quot.sound]
'JansonLuczak.paired_conditional_jensen' depends on axioms: [propext, Classical.choice, Quot.sound]

```
