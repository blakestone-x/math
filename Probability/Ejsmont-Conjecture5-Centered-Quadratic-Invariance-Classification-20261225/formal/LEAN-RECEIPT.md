# Ejsmont (2016) two-block centered covariance classification — actual Lean
Date 2026-12-25 UTC. Exact formal source `/agent_notes/Ejsmont-2016-Two-Block-Covariance-Classification-Lean419-20261225.lean`, 22416 bytes SHA256 `5c7cb9956fa95a2d76312c46f63fd2302c56e6a9f537474f9ea9e287c1a2e4a2`. Mathematical source Ejsmont-2016-Conjecture5-Centered-Quadratic-Invariance-Disproof-and-Two-Block-Classification-Review-20261225.md. Primary Ejsmont 2016 J Function Spaces Article8384767 Conjecture5 Eq14 DOI10.1155/2016/8384767.

## Exact formal scope
- `contrast_null_entries`: arbitrary finite symmetric form D whose quadratic form vanishes on every vector of coordinate sum zero has D_ij=(D_ii+D_jj)/2. Proof uses exact finite basis contrast e_i−e_j and bilinear identities, no matrix spectral premise.
- `deterministic_classification`: for every pair positive integer block dimensions m,k and ell>0, symmetric real covariance form sigma with zero cross-block entries, PSD, and quadratic contrast isotropy q_sigma(u)=ell∑u_i² on all coordinate-sum-zero u iff sigma has two blocks ell I_m+2c J_m, ell I_k−2c J_k with −ell/(2m)≤c≤ell/(2k). Both directions and all endpoints. Necessity derives pure common-direction entry formula and opposite diagonal offsets from cross-block zero; converse actual quadratic form identity. `psd_twoBlock` explicit closed interval; `pd_twoBlock` exact strict/open interval, including all nonzero vectors. No eigenvalue premise, uses finite Cauchy and block-all-ones tests. `diagonal_positive` if both block sizes≥2 and PSD then each coordinate variance strictly positive, even singular endpoints. `offdiagonal_zero_iff`: if m≥2, all distinct-coordinate entries vanish iff c=0.
- `center` actual finite centering projection u−sum(u)/n, `center_sum_zero`, identity on zero-sum vectors, and `projected_bilinear`: on truly centered vectors the symmetric bilinear covariance identity equals ell times centered Euclidean scalar product, i.e. PΣP=ell P. Exact quadratic polarization and bilinear symmetry.
- `example_positive_definite`, `example_entries`, `example_projected`: exact concrete m=k=2, ell=1,c=1/8 covariance with first block diagonal5/4 offdiagonal1/4, second diagonal3/4 offdiagonal−1/4, cross zero; strictly PD while projected covariance is identity on contrasts. This fully verifies deterministic covariance counterexample algebra.
- `singleton_center_injective`: exact map y→P(0,y) injective from Fin k to contrast space with singleton coordinate indexed by Unit. `singleton_variance_algebra`: for real k≥1, a>0 and L>ak/(k+1), prove latent common-direction variance positive, projected scalar variance exactly L, individual variance exactly2L−a>0; `two_variance_fourth` strict fourth moment excess for a two-point variance mixture, by 3p(1−p)(v1−v2)^2>0.

**Scope limit:** Entire deterministic covariance classification including PSD/PD, concrete matrices, and singleton variance algebra are kernel verified. No probability theorem here: spherical contrast characterization, Gaussianity via Herschel–Maxwell/Cramér, noncentral chi-square law, mixture realization or Cauchy convolution and nonnormal-law identification remain mathematical proofs. Do not claim whole Conjecture5 Lean verified or classify singleton probability laws. No external review or priority inferred.

## Actual pinned build
Official Lean 4.19.0 x86_64 release commit 6caaee842e94; Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Existing disposable pinned project, no clean public checkout claimed. Set lean-toolchain `leanprover/lean4:v4.19.0` and lakefile.lean:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; `lake exe cache get Mathlib.Analysis.MeanInequalities Mathlib.Tactic.Linarith Mathlib.Tactic.Ring`. Place exact source as Ejsmont.lean.
```
sha256sum Ejsmont.lean
lake env lean -o Ejsmont.olean Ejsmont.lean
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin' <<'EOF'
import Ejsmont
#check Ejsmont.deterministic_classification
#check Ejsmont.pd_twoBlock
#check Ejsmont.example_projected
#check Ejsmont.example_entries
#check Ejsmont.singleton_variance_algebra
#check Ejsmont.two_variance_fourth
#print axioms Ejsmont.deterministic_classification
#print axioms Ejsmont.pd_twoBlock
#print axioms Ejsmont.example_projected
#print axioms Ejsmont.example_entries
#print axioms Ejsmont.singleton_variance_algebra
#print axioms Ejsmont.two_variance_fourth
EOF
```
Both actual processes exit0; source prints 15 standard axiom reports and separate imported OLEAN process prints six exact theorem statements and axiom checks. Each depends only on `[propext, Classical.choice, Quot.sound]` with no sorry/admit/new axioms and no warnings. No public edits performed.


Independent root fresh local object compile and isolated import, official Lean 4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0:

```
'Ejsmont.singleton_variance_algebra' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.two_variance_fourth' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.singleton_center_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.example_projected' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.deterministic_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.pd_twoBlock' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.psd_twoBlock' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.diagonal_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.offdiagonal_zero_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.example_positive_definite' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.example_entries' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.example_contrast' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.twoBlock_contrast' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.contrast_null_entries' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.block_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.deterministic_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.example_positive_definite' depends on axioms: [propext, Classical.choice, Quot.sound]
'Ejsmont.two_variance_fourth' depends on axioms: [propext, Classical.choice, Quot.sound]

```
