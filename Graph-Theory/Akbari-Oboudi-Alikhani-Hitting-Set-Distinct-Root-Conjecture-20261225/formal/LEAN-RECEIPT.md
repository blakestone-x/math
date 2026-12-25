# Actual Lean verification: general hitting-set distinct roots

Exact source `/agent_notes/Akbari-Oboudi-Alikhani-General-Hitting-Set-Distinct-Root-Bounds-Lean419-20261225.lean` 24768 bytes SHA256 e3ba5b015745d8328bd852b2c8f164ddc1f73baccf3f80d3208fc03bac4226a2.
Mathematical manuscript /agent_notes/Akbari-Oboudi-Alikhani-Minimum-Degree-Distinct-Roots-Hitting-Set-General-Theorem-Review-20261225.tex 11328 bytes.

## Formal theorem and exact scope

The complete general lower-bound theorem of the manuscript is machine checked, not merely an algebraic sublemma. `HittingRoots.hitting_set_bounds` accepts an arbitrary nonempty family of finite subsets of the m-element ground set Fin m, and any positive integer r which is a lower bound on every constraint cardinality. It defines the actual real polynomial `hitPoly family = ∑ T ∈ hitSets family, X ^ T.card`, where `hits` is precisely that every constraint intersects T in a nonempty finite set. It counts deduplicated complex roots of that polynomial mapped to ℂ, by actual Mathlib `Polynomial.roots.toFinset`. It proves both cardinal lower bounds:
- at least r distinct roots other than -1;
- at least 2 * ((r-1)/2) distinct roots having nonzero imaginary part (Nat division and truncated subtraction).

The second count equals 2 max(0, ceil((r-2)/2)) from the manuscript for every integer r≥1: for r=2q it is 2(q-1), and for r=2q+1 it is 2q. Taking r equal to the actual minimum nonempty constraint size meets precisely the hypotheses by definition; the theorem is stronger in allowing any positive common lower bound. Any finite ground set can be relabeled by Fin m. The actual coefficient proof shows that every subset of size > m-r hits by complement cardinality; all those coefficients equal binomial coefficients. The polynomial has degree m and zero constant coefficient. This covers the named lower-bound conjecture via the manuscript's edge-incidence hitting-set identification and its domination analogues. The graph-specific graph datatype and relabeling, and the sharp equality examples, are not separately formalized here; do not label these as verified Lean theorems. No outside review or priority assertion.

`polynomial_bounds` proves the original unshifted polynomial lemma with its exact input representation P=(X+C 1)^m+H, P(0)=0 and degree constraints. `shifted_polynomial_bounds` establishes both counts through actual root translation, preserving deduplication and nonreality. Actual complex FTA, Vieta and Newton identities are imported from pinned Mathlib and explicitly instantiated on the multiset of roots with repeated multiplicity. `coeff_gap_moments` proves every needed power sum from the coefficient gap. `weights_zero` provides an independent Vandermonde elimination proof over an arbitrary field by killing one node at a time (no determinant assumption); `distinct_nonzero_bound` supplies the distinct roots implication. The nonreal argument uses a finite product of factors from all nonreal roots, conjugate pair identity, actual pairing by conjugation and cardinal parity; `weighted_witness_positive` and `nonreal_bound` close the contradiction with the known shifted root 1 using actual natural multiplicities. Zero root, empty nonreal set, full count and low r cases are covered. No sorry/admit, extra axioms or imported unproved hypotheses.

## Reproduce exact build
Official Lean 4.19.0 x86_64 release commit 6caaee842e94; Mathlib git commit c44e0c8ee63ca166450922a373c7409c5d26b00b. Actual local OLEAN build and independent process import completed exit 0, no warnings, 12 #check and 6 #print axioms; all six report only standard [propext, Classical.choice, Quot.sound]. This is pinned local clean-module replay, not public CI.
Use a Lean project with lean-toolchain leanprover/lean4:v4.19.0 and lakefile:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
`MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`; selective `lake exe cache get Mathlib.Analysis.MeanInequalities Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities Mathlib.RingTheory.Polynomial.Vieta Mathlib.Analysis.Complex.Polynomial.Basic`. Save exact source as HittingSetDistinctRoots.lean. `lake env lean -o HittingSetDistinctRoots.olean HittingSetDistinctRoots.lean`; independent process `lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin'` with:
```lean
import HittingSetDistinctRoots
#check HittingRoots.hitting_set_bounds
#check HittingRoots.polynomial_bounds
#check HittingRoots.shifted_polynomial_bounds
#check HittingRoots.coeff_gap_moments
#check HittingRoots.multiset_newton_vanishing
#check HittingRoots.weights_zero
#check HittingRoots.distinct_nonzero_bound
#check HittingRoots.nonreal_bound
#check HittingRoots.weighted_witness_positive
#check HittingRoots.hit_coeff_large
#check HittingRoots.hit_degree
#check HittingRoots.hit_eval_zero
#print axioms HittingRoots.hitting_set_bounds
#print axioms HittingRoots.polynomial_bounds
#print axioms HittingRoots.multiset_newton_vanishing
#print axioms HittingRoots.weights_zero
#print axioms HittingRoots.nonreal_bound
#print axioms HittingRoots.hit_coeff_large
```


---

# Actual Lean graph consequences companion

Exact source `/agent_notes/Akbari-Oboudi-Alikhani-Hitting-Set-Graph-Consequences-Lean419-20261225.lean` 5733 bytes SHA256 0392c109e5a4c175614d2dd567400149e9223b2d92785632f02e5d00566cfbe7. Depends only on the already frozen HittingSetDistinctRoots.lean exact 24768B SHA e3ba5b015745d8328bd852b2c8f164ddc1f73baccf3f80d3208fc03bac4226a2 (private source /agent_notes/Akbari-Oboudi-Alikhani-General-Hitting-Set-Distinct-Root-Bounds-Lean419-20261225.lean).

Three actual graph-polynomial named lower bounds are now also machine checked, beyond the earlier generic theorem:
- `edge_cover_distinct_roots`: arbitrary finite labeled edge endpoint function Fin m → Fin n × Fin n, positive n, r≥1 and at least r incident edge labels at every vertex. Polynomial defined directly by edge-cover condition ∀ vertex ∃ selected incident edge. Actual root counts ≥r away from -1 and ≥2*((r-1)/2) nonreal. This covers every finite simple graph with minimum degree r>0, and is more general since no simplicity assumed. Endpoint-label representation is not Mathlib SimpleGraph; for finite simple graphs a labeled edge list is exactly such a representation, and incident count equals degree.
- `domination_distinct_roots`: finite relation R, positive n, neighborhood cardinal ≥r≥1; polynomial defined directly by ∀ vertex ∃ selected related vertex. This includes total domination by adjacency.
- `ordinary_domination_distinct_roots`: finite irreflexive relation R with open neighborhood size≥r (r may zero). Closed relation equality or adjacency, actual closed neighborhood size=open+1, hence at least r+1 distinct roots excluding -1 and 2*(r/2) nonreal. This covers ordinary domination including isolated vertices.

Direct definitions, hitting-set equivalences and polynomial equality are formally checked. The graph-specific hypothesis r=min degree is admitted as any common lower bound as in the generic theorem, so choose minimum degree for exact named conjecture. No connectivity restriction. No sharp equality example formalized, no external review or priority claim.

Same official Lean4.19.0 and pinned Mathlib as generic receipt. Actual compile and separate import exit0; 5 #check and 3 #print axioms all standard [propext, Classical.choice, Quot.sound]. No placeholders/new axioms. To reproduce, save exact generic source as HittingSetDistinctRoots.lean and compile .olean first; save this source as HittingSetGraphConsequences.lean. Ensure project directory in LEAN_PATH, then compile and separately import:
```
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean -o HittingSetGraphConsequences.olean HittingSetGraphConsequences.lean'
lake env bash -c 'export LEAN_PATH="$PWD:$LEAN_PATH"; lean --stdin'
```
```lean
import HittingSetGraphConsequences
#check HittingRoots.GraphConsequences.edge_cover_distinct_roots
#check HittingRoots.GraphConsequences.domination_distinct_roots
#check HittingRoots.GraphConsequences.ordinary_domination_distinct_roots
#print axioms HittingRoots.GraphConsequences.edge_cover_distinct_roots
#print axioms HittingRoots.GraphConsequences.domination_distinct_roots
#print axioms HittingRoots.GraphConsequences.ordinary_domination_distinct_roots
```


Independent root fresh local object compilation of both exact source modules and isolated import, official Lean 4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0. Actual proposition inspection confirms finite nonempty family, every member cardinal at least r≥1; conclusion r distinct roots excluding −1 and 2*((r−1)/2) distinct nonreal roots, exact equivalent to paper's rounded formula. Ordinary domination uses closed relation, r+1, total domination open relation, r≥1; edge-cover selected incident labels exactly. Root import axiom report:

```
'HittingRoots.hitting_set_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'HittingRoots.GraphConsequences.edge_cover_distinct_roots' depends on axioms: [propext, Classical.choice, Quot.sound]
'HittingRoots.GraphConsequences.ordinary_domination_distinct_roots' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'HittingRoots.GraphConsequences.domination_distinct_roots' depends on axioms: [propext, Classical.choice, Quot.sound]

```
