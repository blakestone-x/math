# Lean 4: arbitrary integer permanents as ordinary-partition Jacobi–Trudi coefficients

This package formalizes the exact finite coefficient reduction underlying both inverse Kostka complexity conjectures in the [Pak inverse Kostka paper](https://github.com/blakestone-x/math/blob/f9b4ce52850bcdb924a3dcf20a99b48e1fc29163/Algebraic-Combinatorics/Pak-InverseKostka-UnaryGapPComplete-ZeroTest-GraphPolynomialBlocks-20261231/paper.md). Exact parent 20,890 bytes; Git blob `e6091e0c8ee48d416e521fef56fc4bbe6b50280d`; SHA256 `1131155a02165a6ac945c6de21b1a54e5dbeac06e931f02a2ced781027e23df6`.

## Main theorem

`PakInt.full_integer_coefficient_reduction` in `PakInt/Bound.lean` proves the actual finite mathematical coefficient identity for every finite square matrix A over the integers:

* Ordinary positive weakly decreasing partitions lambda and mu have equal length n and equal total size.
* The coefficient indexed by the multiset of mu in the literal Jacobi–Trudi determinant `det(h_(lambda_i-i+j))` equals the ordinary integer permanent of A up to a sign in {−1,+1}.
* Let B be the original matrix dimension plus twice the sum of the binary logarithms of the absolute values of its entries (with log₂(0)=0 in the natural-number definition). Define
  `V(B)=B²+2B`, `W(B)=2+2B²(4V(B)+1)`, and `S(B)=W(B)(W(B)²+5W(B)+2V(B)+1)`.
  Then the partition length is at most W(B) and its unary number of boxes is at most S(B). This is an explicit polynomial bound in the binary input size.

The theorem covers zero rows and empty matrices. It is an actual determinant coefficient in independent formal homogeneous-function variables, not an abstract signed count or numerical example.

## Alternate integer-entry gadget

The paper uses a private acyclic path network with the required number of paths. The formalized integer-entry reduction instead uses an exact, simpler equivalent one-vertex operation. Replacing matrix entry A_ij=r+st by r, adding one new diagonal-one vertex, and the two entries i→new with weight s and new→j with weight t, leaves the permanent unchanged. The proof uses the exact equivalence of permutations of an Option type with a choice of the new vertex's image and a permutation of the old type. Unused vertices are fixed with weight one; used vertices create precisely the inserted two-step passage.

For an integer w of magnitude at least two, choose its signed least-significant digit r and signed truncated half a so w=r+2a. Insert a vertex with s=2,t=a, then split the entry 2 by the same operation with r=s=t=1. This adds exactly two vertices, preserves the integer permanent exactly, and decreases the sum of natural binary logarithms by exactly one. Well-founded induction therefore reaches a signed-unit matrix with dimension at most B, with **no factor or sign loss**. The alternative does not formalize the paper's particular DAG; it establishes the same exact integer-to-signed-unit reduction with an explicit logarithmic size bound.

## Signed-unit graph and ordinary partitions

`PakPerm.exact_signed_unit_graph` constructs the genuine simple loopless graph: negative entries become direct edges, positive entries become their own two-edge paths. Local monomial expansions prove that the internal targets force the correct path term, and row/column targets force a unique perfect permutation matching. Target degree equals the edge count. The coefficient equals the signed-unit permanent exactly.

The actual graph-to-partition construction then forces every dummy row to its own column, matches active columns only within their prescribed two-by-two blocks, and factors the masked determinant. Vertex exponents are encoded by two disjoint homogeneous-variable indices. Partitions are literal sorted positive parts of equal weight. A column permutation contributes the final sign. The formalized width pads the paper's last column to `1+E(4M+1)` with additional forced dummy rows; it includes the empty edge list.

## Files and verification scope

- `Pak/`: nine byte-identical graph-to-partition modules from the previous packet, 101 declarations.
- `PakPerm/`: seven byte-identical signed-unit modules from the integrated intermediate freeze, 90 declarations.
- `PakInt/Insert`: exact one-vertex insertion permanent identity with all permutation cases.
- `PakInt/Binary`: signed binary decomposition, exact decrease of the total logarithmic potential, and two-vertex split.
- `PakInt/Universal`: well-founded reduction to signed-unit matrices and composition to determinant coefficients.
- `PakInt/Bound`: explicit graph and partition-size polynomial bound and the full final theorem.

The classical Jacobi–Trudi identification as inverse Kostka coefficients, formal algorithms with bit-complexity/time models, and the external counting-complexity class consequences are not formalized here. The literal finite coefficient identity and output-size polynomial for arbitrary integer matrices are proved in Lean. The prior classical hardness theorem is used in the prose paper only. No manuscript is duplicated in the package.

## Build

Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script validates source SHA256 hashes, compiles every one of the 20 modules into a fresh temporary directory, and replays all 243 named declaration axiom reports from fresh imports. Exact matches and standard axioms only are required; warnings, errors, placeholders and native computation axioms are rejected.
