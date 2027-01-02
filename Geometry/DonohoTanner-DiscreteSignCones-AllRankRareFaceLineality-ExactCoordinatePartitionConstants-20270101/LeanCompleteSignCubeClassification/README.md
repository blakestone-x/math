# Exact cube-flat classification in Lean

This standalone package formalizes all assertions of Lemma 3 of [Every rare face dimension of a high-intensity discrete sign cone](https://github.com/blakestone-x/math/blob/b4e685a2360c0af859c4e59efe6a5a6c1f265804/Geometry/DonohoTanner-DiscreteSignCones-AllRankRareFaceLineality-ExactCoordinatePartitionConstants-20270101/paper.pdf), §2, equations (1), (10), and (11).

The actual final theorem is `SignCube.literal_cube_flat_classification`. For any finite coordinate type `ι` and actual real linear subspace `F : Submodule ℝ (ι → ℝ)`, define the literal signed cube intersection as

```lean
def geometricCubePoints (F : Submodule ℝ (ι → ℝ)) :=
  {z : ι → ℝ // z ∈ F ∧ ∀ i, z i = 1 ∨ z i = -1}
```

Writing `k = Module.finrank ℝ F` and `C = Nat.card (geometricCubePoints F)`, the theorem proves:

* `C ≤ 2^k`.
* `C = 2^k` if and only if `SignedPartition F`: there is a surjection from the coordinate index type onto `Fin k`, a sign per coordinate, and membership in F is exactly the existence of one real parameter per block with those signed coordinate values.
* Every other subspace satisfies `4*C ≤ 3*2^k`.
* If equality holds in the first bound, the actual real linear span of the literal cube intersection is F.

The pivot-coordinate isomorphism is proved, not assumed. Coordinate functionals span the dual of F because they separate points; a linearly independent subset of them has exactly k members and gives a linear isomorphism onto `Fin k → ℝ`. If any remaining row is not a signed coordinate, either the sign constraint has no solutions or two coefficients are nonzero. Each fibre obtained by holding the other signs fixed injects into four sign pairs and cannot hit every pair, by a mixed quadratic identity, so has at most three elements. Summing cardinalities over all fibres proves the exact gap. An equivalence between Boolean sign vectors and the literal real cube points transfers the results to the actual geometric definition.

No stochastic rare-face asymptotic, chamber-count enumeration, or conditional lineality distribution is claimed formalized here.

Lean 4.30.0-rc1; Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Use a checkout at that revision with its build cache, then:

```bash
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh
```

The script checks the source manifest, compiles the standalone module in a fresh temporary output directory, and repeats all 26 axiom reports from a separate fresh import. Reports must match exactly, and only the usual Lean axioms `propext`, `Classical.choice`, `Quot.sound` are allowed.
