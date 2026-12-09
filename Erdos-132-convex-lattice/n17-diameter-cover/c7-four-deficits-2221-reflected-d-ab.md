# Reflected seven-cycle: the D-short equals AB-skip-three shard

**Proposition.** An exactly-four-deficit \(\mathrm{ABCCBAD}\) seven-cycle diameter trunk satisfying \(q_d=f(a,b)\) cannot admit any further point in a planar set with at most eight distances.

Use the exact [one-parameter midpoint model](c7-four-deficits-2221-reflected-five-models.md), \(r\in(1/4,1/2)\), \(T=\sqrt{1-r^2}\), \(Q=\sqrt{4r^2-1/4}\), \(k=1/2-r\), \(h=T-Q\), \(D=k^2+h^2\), \(V=\sqrt{D(4-D)}\), with scale \(2D\). The two base radicands have disjoint simple roots. The third lies in the product subfield \(\mathbb Q(r)(TQ)\), where its norm is
\[
 4(2r-1)^2(4r^2+3r+1)(r-1)(2r+1)(8r^2+2r-5).
\]
This is nonsquare by its odd root at \(r=1\), so the full radical tower has degree eight by the argument in the model note. The arithmetic uses polynomial coefficients and the eight product basis elements.

There are eight distinct formal trunk labels. Project every pairwise label difference by repeated quadratic norms and isolate all parameter roots in \(0<r<1/2\). This gives fourteen collision rows. Before assuming a palette is complete, include each collision row independently.

For a complete palette, assign three old labels to the first three anchors and reconstruct by Cramer numerators from subtracted squared distances. The first absolute equation and each later anchor membership condition give necessary norm-root sets. Intersect across anchors and take the union over each anchor's eight possible labels, using rational polynomial gcds and lcms. The checker omits only trajectories identically equal to an anchor, and retains identity incidence conditions without adding a constraint. A factor is discarded by the physical root prefilter only if exact root counting finds no root in \([1/4,1/2]\). To speed gcds, it first tests modular coprimality at \(1009\) when all coefficient denominators and both leading coefficients are nonzero modulo that prime. Coprimality there implies rational coprimality by the multiplicative Gauss valuation and leading-degree preservation; otherwise it computes the rational gcd. The two resulting projection polynomials give two extension phase rows, both already in the fourteen-row collision list.

Use recursive real radical signs as in the [C-short \(=CC\) shard](c7-four-deficits-2221-reflected-c-cc.md) at each isolated phase. One row is outside the parameter radius, seven are outside the physical curve inequalities \(C>1/2,\gamma>0\), and one has repeated deficits. Four are complete eight-label supports with no extension phase. The only remaining support has seven distinct old labels. Enumerate all three-known-hit assignments at all 35 noncollinear anchor triples and all 35 circumcenters; the latter cover a point whose sole novel length occurs at five or more anchors. Check absolute hits and the palette with outward intervals and exact radical equality, and remove references and duplicates by cross-multiplying determinants. The support has zero additional points. Thus the whole collision shard is excluded when an extension exists.

**Replay.** `python c7-four-deficits-2221-reflected-d-ab.py | diff -u c7-four-deficits-2221-reflected-d-ab-replay.txt -` with Python 3 and SymPy 1.14.
