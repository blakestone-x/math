# 2737: conditional scope, inputs and exact checks

Checked 2026-12-14. The [problem](https://www.erdosproblems.com/132) asks for two rare distances without a supported-circle hypothesis. This note gives a terminal implication under explicit starting thresholds, with **no dependence on any proposed seed lemma**. The supported fraction is always formed before any trimming. In particular the cutoffs .68, .70 and .72 belong to the rows on their right. No priority, unrestricted resolution, or formal-verification claim is made here.

## Inputs and method

- K. Vesztergombi, [*On large distances in planar sets*](https://doi.org/10.1016/0012-365X(87)90027-6), Discrete Mathematics 67 (1987), 191–198. We use the upper bound of three halves times the site count on the number of pairs at the second largest distance. See also [Clemen–Dumitrescu–Liu §2.2, p. 5](https://arxiv.org/pdf/2505.04283v5#page=5).
- [2483](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md) (theorem SHA-256 `1ddc981051b8614adb231719d7aff2af8d8af3b57ff2d4545b42ec957ace14fd`): the common-center assertion, with the number of different positive lengths of the full set. This is not applied solely on the trimmed pool.
- [2690](https://github.com/blakestone-x/math/blob/bc48af137f4dd53a3a5c35feadc1f82ce986c8f3/Erdos-132-convex-lattice/sparse-regular-polygon-2690/theorem.md) (theorem SHA-256 `d09c4169455f04d3596f0a7dd89103d5a88a0e1b98f2b40ba8cbc9f883cc4944`): the arbitrary-order bound, including equality at $u^2=352n$, used to cap any one torsion coset on a single circle with all other sites unconstrained.
- [2255](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) (theorem SHA-256 `bc4baf428d5705f45a1ec4b6d8b673f678ad67ee1925b51f0c49f3bd080bc191`): §2, diameter fan and crossing facts.
- [2710](https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md) (theorem SHA-256 `9f58dd9f854eedd8856a08178756fca9e91073408cd1a17bd0e7e298fa9b257b`): §§1, 3, 5, the separate-class monotone comparison, successive matches and profile overlap. See also [1995 §§1–2](https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/all-cyclic-frames-two-rare-cutoff-1995/theorem.md) on the use of two separately convex classes.
- [2727](https://github.com/blakestone-x/math/blob/23551a1d25951bd7847e44215a9f0f5da6d573d2/Erdos-132-convex-lattice/supported-circle-terminal-2727/theorem.md) (theorem SHA-256 `90c4af1dfc9dfedc7972b426245b942fa5b58b91b35380e6ffe7340bcca2623c`): the $10^7$ conditional terminal, especially §§1, 4–6 on fan refunds, exchanged radii, and additive energy in the ordered quotient. We rederive the estimates with changed constants. In particular the old numerical cutoff is not applied at a smaller size.

The mixed order uses **both** extreme unit witnesses and is not a claim of convexity of the combined classes. The two lists are used on both sides only for equal pin radii. For unequal radii the second side is separated to avoid coincident degenerate profile segments. The weighted growth uses an additive pin mass, not a fixed multiplier at an unknown first-shell size. The last estimate removes equal tags from the cross terms before the tangent bounds.

## Reproduction

With Python 3.10 or later, standard library and assertions enabled, run in this directory:

```
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

The rational checks include all 260 Bernstein coefficients on 52 intervals, the lag inequalities, six-shell margin, and the 14 simplex vertices. In addition the script checks the tent identities for small lags, all single/twin cyclic block arrangements at sizes 3 through 14 at specified half-step tests, and direct Euclidean and scaled-grid comparisons. The three-twin control uses coordinates in the metric $x^2+3y^2$, with an equilateral triangle and its concentric half-scale copy. Its second length occurs on exactly as many pairs as sites. These diagnostics do not replace the proofs of the cyclic order, gap sum or geometric bounds.
