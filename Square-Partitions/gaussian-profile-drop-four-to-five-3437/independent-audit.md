# Independent check: Gaussian profile drop from four dimensions to five

**Date:** December 17, 2026. **Verdict:** PASS, including the first-moment and reflection consequences.  
**Text audited:** *A strict Gaussian multi-bubble profile drop from four dimensions to five*, SHA-256  
`e646a975caf565aa43520f2792981552e8cc46cceefa148b83a5a79e16c67ded`.

This is an internal mathematical audit, not external peer review, a formal proof, or a priority claim.

## Dependencies and the affine diagram

I checked [Milman–Neeman, §8](https://arxiv.org/pdf/1805.10961v3#page=45) against the exact uses. Proposition 8.4 is not restricted to \(q\le n+1\). The equality assumption gives a minimizing product, so the stationarity, regularity and stability hypotheses hold. The split-label argument in §8.4 starts with a stationary regular **flat** partition without a label bound. Splitting does not change the sheets or the multiplier-weighted index form, and the refined Laplacian is invertible on the zero-sum space. Proposition 8.7 requires a connected open cell and an exceptional boundary set null for \(\mathcal H^{n-2}\); the strata beyond triple points in dimension four have dimension at most one. Convexity then puts each contacting pair in a single separating hyperplane. In particular the finite polyhedral structure precedes the generic crossing argument.

On the parameter disk of a filling of a generic polygonal loop, the codimension-one crossings cancel in opposite orientations, and small circles around the codimension-two intersections have zero increment by the triple normal balance. The disk can avoid codimension at least three. The affine pieces also agree at exceptional boundary points: inside a small ball only cells containing the point in their closures occur, and a generic joining path crosses facets through that point. Thus there is no exceptional cycle contribution.

The upper-lift construction exposes each winner and every face of a projected upper piece. A tie stratum of rank \(k\) has a relatively open part of dimension \(4-k\). For \(k=2,3\) it cannot be swallowed by the higher singular strata of [MN, Theorem 5.1](https://arxiv.org/pdf/1805.10961v3#page=27). The regularity models and their distinct incident labels force respectively three and four vertices, all pairs adjacent. No such assertion is needed for \(k=4\). Any noncontact pair has a convex common tie set, so with finitely many rank-four strata it is empty or a singleton. A nonedge of one full piece cannot be an edge of another, by face-to-face intersection.

The simplicial ridge-angle obstruction works for both intrinsic dimensions three and four. The strict lower-rank input is the [public plane-to-three theorem](https://github.com/blakestone-x/math/blob/cd04d82cb01196eb660d1eebad2578b63665110c/Square-Partitions/gaussian-profile-drop-two-to-three-3428/theorem.md), whose text I also checked. Thus at least one nonsimplicial four-cell is required.

## Displaced polyhedra, including lower-dimensional contacts

For the old mass domains one applies the moving-offset estimate in dimension four; for an old interface it is in a **fixed translated three-plane**. An identically tight third score would prevent one of three pieces from ever winning strictly. Duplicated true facet inequalities on an interface would force a fourth active score along a dimension-two stratum, excluded by the rank-two result. Identically slack inequalities stay slack for small offsets.

For a redundant test violated after moving facets, the original full facet system is satisfied to \(O(|s|)\). Distance to that fixed polyhedron is \(O(|s|)\), by projection onto it and conic decomposition into independent active normals. The original redundant inequality thus has excess at most \(O(|s|)\); it also has excess at least \(-O(|s|)\) because the moved test fails. Imposing its equality in the original system now locates the loss in an \(O(|s|)\) tube about a face of codimension at least two, or rules it out by a fixed infeasibility certificate. The Gaussian mass of this tube is \(O(s^2)\), uniformly under small translations. The same order bounds the overlap of two nonparallel moving-face strips. Parallel distinct strips remain disjoint for small offsets. This yields a common linear coefficient on both sides of zero, even on an unbounded slice, since translated Gaussian derivatives admit broader-Gaussian bounds. Averaging \(s=tz\) kills that coefficient exactly.

On a new singleton tie, the homogeneous recession cone of the local active system is zero: otherwise a segment of the old tie would persist through strictly slack inactive tests. Rescaling by \(|s|\) is therefore bounded, so the slice area is the local three-measure times \(|s|^3w_4(p_K)\) up to \(O(|s|^4)\). Lower-dimensional ties simply contribute zero. The tangential gradient of the fifth coordinate on the pair plane has length \(\ell_{ij}/d_{ij}(t)\), accounting for the reciprocal multiplier in the manuscript. The half-normal third moment is \(2/\sqrt{2\pi}\); the two signs use their own local areas. Gaussian tails swallow all slices outside the uniform small-offset range.

## Cancellation and exact correction

With the normal pointing from \(i\) to \(j\), summation of the negative outward fluxes gives
\[
 M-\sum b_i m_i=\sum d_{ij}A_{ij},\qquad
 M'=t\sum (u_i-u_j)^2 A_{ij}/d_{ij}.
\]
The derivative follows by differentiating the pointwise maximum almost everywhere and integrating \(u_i z\) on the winning cells. The old areas differ by \(O(t^2)\); thus the old term in \(M-M(0)\) through order three is exactly the negative of the old contribution from \(\sum(1-d)A\). The remainder is \(O(t^4)\). The only third-order contribution comes from the newly opened seams. In particular its coefficient is **one minus length**, not its negative.

The correction uses finitely many fixed regular two-label balls. Only the local increments need smoothness in \(t\) and the flow times; at zero the nonzero fluxes on the chosen tree span the mass tangent space. The mass errors are \(O(t^2)\), so the correction times have that order. On each original contact the first derivative of \(P+\sum b_i m_i\) under the correcting flow has factor
\((b_i-b_j)(1-1/d_{ij}(t))=O(t^2)\).
The second derivatives are uniformly bounded by the local single-plane description. The full correction therefore changes the fixed-multiplier functional by \(O(t^4)\); after correction its difference is exactly the perimeter difference.

## Sign and consequences

I checked the [Blind–Blind publisher abstract](https://link.springer.com/article/10.1007/BF01476586) for the four-polytope classification. Its proof is taken as an external result, not independently reproduced. The hypotheses hold on each full four-cell separately. For a circumscribed regular polytope every nonedge is longer than an edge by the maximizing-linear-functional argument. Boosting either endpoint gives a strict relative-open tie against the other endpoint, so its local area is positive. The tetrahedral bipyramid has unique diagonal \(\sqrt{5/2}>1\).

For the icosahedral bipyramid, the twelve base vectors have radius \(R\), apex height \(h\), with \(R^2=(5+\sqrt5)/8,\ h^2=(3-\sqrt5)/8\). The two apex boosts supply positive coefficient \((1-2h)V/4\). A base boost or decrease leaves spanning antipodal pairs, so cannot add positive three-area there. Each base boost against its antipode has plane score \(1/2\), transverse face area \(RV/16\), and interval length \(1/h\), hence area \(RV/(16h)\). The twelve contributions have negative magnitude \(12(2R-1)RV/(16h)>V/4\); all remaining terms are nonpositive. Summation over boosts therefore gives a strictly negative number even after weighting each cell by its own \(w_4(p_K)>0\). A single fixed boost has negative total coefficient, without needing the same optimal boost on every cell.

Finally [MN, §4.4](https://arxiv.org/pdf/1805.10961v3#page=25) identifies the rank with effective dimension. Reflection of a chamber preserves all normalized masses and the interface cost, since traces match on open walls and higher-codimension edges contribute no perimeter. Equality forces the first moments into the common fixed space. The converse in the admissible range follows by orienting the active simplex directions there. These conclusions give no classification of all shapes outside the simplex range.
