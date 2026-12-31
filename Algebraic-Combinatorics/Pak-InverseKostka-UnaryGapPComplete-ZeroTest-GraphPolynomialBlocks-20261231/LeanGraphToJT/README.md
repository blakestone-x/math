# Lean 4: Graph polynomial coefficients as Jacobi–Trudi coefficients

This package formalizes the central graph-to-partition construction (Theorem 3) of the [Pak inverse Kostka paper](https://github.com/blakestone-x/math/blob/f9b4ce52850bcdb924a3dcf20a99b48e1fc29163/Algebraic-Combinatorics/Pak-InverseKostka-UnaryGapPComplete-ZeroTest-GraphPolynomialBlocks-20261231/paper.md). Exact parent: 20,890 UTF-8 bytes, Git blob `e6091e0c8ee48d416e521fef56fc4bbe6b50280d`, SHA256 `1131155a02165a6ac945c6de21b1a54e5dbeac06e931f02a2ced781027e23df6`.

## Main theorem

`Pak.Construct.actual_graph_to_partition_coefficient` in `Pak/Size.lean` gives the following literal finite mathematical statement. For every ordered edge list with endpoints (1\le u_j<v_j\le M), and every nonnegative exponent vector of total degree (E), the explicit construction gives:

- a strictly positive, weakly decreasing vector of integers lambda and a weakly decreasing list of strictly positive integers mu;
- equal part counts (n=1+E(4M+1)) and equal total sizes, at most (n(n^2+5n+2M+1));
- a sign in ({-1,1}) for which the coefficient of the monomial indexed by mu in the actual determinant with entries (h_{\lambda_i-i+j}) equals that sign times the coefficient of (x^\alpha) in the literal graph polynomial.

All matrix entries have strictly positive indices; all (h_i) are independent formal variables in `MvPolynomial ℤ ℤ`. The formal version pads the source's final column to (n=1+E(4M+1)) instead of the last active column, filling the extra positions with forced dummy rows. This harmless padding also covers the empty edge list. Gap positions are enumerated by a finite equivalence; sorting those positions is not required.

The forcing lemma uses the actual determinant's permutation exponents, not an abstract hypothesis that blocks do not interact. It then proves that the coefficient is unchanged on replacing the determinant by its diagonal dummy entries and the true two-by-two block matrix. The monomial substitution sends each vertex variable to the product of its two disjoint homogeneous-function indices, and is proved coefficient-preserving by an injective exponent map. The final sign arises from the exact column permutation between the ordered row enumeration and actual column enumeration.

## Files

- `Layout`: exact separated positions, offset differences, block indices and size identity.
- `Coefficient`: determinant coefficient expansion, count positivity and exact masking.
- `Forcing`: dummy-row forcing and active-block forcing for every contributing permutation.
- `Block`: actual masked determinant factorization.
- `Substitution`: exact graph polynomial coefficient, via the injective exponent map.
- `Construct`: actual complete column layout and gap enumeration, no supplied layout hypothesis.
- `Partitions`: positive partition lambda, antitone order, literal Jacobi–Trudi matrix and permutation sign.
- `Final`: sorted positive partition mu, equal length and weight, coefficient equivalence.
- `Size`: explicit cubic box bound and full mathematical graph-to-partition coefficient theorem.

The classical Jacobi–Trudi identity and complete-homogeneous basis interpretation as an inverse Kostka coefficient, signed permanent reduction, computational complexity and polynomial-time algorithm implementation are not formalized in this package. The exact finite determinant identity and polynomial unary box bound are formalized. No claim is made here of a kernel-checked complexity-theoretic theorem.

## Reproduction

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Use a built checkout of these dependencies:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script verifies source SHA256 hashes and compiles every source module into a new temporary directory. It then checks all 101 named declarations again through fresh imports, compares the axiom reports exactly and rejects nonstandard axioms or errors/warnings. No placeholders, native computation axioms or additional axioms are used.
