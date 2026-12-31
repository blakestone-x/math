# KMT long-discrepancy counterexample over F3 (Lean)

This module proves the explicit counterexample to the long-sum criterion as stated in Klurman–Mangerel–Teräväinen, *Mathematische Annalen* 389 (2024), 2959–3008, Theorem 1.8(a), Corollary 1.7(i), and Corollary 6.2(a). The full corrected classification and analytic extensions appear in the accompanying mathematical paper.

The actual polynomial type is Mathlib `Polynomial (ZMod 3)`. The character `chi` takes values 0,+1,−1 on 0,1,2 respectively. Its multiplicativity and nontriviality are checked, and `f p=chi p.trailingCoeff` is a completely multiplicative function on actual polynomials, sign-valued on each monic polynomial. It equals the constant-term character away from the irreducible conductor X and satisfies f(X)=1. The source's unmodified denominator in this example is X−1; `simple_denominator` proves all its root multiplicities at most one over any nontrivial commutative ring with decidable equality, in particular ℂ.

The degree-n monic polynomials are the literal subtype `MD n`. The module constructs an actual equivalence `ZMod 3 × MD n ≃ MD (n+1)`, by p=Xq+C(a), with inverse given by constant coefficient and divX. This builds actual finite types, proves the exact monic degree cardinal 3^n, and shows every triple extending a lower-degree polynomial contributes its previous sign: the zero constant branch retains the previous sign and the nonzero branches cancel. Therefore `degree_sum` proves the degree sum exactly 1 for every n and `cumulative_sum` proves N+1 for every N. `long_unbounded` and `actual_counterexample` conclude the literal unbounded example with every root simple. The interpretation as primitive conductor-X Dirichlet character follows from the nontrivial multiplicative character on the residue field F3 (conductor 1 would be trivial); no separate Lean Dirichlet-character API is required. The analytic corrected classification and the full submaximal-profile theorem are not claimed formalized in this module.

## Reproduction

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Use a built pinned Mathlib checkout.

```sh
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean ./build.sh
```

The clean build checks immutable hashes, compiles the module and a fresh independent import-only checker, compares all 21 source/import axiom reports, and rejects errors, warnings and nonstandard axioms.
