# Exact affine circuit decompositions, formally proved

This standalone Lean 4 / Mathlib module proves the complete **affine** half of the finite projective/affine fixed-circuit classification. For every finite field K and every pair of natural numbers n,k with 3≤k≤n+2, the whole affine geometry AG(n,K) admits a partition into k-point minimal affine-dependent sets **if and only if k divides |K|^n**.

The main checked theorem is

```lean
theorem AffineCircuit.affine_exact_divisibility
    (K : Type*) [Field K] [Fintype K]
    (n k : ℕ) (hmin : 3 ≤ k) (hmax : k ≤ n+2) :
    AffineCircuit.hasAffinePartition K n k ↔
      k ∣ (Fintype.card K)^n
```

The actual partition is an equivalence `Fin m × Fin k ≃ (Fin n → K)`; thus every point appears in exactly one tile, and every tile has exactly k distinct points. Every tile is a circuit in the exact sense that a nonzero affine dependence exists, and any dependence with even one zero coordinate is identically zero. The additional theorem `circuit_minimal_dependence` connects this definition to Mathlib's existing affine independence and the usual minimal-dependence criterion for all proper finite subsets.

The proof does not assume any finite-geometry construction: it derives the admissible prime powers from finite-field cardinality, proves the sum of all quotient vectors is zero, selects a reserved nonzero label outside the standard coordinate labels, constructs the triangular independent representatives and their negative sum, establishes an actual additive quotient transversal, produces an equivalence giving the disjoint translated tiles, and embeds/reindexes these circuits into an arbitrary larger affine dimension. Necessity is cardinality of the partition.

The more general theorem `affine_all_sizes` treats any field extension of a finite field R, with k=|R|^(s+1). The specialization to the characteristic prime field yields the exact criterion above. Neither this Lean module nor its proof claims the **projective** half, which uses separate Fourier/Jacobi arguments and finite certificates in the parent repository.

## Independent replay

The source checks each named theorem and definition with `#print axioms`, while `CheckAffineCircuit.lean` imports a separately compiled module and repeats them. The pinned Mathlib revision is a090f46da78e9af11fee348cd7ee47bf8dd219d2 and Lean is 4.30.0-rc1. The build script checks both source and fresh-import reports, standard axioms only, and exact source digests.

```bash
MATHLIB_ROOT=/path/to/pinned/built/mathlib LEAN_BIN=/path/to/lean bash build.sh
```
