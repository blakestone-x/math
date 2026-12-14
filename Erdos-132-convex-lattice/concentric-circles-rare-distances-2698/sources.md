# Sources and checks for 2698

Research context checked 2026-12-14. This is a restricted-geometry result for [Erdős problem 132](https://www.erdosproblems.com/132), counting positive distances of global multiplicity at most the number of sites. There is no claim of an all-orders solution, of priority, of external peer review, or of formal verification.

* Dwij Mehta's [proof outline, step 4](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md) uses distinct unordered pairs of radii and a circle with many points in a divergence argument.
* The angular comparison, convex graph translates and crossing estimate here follow the method in Cinna Davis, [*A power lower bound for the number of rare distances in the plane*, §1, equation (1), December 11, 2026](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). Our (9) is an explicit-constant special case. We give proofs so no correctness of the general power theorem is needed.
* For comparison, János Pach and Frank de Zeeuw, [*Distinct distances on algebraic curves in the plane*, Theorem 1.2](https://arxiv.org/pdf/1308.0177#page=2), explicitly except concentric circles from their two-curve result. Here no superlinear estimate is attempted for a single pair of circles.
* Davis's [source notes](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate-sources/) point out the obstruction to bounding the sum of **squares** of mixed-distance multiplicities for even two radial shells: take concentric, aligned regular polygons. In our notation a mixed type on two such $m$-gons has $2m$ pairs at each of $\lfloor(m-1)/2\rfloor$ positive angular offsets modulo sign. This already gives a cubic sum of squares. The energy in (6) **omits every same-type term**. The saturated mixed type in §4 receives zero weight but remains in the global counts. The distinction matters even at a single distance: two aligned regular 12-gons of radii 1 and 2 have 24 mixed pairs at squared distance 3 and 12 additional pairs of that length within the unit circle.

The argument to evaluate here is to apply the angular comparison to all matching pairs from **two different radial types**, with the original angular product as grid, then charge global multiplicities using the type weights and the arbitrary external pair budget. In particular no assumption that shell labels are disjoint, or that an exceptional site affects few lengths, is made.

## Reproduction

Run standard-library Python 3.10 or later with assertions enabled, comparing stdout byte-for-byte:

~~~sh
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
~~~

The [checker](verify.py) is a finite diagnostic, not an assumption in the proof. It tests the constants and (8) locally at all abstract integer multiplicities up to the bounds (5) in 110 small profiles, using selected outside burdens including the rare/nonrare threshold. These vectors need not be realizable. It also checks actual squared lengths in $\mathbb Z[\sqrt3]$ for aligned shells, ties with diameters, a fixed-seed family of irregular subconfigurations, center sites, exceptions on and off the selected circles, and the two-shell averaging argument with actual overlaps. The proof of (4) and the general population and angle arguments are analytic.
