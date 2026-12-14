# Eight low ranks exclude a seven-site diameter pattern at twenty-one sites

**Local theorem.** Let \(S\) consist of at least 21 distinct planar sites, with diameter \(D>1\) and second largest distance normalized to \(1\). Suppose its diameter graph is a forest. Suppose it has at most eight distinct lengths below \(1\), and every two successive lengths from the minimum up through \(1\) increase by at most a factor of two. Then \(S\) cannot contain the following seven distinct sites:

* \(W,N,R,S_0,Z\) in strict convex position, in that cyclic order up to reflection;
* two other sites \(X,Y\);
* \(WR=NS_0=RZ=D\), \(WS_0=NR=XW=XN=YR=YS_0=1\), and \(ZN,ZS_0\le1\);
* every other pair among the seven has length less than \(1\).

This widens [2302, §1][old] to eight low ranks and fourteen further sites, with the forest hypothesis. No weak-minimum inequality is assumed. This is a local obstruction, not a classification or a full theorem for all twenty-one-site configurations or the unrestricted [Erdős–Pach problem #132](https://www.erdosproblems.com/132).

## 1. Parametrization and low ranks

It suffices to keep any fourteen distinct sites besides the seven named ones. Continue to use the original ambient palette. Pad its low list, if needed, to exactly eight real values by inserting fictitious distinct lengths between existing lengths or between the last and \(1\). Each subratio in a split gap is no greater than the original ratio. This is just a relaxation of palette membership, not the addition of sites or realized distances. In particular the minimum distance of the ambient set is at least \(2^{-8}\). We use squared low positions \(0,\ldots,7\), with unit at position 8 and all successive squared ratios at most four.

Write \(x=WN,\ y=RS_0,\ z=WZ\); the root box is \([1/256,1]^3\). Work in the [2302, §1][old] chart:
\[
 W=(-x/2,0),\ N=(x/2,0),\ R=(y/2,h),\ S_0=(-y/2,h),
 \quad h=F(x-y),\quad D^2=1+xy,\quad F(v)=\sqrt{1-v^2/4}.
\]
The two swapped pairs of distances force reflection and this placement. Set \(f=F(x),g=F(y),X=(0,f),Y=(0,h-g)\). The other circle choices for \(X,Y\) are impossible since their distance to opposite-row sites would exceed one. With \(a=(x+y)/2\), set
\[
 k=z^2/(2D^2),\quad b=(z/D)F(z/D),\quad
 (u,v)=(ak-hb,hk+ab),\quad Z=W+(u,v).
\]
This is the clockwise rotation from \(RW\) to \(RZ\) in the chosen reflection, as determined by strict cyclic order; \(z<D\) gives the absolute angle less than \(\pi/3\). The ten low-slot expressions in the verifier are exactly those of [2302, §1][old]. As there, if either optional squared slot \(ZN^2,ZS_0^2\) could be 1 in a box, replace it by a duplicate of \(WN^2\); this is a relaxation. No requirement about how many original other sites are active is imposed.

Squared low intervals must intersect \([2^{-16},1]\). Eight low labels allow an increasing chain of at most eight strictly separated squared intervals. A lower endpoint strictly above \(4^g\) times an earlier upper endpoint requires a rank increase of at least \(g+1\). Along any increasing chain an increase of at least eight is impossible. Sort by right endpoint and greedily choose disjoint intervals, taking a new interval only if its lower endpoint exceeds the last upper endpoint. In any fixed realization the \(K\) chosen intervals enclose distinct actual low values. Together with \(1,D^2\) these form the **known** list. There are \(m=8-K\) unchosen low positions.

Any known low of index \(j\) in its chosen list occupies an actual low position at least \(j\), so its squared value is at least \(4^{-(8-j)}\); this uses eight positions, not \(K\) positions. Two known values of chosen indices \(i<j\) differ by at most \(j-i+m\) actual rank steps. Bounded shifts using this gap give safe pairwise refinements. For exact placement of the \(m\) missing positions, put known intervals in the chosen order in the other positions and append the unit. Propagate \(r_i\le r_{i+1}\le4r_i\) with upper and lower bounds on adjacent intervals. Relaxing strict order and stopping propagation after fixed passes cannot remove a realization. In a placement, a measured interval disjoint from all refined known possibilities must be met by an unchosen square. These give further interval constraints. The smallest low interval also gives a lower bound on the actual squared separation for that placement.

## 2. Complete finite generator for additional sites

With \(m=0\) use two anchors. With \(1\le m\le3\) use \(2m+1\) actual distinct anchors, the first ones in the order \(X,Y,Z,W,N,R,S_0\). When too few marks or an unsafe denominator interval prevents testing, defer rather than reject. For fixed parameters an extra site has one of the following descriptions.

1. **At least two known anchor distances.** Choose two such centers, their known squared radii, and one of the two circle-intersection signs. The formula for anchors \(P,Q\), squared radii \(r,s\), base length \(t=|Q-P|\), and \(e=(Q-P)/t\) is
\[
 P+\ell e\pm\sqrt{r-\ell^2}\,Je,\qquad \ell=(t^2+r-s)/(2t),
\]
where \(J\) is a quarter-turn. A tangent may be counted twice. A radicand enclosure is rejected only when its upper endpoint is strictly negative.
2. **Exactly one known anchor distance.** Among the remaining \(2m\) radii, at least two are the same unchosen value. Take the line that bisects their segment perpendicularly and intersect it with the known circle, trying both signs. If the anchor pair is \(P,Q\), use direction \(e\) as above, and the known center is \(C\), the foot is \(C+\ell e\), \(\ell=((P+Q)/2-C)\cdot e\).
3. **No known anchor distance.** Among \(2m+1\) radii some unchosen value occurs at least three times. Distinct collinear sites cannot have a common equidistant center, so this triple has a unique circumcenter. For two independent anchor differences \(E,F\) from \(P\), solve the two linear equations \(2(Q-P)\cdot E=|E|^2,\ 2(Q-P)\cdot F=|F|^2\) for the center \(Q\). If the determinant is exactly enclosed by \([0,0]\), such a triple cannot tie. If its sign or scale is inconclusive, reserve one unrestricted candidate. With \(m=1\) the first two anchors \(X,Y\) are on the vertical axis; the code uses their horizontal bisector and one equidistance subtraction, reserving one candidate if division by the first coordinate of \(Z\) cannot be certified.

All possible pairs, marks, signs and triples needed by this list are included. For \(m=1\) there is no need to generate duplicate known-known cases in which both distances to \(X,Y\) are known, so the later readings explicitly force the third anchor unchosen. The exact-one and exact-zero cases force the other marked anchors unchosen; tied radii are intersected before they are considered as one missing label. The remaining known/unchosen choices are relaxed: a computed interval intersecting a known interval can be treated as known unless its mark forces otherwise. Both upper ranks are allowed wherever not excluded by a mark.

Every listed choice describes at most one realized point before interval enclosure, and all additional sites lie in \([-2,2]^2\) since they are within \(D\le\sqrt2\) of \(W\). A candidate cannot be at diameter distance from two members of \(\{W,R,Z\}\) or from both \(N,S_0\), since it would then create a cycle with their already connected diameter edges. The code uses this only for **forced** diameter anchors (a chosen \(D^2\) circle or a lower squared bound strictly above \(1\)); all other D contacts are allowed. No other graph hypothesis on the added sites is used.

## 3. Global capacity for one or more missing squares

Each choice enclosure is tested against every measured anchor not already known exactly by construction. When necessary radius intervals are not compatible with any known value, they constrain the unchosen positions. Their minimum required number of distinct stabbing values is bounded exactly by the greedy earliest-right-endpoint rule for closed intervals. A choice is discarded if even this relaxed requirement uses more than \(m\) values. Choices may merge only when the enclosing coordinate rectangle has squared diameter strictly less than a certified minimum separation. Its capacity is then at most one for the fixed realization; any missing-label conditions from alternative choices are safely united or replaced by their coordinatewise hull. An unresolved determinant reserve is counted separately, and is never merged away.

For one missing square, each candidate enclosure gives one closed interval of possible values. For each of the eight possible rank positions, sweep these intervals with endpoints included, using the placement's separation bound. This bounds the candidates that can coexist for **one common** missing square. The verifier can strengthen that bound by grouping candidate rectangles into pairwise incompatible classes. Two rectangles cannot both be used if their distance enclosure cannot meet any known squared radius or the current missing-square cell, lies entirely below the placement's separation bound, or entirely above the diameter. Each class supplies at most one point. Event endpoints and closures of the open cells between events are checked conservatively. Stopping with a sufficient upper capacity never rejects.

For two or three missing squares the code uses rectangular enclosures for the common ordered vector. For each candidate, a requirement intersecting only one missing-position interval must be satisfied by that position; intersect it there. The smallest possible missing coordinate is no larger than the least right endpoint of the requirements, and the largest coordinate is no smaller than their greatest left endpoint, since a value in the tuple must meet each requirement. With two coordinates, intervals ending below the second's lower bound are assigned to the first, and intervals starting above the first's upper bound to the second. These are necessary conditions only. After merging geometric choices, hull their compatible label rectangles. Sweeping these closed rectangles bounds the number admitting a common vector, using the same vector for every extra site. For a fixed first coordinate, sweep the remaining coordinates among the active rectangles; all possible active patterns attain at least their open-cell capacity at an endpoint. The capacity threshold throughout is fourteen further sites.

## 4. Exact exhaustion, controls, and limits

The verifier uses signed JavaScript BigInts on grid \(2^{-34}\); multiply and shift outward, round reciprocals outward, and correct a square-root seed by integer comparisons. All split boxes are closed: in each step split all three coordinates into their lower and upper halves. The verifier cuts at depth 16 and asserts zero open leaves for each of the eight first-level sectors. Population checks start at depth 8 for \(m=0,1\), depth 9 for \(m=2\), and depth 11 for \(m=3\). A deferred leaf could not pass the final assertion.

Controls: \(x=y=z=1/2\) passes the low-rank count and does not pass the fourteen-site population test. A separate positive control for the population formulas takes the 19 triangular-lattice sites in the norm shells \(0,1,3,4\) and adds \((-3,1),(-3,2)\). Normalize squared values by 19, use the seven listed inner lattice anchors in the verifier, and omit every subset of zero, one, two and three low labels in turn. Since its actual fourteen additional sites exist, all \(1,8,28,56\) such tests must pass. This lattice control is not asserted to realize the forbidden \(F_2\) incidence. The rank-regression checks also use the admissible squared steps \(1/4\) and \(100/399\) for all these rank-position patterns, including missing values above a measured rank.

Run **`node verify.js`** and compare [replay.txt](replay.txt); individual sectors can be checked as **`node verify.js 0`**, etc. A separate controls-only mode is **`node verify.js controls`**. The sum of eight sector visit counts includes eight visits to the common root; subtract seven only for the number of distinct tree nodes. The proof is computer-assisted and is not a formalization or an unrestricted rarity result.

[old]: https://github.com/blakestone-x/math/blob/f039c2b78563d01eeba5711043a8f6de28d99530/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md
