# Three or more diameter components and the one-tenth threshold (3134)

Let \(S\) be a finite set of distinct points in the plane. Normalize the two greatest distinct distances to \(D>1\) and one. Join pairs at distance \(D\) in the diameter graph, and let \(h\) count its edge-bearing components. A selection consists of four distinct sites \(L,U,R,Y\) with
\[
 UL=UR=D,\qquad YL=YR=1,\qquad Y\text{ a diameter-isolate}.
\]
Its displacement is \(q=UY\). A distance is rare if its unordered-pair multiplicity is at most \(|S|\). Count a single edge as a star.

**Geometric theorem.** Suppose the diameter graph is a forest. In either of the following cases every selection has \(q<1/10\):

* \(h\ge4\);
* \(h=3\) and at least one edge-bearing component is not a star.

The selected component need not be the nonstar. No bound on the number of distances or sites, minimum separation, or multiplicity is required.

**Rarity corollary.** For \(h\ge3\), if any selection has \(q\ge1/10\) then there are at least two distinct rare distances. This includes orders 23 and 24 and equality at the threshold.

Indeed in a failure [2199] gives a forest, since \(h\ge3\) requires at least six sites. The geometric theorem would leave exactly three stars with arbitrary isolates, covered by the **all-deficit corollary** of [2183]. This last exclusion is about multiplicities, **not** geometry: the three-star examples in [3116] have selections with \(q>1/10\) and already have two rare distances.

The proof below isolates this sector of the angular method by a two-bin estimate on one three-edge path. It does not invoke a radial enumeration, any exclusion for smaller displacements, or a classification of cases with fewer components. It makes no separate novelty claim for the angular transfer.

## 1. Angular charges on original edges

Assume a selection with \(q\ge1/10\). Write \(x=LR\). In a forest \(0<x\le1\), as a third diameter would form a triangle. The feasible unit-circle intersection gives
\[
 q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},\qquad
 D^2=1+q^2+2q\sqrt{1-x^2/4}\ge1.01+.2\sqrt{1-x^2/4}.        \tag{1}
\]
The other choice is farther than one from \(U\), impossible for the isolate. Thus \(D^2\ge1.01+.1\sqrt3\), giving \(D>1.0877\).

Use the projective circle of directions, of circumference \(\pi\). Every diameter endpoint is strictly exposed by the diameter disk about a mate. Two disjoint diameters cross: their endpoints form a strict convex quadrilateral, and opposite sides have smaller sum than the diagonals by the strict triangle inequalities at the intersection of the diagonals. In particular any two diameter segments meet, and distinct diameters have distinct directions modulo \(\pi\).

Put
\[
 \psi=\arccos(1/D),\qquad \rho=\sqrt{1-1/D}.
\]
For diameter vectors from different components, orient the vectors so the angle between them is the smaller projective angle \(v\). Their sum has norm \(2D\cos(v/2)\). Exchanging heads expresses this sum using two cross-component segments of lengths at most one. Hence \(v\ge2\psi\); either arc between these directions costs at least \(2\psi\).

For \(h\ge4\), choose one edge of each of four different components. Their four successive gaps give
\[
                    \pi\ge 8\psi>8(.404)>22/7,
\]
a contradiction. The exact numerical comparisons are supplied in §2.

Suppose now that \(h=3\) and some component is not a star. Consider three consecutive edges of a simple diameter path, with fan turns \(a,b\) at its internal vertices. These are the smaller angles at the shared endpoints, in \((0,\pi/3)\) since the two-step chords are at most one. Ptolemy gives
\[
     D^2\le4D^2\sin(a/2)\sin(b/2)+D,\qquad ab\ge\rho^2.     \tag{2}
\]
Here the remaining three-step chord is at most one by acyclicity; the last inequality uses \(\sin v\le v\). Thus \(a+b\ge2\rho\).

To see that the angular charges are disjoint, take the short projective arc between two spokes at the same pivot. Any diameter with direction strictly inside this arc has a line meeting both spokes. A normal to that line projects the two other endpoints to opposite sides of the projected pivot. The line can therefore intersect both spokes only at the pivot. Its segment must contain that pivot, hence have it as endpoint by strict exposure. Consequently the two turn arcs of the three-edge path have disjoint interiors: if they went out on the same side of the common direction, one would strictly contain the other path-end direction, a diameter not incident to its pivot. No edge of a different component lies in either arc.

The two selected spokes define the angle \(t=2\arcsin(x/(2D))\). They are the extremes of their fan: the radius-\(D\) circle at \(U\) meets the closed unit disk at \(Y\) in the short arc with endpoints \(L,R\), and all diameter mates of \(U\) are in that disk. A strictly intermediate mate is a true leaf by [1964, §1][1964].

* If the selected component is not a star, one of \(L,R\) is a nonleaf. Otherwise every mate of \(U\) would be a leaf, giving a star. Extend that spoke by a further real edge to obtain a three-edge path containing the selection, say \(a=t\). Take one edge from each of the other two components. The path directions form a consecutive block among these five directions, so the three other gaps join different components. Therefore
\[
                       \pi\ge6\psi+t+\rho^2/t .               \tag{3}
\]
* If the selected component is a star, choose the three-edge path in a nonstar (any nonstar tree has such a path), take the two selected spokes and one diameter from the third component. By the same arc observation the path and the two spokes each form a consecutive block among these six directions. The three intercomponent gaps now give
\[
                       \pi\ge6\psi+t+2\rho .                  \tag{4}
\]

In both cases \(\pi\ge6\psi+2\rho\).

## 2. Exact two-bin contradiction

The bounds below use rational arithmetic. For \(D\ge1.0975\) we have \(\psi>.4246\) and \(\rho>.298\), giving \(6\psi+2\rho>7859/2500>22/7\). On each of the two remaining closed bins \([l,u]\), lower bounds \(\psi>B,\rho>r,t>A\) are as follows.

| \(l\) | \(u\) | \(B\) | \(r\) | \(A\) | \(6B+A+r^2/A\) |
|---:|---:|---:|---:|---:|---:|
| 1.0877 | 1.095 | .404 | .283 | .596 | 1880009/596000 |
| 1.095 | 1.0975 | .4195 | .294 | .424 | 66671/21200 |

Indeed, (1) implies
\[
 t\ge x/D \ \ge\ \frac{2\sqrt{1-25(u^2-1.01)^2}}{u} > A .
\]
To certify the first two bounds at each lower endpoint \(l\), including \(1.0975\), use
\[
 1-B^2/2+B^4/24-B^6/720>1/l,\qquad r^2<1-1/l.
\]
The polynomial is a lower bound on \(\cos B\) by the alternating series for \(0<B<1\); both \(\psi\) and \(\rho\) increase with \(D\). The [exact checker](verify.py) squares only nonnegative quantities in the span and scale comparisons.

Since \(A>r>0\), the function \(v+r^2/v\) increases on \(v\ge A\), and \(2r>r^2/A\). Thus both (3) and (4) require \(\pi>6B+A+r^2/A\), but each entry of the last column exceeds \(22/7\). All estimates started from the non-strict condition \(q\ge1/10\). This proves the strict displacement bound and finishes the argument.

[Source pins](sources.tsv) list the public references. The field of application of [2183] is the entire diameter graph with three stars, not a chosen subconfiguration. The proof does not assert two rare distances for arbitrary \(h\ge3\) without the stated displacement hypothesis.

~~~sh
sha256sum -c 3134.sha256
python3 -IB verify.py | diff -u replay.txt -
~~~

[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[3116]: https://github.com/blakestone-x/math/blob/b54b371aa31560c21ad3b24921208ada20faec3b/Erdos-132-convex-lattice/retained-roster-geometric-barrier-3116/theorem.md
