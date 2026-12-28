# Magnitude: finite Hilbert-space projection and weighted-grade half-cardinality inequality (Lean)

This is a standalone, kernel-checked formalization of the actual finite Euclidean projection estimates in §§2–3 of the companion manuscript:

`Roff-Yoshinaga-Gomi-Meckes-SmallScaleMagnitude-AllFiniteNegativeType-Exact-Sharp-HalfCardinality-Asymptotic-Weighted-HilbertGrade-IdentityProjection-Companion-20261229.md`.

## Mathematical scope

* `rankOne v` is the actual coordinate matrix with entries `v_i v_j`, represented in the Euclidean Hilbert–Schmidt space on the product index. `rankOne_inner` proves its Gram product is the square of the original vector inner product; `identityVector_inner` proves the identity pairing is the squared norm. Given unit vectors and weights satisfying the actual squared-Gram weighting equations, `rankOne_projection` proves that their sum equals the squared Hilbert–Schmidt norm of the actual orthogonal projection of the identity onto the rank-one span (an actual Mathlib submodule and starProjection). No invertibility assumption is needed when the equations have a solution. The proof constructs the weighted sum, checks its orthogonality on each spanning generator, and extends by span induction. `identityVector_norm_sq` and `finite_gram_card_bound` prove the finite Hilbert-space dimension upper bound. This is a general identity, not a novelty claim; Gomi–Meckes, Asao–Gomi, and Gomi–Tsuji earlier magnitude bounds and geometric interpretations are credited in the source paper.
* `projectorVector_norm_sq` proves the sum of actual rank-one matrix vectors indexed by an orthonormal family has squared Hilbert–Schmidt norm equal to its cardinality. This is the factor h_j in the source.
* For each total degree k and tensor word-coordinate type I, `rawLift k T` is the entire flattened tuple of bidegrees a=0,…,k, with entries T_w divided by sqrt(a! (k−a)!). This is the source tensor feature after identifying blocks with the common flattened tensor word coordinates. `weight_factorial`, `rawLift_eq_normalized`, and `rawLift_norm_sq` prove the exact binomial normalization and total norm squared (2^k/k!)||T||². `lift_norm_sq` is the corresponding isometry with normalized weights choose(k,a)/2^k; the proof uses the actual binomial sum. `block` inserts an actual vector only at bidegree a, and `inner_block_lift` computes its exact inner product with the whole feature. For every subspace W contained in either the normalized or raw lift range, `projection_bound` and `raw_projection_bound` prove the actual squared orthogonal projection bound choose(k,a)/2^k times the squared norm of the block vector. The proof uses Mathlib's orthogonal projection and Cauchy–Schwarz, not a postulated inequality.
* `center_succ_le`, `center_le_half` and `weighted_grade_half` prove that central binomial weights choose(2j,j)/4^j are at most one half for j>0 and equal one at j=0. `weighted_projection_sum` proves the actual finite projection sum bound with that coefficient. Finally, `finite_grade_half_cardinality` proves that the sum of actual grade projections is at most n/2 whenever h(0)=1, h(K)>0, M<K, the total grade dimension sum is n, and the vectors being projected have squared norm h(j). It does not require the specific choice M=floor(K/2), though that is the source application. All dimensions and degree indices are arbitrary finite ones.

The formalization does **not** establish the Schoenberg representation of all finite negative-type semimetrics, the full infinite direct-sum Gaussian feature expansion or its Hilbert–Schmidt convergence, the identification of the small-scale limit with the finite grade-projection sum, the polynomial evaluation filtration and strict grade growth, or the asymptotically sharp two-equilateral-block metric construction. Those are mathematical prose results of the source companion, not checked here. The source’s weaker universal dimension bound L≤n/2 is covered by the finite Hilbert-space implication above; it applies once the source’s grade model and limit identity are established. We do not assert standalone Lean verification of the whole metric limit theorem.

## Reproduction

Rename the archived files to `MagnitudeGrade.lean`, `Check.lean`, and `build.sh` in the same directory. Lean 4.30.0-rc1, commit `714601baf118066cbf3f282361339c6d06665b2a`, Mathlib `a090f46da78e9af11fee348cd7ee47bf8dd219d2` and all dependency pins are verified inside build.sh. The wrapper assumes an existing pinned dependency checkout and compatible precompiled package artifacts:

```sh
MAGNITUDEGRADE_DEPS=/path/to/pinned/project/.lake/packages \
LEAN_BIN=/path/to/lean-4.30.0-rc1/bin/lean bash build.sh
```

A fresh isolated author build directory `a fresh isolated build` compiled the proof into a new object and the separate importer exited zero. 26 theorem axiom reports in the module and the same 26 in the importer were all exactly `[propext, Classical.choice, Quot.sound]`; there were no warnings, errors, admitted proofs, or custom axioms. This is a local author replay against the pinned dependency cache, not a public CI result. Independent fresh root object/importer replay also passed, 52 standard-only axiom reports and no warnings/errors. [Root replay log](root-replay.log).

Frozen hashes (SHA-256):
* MagnitudeGrade.lean: 14072 bytes, `78af8288f4dd572cc9e2087cd982a3768316c193c5e5e3815d44e69b74bbf4ae`
* Check.lean: 2540 bytes, `4b8622e0aa4b72f8326cf973bd8489742ed071a5b5e819b81bdd234bf3626751`
* build.sh: 1644 bytes, `eddc376e1295f8d6c498ce42bd5025a7b8a0c7c5bebe2bca82843bc90b682e99`
