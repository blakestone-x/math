# Four equally spaced collinear points in planar eight-distance sets

**Theorem (computer-assisted).** Let \(S\subset\mathbb R^2\) have at least 17 points and at most eight distinct positive distances. If \(S\) contains four equally spaced collinear points, scale the common step to 1. Then \(S\) has exactly eight squared distances,
\[
1,\ 3,\ 4,\ 7,\ 9,\ 12,\ 13,\ 16,
\]
and exactly four distances occurring on at most \(|S|\) unordered pairs. These are the distances of squares \(9,12,13,16\). In particular \(|S|\le 19\), with equality only for the 19-point triangular-lattice hexagon, up to similarity.

If additionally no line contains five points of \(S\), then \(S\) is a subset of the 19-point hexagon. For \(|S|=18\) it is the hexagon with its center deleted. For \(|S|=17\) there are exactly three similarity classes: delete the center and one point of squared distance \(1,3,\) or \(4\) from the center.

This proves the four-term arithmetic-progression case of the Erdős #132 rare-distance question. Together with the five-collinear result, a 17-point counterexample can have no line with five points and no equally spaced collinear four-tuple. The remaining cases, including those with a non-arithmetic four-tuple, are not treated here.

## 1. Affine reduction

Normalize the four anchors to \(a_j=(j,0)\), \(0\le j\le3\). If their line contains a fifth point, the [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md), specifically its equally spaced case verified by [verify_five_anchor_palettes.js](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/verify_five_anchor_palettes.js), already gives the stated spectrum and rarity for this range. In fact, any such fifth point in a set of size at least 17 must extend these four to five equally spaced anchors. It suffices below to assume the line contains exactly the four anchors, and hence at least 13 points are off the line. The final fixed-anchor counts and classification below refer to this case.

Pad the real squared-distance set to an ordered palette \(0<c_0<\cdots<c_7\) if it has fewer than eight distinct elements. Choose the locations of the known \(1,4,9\) in the palette (56 choices); the other five coordinates are variables. If an off-line point has coordinates \((x,\pm\sqrt h)\), \(h>0\), and squared radii \(r_j\) to the anchors, then
\[
r_2-2r_1+r_0=2,\qquad r_3-3r_1+2r_0=6,\qquad
x=(r_0-r_1+1)/2,\quad h=r_0-x^2.
\]
Conversely these equations and \(h>0\) realize the point and its reflection in the anchor line. The relative order pattern of \(r_0,\ldots,r_3\) is the relative order pattern of \((x-j)^2\). The only breakpoints are the pairwise midpoints of the anchors. Testing each midpoint and one point in each of the open complementary intervals therefore enumerates all patterns, including ties. For each pattern assign its distinct ranks to increasing palette indices in every possible way. We keep the representative with \(r_0\ge r_3\): \(x\mapsto3-x\) exchanges the two half-planes divided by \(x=3/2\). Each tuple supports at most four signed vertices, or at most two if \(r_0=r_3\). A tuple with fixed \(h\le0\) is discarded.

Each radius tuple defines an affine flat over \(\mathbb Q\) by two linear equations. The verifier deduplicates flats by exact primitive fraction-free reduced rows and rejects intersections incompatible with the strictly increasing positive palette by rational Fourier–Motzkin elimination. At an intersection, a tuple is active if its defining equations vanish identically there; otherwise a compatible inactive tuple contributes a proper child intersection. A child is pruned only if the sum of weights of all compatible tuples is less than 13. For any actual palette with a set of 13 off-line vertices, follow the tuples of those vertices, taking a proper child whenever a needed tuple is inactive. The rank strictly increases until every needed tuple is active. This path is not pruned. Consequently the flats with active weight at least 13 cover all possible palettes.

The executable checks 3,730 tuple appearances across the 56 orders, 66,569 distinct visited flats across those orders and 6,222 critical flats. Their ranks are 3, 4, or 5, and 2,080 have positive dimension.

## 2. Discharging all positive-dimensional flats

On every critical flat, evaluate its stationary vertices, namely those with constant \(x\) and \(r_0\). Their coordinates have rational \(x,h\), with signed ordinates \(\pm\sqrt h\), and their pair distances are exactly \(A\pm\sqrt B\) with \(A,B\) rational. Equality of such values uses either rational reduction for a square radicand or the unique rational part, sign and positive rational radicand for an irrational quadratic expression.

The verifier enumerates every possible stationary subset of size at least 13 minus the upper bound on the number of moving signed vertices. The squared lengths in such a subset together with the anchors must have no more distinct colors outside the constant palette entries than there are nonconstant palette entries. This is only a necessary test: it does not assume that the nonconstant entries can independently take those values. It leaves the following critical strata.

| Rank | Moving representative tuples | Flats |
|---:|---:|---:|
| 3 | 0 | 28 |
| 3 | 1 | 64 |
| 4 | 0 | 8 |
| 4 | 1 | 131 |
| 4 | 2 | 16 |
| 4 | 4 | 32 |
| 4 | 5 | 41 |
| 4 | 6 | 8 |
| 5 | 0 | 1 |

Write \(E\) for the stationary subset's squared lengths not already among the constant palette entries. The exact reduction for each rank is as follows.

- **Rank 3:** All surviving stationary subsets have only rational entries in \(E\). For each distinct \(E\), assign its values in all ways to nonconstant palette entries and add the resulting linear equations. Every consistent result has rank 5, as checked in the verifier. This produces 56 candidate palette appearances before deduplication.
- **Rank 4 and nonempty \(E\):** The first value in \(E\) is rational. Match it against every palette entry. Every applicable nonconstant affine entry then determines the lone free variable; no constant entry matches that value by definition.
- **Rank 4 and empty \(E\), with no stationary candidate:** There are fewer than 13 possible unsigned profiles \((x,h)\). Thirteen signed vertices must therefore include both signs of some profile. Their squared distance is \(4h\), so \(4h-c_i=0\) for some palette entry \(c_i\). The verifier checks that no such equation vanishes identically in these strata. The equations have degree at most two in the free variable.
- **Rank 4 and empty \(E\), with stationary candidates:** For a stationary profile \(p=(x,h)\) and a moving profile \(q=(z,k)\) consider
  \[
  \big((x-z)^2+h+k-c_i\big)^2-4hk.
  \]
  The equation is necessary for any sign choices at which the distance has square \(c_i\). Because only one profile moves, the degree is at most two: \(x,h\) are constant, \(z\) and \(k+z^2\) are affine, so the unsquared expression is affine and \(hk\) is at most quadratic. For each possible stationary subset with \(E\) empty, the verifier counts all moving signed vertices compatible with every member through an **identically zero** polynomial for at least one \(i\), ignoring the sign condition. This generous count plus the stationary subset size is always below 13. Thus any actual 13-point choice must satisfy at least one nonidentically-zero displayed equation. The verifier collects all its real roots.

This gives an exact finite cover, including every positive-dimensional case, of 2,910 candidate palette appearances and 2,818 distinct algebraic representations. Strict palette ordering and signed-vertex existence are checked finally, not assumed when taking roots. In particular no specialization at a boundary, repeated root, or sign change is silently discarded.

## 3. Finite verification and classification

Each candidate is rational or in a real quadratic field. The replay uses exact pairs of rationals \(a+b\sqrt D\), comparing signs by the signs of the summands and squaring only when the two summands have opposite signs. It reconstructs the off-line points afresh from every ordered choice of the first two radii. If \(r_2,r_3\) are in the palette and \(h>0\), it retains both signed vertices. For two vertices with signs \(e,f\) let \(A=(x-z)^2+h+k\). An edge of square \(c\) is admitted only if \((A-c)^2=4hk\) and \(\operatorname{sgn}(A-c)=ef\) when \(hk>0\). With \(hk=0\), the squared identity alone reduces to equality. A clique of at least 13 signed vertices, plus the anchors, is exactly an eligible set; the verifier enumerates all such cliques and counts their edge multiplicities.

Exactly one palette permits a clique of size at least 13, namely the spectrum in the theorem. Its candidates give the following **anchored** counts with exactly four points on the anchor line. Counts do not quotient by similarity.

| Total points | Sets containing the four fixed anchors | With no five collinear |
|---:|---:|---:|
| 17 | 298 | 28 |
| 18 | 36 | 2 |
| 19 | 2 | 0 |

Every one uses all eight colors and has rare indices \(4,5,6,7\) in zero-based increasing order. The two 19-point sets are reflections of one another. In scaled coordinates \((X,Y)=(2x,2y/\sqrt3)\) they are translates with centers \((3,\pm1)\) of
\[
\{(2m+n,n):m,n\in\mathbb Z,\ \max(|m|,|n|,|m+n|)\le2\}.
\]
Every configuration with no five collinear is contained in one of those two hexagons, as checked by exact integer determinants and set inclusion. The 28 seventeen-point sets have deletion types \((0,1),(0,3),(0,4)\), measured by squared distance to the containing hexagon's center, and occur 8, 8, and 12 times, respectively. Each type is a single class under hexagon symmetries. The three types are distinct up to similarity: their numbers of shortest-distance pairs are 31, 32, and 33, respectively. Indeed the hexagon has 42 unit edges, its center has degree 6, and its radius-1, radius-\(\sqrt3\), and radius-2 points have unit degrees 6, 4, and 3 respectively. When the removed point has radius 1, the edge to the center must be subtracted only once. Both eighteen-point sets delete only the center.

**Replay:** Run [verify_four_anchor_ap.js](verify_four_anchor_ap.js) with Node.js 18 or newer. It has no dependencies, uses guarded integer row operations and BigInt rational/quadratic arithmetic, and completed in about 18 seconds on an independent replay.
