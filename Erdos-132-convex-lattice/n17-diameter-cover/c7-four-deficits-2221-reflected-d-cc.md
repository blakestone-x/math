# Reflected seven-cycle: the D-short equals CC-skip-three shard

**Proposition.** If an exactly-four-deficit reflected \(\mathrm{ABCCBAD}\) diameter trunk satisfies \(q_d=f(c,c)\), a planar set containing it with at most eight distances cannot contain any additional point. This excludes the entire collision shard at seventeen points.

Use the [reflected rectangle](c7-four-deficits-2221-reflected-rectangle.md). Since \(r=\cos(a+b+c)>0\) and \(C=\cos c>1/2\), the equality \(4r^2=(2C-1)^2\) means \(C=r+1/2\). The other projected sign is impossible. Thus the rectangle coordinates depend on \(r\in(0,1/2)\) and the three positive radicals
\[
 T=\sqrt{1-r^2},\qquad U=\sqrt{1-4r^2},\qquad G=\sqrt{1-(r+1/2)^2}.
\]
The three radicands have exclusive simple zeros at \(1,-1/2,-3/2\), respectively. Their square classes in \(\mathbb Q(r)\) are therefore independent, and the field with these three radicals has degree eight; the norm of a nonzero expression is nonzero. Use the eight product monomials \(1,T,U,TU,G,TG,UG,TUG\) as basis and retain polynomial coefficients in \(r\).

## Finitely many label collisions, no complete-palette extension phase

The rectangle coordinates give eight distinct formal squared labels on this branch. For each difference of two such formal labels, apply the rational-polynomial norm by successively replacing \(a+b\sqrt D\) by \(a^2-Db^2\), one radical at a time. Rigorously isolate all real roots in \(0<r<1/2\), with any spurious conjugate roots kept until inspection. This gives fifteen possible palette-collision phases.

For a complete palette, the squared distances from a new point to the first three noncollinear anchors lie among the eight old labels. For each of the \(8^3\) assignments solve the linear equations obtained by subtracting the squared-distance equations, retaining the two Cramer numerators and their determinant. First project the absolute equation at the first anchor by the same exact norm. For each later anchor impose membership in the palette by subtracting its squared distance from the first absolute equation, so the tested conditions are linear in point numerators. Intersect the necessary norm-root projections in \(\mathbb Q[r]\) by gcd and lcm, keeping all identity branches and discarding only trajectories identically equal to a reference. Seven distinct final projection polynomials survive, and none has a real root in \(0<r<1/2\). Thus no complete-palette phase admits a new point.

## Exact checks at the collision phases

Use the actual positive radicals at an isolated real \(r\). To sign \(a+b\sqrt D\) with \(D>0\), use the separate signs of \(a,b\); when they are opposite, the answer is \(\operatorname{sgn}(a)\operatorname{sgn}(a^2-Db^2)\). This recursively reduces exact equality and order to rational polynomials. At the base, check the remainder modulo the irreducible \(r\)-factor for equality; otherwise refine the polynomial root's rational isolator until outward Horner evaluation gives strict sign. This identifies repeated deficits and exact palette groups without assuming that overlapping interval boxes are equal.

Of the fifteen phases, four have a repeated deficit and six have a complete palette, already excluded from extension. The last five have seven old labels. Enumerate three known-hit assignments at all 35 anchor triples, and add all 35 possible circumcenters, since an extra with fewer than three known hits would repeat its only novel distance at at least five anchors. Reject impossible equations by outward intervals and then check absolute hits, the exact number of novel labels, and coincident reference or duplicate points by the real-tower equality test. Each support has zero extra points. This proves the proposition.

**Replay.** `python c7-four-deficits-2221-reflected-d-cc.py | diff -u c7-four-deficits-2221-reflected-d-cc-replay.txt -` with Python 3 and SymPy 1.14. The printed decimal parameters only identify exact algebraic roots.
