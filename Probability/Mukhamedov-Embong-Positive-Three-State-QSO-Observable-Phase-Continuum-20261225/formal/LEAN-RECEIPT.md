# Positive three-state QSO: global regularity and complex normal-form certificate, actual Lean
Date 2026-12-25 UTC. Exact formal source `/agent_notes/ME-Positive-Three-State-QSO-Global-Regularity-Complex-Normal-Form-Lean419-20261225.lean`, 24063 bytes SHA256 `c557fe6a08c7249ba372348b6629dea6734530c95bb8533b7b27b56fbf32296b`. Mathematical source exact18821B ME-Positive-Three-State-QSO-Observable-Phase-Continuum-Prior-Corrected-v2-Review-20261225.tex; companion to Mukhamedov–Embong arXiv1601.04297v1 Conjecture6.7.

## Exact formal scope
- Full genuine finite QSO construction: states Fin 3, cyclic winner 1 over 0, 2 over 1, 0 over 2, equal parents retain label. `heredity_positive` all entries strictly positive, `heredity_symmetric`, `heredity_rows` sum exactly one for each pair, `update_is_qso` proves actual coordinate update equals hereditary double sum. R=√3/2, epsilon=(1−R)/3, exact update x_i' = ε+R(x_i²+2x_i x_{i−1}). `center_fixed` actual uniform vector fixed.
- `update_simplex` closed simplex invariant; `update_lower` every coordinate≥ε after one step; `update_upper` every coordinate≤5/6 after two steps; `capped_rot_norm` precise 4/5 guard via squared mass bound; `rot_normsq` exact complex norm identity. `coord_update` and `rot_update` verify actual original and rotated complex maps using Mathlib complex numbers, λ=(√3/2)+i/2 with λ³=i, Q(y)=λy+(1/2)conj(y)^2.
- `lyap_exact_delta` verifies complete expansion, including cancellation of cubic term and quartic coefficient−1/2; `c_cancel` exactly c(λ³−1)=−λ, `c_quartic` Re(cλ²)=−1/2. c norm²=1/2, bounded by 5/7 instead of source 1/√2 for an explicit rational margin. `lyap_decrease` exact inequality V(Q(z))−V(z)≤−‖z‖⁴/70 for ‖z‖≤4/5. `lyap_nonneg` verified on same region. `orbit_rot_fourth_summable` actual fourth-power sum over every trajectory finite by finite telescoping. `global_regularity` proves all three coordinates converge to 1/3 from every closed-simplex point, via genuine topological convergence in Mathlib. `orbit_ne_center` all noncentral trajectories stay noncentral: Q(y)=0 for y≠0 would force ‖y‖=2, impossible on simplex.
- `B_explicit` B=b/(conj(λ)^2−λ)=λ²(1+i)/4, denominator nonzero; `kappa_explicit` κ=2 b²/(λ³−1)=−(1+i)/4; `B_cancel` exact quadratic cancellation, `cubic_coeff` exact cubic coefficient 2b conj(B)=λκ. With ψ(w)=w+B conj(w)² and J3(w)=λw+λκ w² conj(w), `cubic_normal_form_residual` gives exact polynomial Q(ψ(w))−ψ(J3(w)) with only degree 4 and 6 terms, and `cubic_residual_bound` rigorously bounds its actual norm by explicit finite constant ×‖w‖⁴ on unit ball. No informal Taylor assumption.

**Scope limit:** full deterministic global regularity of the exact positive QSO and local polynomial coefficient/residual algebra are genuinely kernel checked. The local inverse function theorem and analytic chart estimates for actual conjugated iterates, radial asymptotic phase, its surjectivity, observable Markov path statistic, relative entropy and infinite-path singularity/equivalence are NOT modeled. Do not call the whole phase classification or Conjecture6.7 Lean-verified. No priority or external review inferred.

## Actual build and separate import
Official Lean 4.19.0 x86_64 release commit 6caaee842e94; pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b; existing disposable pinned project. Setup lean-toolchain `leanprover/lean4:v4.19.0` and lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; `lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.Deriv Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Place exact source as QSO3.lean.
```
sha256sum QSO3.lean
lake env lean -o QSO3.olean QSO3.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import QSO3
#check QSO3.global_regularity
#check QSO3.update_is_qso
#check QSO3.lyap_decrease
#check QSO3.orbit_ne_center
#check QSO3.kappa_explicit
#check QSO3.cubic_normal_form_residual
#check QSO3.cubic_residual_bound
#print axioms QSO3.global_regularity
#print axioms QSO3.update_is_qso
#print axioms QSO3.lyap_decrease
#print axioms QSO3.orbit_ne_center
#print axioms QSO3.kappa_explicit
#print axioms QSO3.cubic_normal_form_residual
#print axioms QSO3.cubic_residual_bound
EOF
```
Both actual processes exit0. 17 source axiom checks and seven actual independent imported declaration axiom checks each only `[propext, Classical.choice, Quot.sound]`; exact theorem statements printed. No sorry/admit/new axioms. Harmless linter warnings line370 unused hypothesis and line411 unused tactic. No public edit or clean public checkout claimed.


Independent root fresh local object compile and isolated import, official Lean 4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0:

```
QSO3Regularity.lean:370:34: warning: unused variable `h0`
note: this linter can be disabled with `set_option linter.unusedVariables false`
QSO3Regularity.lean:411:16: warning: this tactic is never executed
note: this linter can be disabled with `set_option linter.unreachableTactic false`
QSO3Regularity.lean:411:16: warning: 'try rw [R_sq] <;> ring' tactic does nothing
note: this linter can be disabled with `set_option linter.unusedTactic false`
'QSO3.heredity_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.heredity_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.heredity_rows' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.update_is_qso' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.center_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.global_regularity' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.orbit_rot_fourth_summable' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.orbit_ne_center' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.rot_update' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.coord_update' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.capped_rot_norm' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.update_simplex' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.cubic_normal_form_residual' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.cubic_residual_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.kappa_explicit' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.lyap_decrease' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.lyap_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.global_regularity' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.lyap_decrease' depends on axioms: [propext, Classical.choice, Quot.sound]
'QSO3.cubic_normal_form_residual' depends on axioms: [propext, Classical.choice, Quot.sound]

```
