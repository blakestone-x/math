# Any shared centered reflection direction closes the nonsquare two-plus-two diameter branch

**Theorem.** Let a planar set determine at most eight distances and have exactly four disjoint diameter edges, with two distinct midpoint centers each shared by two edges. Suppose the two rectangles formed by the pairs are nonsquare and have reflection axes in a common direction when centered. Then the set cannot have 17 points. Moreover, when the two rectangles are not congruent and the center displacement is parallel to neither common reflection direction, the eight endpoints already determine at least nine distances.

The axial displacement cases use the [complete coaxial double-rectangle theorem](../coaxial-double-rectangle-complete-exclusion/README.md), since the common displacement line then joins opposite side midpoints of both nonsquare rectangles. The other congruent cases use the [congruent shared-direction theorem](../two-plus-two-congruent-shared-reflection/README.md). The new noncongruent off-axis exclusion is elementary and needs no computation.

## 1. The rectangular difference grid and displacement bounds

Normalize the diameter to 2 and use the common centered reflection directions as coordinate axes. Write the centered endpoint sets as \((\pm c,\pm d)\) and \((\pm e,\pm f)\), all four half-side lengths positive, where \(c^2+d^2=e^2+f^2=1\). The centers are 0 and \((x,y)\). Coordinate sign changes preserve both centered sets, so in the off-axis case take \(x,y>0\).

The four half-side lengths have \(c\ne e\); otherwise \(d=f\) and the repeated diameter directions force a cross distance greater than 2. Indeed, for any repeated unit direction \(u\), the cross vectors \((x,y)\pm2u\) have mean squared norm \(x^2+y^2+4>4\). Swap the two center labels, recenter and use sign changes if needed, so \(c>e,d<f\). Put
\[
 p=c+e,\quad q=c-e,\qquad r=f+d,\quad s=f-d.
\]
Here \(p>q>0,r>s>0\) and \(p^2+q^2+r^2+s^2=4\). The sixteen centered cross differences form the exact Cartesian grid \(\{\pm p,\pm q\}\times\{\pm r,\pm s\}\). Since there are no other diameter edges, the largest cross square obeys
\[
(p+x)^2+(r+y)^2<4,
\qquad
q^2+s^2>2px+2ry+x^2+y^2.
\tag{1}
\]

The equal corner radii give \(pq=c^2-e^2=f^2-d^2=rs\). In particular \(s^2<rs=pq\) and \(q^2<pq=rs\). If \(x\ge q\), then \(2px+x^2\ge2pq+q^2>q^2+s^2\), contrary to (1). The same comparison with \(y\ge s\) yields \(2ry+y^2\ge2rs+s^2>q^2+s^2\), also impossible. Thus \(x<q,y<s\).

## 2. Sumset cases

The cross squared distances are the real sumset
\[
 X_{p,q}(x)+X_{r,s}(y),qquad
 X_{a,b}(t)=\{(a+t)^2,(a-t)^2,(b+t)^2,(b-t)^2\}.
\]
For \(0<t<b<a\), the four values are distinct except when \(t=(a-b)/2\), when there are three. In the four-value cases the first and last gaps are \(4bt,4at\) if \(t<(a-b)/2\), or \((a-b)(a+b-2t),(a-b)(a+b+2t)\) if \(t>(a-b)/2\). Both pairs of gaps differ, so the set is not an arithmetic progression. In the three-value case its two gaps are \(4bt,4at\), also different.

For finite real sets of sizes at least two the sumset has size at least the sum of the sizes minus one; equality requires the two sets to be arithmetic progressions of equal step. This follows from the monotone paths in the grid of sorted input values: each maximal path contains the lower-bound number of increasing sums, and if equality holds the two paths using opposite orders of two adjacent moves must have the same intermediate value. Thus the adjacent input gaps all coincide.

If neither shift is a half-gap special value, there are at least eight cross labels. If exactly one is special, there are at least seven; if both are special, there are at least six. The old side labels fill the missing count in the latter cases. Using \(x<q,y<s\), the smallest cross square is
\[
 (q-x)^2+(s-y)^2
 > 2(p-q)x+2(r-s)y+2(x^2+y^2),
\tag{2}
\]
by subtracting the linear terms from (1). When \(x=(p-q)/2\), (2) is strictly larger than \((p-q)^2\), the old side square \((2e)^2\). Likewise \(y=(r-s)/2\) makes the old side square \((r-s)^2=(2d)^2\) smaller than every cross square. Thus with one special coordinate, at least seven cross labels plus its absent old side and the diameter give at least nine distances. With two special coordinates, the two absent old sides differ unless \(e=d\); that equality would give \(f=c\) and the rectangles would be congruent. In the noncongruent case the at least six cross labels plus both absent sides and the diameter give at least nine distances.

This excludes the complete off-axis noncongruent case on its eight endpoints. Together with the two precisely scoped cited results for the congruent and axial cases, it closes the stated 17-point shared-direction branch; it makes no assertion for two centered shapes with different reflection directions.

The [square-containing two-plus-two theorem](../two-plus-two-square-complete/README.md) excludes either rectangle being a square even without a shared reflection direction. Consequently every remaining 17-point two-plus-two configuration requires two nonsquare rectangles with no common centered reflection direction.
