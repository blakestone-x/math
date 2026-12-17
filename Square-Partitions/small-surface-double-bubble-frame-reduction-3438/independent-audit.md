# Independent check: exact frame reduction for small double bubbles

**Date:** December 17, 2026. **Verdict:** PASS.  
**Text audited:** *Small double bubbles on closed surfaces: an exact frame-bundle reduction*, SHA-256  
`6162cb2d7f58a2414ad24cd9266472075c00eef3297946958581d28ab4ae1365`.

This internal audit concerns the fixed-positive-ratio theorem, not any downstream expansion or selection rule. It is not formal verification or external peer review.

## 1. Inputs, scaling and uniform pressure

I matched the [localization theorem](https://github.com/blakestone-x/math/blob/2c18d4d12a5afd7d79abdada9567d704daf0f5d4/Square-Partitions/small-metric-cluster-localization-and-connectedness-3415/theorem.md) at SHA-256 `4c0b1ee25b7779c1cd95f92330b74762803053dec23849b381015f3c470e6dda`. With equal tensions, strictness through the exterior holds; here \(V=r^2\), so occupied **union** support has diameter \(O(r)\) and the absolute error from the Euclidean profile is \(O(r^3)\). This does not presume connectedness of either chamber. The surface regularity input is consistent with [Morgan, Theorem 2.3, modified problem (4), Steps 2–3, and §2.4](https://msp.org/pjm/1994/165-2/pjm-v165-n2-p07-s.pdf#page=6). The whole occupied set is contained in a single orientable disk even on a nonorientable surface. The planar alternative below is independent of that use of currents.

[Milman–Neeman, Theorem 1.13](https://arxiv.org/pdf/2205.09102#page=9) applies with \(n=2,q=3\), including the exterior. The scaled supports are uniformly tight and metric multipliers converge uniformly to one. Local lower semicontinuity for the sum of the three perimeters, combined with total convergence, thus identifies the full weak length limit. The area derivatives from two disjoint outer-arc patches converge by the divergence formula against converging indicators. Their inverse matrices are bounded, and length derivatives are controlled by the total lengths. This gives a common bound on the scaled pressures and all signed arc curvatures, not just the curvatures of arcs that persist.

## 2. No extra junction or loop

For a small regular radius \(s\), integrate the tangential divergence of \(d\nabla d\). The three outgoing conormal contributions at each vertex add to zero. The circle contribution is bounded above by \(sL'_a(s)\) since \(0<|\partial_\tau d|\le1\) at transverse intersections and coarea uses its reciprocal. The curvature error is bounded by \(CsL(s)\). The singular part of \(DL\) is nonnegative, so \(e^{Cs}L(s)/s\) is nondecreasing, including across any exceptional radii. Comparing to an outer continuity radius and then decreasing it gives the upper density bound in the text. The lower infinitesimal densities at actual edges and vertices are two and three respectively.

At closest-vertex scale the three initial segments of length one at the first vertex cannot end earlier: a self-loop would repeat a pair of labels there. At most one joining edge has length at most \(3/2\) because bounded unscaled curvature forces each such edge into the same limiting initial direction. Overlap of positive length between the first three segments and half-segments from the second vertex requires such a joining edge. If it exists, the other two tangents have first component tending to \(1/2\). The squared-distance upper limit at length \(8/25\) is \(1.4224<1.44\); the total counted length is at least \(3.64>3.60\). Otherwise a limiting tangent with nonpositive first component and the two shorter pieces give \(3+0.5+2(0.19)=3.88>3.60\). Both cases contradict the density bound. The margins are strict and uniform along the extracted subsequence.

Conversely a missing limit vertex would allow a regular subarc through it in the limit, impossible since the three limiting rays contain no opposite pair. A smooth closed component has a positive length lower bound by the curvature bound and closure; its regular limit could neither pass through a vertex nor close inside a single reference arc. The three remaining joining arcs therefore converge individually, with labels fixed by measure convergence on either side.

## 3. Separate check of planar improved convergence

[Cicalese–Leonardi–Maggi, (1.15)–(1.16) and Theorem 1.5](https://arxiv.org/pdf/1409.6652#page=6) require a Euclidean comparison with a common linear cost in the symmetric-difference distance. Mere metric closeness would not suffice. In the rescaled isothermal chart a test ball misses one of the two separated restoring systems. The area corrections are uniformly invertible by the same flux argument; their first and second derivatives use smooth changes of variables and do not require prior convergence of the sheets. Since the competitor agrees on that system, the restoring cost is \(O(d(U,W))\).

For \(h=1/\lambda_j\), the test partition spliced along \(\{h=t\}\) has the same compact change support. Almost every level has no charge from the original perimeter measures and has approximate indicator traces except on a length-null set by coarea. Its weighted additional cost is \(\int_{h=t}\lambda_j D\), since \(D\) counts a changed label once. Integrating yields unweighted perimeter on the left by \(h\lambda_j=1\); the additional cost is \(\int\lambda_jD|\nabla h|\le C d(U,W)\). The all-label distance including the exterior agrees with (1.16). The limit is bounded and sheetwise \(C^{2,1}\) under their Definition 1.2, and their Definition 1.3 includes preservation of singular sets. The application of Theorem 1.5 is therefore within its stated hypotheses.

## 4. Shooting and exactness

The curvature derivative of each terminal point has terminal-normal component \((1-\cos(ks))/k^2\) or \(s^2/2\) at zero curvature; it is strictly positive since endpoints are distinct. The length derivative is tangent. Thus each terminal system is invertible even with a flat separating arc. Embedding near the endpoints follows from separation of the three outgoing directions; the compact middle portions stay disjoint by ordinary \(C^1\) continuity.

The score representation used in the text follows from [Milman–Neeman, Definition 1.4, Remark 1.6 and Corollary 10.3](https://arxiv.org/pdf/2205.09102#page=7). Subtracting the exterior score and clearing the stereographic denominator gives \(|b_i|^2-2k_i d_i=1\) on the outer pairs. The exterior is strictly preferred at infinity, selecting the positive quadratic coefficient. Reflecting a chamber point on the side of its center facing the other center to the opposite side preserves its own score and increases the rival's score. Hence the two finite centroids have strictly ordered second coordinates.

For the conformal perturbation the area derivative determinant is
\(-8p_1p_2(\bar y_{2,2}-\bar y_{1,2})\ne0\), where \(\bar y_{i,2}\) is the second coordinate of the chamber centroid. Explicitly the endpoint normalization gives
\(L=e^uL_0/\sqrt{1+t^2L_0^2}\), \(\theta=-\arctan(tL_0)\).
The resulting generalized circular arcs are on the locally unique shooting branch, so the needed area rank follows. Smooth dependence and compactness of the full frame bundle give one radius for the fixed ratio. The zero first metric derivative gives the stated quadratic smooth norm estimate after constant-speed reparametrization.

Every minimizing network supplies both possible starting vertices. For a fixed one the short joining geodesic fixes the first frame vector; the cyclic order of **labeled** interfaces fixes the second. No extra choices arise at equal masses. A minimizing frame yields a true minimizing competitor, even though generic frames need not impose stationarity at the terminal vertex. Thus the reduction is exact and precisely two-to-one over each labeled minimizer.
