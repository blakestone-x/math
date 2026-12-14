# Twelve-site minimum-contact saturation and its strict seam-free rarity applications (3075)

> **Scope correction (batch 3080):** The local twelve-site classification is unchanged. The rarity applications below require that no original minimum pair joins an active site to an unsupported isolate; the condition is automatic when \(m\le D-1\). The original application inadvertently omitted active–unsupported pairs. See [the erratum](ERRATUM.md).

**Local theorem.** Let \(Q\) have twelve distinct planar sites at mutual distances at least \(m>0\). If at least 24 unordered pairs in \(Q\) have distance \(m\), the sites, up to similarity and reflection, are precisely the triangular-lattice sites in
\[
 0\le x,y\le3,\qquad 1\le x+y\le4,
\]
where the unit lattice axes have angle \(60^\circ\) (lattice spacing \(m\)). In particular at most six sites can be strictly exposed by linear functionals on \(Q\).

**Rarity applications.** Normalize the two largest realized lengths of the original set to \(D>1\) and one; write \(m\) for its minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Suppose \(m<w\) and no original diameter isolate has actual unit contacts to distinct diameter mates of an original pivot. Assume also that no original minimum pair joins a diameter-active site to an unsupported diameter isolate. This extra condition holds if \(m\le D-1\): a diameter mate \(R\) of the active site and the unsupported isolate \(X\) satisfy \(|R X|<1\), so if their active–unsupported pair had length \(m\), the triangle inequality would give \(D<m+1\). With exactly four original edge-bearing diameter components:
* at order 23, the case with at least five unsupported diameter isolates is impossible for a failure of two rare lengths;
* at order 24, the 12-active case is impossible for a failure of two rare lengths.

Here rare means at most the original order many unordered pairs, and unsupported means no actual unit partner. Neither assertion uses a palette cap. The order-24 case with 11 active vertices is not claimed.

## Proof of the local theorem

The contact graph at distance \(m\) has a planar straight-line drawing. At a proper crossing, choose the closer endpoint of each segment to that crossing. Both distances to the crossing are at most \(m/2\), so strict triangle inequality for noncollinear segments forces the two endpoints to be closer than \(m\). A vertex in the interior of a contact edge, or an overlap between distinct contact edges, also puts two distinct sites closer than \(m\).

Use Harborth's bound \(c(v)=\lfloor3v-\sqrt{12v-3}\rfloor\) on such contact graphs [Harborth]; this includes \(c(1)=0\) and is the bound used in [2778 Theorem A][2778]. Here \(c(12)=24\). For \(v=1,\ldots,12\), the caps are \(0,1,3,5,7,9,12,14,16,19,21,24\). In a disconnected graph split the sizes into one component and its nonempty complement. For \(k=1,\ldots,6\) the values \(c(k)+c(12-k)\) are \(21,20,19,19,19,18\); the complementary group need not itself be connected. Thus the graph is connected. If there were a cut vertex, split the components left by its deletion into two nonempty groups, and restore the vertex on each side. The group sizes sum to 13, both are at least 2, and for smaller size \(k=2,\ldots,6\) the caps sum to \(22,22,21,21,21\), again below 24. The graph is therefore 2-connected. In particular all face boundaries, including the outer boundary, are simple cycles.

For outer length \(\ell\) in edges, Euler gives 13 bounded faces. Their edge incidences total \(48-\ell\); at least \(\ell+4\) of the faces are triangles, since all other faces need at least four incidences. Thus \(\ell\le9\). If \(3\le\ell\le8\), disjoint equilateral triangle interiors give polygon area at least \((\ell+4)\sqrt3\,m^2/4\), exceeding the planar isoperimetric upper bound \(\ell^2m^2/(4\pi)\). Indeed \(\ell^2/(\ell+4)\) increases on positive arguments and \(\pi\sqrt3>64/12\), as follows already from \(\pi>3.14,\sqrt3>1.73\). Hence \(\ell=9\), and every bounded face is an equilateral contact triangle.

The open interior of the simple outer polygon is connected; generic polygonal arcs between face interiors can be taken to avoid all original vertices and cross internal edges transversely. Thus the bounded face dual along shared edges is connected. Put one equilateral face in the triangular lattice. Across each shared edge the next equilateral face is the reflection through the edge line, and its third vertex is again in that lattice. Every original site is a vertex of a bounded face (the embedded graph is 2-connected), and lies in the closed polygon. It follows that all sites belong to this single triangular lattice.

Let the integer lattice coordinates be \(x,y,z=x+y\). On every polygon edge the sum of the absolute changes of these coordinates is exactly two. The variation of each coordinate along the whole closed polygon is at least twice its width. Coordinate extrema of the sites occur on the boundary, since each linear functional attains its maxima and minima over the polygon there. Consequently the three nonnegative integer widths sum to at most nine. Denote the widths in increasing order by \(a,b,c\). Any two of the three coordinates determine a unique lattice point. If \(a\le1\), then \(b\le4\) and there are at most \((a+1)(b+1)\le10\) points; if \(a=b=2\), at most nine. If \(a=2,b\ge3\), the width sum forces \(b=3,c\le4\), and twelve sites would have to fill the corresponding \(3\)-by-\(4\) coordinate box. The third coordinate is a signed sum of the chosen two, so that full box would have width \(2+3=5\), a contradiction. Thus all three widths equal three.

Translate the \(x,y\) box to \(\{0,1,2,3\}^2\). Its consecutive diagonal sizes are \(1,2,3,4,3,2,1\); twelve sites fit inside a width-three diagonal interval only by filling all the points on diagonals 1 through 4 or 2 through 5. The two possibilities are exchanged by \((x,y)\mapsto(3-x,3-y)\). In the first possibility the hull vertices are \((0,1),(1,0),(3,0),(3,1),(1,3),(0,3)\), all actual sites. This gives exactly six strictly exposed sites and proves the local theorem.

## Application to the original counts

Suppose there were a failure. By [3072], the diameter graph is a forest and the original \(m\)-multiplicity is at least \(n+1\); in the stated four-component branch its active count \(a_0\) is 11 or 12, with 12 possible only at \(n=24\). Use exactly the original quantities of [3072]: \(i\) pins, \(B=n-a_0-i\) supported isolates, \(\beta\) multiedge components, \(u\) omitted leaves, \(c_0\) actual cut endpoints, \(r\) occupied jumps, \(j\) noncut doubles, and \(s_\star\) multiedge stars. Its original inequalities give
\[
 2i\le n-1-a_0-\beta-u-c_0+r,\qquad
 B-c_0\ge j\ge1+\beta+u+i-r,\qquad c_0\ge2r,\quad\beta\ge1.
\]
For \(n=23,i\ge5\), we have \(a_0=11\). Equality in the first inequality then forces \(i=5,\beta=1,u=c_0=r=0\). For \(n=24,a_0=12\), [3072] supplies exactly the same values. The sole multiedge component is a nonstar in both cases, so \(s_\star=0\). Consequently \(B=j=7\) and there are exactly twelve diameter isolates.

The original minimum bounds in [3072] give at most \(u+s_\star=0\) minima on two active sites and at most \(B-c_0-j=0\) active–supported minima. Active–unsupported minima are excluded by the extra hypothesis; they do not fall under the active–supported bound. Thus **all** original minimal pairs lie on the twelve isolates. This alone rules out the \(n=24,a_0=12\) case by \(c(12)=24<25\).

At \(n=23\), apply the local theorem at the same original \(m\) to the twelve isolates. If \(X\) is any one of the seven supported isolates, choose an original active unit support \(R\). For every other isolate \(Y\), \(|Y-R|\le1\): \(Y\) has no diameter partner and all realized lengths below \(D\) are at most one. Therefore
\[
 (X-R)\cdot(X-Y)\ \ge\ |X-Y|^2/2\ >0.
\]
Each supported isolate is strictly exposed among **all** twelve isolates, contradicting the local cap of six. This argument does not transfer rarity or counts to any other subset. No originality or external review is asserted.

The companion exact-arithmetic checker verifies the contact-cap and width arithmetic only; it is not a proof dependency.

[Harborth]: H. Harborth, *Lösung zu Problem 664A*, Elemente der Mathematik 29 (1974), 14–15. https://www.e-periodica.ch/digbib/view?pid=edm-001%3A1974%3A29%3A%3A20#20
[2778]: https://github.com/blakestone-x/math/blob/b744d09d8d0fcc20ed7489d0ebc9488f0fb4f52b/Erdos-132-convex-lattice/strong-minimum-contact-and-p9-2778/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
