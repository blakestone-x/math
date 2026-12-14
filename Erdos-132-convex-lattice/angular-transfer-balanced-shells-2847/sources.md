# 2847: scope, comparison and reproduction

Checked 2026-12-14. This packet contains a multiplicity-sensitive angular theorem and its many-circle application. It does not claim priority, the correct optimal constant, formal verification, external peer review, or a solution of the unrestricted [Erdős–Pach problem](https://www.erdosproblems.com/132).

## Relation to previous methods

* Dwij Mehta's [proof outline, steps 3–4](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md) uses ordered differences on strictly convex or concave curves and an argument against heavy circles. Cinna Davis's [power bound, §1, equation (1), December 11, 2026](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) compares angles for different unordered radius tags via the cosine equation, curvature and translated-curve incidences. Those methods are prior context, not theorems assumed here.
* [2698, §1](https://github.com/blakestone-x/math/blob/d8876069316b8f871fffc3e97c01d679e8a7828f/Erdos-132-convex-lattice/concentric-circles-rare-distances-2698/theorem.md) gives a related angular translated-incidence bound and uses the single possible interior change of curvature. Its many-circle estimates have other population assumptions and other error terms. The angular cosine reduction and use of strict convexity or concavity are not presented as new.
* [2759, §4, (8)](https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md) gives the preceding distance-distribution estimate: an endpoint term with numerator 20 and cube-root coefficient 144 under the cube. It uses the lag method of [2737, §7](https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md). Here §2 classifies step multiplicity by the order of the two ranges. A strict contraction and identical paired gap data suffice to halve the nested count. We keep all angular transitions without collinearity deletions and apply a midpoint estimate to the tent. This gives numerator 4, coefficient 72 in the specified regimes or 144 otherwise, and the additional cubic correction outside the cube root.
* The use of different tags is essential. The unscaled sum of squared counts for a single tag can already be cubic on aligned regular polygons. Unequal individual populations do not imply different tags.

## Inputs to the corollary

* [2744, Theorem (1)](https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md), theorem SHA-256 `606d9f97ef6a6c3300c78510a5cbaeac5a1f4409e972692f1c428ea0291bf7fd`: a sufficiently large regular-polygon subset forces more than one seventy-fifth of the original size in globally rare distances.
* [2790, (1)](https://github.com/blakestone-x/math/blob/26b762606e5462cfc5bf2e42218831f236ac7585/Erdos-132-convex-lattice/ordered-fiber-angular-energy-2790/theorem.md), theorem SHA-256 `7ba46b5fb6d4e56cae7bf597719dd46e891980288282539a536716c5e9c2ee39`: upper bound on signed difference energy in terms of the largest actual input phase. We apply it to the equal-size selected sets and explicitly allow a factor of two for equality up to sign.

## Reproduction

```sh
sha256sum -c 2847.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

Use Python 3 with assertions enabled. No external data or floating point is needed. The degree bounds and Newton signs in §4 certify the comparison over every integer in the theorem, not only a tested range.

Other diagnostics are controls, not assumptions. They check tag-pair counts for decreasing-gap radii through 15 circles, ordered-step counts and distribution comparisons on a 12-direction grid (including repeated radii, zero labels and antipodal targets), and 900 exact midpoint-tent bounds. The analytic two-start example in §2 does not require the grid. See [theorem.md](theorem.md) and [replay.txt](replay.txt).
