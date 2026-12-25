# Mukhamedov–Embong Conjecture 6.7 — exact deterministic regularity and orbit asymptotics, actual Lean
Date 2026-12-25 UTC. Exact formal source `/agent_notes/Mukhamedov-Embong-QSO-Regularity-Phase-Asymptotics-Lean419-20261225.lean` 24772 bytes SHA256 `3da9abf39b9aa24cd3ee4c9bdc4d437d287180b7ce4fcc4c985acb948be90825`. Mathematical source v2 exact21317B SHA256 0906ce8728bef7b3ff6e72a0fee82b2e1ee1f81edceba9b971db17c5ddecab81, Mukhamedov-Embong-Conjecture67-Regular-QSO-Path-Law-Singularity-Two-State-Classification-v2-Review-20261225.tex. Primary arXiv1601.04297v1 Conjecture6.7.

## Actual formal scope

- `global_regularity`: for exact scalar f(s)=(24/25)(1−s)²+(3/25)s(1−s)+(4/25)s² and every real s∈[0,1], f-iterates converge to 2/5. `unique_fixed_point` proves no other fixed point in [0,1]. `centered`, `double`, `g_factor`, `h_valid`, `g_valid`, `fac_bounds`, `fac_strict`, `g_shrink`, `h_sign` verify actual polynomial and interval/sign mechanics. `transition_rows_uniform` verifies both state-one row probabilities lie in [1/25,24/25]; complement bounds follow.
- `sharp_even_squared` and `sharp_positive`/`sharp_negative` prove n times the square of even displacement converges to 1/4 and sqrt(n) times signed even displacement tends to +1/2 or −1/2, for every nonzero centered start in [−2/5,3/5]. Exact reciprocal square defect (2−z)(2−z²(2−z))/(1−z²(2−z))² is ≥1 and tends to 4. Finite telescoping plus Mathlib Cesaro convergence prove sharp asymptotic, without assuming series expansion. `iter_h_even/odd` connect actual full times.
- `opposite_phase_difference`: for one strictly positive and one strictly negative centered initial displacement, n times squared difference of original full-time iterates tends to 2. `fixed_phase_difference`: for any nonzero centered start versus the fixed point, that limit is 1/2. Both even and odd normalized limits proved from exact polynomial difference and parity.
- `same_phase_multiplier` and `same_phase_eventual_contraction`: exact difference quotient polynomial M(x,y) = 1−2(x²+xy+y²)+(x³+x²y+xy²+y³), n(1−M(z_even,w_even))→3/2 on common-sign starts and, for every ε>0, eventually 0≤M≤1−(3/2−ε)/n. This is the key contraction estimate. The source's subsequent infinite product summability is mathematics outside this certificate.
- `logistic_tends_zero`: logistic rare mass s(1−s) converges to zero for all s∈[0,1]; `logistic_sharp` gives n s_n→1 whenever 0<s<1. Exact reciprocal difference, telescoping and Cesaro checked.
- Finite rare vector for arbitrary m: `rareMap x_i=(1−total x)x_i`, `total_rareMap` exact logistic recursion, `rare_domain` and `rare_iter_domain` preserve nonnegative coordinates and total≤1. `rare_partial_decrease` proves every subset of rare coordinates decreases in mass (hence all ordered proper prefix sums). `rare_coordinate_converges` all coordinates→0 from simplex; `rare_ratio` proves x_i/s exact invariant for every age when initial rare total s∈(0,1); `rare_coordinate_sharp` proves n x_i(n)→x_i(0)/s(0). The base coordinate is 1−s by the source definition.

**Scope limit:** Exact deterministic dynamics and asymptotic ingredients for both example families are kernel checked. Neither probability-space construction, Markov path laws, KL/martingale convergence, infinite equivalence or singularity, nor the general all-positive QSO classification theorem are formalized. Do not claim complete Conjecture6.7 Lean verification. No external review or priority inferred.

## Actual build and isolated replay
Official Lean 4.19.0 x86_64 release commit 6caaee842e94, pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, existing disposable project shared with other formal proof checks. Additional pinned module Mathlib.Analysis.Asymptotics.SpecificAsymptotics restored for genuine Cesaro theorem (cache reported 1564 unpacked, no downloads).
Set lean-toolchain `leanprover/lean4:v4.19.0` and lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; then `lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.Deriv Mathlib.Analysis.Asymptotics.SpecificAsymptotics Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Save exact source as QSO.lean.
```
sha256sum QSO.lean
lake env lean -o QSO.olean QSO.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import QSO
#check QSO.global_regularity
#check QSO.opposite_phase_difference
#check QSO.fixed_phase_difference
#check QSO.same_phase_eventual_contraction
#check QSO.rare_coordinate_sharp
#print axioms QSO.global_regularity
#print axioms QSO.opposite_phase_difference
#print axioms QSO.fixed_phase_difference
#print axioms QSO.same_phase_eventual_contraction
#print axioms QSO.rare_coordinate_sharp
EOF
```
Both actual processes exited 0. Compilation prints 17 axiom checks; isolated imported OLEAN prints five checked theorem statements and exact axiom reports: each only `[propext, Classical.choice, Quot.sound]`. No sorry/admit/new axioms and no linter warnings. No public edit or public clean checkout claimed.


Independent root clean local object compilation and new import, official Lean 4.19.0, pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b: exit 0, all 17 printed declarations and three independently imported declarations standard axioms only. No claim of a clean GitHub CI run.
