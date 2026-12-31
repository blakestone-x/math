# Exact weight reconstruction of finite-field linear sets

Source: [Beierle–Pepe exact weight reconstruction, source proof](https://github.com/blakestone-x/math/blob/1721f823d7dd84b0a4ca6a754186a959ea4a824d/Coding-Theory/BeierlePepe-LinearSets-ExactWeightReconstruction-FiniteFieldIndicatorProof-20261231/proof.md), immutable Git blob 1ff8b7fbd1c27fd761f6f43e5119d08fdff9c39d, SHA256 a3e79b25588844d15ac771a614d9e4e26e2c27d8904c3c71d350186e8c60fe03.

This independently developed formal proof replaces the Moore determinant with a normalized product of linear forms over nonzero vectors. Prior Pepe weight reconstruction is credited in the source.

## Exact Lean scope

- `Weights.same_slope_same_kernel_dim`: equal actual slope sets of two k-linear endomorphisms of K imply equal dimensions of all eigenspaces. `exact_slope_multiplicity` and `Weights.exact_weight_reconstruction` give exact slope multiplicities and interpolation directly from the slope set.
- `Weights.hyper_product_equal`: for any additive embeddings of finite groups of cardinality |K| into K^r, equality of actual hyperplane incidence implies equality of normalized product polynomials.
- `Weights.point_reconstruction_equal` and `Weights.hyper_reconstruction_equal`: exact weighted incidence by univariate root multiplicity, without a factorization theorem.
- `Weights.weight_reconstruction_subspaces`, `Weights.all_subspace_weights_equal`: for arbitrary r and actual k-linear subspaces A,B of K^r of dimension [K:k], identical hyperplane incidence implies equal dimensions of intersections with every K-linear subspace. The latter is the literal all-r source theorem and its all-subspaces strengthening.

- `Weights.maxrank_all_subspace_weights` and `Weights.maxrank_point_set_iff`: actual rank (r−1)[K:k] subspaces, equal projective point sets if and only if every K-subspace intersection has equal k-dimension. This formalizes the source maximum-rank trace-dual theorem via nondegenerate trace pairing and dimension transfer. No claims beyond the actual statements.

## Reproduction

Use Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built imports. Set MATHLIB_ROOT and LEAN_BIN, then run `./build.sh`. The build compiles the exact pinned Mathlib bilinear orthogonal-complement import into a temporary overlay if necessary, without modifying Mathlib. This builds every module in an empty temporary directory and separately imports the resulting modules, checks that all declaration axiom reports coincide, and restricts reports to propext, Classical.choice, Quot.sound.
