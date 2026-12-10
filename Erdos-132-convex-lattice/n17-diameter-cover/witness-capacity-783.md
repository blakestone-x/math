# A short pair can witness at most two second-distance pairs

Use the diameter-normalized convention of [batch 781](double-normal-witness-781.md). Write \(d\) for the second-largest distance and \(r\) for a short distance, with \(0<r\le\sqrt{1-d^2}\). Call an unordered short pair a witness for a \(d\)-pair if the two edges are in a triangle with third edge at the diameter \(1\). This includes weak witnesses at equality \(r^2=1-d^2\), and strict witnesses have \(r^2<1-d^2\).

**Theorem.** Any fixed unordered short pair witnesses at most two distinct \(d\)-pairs. In the 17-point case with ten diameter edges it follows that there are at least six distinct weak short witness pairs, and at least two distinct strict short witness pairs. There are only two ways to attain capacity on a short pair:

- **Same orientation.** The two diameter sides meet at one endpoint of the short pair. Then the other endpoint of the short pair is strictly interior to the triangle bounded by the two diameter sides and the segment joining their other endpoints, provided \(d>\sqrt3/2\). For this range one also has
  \[
  r\le \frac{\sqrt3-\sqrt{4d^2-1}}2 .
  \]
- **Mixed orientations.** The diameter sides meet opposite endpoints of the short pair, and their other endpoints lie on the same side of its line. Necessarily \(r\ge1-d^2\), and the distance between those other endpoints is exactly
  \[
  D=\frac{1-d^2}{r}.
  \]
  In particular \(D\) must be a palette value. If \(D=1\), the three diameter edges together form a path.

These are capacity constraints, not classifications of the geometric feasibility of the 17-point case.

## Proof of the capacity and triangle shapes

Place the short pair at \(A=(0,0)\), \(P=(r,0)\), and let \(a=1-d^2\). All possible third vertices for the orientation \(|BA|=d,|BP|=1\) are \(B=(x,\pm h)\) with \(x=(r^2-a)/(2r)\le0\), \(h^2=d^2-x^2\). The other orientation gives \(B'=(x',\pm h)\) with \(x'=r-x=(r^2+a)/(2r)\ge r\), by reflection in the perpendicular bisector of \(AP\). If \(h^2<0\) there is no witness; if \(h=0\), the circle intersections are tangent and \(r=1-d\) (the other tangency is outside the stated range). Both orientations would then have separation \(a/r=1+d>1\), so cannot coexist. For \(h>0\), vertices of different orientations and opposite signs have squared separation
\[
 (x'-x)^2+4h^2=2+2d^2-r^2>1.
\]
The strict inequality follows from \(r^2\le1-d^2\). Accordingly, if both orientations occur, both vertices must have the same sign, and neither orientation can contribute a second vertex. Their separation is \(x'-x=a/r\le1\), giving the mixed case. If only one orientation exists, at most two circle intersections exist. Each such third vertex determines exactly one \(d\)-pair for this short pair.

For the same orientation, two different vertices require \(h>0\) and \(2h\le1\). The axial distance from \(P\) to their vertical line is \(c=(a+r^2)/(2r)=\sqrt{1-h^2}\ge\sqrt3/2\). When \(d>\sqrt3/2\), \(r\le\sqrt a<1/2<c\); hence the point \(A\) is strictly inside the triangle joining \(P\) and \((x,\pm h)\), since its position is in the interior of the median. The inequality \(a+r^2\ge\sqrt3\,r\) has roots \((\sqrt3\pm\sqrt{4d^2-1})/2\). Its large-root branch is impossible for \(r<1/2\), giving the bound. If the diameter graph is a forest, the two unit neighbors cannot also have distance 1 (that would give a triangle), so in this case \(2h\le d\). The same calculation with \(c\ge\sqrt{1-d^2/4}\) gives the stronger bound \(r\le\sqrt{1-d^2/4}-(\sqrt3/2)d\). The two counts now follow from [batch 781](double-normal-witness-781.md): at least \(10+18-h_{\rm hull}\ge11\) distinct \(d\)-pairs have weak short witnesses and at least \(10+18-24=4\) have strict witnesses. Select one witness per \(d\)-pair and apply capacity two.

## The mixed-orientation case in one diameter tree

Assume the same ten-edge one-component residual as [batch 780](large-component-window-packing-780.md); in particular \(d>0.8956\). The two witness unit edges, directed from \(P,A\) to their respective other endpoints \(B,B'\), have short angular separation
\[
\delta=2\arcsin((r+D)/2)<\pi/2 .
\]
Indeed \(a\le r\le\sqrt a\), so \(r+a/r\le1+a=2-d^2<\sqrt2\) by monotonicity on that interval. In the particular common case that the oriented staircase puts \(A,P\) in the same bank, the two unit directions have this short separation in the lift. Their two crossed distances are both \(d\). They are nonunit, so the interval has at least two switches by the previous staircase crossing rule. On the other hand, every four-gap word without three equal successive moves has a crossing with at least two same-bank advances after the other bank's first advance (or its reversed/bank-swapped variant), as in the [palette proof](third-distance-781.md). This combinatorial criterion persists from a subword to the entire interval. The strictly decreasing crossed-distance argument there would give one crossed distance at most the third-largest, a contradiction. Consequently the interval has exactly three gaps, with word \(LRL\) or \(RLR\).

The bank moved just once advances between directions forming the middle gap, and that advance is parallel to the chord between the first and last unit directions, since \(AP\) and \(BB'\) are parallel. Directions of positive angular chords determine their angular midpoints on a lifted semicircle. The outer two gaps thus have the same angular size \(v\). If the middle gap is \(w\), the two bank displacements form the unordered pair \(\{r,D\}=\{4\sin(v/2)\cos((v+w)/2),2\sin(w/2)\}\). The formula alone does not assign the short side to a specific bank.

If instead \(A,P\) lie in opposite banks, the oriented separation in the lift is \(\pi-\delta\); the two pairs of length \(d\) are same-bank chords. The same-bank angularization bound gives \(4\arcsin(d/2)\le\pi-\delta\). At \(r=a\) this is an equality (because \(D=1\) and \((r+D)/2=1-d^2/2\)). No three-gap conclusion is asserted for this long-span case.
