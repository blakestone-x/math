# Le–Römer–Vien bounded peeling and composition enumeration — actual Lean certificate
Date 2026-12-25 UTC. Exact source `/agent_notes/Le-Romer-Vien-Bounded-Peeling-Majorization-Composition-Formula-Lean419-20261225.lean` 27699 bytes SHA256 `471eae2d90aa5fd5296193818005104b22b390e65e7f3a20a4e5a305d7b89cab`. Mathematical source Le-Romer-Vien-General-Finite-Orbit-Normalizations-Rational-Hilbert-Series-Review-20261225.tex. Primary LRV arXiv2606.17695v1 Problem6.1.

## Actual formal scope
- `bounded_peel`: executable-in-principle noncomputable-real finite-list peeling procedure on nonnegative descending vector, with group takeWhile/dropWhile at c times actual residual sum, stop when m marked or no entry exceeds threshold. With c>0 and Bc≥1, successive groups of size at most B verified by exact strict sum and positivity; fuel m sufficient, emitted marks at most mB, concatenate remaining suffix exactly reconstructs original list, and either m marks attained or all unmarked entries≤c times remaining total. Sorted order premise models original vector after arranging decreasingly; threshold strict and zero-residual safe.
- `profile_residual_increment`: each normalized descending nonnegative finite profile with every positive entry≥δ has δ times residual mass bounded by any positive-length next prefix (including when the remaining list is zero or empty).
- `residual_majorization`, `bounded_peel_majorization`: full same-witness bounded residual-majorization lemma for arbitrary finite family of profiles and nonnegative real coefficients with sum total. Under 0≤δ≤1 and mc≤δ, first min(r,m) marked-prefix inequalities iff all m inequalities, exactly the same coefficients. All prefix operations actual list takes/drops, allowing padded zeros naturally. `source_parameters` actual c=δ/m and B=ceil(1/c) satisfy conditions. `mixture_feasibility` the existential weighted mixture predicate itself is equivalent, with exact source threshold parameters (does not count witnesses).
- `bounded_inclusion_exclusion`: generic counting of finite objects with bad-event sets bounded in cardinality B by exact integer alternating subset count. `comp l w` is all actual finite functions Fin l→Fin(w+1) with total w, i.e. weak compositions. `badCoords` actual cap-violating coordinate set. `violation_mass_bound` #bad·(h+1)≤w; `badCoords_bounded` proves #bad≤B from c w<h+1 with Bc≥1, including width zero and zero degree.
- `shifted_composition_count`: exact finite bijection subtracting h+1 at each specified violating coordinate, retaining all choices: number of violating-at-least-T compositions equals unrestricted composition count of degree w−|T|(h+1), zero when negative. This is actual dependent Finset cardinal bijection, not a symbolic substitution.
- `bounded_composition_formula` and `source_composition_formula`: full exact manuscript formula (3) for bounded composition counts, grouped by subset sizes with binomial coefficient and fixed sum j=0..B. Actual source floor h=floor(c hstar), w≤hstar guarantees c w<h+1. Degree residual represented by `shiftedCount` with zero branch for negative residual. No asymptotic or numerical approximation.

**Scope limit:** The bounded peeling lemma, source mixture feasibility equivalence, and complete bounded-composition inclusion-exclusion formula (3) are kernel verified. The original permutahedron/majorization theorem reducing cone membership to weighted profiles, lattice formula, Presburger rational lattice GF, width-composition GF formula (4), rational specialization and differential operator arguments are mathematical outside this certificate. No full rational Hilbert series Lean label, novelty or external review inferred.

## Actual pinned build and isolated import
Official Lean 4.19.0 x86_64 release commit 6caaee842e94; Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; existing disposable pinned project. Set lean-toolchain `leanprover/lean4:v4.19.0` and lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; `lake exe cache get Mathlib.Analysis.MeanInequalities Mathlib.Data.Nat.Choose.Sum Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Place exact source as LRV.lean.
```
sha256sum LRV.lean
lake env lean -o LRV.olean LRV.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import LRV
#check LRV.bounded_peel
#check LRV.bounded_peel_majorization
#check LRV.mixture_feasibility
#check LRV.shifted_composition_count
#check LRV.source_composition_formula
#print axioms LRV.bounded_peel
#print axioms LRV.bounded_peel_majorization
#print axioms LRV.mixture_feasibility
#print axioms LRV.shifted_composition_count
#print axioms LRV.source_composition_formula
EOF
```
Actual both processes exit0, source prints 13 axiom checks and separate OLEAN import prints five exact theorem statements plus axiom checks, each only `[propext, Classical.choice, Quot.sound]`. No sorry/admit/new axioms. Harmless linter warnings (unused guard, simp/ring style). No public edit or clean public checkout claimed.


Independent root fresh local object compilation and isolated import on official Lean 4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0:

```
LRVPeeling.lean:209:2: warning: try 'simp' instead of 'simpa'
note: this linter can be disabled with `set_option linter.unnecessarySimpa false`
LRVPeeling.lean:454:62: warning: unused variable `x`
note: this linter can be disabled with `set_option linter.unusedVariables false`
LRVPeeling.lean:566:54: warning: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice
note: this linter can be disabled with `set_option linter.unnecessarySeqFocus false`
LRVPeeling.lean:602:8: warning: unused variable `B`
note: this linter can be disabled with `set_option linter.unusedVariables false`
'LRV.source_composition_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.mixture_feasibility' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.source_parameters' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.bounded_composition_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.shifted_composition_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.bounded_composition_IE' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.badCoords_bounded' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.bounded_inclusion_exclusion' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.bounded_peel_majorization' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.residual_majorization' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.profile_residual_increment' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.bounded_peel' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.group_count' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.mixture_feasibility' depends on axioms: [propext, Classical.choice, Quot.sound]
'LRV.source_composition_formula' depends on axioms: [propext, Classical.choice, Quot.sound]

```
