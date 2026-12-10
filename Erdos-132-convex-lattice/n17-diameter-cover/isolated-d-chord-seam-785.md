# Isolated second-distance chords and a stronger seam in one diameter tree

In the 17-point Erdős #132 residual, normalize the diameter to 1 and write \(d<1\) for the second-largest distance. Suppose the diameter graph has exactly one nontrivial component, a tree on \(m+1\) vertices, with \(7\le m\le10\), and assume the subcubic staircase conditions of [batch 780](large-component-window-packing-780.md). Let \(h\) be the number of strict hull vertices. A vertex is called isolated if it has no diameter edge. Define
\[
 Q=2\arccos((1+d)/2),\quad H=2\arccos d,\quad
 \beta=\arccos((3d^2-1)/(2d)).
\]
Use the coefficient \((A,B)\) from batch 780: respectively \((2,0),(1,1),(0,2),(2,1)\) as \(m=7,8,9,10\).

**Theorem.** There are at most \(\max(0,h-m-2)\) pairs at distance \(d\) with two isolated endpoints. If even one such pair exists, then
\[
                          A Q+B H+2\beta<\pi.
\]
The resulting approximate lower thresholds on \(d\) are \(0.853962,0.878867,0.898005,0.917915\) respectively. In particular the ten-edge case has at least 13 of its at least 18 second-distance pairs touching the diameter tree, at least 14 if \(h\le16\); below the exact ten-edge threshold every one touches it. This does not exclude the entire case.

## Strict double normals and counting chords

The signed projection of a point \(P\) on the directed axis of a pair \(UV\) of length \(d\), measured from \(U\), is
\[
 x=\frac{|UP|^2-|VP|^2+d^2}{2d}.
\]
If \(P\notin\{U,V\}\) and \(x\le0\), then \(|VP|^2\ge d^2+|UP|^2>d^2\), so \(VP\) is a diameter. If \(x\ge d\), the symmetric argument gives diameter \(UP\). Consequently a second-distance pair with two isolated endpoints is a **strict double normal**: every other point projects strictly between its endpoints. Thus each endpoint is a strict hull vertex. Any diameter pair is also a strict double normal; by the crossing fact used in [Pach–Swanepoel](https://arxiv.org/abs/1404.2624), two disjoint planar strict double normals cross. To see this directly, their four endpoints are extreme in their own convex quadrilateral, since each endpoint is the strict extremum for projection along its own segment. If the two segments do not cross, they are opposite sides. The two strip conditions give acute angles at all four vertices of the quadrilateral, impossible.

If one isolated chord exists, it crosses every edge of the diameter tree. The two sides of its line therefore give a bipartition of the active vertices; by connectivity this is the unique bipartition up to interchange. In cyclic hull order each color class is now contiguous among the active vertices, and every possible isolated chord joining two strict hull vertices and crossing all diameter edges must join the **same two interbank gaps**. If those gaps have \(p,q>0\) isolated vertices, index them in cyclic order within each gap. Chords \((i,j)\) and \((i',j')\) with \(i<i'\) and \(j>j'\) would be disjoint and not cross, so cannot coexist. Hence all chord index pairs sorted lexicographically are weakly increasing in both coordinates; consecutive distinct pairs increase at least one. There can be at most \(p+q-1\le h-(m+1)-1=h-m-2\). If no chord exists there is nothing to bound. All active vertices are strict hull vertices.

## Extra seam charge

Direct the unit edges from one side of the line of an isolated chord \(UV\) to the other. Each edge crosses that line, so the unit directions lie in the common open half-plane between the chord direction and its negative. The resulting orientation agrees with the staircase directions up to global reversal, by uniqueness of the tree's bipartition. Therefore the difference \(T\) between its first and last lifted unit directions is the staircase span in batch 780; this does not depend on which unused boundary in the complementary gap is taken as the seam.

Orient the \(d\)-chord vector \(v\) as the left boundary of this half-plane, and use \(-v\) as the right boundary. For either extreme unit vector \(u\) and its corresponding boundary vector \(v\) or \(-v\), their sum equals the sum of the two crossed displacement vectors. These crossed pairs have an isolated endpoint, so each has length at most \(d\). If \(\delta\) is the angle between these directions, then
\[
 1+d^2+2d\cos\delta=|u+(\pm v)|^2\le4d^2.
\]
In particular \(d>1/3\) (equality would force opposite directions despite both boundary gaps being strictly below \(\pi\)), and each boundary gap is at least \(\beta\). Their sum and \(T\) total \(\pi\). Batch 780 gives the strict estimate \(T>AQ+BH\), proving the desired inequality. As \((3d^2-1)/(2d)<d\) for \(d<1\), this charges strictly more than the old \(H\). All terms on its left side decrease strictly with \(d\in(1/3,1)\), so the exact equality defines the stated unique thresholds in that interval.

## Two local consequences

* If a \(d\)-pair \(AB\) has an **interior** endpoint \(A\), choose a point \(P\) with strictly negative projection along \(AB\) from \(A\); such a point must exist because \(A\) is interior. Then \(BP=1\) and \(AP^2<1-d^2\). Thus no second-distance edge can join two interior vertices, and all second-distance neighbors of an interior vertex are active. For a non-extreme boundary vertex the same reasoning with nonpositive projection gives a weak witness.
* For \(d>\sqrt3/2\), a same-orientation double from [batch 783](witness-capacity-783.md) with diameter endpoint \(P\) uses the **two angularly extreme** diameter neighbors \(B,C\) of \(P\). Indeed the short endpoint \(A\) lies strictly in triangle \(PBC\), on the median and hence on the ray bisecting the two unit directions. All diameter directions at \(P\) lie within angle \(\pi/3\) of one another (from their length-one endpoints' pairwise distances being \(\le1\)). A third diameter neighbor outside the arc \(BC\) would be farther from \(A\) than \(B,C\), because on the unit circle about \(P\) this distance strictly increases with unsigned angle away from \(PA\) up to \(\pi\). It would thus be at distance \(1\) from the interior point \(A\), impossible. A fixed \(P\) supports at most one such doubled short pair, because at most one intersection of the two radius-\(d\) circles about \(B,C\) lies inside triangle \(PBC\) (the other lies on the opposite side of \(BC\)). No short-bank ordering or claim about mixed witnesses is used.


## Extra charge for multiple isolated chords

Let \(\ell\ge1\) be the number of isolated \(d\)-chords and \(s\) the minimum distance in the configuration. The following strengthened inequality holds:
\[
       AQ+BH+2\beta+(\ell-1)\,2\arcsin(s/(2d))<\pi.
\]
Indeed, orient each chord so that its direction \(\gamma\) is the left boundary of the common half-plane of oriented unit edges. Let their extreme angles be \(t_{\min},t_{\max}\) in the given lift. As above, each \(\gamma\) belongs to \([t_{\max}-\pi+\beta,t_{\min}-\beta]\), of length \(\pi-T-2\beta\). It remains to show that two such oriented chord directions, with separation \(\delta\), have \(\delta\ge2\arcsin(s/(2d))\).

For \(\delta\ge\pi/2\) this is automatic because \(s\le d\). Otherwise, consider disjoint chords. They cross; put the crossing at the origin and write their initial endpoints \(-a u,-b v\) for unit direction vectors \(u,v\), where \(d\ge a\ge b>0\) after relabeling. Projection of \(-au\) on the second chord from \(-bv\) gives \(b-a\cos\delta\ge0\) by its strip. Consequently the squared distance between the two initial endpoints satisfies
\[
 a^2+b^2-2ab\cos\delta\le2a^2(1-\cos\delta)\le4d^2\sin^2(\delta/2);
\]
the first inequality uses monotonicity in \(b\) on \([a\cos\delta,a]\). The minimum distance is therefore at most \(2d\sin(\delta/2)\). If the chords share an endpoint, this endpoint must have the same role in both orientations: opposite roles would place the other endpoint of one chord strictly outside the other's strip when \(\delta<\pi/2\). The two noncommon endpoints then have distance exactly \(2d\sin(\delta/2)\). This proves separation in all cases. Ordering the \(\ell\) chord directions in their seam interval gives \((\ell-1)2\arcsin(s/(2d))\le\pi-T-2\beta\); batch 780's strict lower bound on \(T\) completes the proof.