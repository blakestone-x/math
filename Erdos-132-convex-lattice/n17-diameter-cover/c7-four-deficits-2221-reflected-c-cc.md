# Reflected seven-cycle: the C-short equals CC-skip-three shard

**Proposition.** If an exactly-four-deficit \(\mathrm{ABCCBAD}\) diameter trunk satisfies \(q_c=f(c,c)\), a planar set containing it with at most eight distances cannot contain an additional point. In particular this complete collision shard is excluded at seventeen points. The other reflected collisions are not addressed.

Use the [reflected rectangle](c7-four-deficits-2221-reflected-rectangle.md). Equality gives \(C=\cos c=\cos(\pi/5)\). Put \(g=\sin(\pi/5)\), \(C=3/2-2g^2\), \(K=\mathbb Q(g)\), and retain the real parameter \(0<r<1/2\). The rectangle coordinates use just
\[
 T=\sqrt{1-r^2},\qquad U=\sqrt{1-(C+r-1/2)^2},
\]
besides the fixed algebraic constants \(C,g\). Work in the biquadratic field \(K(r)(T,U)\) in the basis \(1,T,U,TU\) over \(K(r)\). The two radicands have simple, disjoint linear zeros in \(K[r]\), so neither nor their product is a square. This proves independence and that the field norm of a nonzero expression is nonzero. All symbolic constructions below use polynomial coefficients in \(r\) and clear Cramer determinants rather than introduce poles.

## Exact phase generation

The trunk coordinates give eight distinct formal squared labels. For a nonzero expression
\[
 F=a+bT+cU+dTU,
\]
use the quadratic norm in \(T\) followed by the one in \(U\):
\[
 N(F)=(a^2+B c^2-A(b^2+B d^2))^2
        -4B(ac-Abd)^2,\quad A=T^2,\ B=U^2.
\]
Then norm from \(K\) to \(\mathbb Q\) by flipping \(g\), and afterwards interchanging the two roots \(g^2\) and \(5/4-g^2\). This uses \(16g^4-20g^2+5=0\). Rigorously isolate all resulting real roots in \(0<r<1/2\), including roots from conjugate branches and then filtering on the physical branch. Applying this to all pairwise differences of the eight formal labels gives twelve possible palette-collision phase rows.

For a complete palette, a new point has three known hits to the first three anchors. Each of the \(8^3\) assignments gives a Cramer numerator pair and determinant from subtraction of squared distances. Project its first absolute equation via \(N\). Skip only trajectories identically equal to a reference. At each remaining anchor require one of the eight labels, written by subtraction from the first absolute equation, so these are linear in the point numerator. Intersect the first norm projection with the union at each anchor, using gcd and lcm in \(K[r]\); keep unconstrained cases when a tested equation is an identity. Every nonreference assignment has a nonzero final constraint. Norm and isolate the nine remaining projection polynomials. They give only two real full-palette extension phase rows; their union with the collision rows consists of thirteen phases.

## Physical signs and all finite caps

For each isolated phase use the true positive radicals \(T,U,g,\sqrt5\). Exact equality and inequality are decided recursively in this real radical tower: to sign \(a+b\sqrt{D}\) with \(D>0\), use the signs of \(a,b\); if they are nonzero and opposite, the answer is \(\operatorname{sgn}(a)\operatorname{sgn}(a^2-Db^2)\). Reduce first through \(T,U\), then \(g=\sqrt{(5-\sqrt5)/8}\), then \(\sqrt5\). At the base a rational polynomial in \(r\) vanishes exactly when its remainder modulo the isolated root's irreducible factor is zero. Otherwise its exact sign is found by refining the rational isolator until Horner evaluation gives strict sign. This identifies repeated deficits and merges only exactly equal squared lengths; it never treats interval overlaps as equalities.

Four of the thirteen phases have repeated deficits. Five have a complete eight-label palette and no full-palette extension projection. The last four are genuine support checks: two have seven old labels and two have eight. For a seven-label support, reconstruct all candidates from three known hits at every anchor triple, and include all 35 triple circumcenters for a candidate whose sole novel distance is repeated at at least five anchors. For an eight-label support, one triple suffices. First reject impossible conditions by outward interval enclosures; confirm absolute hits, exact palette membership, references and duplicates using the exact real-tower equality routine, cross-multiplying determinants. Each of these four supports admits zero extra points. This concludes the shard.

**Replay.** `python c7-four-deficits-2221-reflected-c-cc.py | diff -u c7-four-deficits-2221-reflected-c-cc-replay.txt -` with Python 3 and SymPy 1.14. The printed decimal parameters only identify exact algebraic roots.
