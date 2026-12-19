# The upper five-mark shape sector starting at \(4/21\)

December 19, 2026 UTC. Independently internally audited and exactly replayed. For the five-mark family \(K_s\) let \(\Delta(s)\) denote its critical determinant. An exact six-contact census and rational subdivision give \(\Delta(1/3)\ge38/125\). The diagonal inclusions of the center certificate yield
\[
 \Delta(s)\ge7/25 \quad(4/21\le s\le47/105),\qquad
 \Delta(s)>7/25 \quad(4/21<s<47/105).
\]
Combining with the [already certified center interval](../five-mark-global-upper-sector-and-elimination-3949/theorem.md) \([13/35,1/2]\) gives \(\Delta(s)\ge7/25\) throughout \([4/21,1/2]\), strictly for \(s>4/21\). The initial interval and any possible competitor at smaller positive parameters are not covered by this reduction.

## Fixed one-third certificate

Use \(A=12B\) for the physical basis \(B\) and write \(Q=12K_{1/3}\). The vertices are \((\pm12,0,0),(0,0,\pm12)\), and \((\pm4,\pm12,\pm2)\) with independent signs in the last group. This follows from the \(|Y|=y\) section description as the Minkowski sum of its rectangle \([-(1-s)y/2,(1-s)y/2]\times[-sy/2,sy/2]\) and a radius \(1-y\) diamond. The 18 facet normals, all with right-hand side \(144\), are
\[
(\pm12,\pm6,\pm12),\quad(\pm12,\pm8,0),\quad
(0,\pm10,\pm12),\quad(0,\pm12,0).
\]
In contrast to the center certificate, interchange \(X,Z\) is **not** a symmetry of this fixed shape: the checker uses only the eight continuing sign reflections as spatial moves. The unimodular relabelings of the same two Minkowski contact sets are unchanged. The raw projection pool is 829,536 plus and 416,832 minus, giving 17,422 and 2,316 spatial/contact orbit representatives. The checker verifies orbit coverage, includes all contact bases without any determinant cap, and constrains all guards simultaneously using a union of facet halfspaces as in the center and endpoint certificates. There are 509 plus and 2,696 minus nonempty final sectors, all of contact rank six, after exact Gaussian elimination and active-set clipping that does include rank-drop cases.

The same symmetric determinant trilinear form \(T\) applies. If an affine sector has integer homogeneous vertex matrices \(V_i/w_i\) with positive \(w_i\), orient by the vertex determinant sign \(\epsilon\), checked uniform across the vertices. The physical signed cubic coefficients are \(\epsilon T(V_i,V_j,V_k)/(6\cdot12^3w_iw_jw_k)\). The minimum of the 192,380 original coefficients is \(17519/60750\), but subdividing every failing polytope in its longest free-coordinate range at the exact rational midpoint increases the verified lower bound. Both closed children are covered using exact rational active-set clipping, and every accepted leaf requires all triple coefficients at least \(38/125\). The replay visits 4,039 cells, with 3,622 accepted leaves and maximum depth 8. It stops with an error rather than accepting an unresolved subdivision. Since the coefficients enter the determinant of a convex combination with nonnegative weights summing to one, the claimed one-third bound follows.

## Shape interval by exact inclusion

For \(s_0\le s_1\), diagonal \(Y\)-rescaling gives \(\Delta(s_0)\ge(2-s_1)\Delta(s_1)/(2-s_0)\) and \(\Delta(s_1)\ge(1+s_0)\Delta(s_0)/(1+s_1)\). These follow by locking the coefficient of \(Y\) in the corresponding \(Z\)- and \(X\)-facet forms while reducing the remaining coefficients. Insert \(s_1=1/3\) in the first inequality for \(s\le1/3\), and \(s_0=1/3\) in the second for \(s\ge1/3\). Comparison against \(7/25\) gives \(s\ge 2-(5/3)(38/35)=4/21\) and \(s\le(4/3)(38/35)-1=47/105\), respectively, with strict inequalities in the interior of the combined interval. The center threshold \(13/35\) is strictly below \(47/105\), so the intervals overlap.

Run `node check.cjs`. The standalone checker relies only on exact small integer geometry and BigInt rational sector arithmetic. This is not a solution for all positive parameters.