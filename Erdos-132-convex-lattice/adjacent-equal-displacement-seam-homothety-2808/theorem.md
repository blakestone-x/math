# Adjacent equal-displacement seams form a homothetic copy

Normalize the two largest distinct distances in a finite set of distinct planar sites to \(D>1\) and \(1\). Suppose its diameter graph is a forest. A **selected seam** at a pivot \(X\) consists of an original diameter-isolate \(Y_X\) at distance one from each of two distinct original diameter mates of \(X\). Its displacement is \(XY_X\).

**Theorem.** Fix \(q>0\). Let \(V\) be the pivots with a selected seam of displacement \(q\), and join two such pivots if their original distance is \(D\). For every connected component \(V_0\) of this graph with at least two pivots, the selected isolates form an exact homothetic copy:
\[
                     Y_X=\lambda X+b\quad(X\in V_0),
                \qquad \lambda=\frac{1-q^2}{D^2}\in(0,1)              \tag{1}
\]
for a common translation vector \(b\) on that component. In particular the isolate is unique at each selected pivot. The vectors \(b\) need not agree for different components.

Let \(m\) denote the actual minimum distance. It follows that distinct pivots of \(V_0\) are separated by at least \(m/\lambda\). In the two-component order-21 counterexample branch of [2795][min], take \(q=m\) and \(w\) as there. Any pair of pivots in the same component with length at most \(w/\lambda\) must have distance exactly \(m/\lambda\), because \(m\) would be the only realized length through \(w\). In particular, if three selected pivots occur consecutively on a diameter path, their first and last pivots are the actual extreme mates of the middle one, of common mate span \(\ell\), so either \(\lambda\ell=m\) or \(\lambda\ell>w\). These are restrictions only, not a two-rare-distance theorem.

## 1. The actual extreme mates

An endpoint of a diameter is strictly exposed by the projection in the direction away from its mate. In particular any two vertex-disjoint diameter edges cross properly. In fact their four endpoints form a strict convex quadrilateral; if the edges were opposite sides, the sum of the diagonals would be strictly greater than \(2D\) by the strict triangle inequalities meeting at their intersection.

The rays to all diameter mates of one pivot lie in an arc of width at most \(\pi/3\): pairwise minor angles are at most \(\pi/3\); lift them around one chosen ray to \([-\pi/3,\pi/3]\) and use the extreme separation. Any mate strictly between the extreme rays is a degree-one vertex of the original forest. Otherwise its additional diameter edge is disjoint from both extreme spokes, except for the cases that make a diameter triangle. As a segment from a point strictly inside their convex angular wedge, this edge cannot cross both bordering rays. Yet two disjoint diameters must cross, a contradiction.

For a selected seam \(Y_X\), put the two unit-supporting mates \(L,R\) at symmetric positions on a chord of the radius-\(D\) circle about \(X\), with span \(\ell=LR\). We have \(0<\ell\le1\): equality with \(D\) would create a diameter triangle. The two possible unit-circle intersections on the perpendicular bisector are at distances
\[
       H-f,\ H+f\ \text{ from }X,\qquad
       H=\sqrt{D^2-\ell^2/4},\qquad f=\sqrt{1-\ell^2/4}.
\]
Both are on the ray from \(X\) to the chord midpoint. Since \(H>f\ge\sqrt3/2\), the far one is beyond unit distance from \(X\), impossible because \(Y_X\) is an isolate. Hence \(q=H-f\) and \(H=(D^2-1+q^2)/(2q)\). All original diameter mates of \(X\) are inside the unit disk about \(Y_X\) (a distance above one would make \(Y_X\) active). That disk cuts the diameter circle in exactly the minor arc with endpoints \(L,R\), since its center lies on the midpoint ray at positive distance from \(X\). Therefore \(L,R\) are the actual extreme mates and \(Y_X\) is unique at that pivot.

## 2. One edge, then a connected run

Consider adjacent selected pivots \(X,X'\) at distance \(D\). As each is a nonleaf, it is an actual extreme mate of the other by §1. Write \(T\) for the other extreme mate of \(X\) and \(T'\) for the other extreme mate of \(X'\). The spokes \(XT\) and \(X'T'\) are disjoint (a common mate would be a diameter triangle), so they properly cross. Thus \(T,T'\) lie on the same open side of line \(XX'\); rays making zero angle with the line cannot be distinct mates in the short fan. Let \(e=(X'-X)/D\) and let \(n_0\) be the perpendicular unit vector pointing to that side. The common \(q\) gives the same \(H=(D^2-1+q^2)/(2q)\) at both pivots. With \(c=H/D\) and \(s=\sqrt{1-c^2}>0\), midpoint geometry gives
\[
   Y_X=X+q(ce+s n_0),\qquad
   Y_{X'}=X'+q(-ce+s n_0).
\]
Thus \(Y_{X'}-Y_X=(D-2qc)e=(1-q^2)e/D\).

To see that the factor is strictly positive, the four endpoints of the crossing spokes obey Ptolemy's inequality. The products of opposite sides are at most \(D\) and \(1\), in some order: there can be at most one more diameter edge on the four endpoints, since otherwise they form a cycle. This gives \(D^2\le D+1\), and hence \(D<\sqrt3\). With \(\ell\le1\) the near-intersection expression gives \(q\le\sqrt{D^2-1/4}-\sqrt3/2<1\). So (1) follows on the edge, and \(0<\lambda<1\). Along the edges of a connected component the same constant \(\lambda\) makes \(Y_X-\lambda X\) constant. This proves (1), distinctness of the selected isolates within the component, and the lower bound \(m/\lambda\) for distinct pivot distances.

In the cited two-component order-21 branch, \(q=m\) and no other actual label lies through \(w\). Thus if a pivot pair has distance at most \(w/\lambda\), its isolate pair realizes an actual positive length at most \(w\), which must be \(m\). For three consecutive selected pivots, both end pivots are nonleaf mates of the central one, hence its two extreme mates. Their distance is \(\ell\), giving the stated alternatives. \(\square\)

The homothety argument is elementary and does not use the order-21 case analysis. The final application uses only the stated, already audited [2795] geometric and palette scope. Contrast with a typical local angular bound: (1) gives **all** pair distances on a consecutive run, not just adjacent distances.

[min]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
