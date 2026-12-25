# Maillard–Paquette interval fragmentation threshold potential — actual Lean certificate
Date 2026-12-25 UTC. Exact formal source `/agent_notes/Maillard-Paquette-Interval-Fragmentation-Threshold-Potential-Calculus-Lean419-20261225.lean`, 22140 bytes, SHA256 `753561e74e076907598f1be8f27669a5879032382063372e32c67c4c7a001dd8`. Mathematical source exact16159B SHA9915fc12bca20f04f018bb8fc66923b641480d62410c03f9f22434b307ddc698, Maillard-Paquette-Interval-Fragmentation-Extreme-Gaps-Sharp-Scale-Without-Derivatives-Review-20261225.tex. Original Maillard–Paquette, Choices and intervals (2016), arXiv1402.3931v2 before Lemma5.2.

## Actual formal scope
- `pot` is exact normalized threshold potential (2x−1)1_{x≥1} and `mass` is x1_{x≥1}. `splitDrop_mean` proves the continuous Lebesgue integral of its decrement over actual uniform split u∈[0,1] equals 1 for every x≥1. Both child threshold integrals separately x−1, rigorous discontinuity at threshold handled a.e. on [0,1]; exact FTC polynomial integral on [1,x], scaling and reflection. `all_split_mean` includes x<1 giving zero. `finite_mix_mean` integrates over every finite weighted conditional law of the chosen lengths and shows expected decrement exactly the sum of long-gap selection masses. `splitDrop_bounds` exact pointwise drop in [0,3]. `bigDrop_probability` integral of measurable actual indicator drop≥1/2 at least 1/6, using pointwise drop≤1/2+3I.
- `partition_split`: finite partition list replacing gap a+b by children a,b nonnegative, actual W and S monotone, normalized long-mass drop≤2. `W_le_S` proves W≤2S in normalized units; normalized S corresponds to original S/r. `normalized_coupon_bound` K/8≤S when K=ceil(2W)>0 (long-gap existence argument), `coupon_cap` K≤ceil(4/r) when total normalized length≤1/r, `coupon_step` ceiling decreases at least one when W decreases by ≥1/2.
- `exact_rank_event`: for every rank u∈(0,1] and a size-sorted partition represented as nonnegative short prefix (<r) and long suffix (≥r), total one, actual left-continuous cumulative length selection returns a long gap iff 1−S_r<u. Exact boundary tie included; no continuity of rank law assumed. This is deterministic identity to combine mathematically with the rank CDF for drift.
- `finite_drift_bound`: nonnegative expected potential v with finite-step inequality v(n+1)≤v(n)−d a(n), d>0, yields sum of active probabilities up to N ≤v(0)/d, all N. `dyadic_sum_bound` gives exact sum over j<N of 2^(j+2)/(c R A^j)≤4/(c R)/(1−2/A) for c,R>0 and A>2 (substitute R=r^κ, A=2^κ). `dyadic_sum_endpoint` gives N·4/(cR) for A=2. These are the actual band-duration algebra and no stochastic optional-stopping premise hidden.
- `coupon_expectation_bound`: if finite expected count v has v(0)≤M, v(n+1)≤(1−a)v(n), p(n)≤v(n) (positive-count probability), and a∈[0,1], then p(N)≤M exp(−aN), exact induction and exponential inequality. This is an alternative to coupling once conditional count drift is mathematically established.
- `last_positive_before_extinction`: if S_0>0, S_n≥0 and S_n−S_{n+1}≤2r, and S_N=0, then some j<N has 0<S_j≤2r and S_{j+1}=0. **New simplification**: direct last-step witness strengthens manuscript's 3r band threshold to 2r, so the mathematical stochastic union bound may use q(2r), and needs only S_0>0, not >3r. No new independent theorem claim.

**Scope limitation:** core actual deterministic geometry, rank, continuous/finite mixture integration, finite expected stopped-drift and dyadic/coupon calculus are kernel verified. The complete random Ψ-process model, filtration, Markov restart, stochastic tail bounds, Borel–Cantelli and maximum choice asymptotic are not formalized as unified theorems. Do not call full largest-gap theorem Lean-verified. No priority or external review inferred.

## Actual build and replay
Official Lean 4.19.0 x86_64 release commit 6caaee842e94; pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Existing disposable pinned project. Setup lean-toolchain `leanprover/lean4:v4.19.0`, lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; `lake exe cache get Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus Mathlib.Analysis.SpecialFunctions.Log.Deriv Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Place exact source as MaillardPaquette.lean.
```
sha256sum MaillardPaquette.lean
lake env lean -o MaillardPaquette.olean MaillardPaquette.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import MaillardPaquette
#check MaillardPaquette.splitDrop_mean
#check MaillardPaquette.bigDrop_probability
#check MaillardPaquette.finite_mix_mean
#check MaillardPaquette.exact_rank_event
#check MaillardPaquette.partition_split
#check MaillardPaquette.dyadic_sum_bound
#check MaillardPaquette.coupon_expectation_bound
#check MaillardPaquette.last_positive_before_extinction
#print axioms MaillardPaquette.splitDrop_mean
#print axioms MaillardPaquette.bigDrop_probability
#print axioms MaillardPaquette.finite_mix_mean
#print axioms MaillardPaquette.exact_rank_event
#print axioms MaillardPaquette.partition_split
#print axioms MaillardPaquette.dyadic_sum_bound
#print axioms MaillardPaquette.coupon_expectation_bound
#print axioms MaillardPaquette.last_positive_before_extinction
EOF
```
Actual compile and separate OLEAN import exit0. 14 source declarations and 8 isolated import declarations each depend exactly on `[propext, Classical.choice, Quot.sound]`; exact theorem statements printed. No sorry/admit/new axioms. Harmless linter unused guards/tactics. No clean public checkout or public edit claimed.


Independent root local clean-object compile and fresh import, official Lean 4.19.0 and Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0.

```
MPPotential.lean:20:91: warning: this tactic is never executed
note: this linter can be disabled with `set_option linter.unreachableTactic false`
MPPotential.lean:20:91: warning: 'linarith' tactic does nothing
note: this linter can be disabled with `set_option linter.unusedTactic false`
MPPotential.lean:87:86: warning: this tactic is never executed
note: this linter can be disabled with `set_option linter.unreachableTactic false`
MPPotential.lean:87:86: warning: 'ring' tactic does nothing
note: this linter can be disabled with `set_option linter.unusedTactic false`
MPPotential.lean:87:68: warning: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice
note: this linter can be disabled with `set_option linter.unnecessarySeqFocus false`
MPPotential.lean:281:42: warning: unused variable `hr`
note: this linter can be disabled with `set_option linter.unusedVariables false`
MPPotential.lean:455:20: warning: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice
note: this linter can be disabled with `set_option linter.unnecessarySeqFocus false`
MPPotential.lean:498:59: warning: unused variable `hr`
note: this linter can be disabled with `set_option linter.unusedVariables false`
'MaillardPaquette.finite_mix_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.coupon_expectation_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.last_positive_before_extinction' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.finite_drift_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.dyadic_sum_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.dyadic_sum_endpoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.exact_rank_event' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.splitDrop_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.splitDrop_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.bigDrop_probability' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.partition_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.normalized_coupon_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.coupon_cap' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.coupon_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.finite_mix_mean' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.exact_rank_event' depends on axioms: [propext, Classical.choice, Quot.sound]
'MaillardPaquette.coupon_expectation_bound' depends on axioms: [propext, Classical.choice, Quot.sound]

```
