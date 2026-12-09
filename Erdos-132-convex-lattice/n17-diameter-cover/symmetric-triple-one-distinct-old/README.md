# An antipodal triple with five old distances: the one-old-radius outside endpoint

**Theorem.** Let the diameter graph of a finite planar set be exactly four disjoint edges. Normalize the diameter to 2. Suppose three edges have midpoint 0 and endpoints
\[
E=\{\pm(1,0),\pm(c,d),\pm(c,-d)\},\qquad c,d>0,\quad c^2+d^2=1,
\quad c\notin\{1/2,1/\sqrt 2\}.
\]
Call the distances determined by these anchors old. If the fourth diameter \(PQ\) has an outside endpoint \(|P|>1\) whose six distances to the anchors include exactly one distinct old value, then a set with at most eight distances has only eight points. The old value can occur more than once. This closes the stated sector for size 17. There are six exact physical endpoint cores in the checked normalization, so merely excluding an eight-point core would be false.

The deterministic exact files are `verify-nonvertical.py`, `verify-vertical.py`, and their corresponding replay transcripts. Both use Python 3 and SymPy.

## 1. The three directions for the outside endpoint

The four old squared nondiameter values are \(2\pm2c\) and \(2\pm2(c^2-d^2)\), and there are at most three new squared nondiameter values. The six strict anchor bounds for \(P,Q\) are in \((0,4)\), because the four disjoint edges are the entire diameter graph.

Each antipodal pair has squared radii summing to \(2(1+|P|^2)\). Two different unordered radius pairs cannot share a value: the common sum would force their other values to coincide. At most one pair is a singleton, because \(P\ne0\) is perpendicular to at most one of the three distinct axis directions. If all three pairs were different, their union would contain at least five values. With exactly one distinct old value at \(P\), this would require at least four novel values, impossible.

Consequently two antipodal pairs have equal radius profiles. Equivalently the absolute projections of \(P\) on their two axes agree. The bisectors of the reflected anchors' two directions are horizontal and vertical; the horizontal axis cannot contain an outside point satisfying the strict anchor bounds to \(\pm(1,0)\). The bisectors involving the horizontal axis and either tilted axis are interchanged by reflections. After one of the sign changes preserving the anchors, write \(P=\rho w\), \(\rho>0\), with
\[
 w=(0,1)\quad\text{or}\quad w=(1+\epsilon c,\epsilon d),\quad \epsilon\in\{-1,1\}.
\]
The vertical chart has exactly three distinct projection values. In a nonvertical chart their set is \(\{\pm(1+\epsilon c),\pm[c+\epsilon(c^2-d^2)]\}\). The ratio of the second positive-listed expression to the first is \(2c-1\) for \(\epsilon=1\) and \(2c+1\) for \(\epsilon=-1\); thus the four projections are distinct in the stated chamber. Because \(\rho>0\), these are also the counts of distinct radius values at \(P\). A vertical \(P\) reveals two novel values and a nonvertical \(P\) all three.

## 2. Old-radius pin and mate reconstruction

Put
\[
 A=1+t^2,\quad C=1-t^2,\quad D=2t,\quad G=C^2-D^2,\qquad
 (c,d)=(C/A,D/A),\quad 0<t<1.
\]
Write the chosen ray as \(w=(W_x/A,W_y/A)\), and let \(N=W_x^2+W_y^2\). All squared radii in the palette are scaled by \(A^2\). The scaled old values are \(2A^2\pm2CA,\ 2A^2\pm2G\); the diameter is excluded from the anchor radii. Let \(V_i=A^2 w\cdot E_i\) range over distinct scaled projections. Choose the projection \(V_0\) where the old radius is attained and its old value \(O_0\). Then
\[
 p(\rho)=N\rho^2-2V_0\rho+A^2-O_0=0,
\]
and the remaining values at \(P\), scaled, are \(O_0+2(V_0-V_i)\rho\). This enumerates 32 nonvertical charts and 12 vertical charts, including choices that later fail positivity or distinctness.

The nonvertical chart has its full nondiameter palette of size seven; one fixed triple of distinct anchors suffices to locate \(Q\). The vertical chart has six known nondiameter radii. At most one globally unmeasured value can occur, and it occurs at most twice among the six anchor radii of \(Q\): any circle about \(Q\ne0\) meets the unit circle in at most two points. To see \(Q\ne0\), the anchor bounds imply \(|P|^2+1<4\) by averaging an antipodal pair, whereas \(Q=0\) would give \(|P|=2\). Thus at least four of the six vertical-chart radii of \(Q\) are known. The checker deterministically selects seven triples such that every four-subset of anchors contains one. Any three distinct points on a circle are noncollinear.

For each selected triple \(A_0,A_1,A_2\), assign their known squared radii. Subtracting the first circle equation from the other two uniquely solves the two linear coordinate equations, so \(Q=(X/K,Y/K)\) with \(X,Y\) affine in \(\rho\) and \(K\) depending only on \(t\). The denominators are products of the nonzero coordinate scale and twice a nonzero anchor determinant. The first original circle and \(|Q-P|=2\) still have to hold. After clearing denominators and reducing modulo \(p\), they have the form \(L_0+L_1\rho=M_0+M_1\rho=0\), up to multiplication by the nonzero \(N\). Hence three necessary angular polynomials are, with \(p=N\rho^2+p_1\rho+p_0\),
\[
 N L_0^2-p_1L_0L_1+p_0L_1^2,\quad
 N M_0^2-p_1M_0M_1+p_0M_1^2,\quad
 L_0M_1-M_0L_1.
\]
The checker factors the gcd of their nonzero members. There is no all-zero-polynomial profile, so every surviving \(t\) belongs to the finite root inventory. Only roots in \((0,1)\) are needed; the explicitly removed pedestal factors give endpoints or the excluded values \(c=1/2,1/\sqrt 2\).

## 3. Exact local test and the ninth point

For each irreducible angular factor, the field calculations use its rational quotient field, always reducing representations before sign tests. Rational root interval refinement evaluates the sign of every nonzero field element at each physically eligible angular root. The source solves the two reduced \(\rho\)-equations exactly. If either one is nonzero and linear, solve it and check both remainders and \(p\). If both vanish, use the real quadratic roots of \(p\) and the exact sign rule for a linear expression in a square root (compare squares only for opposite signs). The discriminant-zero case cannot be a physical outside endpoint: the tangent point on a line through 0 is the orthogonal projection of a unit anchor and has norm at most 1.

The local check enforces \(\rho>0\), \(|P|>1\), all known radii in \((0,4)\), equality to the assigned values and pairwise distinctness of the reported palette. It also checks all six anchor radii of \(Q\), allowing at most one unmeasured value only in the vertical chart. The results are:

| Chamber | Triple-radius assignments | Angular factors | Factor/profile incidences | Physical endpoint rows |
| --- | ---: | ---: | ---: | ---: |
| Nonvertical | 10,976 | 88 | 331 | 6 |
| Vertical | 18,144 | 84 | 454 | 0 |

Each nonvertical physical row already contains all eight distinct distances, including the diameter. A ninth point must have its three radii from any fixed noncollinear anchor triple among the seven known nondiameter values, as the diameter graph has no additional edges. The same subtraction locates every such candidate and the first original circle is rechecked. Checking membership and strict bounds to all eight fixed endpoints produces an empty ninth-point pool on every row. This proves the theorem.
