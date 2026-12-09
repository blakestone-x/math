# Three old anchor incidences rule out a mate in the reflected five-distance triple

**Proposition.** Let a finite planar set have diameter 2 and at most eight distances. Suppose it contains the six antipodal anchors in the directions
\[
e_0=(1,0),\quad e_1=(c,d),\quad e_2=(c,-d),\qquad
c,d>0,\quad c^2+d^2=1,\quad c\notin\{1/2,1/\sqrt2\}.
\]
They give exactly five old distances. Let \(P\) be strictly outside their unit circle, distinct from the anchors, at strictly subdiameter distance from each anchor. If at least three of its six anchor-distance incidences use old lengths, then \(P\) cannot have a diameter mate \(Q\) that is disjoint from the anchors and also at strictly subdiameter distances from them.

This is another subcase of the four-disjoint-diameter branch of the 17-point Erdős–Pach residual. It complements the [all-new outside endpoint exclusion](../symmetric-triple-all-new-vertical-endpoint/README.md) for the same five-old core, but does not cover outside endpoints with exactly one or two old incidences.

## 1. Outside points with three known radii

Normalize the old squared nondiameter palette to
\[
\Lambda=\{2+2c,2-2c,2+2h,2-2h\},\qquad h=c^2-d^2 .
\]
The old diameter 2 is not usable as a radius from \(P\) to an anchor. Put \(t=\tan(\theta/2)\) for \(c=\cos\theta,d=\sin\theta\), so \(0<t<1\) and \(c,d\) are rational functions of \(t\). Three known radii to three anchors determine \(P\) rationally in \(t\) by two subtracted circle equations, followed by the first circle equation. Anchor triples are noncollinear because the six anchors are distinct points on a circle.

The core is invariant under the two coordinate reflections and their composition. Thus it suffices to choose one triple per orbit under these four isometries, with all assignments of three old radii to the chosen ordered triple. An actual \(P,Q\) is carried by the same isometry, which preserves every necessary condition. There are six triple orbits and \(6\cdot4^3=384\) pins.

For a pin write \(P(t)\) for the linear solution. If its first circle residual is a nonzero rational function, factor its numerator; every physical occurrence of that pin must lie on one of the univariate factors. If the residual is identically zero, the audit finds only the following rational points, besides points whose norm is identically one: \((1,2d)\), \((1+2c,0)\), \((1-2c,0)\). The first two have distance greater than 2 to \((-1,0)\); the last is on or inside the unit circle for \(0<c<1\). None is a physical outside point.

The finite residual has 89 angle factors after rejecting the excluded degeneracies and factors without any root in \((0,1)\), and 215 angle-factor/point occurrences. In each corresponding number field evaluate the points and all six anchor radii exactly. Test all relevant real embeddings and require \(P\) strictly outside, all six radii strictly between 0 and 2, and at most three novel labels in the old palette. There are exactly three physical outside occurrences: two vertical points (mutual reflections) at one sixth-degree angle factor, each using one novel label, and one point at a twelfth-degree angle factor using three novel labels.

## 2. Every possible mate of those three points is a linear pin

Fix one of the surviving points and regard all six of its anchor radii, together with \(\Lambda\), as a known nondiameter palette. If \(P\) uses three novel lengths, \(Q\)'s radius to every anchor is known, since the full non-diameter palette is already filled. Hence enumerate every triple assignment from the seven known squared radii, using exact trilateration.

If \(P\) uses one novel length, there are five known and at most two unknown labels for \(Q\). As \(Q\) cannot be the origin (a point at distance 2 from the origin cannot have all antipodal-anchor distances below 2), any single radius occurs at at most two anchors, by intersection of two distinct circles. Thus \(Q\) has at least two known incidences. If it has three, use a triple as above. With exactly two known incidences use the common-sum property of opposite radius pairs: different pairs sharing a label must be identical, and at most two novel labels can be used. If the two known incidences occur on distinct opposite pairs, those pairs are identical mixed pairs, and the remaining opposite pair is a novel loop. (If instead the mixed pairs were disjoint, they would use both new labels and the third all-new pair would improperly overlap one of them.) This makes \(Q\) perpendicular to one axis with equal absolute projections to the other two; for the displayed \(e_i\) this forces the vertical line. Indeed for an axis \(e_1\) or \(e_2\), the other two projection ratios would be \(d\) and \(2cd\), forcing the excluded \(c=1/2\).

If both known radii are in one opposite pair, then the other two pairs are identical mixed pairs of the two new labels. Equality of projection widths forces \(Q\) onto one of two explicit lines through the origin. The known radii determine its projection on the remaining axis, and the linear system fixes \(Q\) unless the line is perpendicular to that axis. In that last possibility, the same perpendicular/equal-width calculation forces \(Q\) vertical. Both one-novel possibilities for \(P\) are themselves vertical, so any vertical \(Q\) at distance 2 must have \(Q_y=P_y\pm2\). Include exactly those candidates. This covers the rank-degenerate cases with no use of arbitrary new radius values or square-root extensions.

## 3. Exact mate filter

For each of the three outside point occurrences, enumerate its linearly determined mates in the corresponding angle field and reject unless its distance to \(P\) is 2, its radii to the six core anchors are strictly between 0 and 2, and the union of squared nondiameter values from the core, \(P\) and \(Q\) has size at most seven. The two sixth-degree vertical points each produce two distinct candidates at distance 2 before the radius and palette checks; neither candidate survives for either point. The twelfth-degree point produces no candidate at distance 2. Thus there is no mate.

Run `python verify.py` with SymPy. All computations use exact rational-function equalities, univariate number-field arithmetic and rational interval refinement for signs at real roots. No additional classification data or floating-point checks are used.
