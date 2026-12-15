# Exact scope join: weak 20-site cut polygons with a vacancy

This is a coverage corollary of the exact theorem in this packet (3255) together with the immutable public results listed below. It takes effect only with that theorem; it is not an assertion that an unaudited candidate already establishes coverage.

**Corollary.** Let \(S\) be 25 or 26 distinct planar sites with two greatest lengths \(D>1\) and one and minimum \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\). Suppose there are at least three original edge-bearing diameter components, an original retained path of order at least eight, a genuine cut and a genuine vacant jump. If \(|A\cup C|=20\) for the original diameter endpoints \(A\) and original cut endpoints \(C\), then \(S\) has two distinct rare realized distances.

In a putative failure [3200][3200] gives exactly twelve realized lengths and \(h+q\le7\): the cut-case equality eight needs 22 sites. Since \(q\ge1\), \(3\le h\le6\). By [2444][2444], each open shore of any actual cut has at most ten vertices; their sizes sum to 18, so each has at least eight. Every original active–active side is in an actual open shore of such a cut. The genuine nested span chains and ten low ranks therefore put its rank at most four. The maximum original side rank determines the following disjoint alternatives.

| Maximum rank | Original component count / cut roles | Exact result |
|---|---|---|
| 1 or 2 | Any \(3\le h\le6\) in the stated weak scope | [3221][3221] finite theorem |
| 4 | \(h=3\) or \(6\) | [3225][3225] |
| 4 | \(h=4\) | [3229][3229] |
| 4 | \(h=5\) | [3230][3230] |
| 3 | \(h=6\) | [3233][3233] (also handles lower rank) |
| 3 | \(h=5\), two occupied, or sole occupied with at least 3 cut endpoints, or balanced singleton | [3237][3237] |
| 3 | \(h=5\), asymmetric singleton | [3239][3239] |
| 3 | \(h=3,4\), asymmetric singleton | [3240][3240] |
| 3 | \(h=3,4\), balanced singleton, respectively one or both third-rank shores | [3241][3241], [3242][3242] |
| 3 | \(h=4\), at least two occupied jumps | [3244][3244] |
| 3 | \(h=4\), one occupied shared jump | [3246][3246] |
| 3 | \(h=3\), one occupied shared jump of 3 or at least 4 endpoints | [3243][3243], [3250][3250] |
| 3 | \(h=3\), two occupied jumps, actual matching | [3253][3253] |
| 3 | \(h=3\), two occupied jumps, at least one shared cut | the theorem of this packet, 3255 |
| 3 | Any leftover one occupied jump with multiple matching cuts | [3221][3221] first cut-arc corollary already forces rank at most two |

For \(h=3\), vacancy implies \(q\le2\). For \(h=5\), \(h+q\le7\) already gives \(q\le2\); a single actual cut has open sizes either 8/10 or 9/9, as used above. For \(h=4\) the multiple-occupied entry includes both allowed counts \(q=2,3\). In the one-occupied case a nonmatching family has a shared cut endpoint and at least three actual cut endpoints, so the shared rows cover it. For \(h=6\) the cited theorem itself requires only the stated cut, vacancy, weak gap, long path and H20, and does not need a further rank split. Thus the table is exhaustive.

This corollary is **only** the weak H20, long-retained-path, at-least-three-component **cut with a vacancy** sector at orders 25 and 26. It does not include all-occupied jumps, other cut-polygon sizes, two-component diameter graphs, the strict minimum regime, or a proof of the unrestricted conjecture.

[2444]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[3200]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[3221]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
[3225]: https://github.com/blakestone-x/math/blob/8070c77bc6f32b0a86eaaf33c98392d6814f0a0e/Erdos-132-convex-lattice/fourth-smallest-side-cut-polygon-20-three-and-six-components-3225/theorem.md
[3229]: https://github.com/blakestone-x/math/blob/cebb7b76281c5aa8ad4a8dd0699529fbc03b325d/Erdos-132-convex-lattice/fourth-smallest-side-cut-polygon-20-four-components-3229/theorem.md
[3230]: https://github.com/blakestone-x/math/blob/dcae1cd78c9e9d57721b20a5995aa3c1e5d85475/Erdos-132-convex-lattice/fourth-smallest-side-cut-polygon-20-five-components-3230/theorem.md
[3233]: https://github.com/blakestone-x/math/blob/461343e974dcc7d605596fe22c22978de6b11a92/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-six-components-3233/theorem.md
[3237]: https://github.com/blakestone-x/math/blob/d0f2416e07323ae6d733929b6146b75782303c66/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-five-components-3237/theorem.md
[3239]: https://github.com/blakestone-x/math/blob/19a83d3e4f5223dca2c66b45d34316e1ba3c1a50/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-asymmetric-five-components-3239/theorem.md
[3240]: https://github.com/blakestone-x/math/blob/3b61d3ca3162607cca4f246ed0342f700360dd17/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-asymmetric-three-and-four-components-3240/theorem.md
[3241]: https://github.com/blakestone-x/math/blob/b6918d13b8bc70a04edd5baa83c2cf9e0c16502d/Erdos-132-convex-lattice/single-third-smallest-side-shore-balanced-cut-polygon-20-three-and-four-components-3241/theorem.md
[3242]: https://github.com/blakestone-x/math/blob/ba50ad967611ba42c2d759ad7badfd3907ceae77/Erdos-132-convex-lattice/both-third-smallest-side-shores-balanced-cut-polygon-20-three-and-four-components-3242/theorem.md
[3243]: https://github.com/blakestone-x/math/blob/67f0bd78376688a37d25a68ecdbe4a804516ddb8/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-three-components-reductions-3243/theorem.md
[3244]: https://github.com/blakestone-x/math/blob/6711814c2845228d5c273f583146b0e0f80b9b63/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-four-components-multiple-occupied-3244/theorem.md
[3246]: https://github.com/blakestone-x/math/blob/5131b1fb741c6665645f24a405ed2e81266b397e/Erdos-132-convex-lattice/third-smallest-side-sole-shared-cut-staircase-20-four-components-3246/theorem.md
[3250]: https://github.com/blakestone-x/math/blob/c0cbd3e1e733bea22219b0f00bd8028e0cc00c40/Erdos-132-convex-lattice/third-smallest-side-sole-shared-cut-staircase-20-three-components-large-3250/theorem.md
[3253]: https://github.com/blakestone-x/math/blob/8b511574402b2ff8c47ca8cff88d827dfea12a6b/Erdos-132-convex-lattice/third-smallest-side-two-matching-cuts-20-three-components-3253/theorem.md
