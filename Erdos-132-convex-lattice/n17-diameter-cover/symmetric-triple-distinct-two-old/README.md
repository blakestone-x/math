# Two distinct old radii rule out a mate in the reflected five-distance triple

**Proposition.** Let a finite planar set have diameter 2 and at most eight distances. Suppose it contains the six antipodal anchors in directions
\[
e_0=(1,0),\quad e_1=(c,d),\quad e_2=(c,-d),\qquad
c,d>0,\quad c^2+d^2=1,\quad c\notin\{1/2,1/\sqrt2\}.
\]
Their distances give a five-element old palette. A point \(P\) strictly outside the anchor circle, at strictly subdiameter nonzero distances from all six anchors, cannot have a diameter mate \(Q\) disjoint from the anchors and likewise at subdiameter distances from them if **exactly two of the six radii from \(P\) use old lengths, and those two old lengths differ**.

Together with the [three-old incidence](../symmetric-triple-three-old-incidences/README.md) and [all-new outside endpoint](../symmetric-triple-all-new-vertical-endpoint/README.md) exclusions, this leaves only one old incidence or two equal old incidences at any outside endpoint in the reflected five-old midpoint-cluster branch.

## 1. The only two types of linear outside pin

Use squared lengths throughout. There are four old nondiameter labels
\[
\Lambda=\{2+2c,\,2-2c,\,2+2h,\,2-2h\},\qquad h=c^2-d^2
\]
and squared diameter 4. Consequently the six anchor radii from \(P\) can use at most three novel labels. Group them into opposite-anchor pairs, which all have the same sum. If different pairs shared a label, they would agree in both labels, a contradiction. Since \(P\ne0\), at most one pair can be a loop of two equal radii (zero projection); also the three pairs cannot all be identical, since at most two distinct unoriented anchor directions can have any one absolute projection onto \(P\).

If all three pairs are distinct, the four novel incidences force at least one novel loop, otherwise they would use four novel labels. This leaves exactly three novel labels (one used twice within the loop, the two others used once each). The loop gives a line through the origin perpendicular to its anchor axis. The difference of the two distinct old squared radii, assigned to distinct anchors, is a linear equation on this line because the anchors both have norm one. If the coefficient along the line vanishes the equation is impossible; otherwise it pins the point.

If two pairs are identical, the only way to have two **different** old radii is for the singleton pair to contain both of them: any old label in the repeated pair would be used twice. The repeated pair is all-novel and mixed, so there are exactly two novel labels. Equality of their projection widths forces \(P\) onto one of two lines through the origin. Its projection onto the singleton old axis is fixed by the difference of its two known squared radii. If the line has zero projection onto that axis the nonzero prescribed difference is impossible, and otherwise the point is pinned linearly.

## 2. Exact angle and mate checks

Put \(c=(1-t^2)/(1+t^2)\), \(d=2t/(1+t^2)\), \(0<t<1\). In the first case there are 540 pins: three loop directions, 15 pairs of old anchors and 12 assignments of two different old values. In the second there are 72 pins: three old axes, two signs for the equal-width condition on the other axes, and 12 assignments. In each case solve the line and projection equations for \(P(t)\) rationally, then require one of the original old circle equations as an exact consistency check. If the linear coefficient is identically zero, there is no possible point. Determinant zeros for a nonidentically-zero coefficient do not hide a point, since the prescribed difference is nonzero. Every nonvoid circle residual in these two cases is nonzero, so its numerator gives a finite angle ledger.

Factor, keep the real \(0<t<1\) possibilities, and check all genuine embeddings for the stipulated old-incidence pattern, all six radii strictly between 0 and 2, and \(P\) strictly outside. The first case has 36 angle factors, 188 factor/point profiles and four physical outside occurrences (coordinate reflections of one point at a degree-ten angle). The second has twelve angle factors, 44 factor/point profiles and four physical outside occurrences (coordinate reflections of a point at a different degree-ten angle).

In the first case \(P\) has used the entire seven-value nondiameter palette, so \(Q\) would be pinned by any fixed noncollinear triple of anchor radii. In the second, \(P\) has used two novel labels, so there is at most one still unknown. Since \(Q\ne0\), any unknown radius occurs at most twice to the six anchors; consequently at least four radii are known. Enumerate every triple of anchors with every assignment from the known radii and solve the two linear differences, checking the first circle equation. Test that \(Q\) is at distance 2 from \(P\), has all six radii strictly in \((0,2)\), and does not enlarge the palette beyond eight distances. Only one representative per four coordinate-reflected occurrences needs a mate test, since both reflections preserve the anchors, palettes and mate condition. The exact verifier returns **zero** mates in both cases, even before imposing the multiplicities or a 17-point extension.

Run `python verify.py` with SymPy. The proof arithmetic is rational-function and univariate number-field arithmetic with isolating-interval sign certificates; no external classification data or floating-point samples are used.
