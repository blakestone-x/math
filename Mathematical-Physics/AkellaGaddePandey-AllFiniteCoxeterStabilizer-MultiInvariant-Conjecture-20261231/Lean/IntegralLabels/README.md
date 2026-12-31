# Finite Coxeter stabilizer multi-invariants: integral labels and exact local inverse factors

This formalization accompanies Blake Stone's manuscript on the Akella–Gadde–Pandey finite-Coxeter stabilizer multi-invariant conjecture (arXiv:2601.16258, §V.B–C). The byte-identical revised manuscript is included as `source.tex` (Git blob `4c5dd04b928e2879661f6044a8b04f16f623c8a8`; SHA-256 `c0a27543ed6efb17dc72da0978db4732ba0689cfa7823c3b2ef011b813ade4d4`). This is the revised, arbitrary mixed/composite local dimension argument, not the earlier prime-dimensional Weyl phase proof.

## Mathematical coverage

* `CoxeterLabels.Data.compatibility_iff`, `compatibleEquiv`, and `compatible_card` give the actual bijection between edge-compatible label assignments on the finite Cayley graph and independent choices of supported coefficients for each descent coset. Labels belong to any finite additive commutative group L, with party projections arbitrary additive homomorphisms. The count is the exact product of the cardinalities of the support subgroups. The expansion is a sum over actual coset membership, proved injective by descending length; finiteness supplies surjectivity. No field, vector-space dimension, or division by the group order is assumed.
* `max_rep_equiv`, `descent_index`, and `product_by_indices` identify the number of w with T contained in D(w) with the actual quotient cardinal [W:W_T], and prove the multiplicative reindexing under the usual factorization f(D)=product_{T⊆D}k(T). This is the reindexing in the manuscript, not a numerical example.
* `opposite_iff_signed`, `oppositeEquiv`, and `opposite_card` handle opposite labels across each original edge before the parity transform. The transformation is an involutive bijection; its count is the same exact product.
* `realize_with_edge_inverses` formalizes the new ordered-local-factor phase argument: arbitrary finite additive abelian stabilizer group L; arbitrary (not necessarily commutative) groups U_i of local operators; tensor homomorphism from the product of U_i to a global group M; stabilizer homomorphism from Multiplicative L to M. Assuming every supported stabilizer has a local factorization with identity outside its support, every opposite-compatible assignment admits a choice of actual local representatives that realizes its individual global stabilizers and satisfies `reps x i * reps (x*s_i) i = 1` on every colored edge. This uses one fixed ordering of local coefficient factors and inverts the entire product at odd vertices. It does not assume commutativity of local factors, prime dimensions, or absence of scalar phases.
* `compatible_signed_phase` additionally verifies the earlier additive-character cancellation in arbitrary characteristic under joint faithfulness of the projections. It pairs actual coset elements under a parity-switching fixed-point-free involution, without dividing by two.

## Classical input and exact limits

The abstract `Data` specifies a finite group, labeled generators of order two, length changing by ±1 at each edge, actual parabolic subgroups containing their designated generators, and the strict maximum property of the descent coset. `MaxRepresentatives` additionally states the classical parabolic maximal-representative theorem for all cosets. These are the precise classical Coxeter input from the parent manuscript (Björner–Brenti §2.4, longest-element facts), **not themselves formalized from the Coxeter presentation here**. All new assignment, counting, parity, and noncommuting local-factor arguments are proved from these hypotheses, without new axioms. No claim is made here of formalizing the Hilbert-space tensor contraction, stabilizer projector/Pauli trace facts, the reflection mirror-cut positivity argument, reduced purities, or the whole physics theorem.

## Reproduction

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks exact source hashes, builds all four modules into a clean temporary directory, reimports the resulting objects, and compares all 36 theorem axiom reports byte-for-byte. Only standard axioms propext, Classical.choice, Quot.sound are permitted. No custom axioms, admissions, native_decide, or precompiled local object files are used.
