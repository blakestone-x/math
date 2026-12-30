# Verification record

## Scope of the verified result

- For fixed prime p and every finite p-group with central elementary abelian Φ, the worst generating-set diameter is bounded by O_p(d+n/log(2+n/d)).
- The exact uniform sublogarithmic-diameter criterion n/d → ∞ follows from this upper bound and the source's quotient-diameter necessity.
- At fixed feasible parameters d,n, the **maximum** worst-generating-set diameter has matching order Θ_p(d+n/log(2+n/d)). The earlier canonical **minimum** result is distinct.

No exact leading coefficient for general groups, prime-uniform constants, polynomial-time word construction, higher-class extension, specialist peer review, or historical priority is asserted.

## Analytical verification

The full upper proof passed three independent internal mathematical reconstructions. The matching parameterwise maximum lower construction separately passed two independent analytical reviews. They verified:

1. Arbitrary minimal generating sets, the quotient/power correction, and p=2 (without treating the square map as linear).
2. Sparse-coordinate phase law, pivot-support character counts, Hoeffding/Chernoff bounds uniformly over individual maps, Fourier inversion giving full target coverage, and rank-weighted alteration for exceptional maps.
3. Greedy marginal-rank monotonicity, exact reverse low-suffix elimination, residual span after transposition, central regrouping of words, and telescoping cost of consumed ranks.
4. Two-step dimension shrink, terminal residual correction, geometric density growth, one fixed M throughout recursion, and summation of all dictionary and rank charges.
5. The lower construction's free-product-block parameters, central kernel subspace lift with exact n, and additivity of the word metric for a union of generators of direct factors.

The proofs are analytical; the random dictionary argument establishes deterministic existence by positive probability. No numerical search, sampling experiment or finite test is used to infer the asymptotic theorem.

## Reproducible finite algebra diagnostic

Run:

```sh
python3 checker.py
```

Expected output:

```text
{'low_cells': 4517, 'peels': 1486, 'rank_consumed': 2444, 'pairs': 743, 'fixtures': 675, 'original_rank': 3058} exact rectangular greedy residual/transpose/charge PASS
166750 feasible lower-construction parameter checks PASS
```

The first line verifies 675 exact rectangular bilinear maps over fields of characteristic 2, 3 and 5, with small basis dimensions and deliberately small integer rank thresholds, using modular Gaussian elimination. Every step checks residual subspace membership, rank increments, high-prefix size, two-step dimension bounds, and exact synthesis and rank-charge telescoping. It uses direct pivot corrections rather than attempting to test asymptotic sparse Fourier estimates. The second line exhaustively checks integer dimension inequalities in the lower construction for feasible pairs with d ≤ 100 and n ≥ d. Both are corroborative tests only, not proofs of the general theorem.

The tested checker SHA-256 is `80877b1c27b85995e293bf0c33f02fef0b4a91edd4c50a56ed6fccf1339e4a01`. The manuscript compiled twice to six pages and was visually inspected; no unresolved references or overfull-box warnings remained.

## Source and overlap

Primary source: [E. Bayasgalan, arXiv:2612.47020v1](https://arxiv.org/html/2612.47020v1), especially Section 4 after Corollary 4.2. Earlier exact canonical free asymptotic and optimal-existence theorem and the preceding d^(3/2) uniform-density theorem are linked in the manuscript at immutable revision 93340ed8022c8d4731796aa71afecbf9dcc62dd8. The preceding sparse Fourier one-peel sufficiency above d(log d)^2 is subsumed by the full recursive argument, not released as a separate independent result. Classical concentration inequalities and finite Fourier inversion are standard tools, not claims of new discoveries.

The current index and source-specific canonical paths were reviewed, including revision b2dfec6ac258301c65f1093a78fef8ecaffa2fb0, and targeted searches of the preceding 90 days and older literature found no equivalent full uniform-threshold or parameterwise worst-case theorem. This is not an exhaustive historical priority claim.
