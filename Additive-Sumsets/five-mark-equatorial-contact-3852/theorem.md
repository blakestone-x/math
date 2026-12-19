# Sharp equatorial-contact branch for the five-mark diameter problem

December 19, 2026 UTC. Independently audited. Let \(K_s\), \(0\le s\le1/2\), be the sheared three-dimensional unit body in [the five-mark diameter reduction](../five-mark-diameter-bounds-3827/theorem.md). Among admissible lattices with a basis containing two equatorial vectors (both have \(Y=0\)) which, together with either their sum or their difference, are contacts of \(K_s\), the exact minimum determinant is
\[
 \frac12\min\left\{\frac23,\frac3{5-2s}\right\}.
\]
The minimum is attained separately in both six-contact templates. Thus neither Minkowski template from [the orientation reduction](../five-mark-two-orientation-parameters-3836/theorem.md) can beat \(7/25\) with two basis-column contacts on the equator: the sharp branch minimum over all shapes is \(3/10\). This is a different branch from [3847](../five-mark-witness-contact-chamber-3847/theorem.md), and is not a claim about other branches or global optimality.

## Equatorial contacts and the first nonzero layer

Set \(U=X+Z,\ V=X-Z\). This coordinate change has determinant magnitude 2, and the equator is the square \([-1,1]^2\) in \((U,V)\). Change the sign of one equatorial basis vector, if needed, to make their difference the third contact. Pick a square edge containing each of the two vectors. Opposite parallel edges would give a difference with a coordinate of magnitude 2 and are impossible. If the edges coincide, the difference is a signed axial unit vector and the two vectors have area determinant of magnitude 1. If the edges are adjacent, temporarily reflect or swap square coordinates to write the two vectors as \((1,a),(b,1)\). The difference has coordinate magnitudes \(1-b,1-a\), requiring \(a,b\ge0\) and at least one of \(a,b\) zero. Again the area determinant has magnitude 1 and there is an axial unit vector. These statements transfer back to the original square coordinates.

It follows that the equatorial lattice has a basis \((1,0),(\alpha,1)\) after interchanging \(U,V\) if needed: the axial unit is primitive, since any subdivision would be in the open square, and the determinant prescribes the other vertical coordinate. The interchange preserves the equations of every horizontal section (it preserves \(|U+V|\) and \(|U-V|\)). Change the sign of the third lattice basis vector to make its height \(h>0\). The determinant in \((X,Y,Z)\) has magnitude \(h/2\).

At height \(h\ge0\), for \(h\le1\), the section is
\[
 |U|,|V|\le R=1-h/2,\qquad
 |U+V|\le P=2-(1+s)h,\qquad
 |U-V|\le Q=2-(2-s)h.
\]
This follows directly by expanding the two maxima in the sheared gauge. At \(h<1\), strict inequalities in this display describe points in the interior of the full body.

Write \(h_*=3/(5-2s)\) for \(0\le s\le1/4\) and \(h_*=2/3\) for \(1/4\le s\le1/2\). At height \(h_*\), one has \(R>1/2,\ P\ge Q\ge R\), \(Q-1/2<R\), and the section at \(V=1/2\) has horizontal interval
\[
 [1/2-Q,r],\qquad r=\min\{R,P-1/2\}.
\]
Indeed, intersect the three intervals in \(U\) from the displayed section. The width is \(R+Q-1/2=1\) in the first regime, where \(R\le P-1/2\); it is \(P+Q-1=1\) in the second regime, where \(P-1/2\le R\). These comparisons reduce to \((1/2+s)h_*\le 1/2\) and its reverse, respectively. The interval is therefore exactly \([r-1,r]\); the row \(V=-1/2\) is its negative by central symmetry.

If \(h<h_*\), every bound in the interval at \(V=1/2\) is strictly relaxed, so that row has width strictly greater than 1. The same holds at \(V=-1/2\), and at every row between them by convexity: the row at each intermediate height in \(V\) contains the corresponding weighted sum of the two intervals. Also \(|V|\le1/2<R\), so the open part of each such interval satisfies all strict section inequalities. Reduce the third basis vector modulo \((\alpha,1)\) to this range of \(V\), then modulo \((1,0)\) to the open interval of width greater than 1. The resulting lattice point has positive height and is strictly interior, a contradiction. Hence \(h\ge h_*\).

## Equality and a complete layer check

Use the three columns in \((U,V,Y)\)
\[
 b_1=(1,0,0),\quad b_2=(2r-1,1,0),\quad b_3=(r,1/2,h_*).
\]
Here \(1/2\le r<1\), so \(b_1,b_2,b_1-b_2\) are equatorial contacts; no nonzero equatorial lattice point is in the open square. Heights of magnitude at least \(2h_*\) exceed 1. At height \(h_*\) only the rows \(V=\pm1/2\) from \(V\in1/2+\mathbb Z\) can meet the section. On the positive row the horizontal coordinates are \(r+\mathbb Z\), and on the negative row they are \(1-r+\mathbb Z\). Neither intersects the open horizontal interval of its row, so the lattice is admissible, including the negative height layer by central symmetry. The columns \(b_3,b_3-b_1,b_3-b_2\) meet the corresponding interval endpoints and are contacts. This is exactly the difference-contact template, with the three extra guards automatically satisfied by admissibility. For the sum template use the unimodular basis \((b_1,-b_2,b_3-b_1)\). Its pair sums are \(b_1-b_2,b_3,b_3-b_1-b_2\); the last is the other endpoint at \(V=-1/2\). The full sum \(b_3-b_2\) is also a contact. At \(s=0\) the determinant is \(3/10\), and throughout the family it is at least \(3/10>7/25\).

Run **node check-equatorial.cjs** for exact rational section, determinant, contact and lattice-point regression checks. The layer proof above, rather than the finite regression range, establishes admissibility for every shape. The contact templates are classical; see [Betke–Henk, Lemmas 2.2–2.3](https://arxiv.org/abs/math/9909172). A targeted check found no matching statement for this family; no priority is asserted.
