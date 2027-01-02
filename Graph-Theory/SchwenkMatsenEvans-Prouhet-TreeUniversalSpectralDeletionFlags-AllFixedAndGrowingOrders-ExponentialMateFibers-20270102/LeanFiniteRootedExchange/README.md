# Exact finite rooted exchange limb theorem and ordinary determinant deletion flags

This is the full finite exchange statement of the [universal tree spectral deletion flags manuscript](https://github.com/blakestone-x/math/blob/23bafb20961688f39731663e67e01f8f958cfde3/Graph-Theory/SchwenkMatsenEvans-Prouhet-TreeUniversalSpectralDeletionFlags-AllFixedAndGrowingOrders-ExponentialMateFibers-20270102/proof.md), Theorem 1's constructive limb and universal substitution part.

`finite_rooted_exchange_limb` proves for every k≥0 that the two explicit parity limbs (parameter M=k+1) are finite rooted trees, rooted-nonisomorphic, and of exact common order 1+2^k(1+33(k+1)). In every actual finite rooted tree context, their fillings stay rooted-nonisomorphic, have identical order, and have identical ordinary vertex-deletion degree-diagonal determinant histogram for every deletion order j≤k and every polynomial value. The joint boundary-profile histogram equality is established by sibling `LeanOrdinaryDeletionSets` and specialized to the determinant marginal here. The profile is computed on the actual survivor graph with degrees recomputed after the deletion.

The exceptional fraction and typical exponential mate-fiber asymptotic statements of the manuscript require the separately argued canonical avoidance and analytic enumeration estimates. They are not claimed by this Lean theorem. This is an exact finite literal graph result.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Reproduce with `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`, checking 456 dependency source reports, then 5 matching source/fresh import reports.
