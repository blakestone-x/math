# Lean verification: sharp matching-polynomial saturation thresholds

Formalization of the matching Specht saturation theorem in the accompanying research packet, for Grinberg–Kirillov–Shapiro, *Matching algebras and their Dunkl subalgebras*, arXiv:2609.34260v3, Problems 5.2 and 5.22. Source Lemma 5.3 Garnir identities, Proposition 5.4 connectivity necessity, the degree-two and complement-matching results are antecedents; this is not an unrestricted graph characterization.

## Actual objects

Vertices form an arbitrary decidable-equality type V (finite in global results). An oriented edge is a pair (a,b), and a matching is a literal Finset of such pairs with unequal endpoints and pairwise disjoint endpoint finsets. Adjacency is a predicate E; global simple graphs require symmetry and looplessness. For any field F, the actual polynomial is in Mathlib's `MvPolynomial V F`:

```lean
noncomputable def p (e : V × V) : MvPolynomial V F := X e.1 - X e.2
noncomputable def poly (M : Finset (V × V)) : MvPolynomial V F := ∏ e ∈ M, p e
noncomputable def span (E : V → V → Prop) (k : ℕ) : Submodule F (MvPolynomial V F) :=
  Submodule.span F {x | ∃ M : Finset (V × V), valid E M ∧ M.card=k ∧ x=poly M}
```

All orientations are allowed in the generating set, and reversing an edge is formally proved to negate its factor, so this is the usual orientation-independent linear span. The theorem statements are about equality of these actual submodules, not numerical proxies or a postulated closure rule.

## Main checked theorems

- `addEdge_preserves_span`: for any adjacency E, distinct a,b, every degree k, and a finset S of at least k distinct common neighbors linked in both directions to a,b, adding the undirected edge preserves the entire polynomial submodule. This includes every field, also characteristic two. The proof checks both the one-edge triangular and the two-edge four-vertex matching replacements, with all disjointness, cardinality, and polynomial identities.
- `saturation_common`: if every missing ordered distinct pair has at least k common neighbors, its span equals the complete graph matching span. The induction is over the actual finite set of missing ordered pairs.
- `saturation_ore` and `saturation_minDegree`: literal graph neighbor finsets yield universal sufficient conditions. For the latter, n+k ≤ 2d+2 is checked.
- `universal_ore_iff` and `universal_min_degree_iff`: for n≥2k≥2 the universal thresholds are exactly n+k−2 and floor((n+k−1)/2), respectively. They quantify over all finite vertex types in Type with exactly n elements, all symmetric loopless adjacency predicates and actual matching spans. These are end-to-end threshold equivalences, not just sufficient conditions.
- `saturation_multipartite_iff`: for any partition labels and 2k≤n, equality of the actual complete-multipartite and complete-graph spans holds iff every part has at least k vertices outside it.
- `saturation_multipartite_matching_iff`: under the same bound, saturation holds iff there exists an actual k-edge valid matching. This is the source matching-number formulation.

## Sharp obstruction

The proof uses a finite separator S of size k−1 with two nonempty opposite lobes. The graph `cutGraph` allows edges meeting S and within either lobe. The non-saturation proof is independent of a source necessity lemma. It uses the actual F-algebra homomorphism from multivariate matching polynomials to F[T], sending each separator variable to T and each lobe to the constant 0 or 1. Every k-matching of the cut graph has an edge avoiding S, and all such edges stay within one lobe, hence its polynomial is mapped to zero. The complete graph has an explicit matching comprising one cross-lobe edge and each separator vertex paired with a distinct unused non-separator vertex, available because n≥2k. Its polynomial has nonzero image. Thus the two actual submodules differ.

The typed example `CutV t A B = Fin t ⊕ (Fin A ⊕ Fin B)` realizes the sharp family with t=k−1, A=floor((n−t)/2), B=n−t−A. Its cardinalities, neighbor degrees, degree-sum at every nonedge, minimum degree and attaining vertex are all verified. This proves sharpness without a graph-connectivity theorem or any finite search.

The source duality from matching polynomials to Dunkl algebra, and the characteristic-zero Catalan-triangle Hilbert series corollary, remain prose, not formalized here. The core matching saturation classification and both universal thresholds are fully formalized. No claim is made to classify general graphs not covered by the stated conditions.

## Build

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. After normal pinned dependency/cache preparation, run:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks all dependency revisions, compiles the actual `Full.lean` into a fresh temporary build directory, and compiles an independent `Check.lean` importer. It compares exact 53 source and 53 importer axiom reports and rejects extra axioms, diagnostics and count mismatches. The first pinned standalone source run returned exit zero with all 53 reports and no warnings. Separate independent module/importer replay is performed before release.
