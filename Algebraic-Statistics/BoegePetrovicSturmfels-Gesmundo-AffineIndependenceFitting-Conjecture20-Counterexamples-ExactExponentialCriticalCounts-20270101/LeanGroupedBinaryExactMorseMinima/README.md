# Exact Morse index and minimum classification for grouped binary affine independence fitting

This companion formalizes Section 5 of [the source manuscript](https://github.com/blakestone-x/math/blob/4889ad2f9fea7460914ccee6c6ee303c8d339d54/Algebraic-Statistics/BoegePetrovicSturmfels-Gesmundo-AffineIndependenceFitting-Conjecture20-Counterexamples-ExactExponentialCriticalCounts-20270101/paper.md), immutable commit `4889ad2f9fea7460914ccee6c6ee303c8d339d54`, Git blob `8030e5b80c51e9193ce5557a5f1368305e3ff632`, SHA-256 `28ca090a2ff4c7058565dcacaf716ef2eedadddd8717c4448a272357d9d5fc27`. Its finite grouped model is the actual binary tensor construction formalized by the earlier exact exponential critical-count package (nine dependency modules, 77 theorem reports, copied byte-identically for standalone rebuild; these are not new results).

## Actual Hessian and Morse index

For arbitrary finite group index type ι with g elements, every 1/2<τ<2/3, and every critical grouped binary probability fit, the earlier theorem says all three normalized-coordinate variables in each triple are equal. Denote the common coordinates by s. A triple is inactive iff its common coordinate is zero.

The new proof computes the exact second derivative along every real affine-coordinate line, not an unevaluated Hessian proxy. It derives the actual direction polynomial from the reduced product norm and data term, and uses Lean's calculus theorem for polynomial evaluation to identify its second derivative with twice the quadratic coefficient. The generic product-coefficient identity is derived by induction on the finite index set. The local first-order coefficients of the norm and data polynomial are related by α=A/(2B), as a consequence of the exact stationary relation.

The invertible linear direction coordinate transform (u,v,w)=(a−b,a+b−2c,a+b+c) separates the quadratic form. Every transverse coefficient is positive. The longitudinal coefficient is negative precisely on inactive triples and positive on active triples. The remaining coupled term is a positive multiple of a square supported only on active triples. The resulting decomposition proves positive definiteness on the complement of the inactive longitudinal subspace, strict negative definiteness on the inactive longitudinal subspace, and orthogonality of these pieces.

- `BPS.exact_original_Morse_index` gives the exact attainable maximum dimension of a negative-definite subspace of the reduced-objective Hessian in the original affine chart. The upper bound is proved via injectivity of projection on the inactive longitudinal coordinates, the lower bound by an explicit subspace embedding. Thus the index equals the cardinality of the inactive triples, namely g−k for k active triples.
- `BPS.nondegenerate_original_Hessian` proves that the radical of the polar form is zero.
- `BPS.tensorDirectionalQ_scaling` transfers this exact second derivative to the actual cellwise squared-distance objective (positive scalar factor 8^(-g)).
- `BPS.exact_tensor_Morse_index` and `BPS.nondegenerate_tensor_Hessian` prove the same exact index and nondegeneracy for the actual tensor objective.

The original-coordinate linear transform, not only a nonlinear reparameterization, is explicitly proved invertible and linear; the dimension bounds are transported through that linear equivalence.

## Exact minima

The compact-sublevel argument and direct one-triple activation descent are formalized for the reduced objective, which differs from actual squared distance by a positive scalar and data-dependent constant:

- `BPS.group_global_min_exists`: the actual tensor norm bound yields a compact sublevel containing all competitors of the origin; the continuous objective attains its minimum.
- `BPS.local_min_is_group_critical` and `BPS.no_local_min_with_inactive`: every local minimum is stationary and no stationary point with any inactive triple is a local minimum. The latter uses a polynomial decrease on a sufficiently small equal-coordinate perturbation of that triple.
- `BPS.exact_all_group_global_minima`, `BPS.exact_all_group_local_minima`: exactly the all-active stationary tuples are global and local minima, with identical optimal value.
- `BPS.exact_local_minimum_count`: an explicit equivalence of minima with functions ι→Bool, giving exactly 2^g minima. `BPS.strict_minimum_in_sign_sector` proves strict inequality against every other tuple with the same sign code, hence each minimum is locally strict.

The count of minima is transferred to the actual cellwise squared-distance objective by `TensorMinCount.lean`, which verifies equivalence of local and global minima and exact `BPS.actual_tensor_minimum_count` (2^g). The companion theorem `BPS.actual_distinct_minimum_tensor_count` counts precisely 2^g distinct actual fitted minimum tensors using the marginal-based chart injectivity.
 This formalizes the special grouped binary construction only, not arbitrary nonbinary mode sizes or persistence on unrestricted open data neighborhoods, nor all possible critical counts outside this family.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2` with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
All sources, including the earlier exact dependency modules, are hashed. The script builds into fresh temporary output and independently imports every module to compare theorem-axiom reports.
