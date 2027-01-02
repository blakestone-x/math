# Fractional spherical cap-covering dichotomy and the positive-measure obstruction

**Status:** complete mathematical proof, two independent internal checks passed; external review and priority remain provisional.

Bezdek's original question asks whether finitely many convex pieces covering a spherical cap of radius a have inradius sum at least a. It remains open in dimensions d≥4 for a strictly smaller cap than a hemisphere.

This companion result resolves the **fractional** version and reveals why an entire class of proof methods cannot establish the original conjecture.

## Main result

A weighted family of convex cap pieces is a fractional cover if every point is covered with total weight at least one. Its cost is the sum of the weighted spherical inradii.

- Dimensions **2 and 3**, and the **hemisphere in every dimension**: the fractional infimum equals a, as a consequence of prior individual-measure theorems (credited).
- Every dimension **d≥4** and every **0<a<π/2**: there is a finite fractional cover of cost **strictly smaller than a**. The pieces are angular wedges (cap intersections with two great hemispheres), with one common angular half-width.

The latter weights can be rounded upward to rational weights while preserving strict slack. Repeating pieces then gives some m-fold cover with total inradius less than m·a.

**Consequently no finite positive Borel measure μ on such a cap can simultaneously satisfy μ(cap)=a and μ(K)≤r(K) for every convex clipped piece K.** This obstruction applies to every positive additive individual weighting, not just a specific volume/rim or centroid formula.

## Additional result

For d≥4 with tan²(a) ≤ (d−3)/2, the fractional **angular half-width** optimum for wedge covers is exactly tan(a)/(2c_d), where c_d=Γ(d/2)/(√π Γ((d−1)/2)). This charges angular half-width rather than actual clipped inradius. Its normalized small-cap limit recovers the classical Euclidean fractional plank constant.

## Main mechanism

For a uniformly random tangent direction, the angular projection of the cap rim has density

    g(t) = c_d sec²(t)/tan(a) · [1−tan²(t)/tan²(a)]^((d−3)/2).

In dimensions d≥4 it vanishes at both endpoints ±a. Choose b<a so close to a that P(|Z|≤b)>b/a. Averaging wedge orientations and centers over a short enlarged interval covers every point with normalized weight at least one, with cost approaching b/P(|Z|≤b)<a. A deterministic compact-cell enlargement converts this into a finite cover. The manuscript also gives an independent endpoint moment construction.

## Files

- paper.tex: complete proof.
- paper.pdf: compiled manuscript.
- VERIFICATION.md: independent reviews, sources, nonduplication check.

## Sources

- [Goel, expanded spherical cap covering paper, Hexagon 2612.00531v3](https://hexagonmath.org/2612.00531v3): prior S²/S³ and hemisphere results, specific higher-dimensional projection defect.
- [Bezdek–Schneider, Covering large balls with convex sets in spherical space](https://arxiv.org/abs/1110.4316): prior spherical volume–inradius inequality.
- [Akopyan–Karasev–Petrov, Bang's problem and symplectic invariants](https://intlpress.com/site/pub/files/_fulltext/journals/jsg/2019/0017/0006/JSG-2019-0017-0006-a001.pdf), §8.1/Theorem 8.1: prior sharp Euclidean fractional plank theorem and rim-density method.
- [Aharoni–Holzman–Krivelevich–Meshulam, Fractional planks](https://doi.org/10.1007/s00454-001-0088-x): prior fractional plank framework.

The original one-fold integral Bezdek–Akopyan–Karasev conjecture is **not** resolved by this result. The exact high-dimensional fractional convex-body value is not claimed.

