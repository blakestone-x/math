# Zeiner: concrete Euclidean lattice counterexample to the multiplicativity converse

Parent source: blakestone-x/math immutable commit
`a4be8875387d6228d617c38b32ae862be0da3745`,
`Geometry/Zeiner-MultiplicativeCoincidenceSiteCounts-NonmultiplicativeIsometries-HypergraphCriteria-20261231/freeze.md`.
Git blob `eda21c2781bcf3eed2ce25d4a0e35db924d0b587`,
SHA-256 `235a54a93ad14d530383f84c91f889ddd2cfcdb8a72f8ac69ec71725eb5a2a4f`.
The identical parent manuscript is included.

This package proves the actual concrete four-dimensional Euclidean
counterexample, including the finite-index definition of coincidence
isometry, the complete enumeration of these real matrix isometries,
and the counts of distinct actual additive-subgroup intersections.

* `L` is literally the integer additive subgroup in Z^4 with
  x0=x1=x2 modulo 3 and x0=x1=x3 modulo 5. It contains every vector
  divisible by 15. `CSL_actual_intersection` proves the literal
  intersection with each signed image. `CSL_membership` checks the
  exact active-prime criterion. The residue map to ZMod3×ZMod5 is
  surjective by an explicit CRT construction using constant vectors.
  `actual_index` derives the exact relative index from subgroup
  comap/product index theorems; the cardinal test involves no surrogate
  index definitions. `CSL_eq_iff_activity` distinguishes actual
  intersections exactly.
* `gram_exact` proves every rational matrix preserving a rationally
  independent diagonal real Gram matrix is a diagonal sign matrix.
  `explicitGram_independent` proves the explicit positive Gram
  coefficients (1,α,α²,α³), where α=√√2, are linearly independent over
  Q. This uses an elementary sqrt2 irrationality and rational norm
  argument, not an assumed field extension.
* `LR` is the actual embedded integer subgroup of R^4; `realCSL`
  is its literal intersection with a real matrix image.
  `one_sided_rational_right_inverse` derives a rational right
  inverse solely from positive relative index in LR, using multiples
  of 15 coordinate vectors and the standard subgroup-index annihilator
  lemma. `one_sided_gram_exact` then uses the Gram identity to prove
  the inverse is a sign matrix, recovering the matrix itself. No
  unproved finite-index-on-the-other-side hypothesis is needed.
* `Gamma` is LR mapped by the actual diagonal matrix D with entries
  sqrt(1),sqrt(α),sqrt(α²),sqrt(α³); D is injective and invertible,
  DᵀD is the exact Gram matrix. `gamma_intersection_map` and
  `gamma_index_transfer` prove that intersections and relative indices
  transfer under this change of coordinates.
  `euclidean_coincidence_exact` proves the source's actual Euclidean
  coincidence-isometry characterization: the real matrices R with
  RᵀR=1 and positive index [Γ:Γ∩RΓ] are exactly the sixteen sign
  matrices. `Gamma_contains_scaled15` and
  `Gamma_subset_scaled_integer` prove the full-rank lattice sandwich
  between two explicitly scaled integer groups.
* `gammaIsometries_exact` and `gammaSites_exact` enumerate the
  literal real matrix and real additive-subgroup sets for each positive
  index; `gammaSites_card` transfers their distinct intersection
  count exactly. `actualF` and `actualFIso` are their cardinalities,
  the latter divided by the actual cardinality of the index-one point
  group. `Euclidean_counterexample` proves f is multiplicative for
  every coprime pair, with f(3)=f(5)=f(15)=1 while f_iso(3)=f_iso(5)=1
  and f_iso(15)=5. Other positive indices have zero counts.
* The optional `Family` module proves the arbitrary shared/exclusive
  normalized sign pattern combinatorics: every support is realizable,
  each proper support has exactly one normalized assignment, and the
  full support count is 1+(2^r−1)2^t for r free shared bits and t
  exclusive signs (the source has r+1 shared coordinates before fixing
  one sign). It does not claim the full general hypergraph lattice
  index theorem, abstract rank criteria or orientation-only variant
  are formalized.

The concrete Euclidean counterexample itself is fully checked; the
topological word "lattice" follows from the displayed integer lattice
sandwich (discreteness/covolume not independently defined in Lean).
Classical subgroup-index and standard irrationality lemmas are used.

Build using Lean 4.30.0-rc1 and Mathlib
a090f46da78e9af11fee348cd7ee47bf8dd219d2,
with built dependencies:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks pinned source hashes, compiles all eleven modules in
an empty temporary directory and fresh-imports the resulting modules to
reproduce 90 theorem-axiom reports with only standard Lean axioms.
