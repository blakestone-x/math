# Exact exponential critical count for a grouped binary probability tensor

This companion formalizes the exponential critical-count mechanism from Sections 3–4 of [the manuscript](https://github.com/blakestone-x/math/blob/4889ad2f9fea7460914ccee6c6ee303c8d339d54/Algebraic-Statistics/BoegePetrovicSturmfels-Gesmundo-AffineIndependenceFitting-Conjecture20-Counterexamples-ExactExponentialCriticalCounts-20270101/paper.md), pinned to immutable Git blob `8030e5b80c51e9193ce5557a5f1368305e3ff632`, SHA-256 `28ca090a2ff4c7058565dcacaf716ef2eedadddd8717c4448a272357d9d5fc27`.

For an arbitrary finite index type ι of g triples of binary factors, and every real 1/2<τ<2/3, the actual probability data tensor is the product of block data. At one block the two equal-coordinate entries are (1+3τ)/8 and the six other entries are (1−τ)/8. The fitted tensor is the product of all 3g normalized binary factors, with signed real factors allowed. The exact theorem `BPS.exact_distinct_positive_tensor_count` asserts strictly positive data, data entry sum one, exactly 3^g distinct critical fitted tensors for the squared Euclidean-distance problem, and strict positivity of every one of those critical tensors. Criticality is the simultaneous vanishing of every actual affine-chart partial derivative. The chart is exhaustive and injective for normalized real binary factors; the tensor map is injective by literal marginal recovery.

This is not just a formalization of a scalar recurrence or a count of formal sign assignments disconnected from actual tensor fitting. It derives the group objective from the actual cellwise squared Euclidean distance and proves both directions of the stationary criterion. The theorem covers binary modes arranged in any finite number of triples, including an empty index set. It does not cover the manuscript's arbitrary nonbinary mode sizes, perturbation to an unrestricted open neighborhood of data, all-g Morse indices or global-minimum counts; those parts remain prose. The separate binary witness package checks actual minima and Hessian classification for g=1, τ=9/16.

## Mathematical scope by module

- `Core.lean`, `Binary.lean`: byte-identical dependencies from the earlier binary-witness formalization, included for a standalone reproducible build. Their declarations are not new companion results.
- `Groups.lean`: exact stationarity equations with local effective coefficients, their uniform absolute bounds, positivity at stationary points, equality of the three coordinates within every block and equal squared magnitudes of all active blocks.
- `Scalar.lean`: strict monotonicity of the scalar residual, intermediate value existence and uniqueness of its root u>1, with u<2, for every positive number of active blocks.
- `GroupClass.lean`: exact two-way classification in terms of active support, common q, and q²=2τ(H(q)/q³)^(k−1).
- `GroupedObjective.lean`: actual partial derivatives of the reduced product polynomial, by the coordinate-update function and HasDerivAt; simultaneous derivative vanishing iff the classified group stationarity equations hold.
- `Count.lean`: an actual equivalence between all stationary coordinate triples of the reduced objective and ι→Fin 3, using one sign code per block. Counts all and only the stationary points, via the uniqueness and existence of the scalar root for the chosen active count.
- `GroupedTensor.lean`: literal tensor data and fitted tensor on the finite cell space ι→(Bool×Bool×Bool), entrywise squared distance, exact product norm and cross term, affine relation between the actual tensor distance and reduced objective, equivalence of the actual partial derivative criteria, positivity, and recovery of block marginals proving injectivity of the tensor chart.
- `TensorCount.lean`: every signed normalized real grouped binary factor tuple has exactly one chart coordinate tuple. An equivalence between actual critical coordinate triples and the subtype of actual critical tensors proves the exact cardinality and positivity theorem.

## Reproduce

Lean 4.30.0-rc1 with Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2` and built dependencies:

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks all source hashes and Mathlib commit, compiles into fresh temporary output, and imports the resulting modules in a separate process to compare all theorem-axiom reports. No placeholders or nonstandard axioms.
