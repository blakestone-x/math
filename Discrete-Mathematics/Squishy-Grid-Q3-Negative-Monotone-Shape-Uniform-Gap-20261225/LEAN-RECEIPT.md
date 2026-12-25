# Squishy Grid Q3 — deterministic construction and finite-law proof components, actual Lean
Date 2026-12-25 UTC. Exact source `/agent_notes/Cai-Chen-Du-Filtser-Pettie-Skora-Squishy-Grid-Two-Path-Finite-Law-Lean419-20261225.lean`, 26010 bytes, SHA256 `38489b1e2a4683777d5e1c14b1b7c3e08c66c6b3a32a49c5790c1756dce9d2c7`. Corresponding mathematical source exact10363B SHA dbf6a7e269d2552c4473e052036e0307d165fe9633b511d8d342ad67ce7c4dc6, Cai-Chen-Du-Filtser-Pettie-Skora-Squishy-Grid-Q3-Negative-Monotone-Shape-Review-20261225.tex. Original 2026 SoCG §4 Q3 arXiv2507.23105v2.

## Actual formal scope, five central theorems
- `two_path_construction (w : Edge → ℝ) (p : Point) (L k : ℕ)`: there exists an east/north step list reaching (p.x+k L,p.y+k) at exact Manhattan length kL+k, weighted cost equal to the sum of the cheaper of each block's two specified paths. Actual recursive chosen paths, not assumed numerical costs. `block_disjoint` L>0 gives disjoint edge lists, `blockA_nodup`, `blockB_nodup` verify no repeat individually.
- `conditional_jensen`: for arbitrary finite weighted law (nonnegative masses), every cell-dependent Y satisfying weighted conditional mean equality gives E|Y(cell)|≤E|X|. Zero mass cells pose no problem. Proven via actual fiberwise finite-sum partition and triangle bound; no conditional expectation axiom.
- `moment_lower`: (E|X|²)^3≤(E|X|)^2 E|X|⁴, by two uses of finite weighted Cauchy; `sqrt_moment_saving` gives E|X|≥sqrt(a³/B)sqrt(N) when E|X|²≥aN and E|X|⁴≤BN².
- `bernoulli_difference_abs_lower`: for every real 0<p<1 and integer n>0, set r=2p(1−p). Explicit uncoalesced finite product law of n independent pairs of Bernoulli(p) variables, with four actual outcomes per step, has E|sum differences|≥sqrt(r³/(r+3r²))sqrt(n)>0. No CLT and no numeric approximations. `bernoulli_law_eq` proves equality of all observables under coalescing ±1 and 0 ternary law. `ternary_mass` exactly 1, `ternary_second` exactly n r, `ternary_fourth` exactly n r+3n(n−1)r² from explicit recursive finite support probabilities, positivity checked; moment lower is nonasymptotic. This gives an elementary alternative to the manuscript's CLT step mentioned there.
- `expected_square_root_saving`: for every finite weighted law of edge fields, if two block cost marginals have expectation (L+1)μ and expected absolute difference≥b sqrt(L+1), with μ≤b sqrt(L)/4 and b≥0, then actual chosen concatenated path expected cost ≤k(Lμ−b sqrt(L)/4). Proven exact min identity and induction; no independence across blocks as required.

**Scope limitation**: all proof components above kernel checked, including explicit iid Bernoulli product law and deterministic path geometry. A fully general measure-theoretic iid integrable edge-weight model, its threshold projection onto Bernoulli conditional means, identification of the monotone distance as a global minimum, and the non-Euclidean/nonconvexity limiting arguments have not been formalized as one theorem. Finite conditional Jensen and explicit Bernoulli difference lower bound support the source projection mathematically but remaining probability-model identification is outside this certificate. Do not label full Q3 Lean-verified. No external review or novelty inferred.

## Actual build and replay
Official Lean 4.19.0 x86_64 release commit 6caaee842e94; pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Existing disposable pinned project, same as Peng-Steele and Arlotto–Steele. Repro:
```
lean-toolchain: leanprover/lean4:v4.19.0
```
lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`, then `lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.Deriv Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Save exact source as SquishyGrid.lean. Actual compilation:
```
sha256sum SquishyGrid.lean
lake env lean -o SquishyGrid.olean SquishyGrid.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import SquishyGrid
#check SquishyGrid.two_path_construction
#check SquishyGrid.block_disjoint
#check SquishyGrid.conditional_jensen
#check SquishyGrid.bernoulli_difference_abs_lower
#check SquishyGrid.expected_square_root_saving
#print axioms SquishyGrid.two_path_construction
#print axioms SquishyGrid.block_disjoint
#print axioms SquishyGrid.conditional_jensen
#print axioms SquishyGrid.bernoulli_difference_abs_lower
#print axioms SquishyGrid.expected_square_root_saving
EOF
```
Actual both exit0. Compilation prints 14 audited declarations, fresh OLEAN import prints 5 precise theorem statements and checks all five: each depends only on `[propext, Classical.choice, Quot.sound]`. No sorry/admit/new axioms. One harmless unnecessary sequence-focus linter line383. No clean public checkout or publication claimed.


Independent root fresh object compilation and import, official Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b, on exact SHA38489b1e2a4683777d5e1c14b1b7c3e08c66c6b3a32a49c5790c1756dce9d2c7: exit 0.

```
SquishyGridFinite.lean:383:35: warning: Used `tac1 <;> tac2` where `(tac1; tac2)` would suffice
note: this linter can be disabled with `set_option linter.unnecessarySeqFocus false`
'SquishyGrid.bernoulli_difference_abs_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.bernoulli_law_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.ternary_abs_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.ternary_mass' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.ternary_second' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.ternary_fourth' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.two_path_construction' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.block_disjoint' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.blockA_nodup' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.blockB_nodup' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.moment_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.conditional_jensen' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.sqrt_moment_saving' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.expected_square_root_saving' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.bernoulli_difference_abs_lower' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.expected_square_root_saving' depends on axioms: [propext, Classical.choice, Quot.sound]
'SquishyGrid.two_path_construction' depends on axioms: [propext, Classical.choice, Quot.sound]

```
