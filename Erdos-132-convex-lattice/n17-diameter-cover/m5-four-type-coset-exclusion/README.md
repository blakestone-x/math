# The continuous three-plus-two cosets cannot extend to N17

**Scope.** In the N17 Erdős–Pach #132 counterexample branch with exactly five disjoint diameter edges and seven isolated points, and exactly four named monic inter-diameter pair-factor types, the continuous three-plus-two projective angular family is impossible. This uses the co-rotating midpoint orbit form of the [four-factor angular census](../m5-four-factor-angular-geometry/README.md#three-plus-two-cosets-orbit-form-and-a-third-parameter-at-most). The fixed-angle and five-term progression families are not examined here.

We normalize the diameter to one until explicitly scaling the larger endpoint-orbit radius to one. The N17 counterexample has at most seven nondiameters, each occurring at least 18 times: the unit diameter is exceptional, and eight nondiameters would already need 144 pairs. The midpoint orbit form has a positive common midpoint radius \(R\). In each of two cosets a matched pair is an initial dimer, rotated through \(120^\circ\) (with a common orientation) to give its equilateral orbit. Coset A has all three dimers and coset B has two of its three. The endpoint orbits in a coset therefore lie on two circles with the same center as the midpoint orbits; their endpoint radii are nonzero, as each has at least two distinct points. For each coset the within-coset squared nondiameters are
\[
 S_\pm(\psi)=3R^2+\tfrac34\pm3R\cos\psi,\qquad
 C_\pm(\psi)=3R^2+\tfrac14\pm\sqrt3 R\sin\psi.
\]
For two endpoint orbits in opposite cosets, **all three** cyclic cross-offset distances occur: one B vertex sees all three A vertices. The two different nonmatching offsets within the B coset also both occur, using its two distinct dimer slots. In particular every value used by the checker is a distance of the actual ten endpoints.

## Lower distance floor and the disjoint internal palettes

Only the short-distance ratios \(d_{j+1}<2d_j\) for \(j=1,2,3,4\) are needed. For completeness, if a ratio fails, join pairs of distance at most \(d_j\). An induced two-edge path has both edges of length \(d_j\), with the middle point their midpoint, by the triangle inequality and the assumed gap. Its middle vertex has degree two: a further neighbor must be adjacent to both path ends (else a second induced path would force it to equal the other end), and the radius-\(d_j\) disks about the ends have only the midpoint in common. At either end a further neighbor, if present, must continue the path along the same line with the same step. Repeating this and the degree-two argument shows that a component which is not a clique is an equally spaced path; a connected nonclique always starts with an induced two-edge path. A clique has at most \(2j+1\) vertices, by the equilateral bound for \(j=1\) and the planar two-, three-, and four-distance maxima \(5,7,9\) of [Erdős and Fishburn, Theorem 1](https://doi.org/10.1016/0012-365X(95)00153-N). Thus there are at most \(17j\) short pairs, contradicting \(18j\). In the present forest, every isolated vertex and each of the five diameters gives at least one distance of length \(\ge1/2\), and every pair of diameters gives at least two such cross distances (one from each end of the first diameter). These give \(7\cdot5+2\binom52=55\) distinct nonunit pairs. At most four nondiameter labels are below \(1/2\), since five short labels would account for at least 90 more pairs, exceeding 136. Applying the first four strict ratios as needed, to the first label at least \(1/2\), gives \(d_{\min}>1/32\).

Put
\[
 x=6R|\cos\psi_A|,\quad y=2\sqrt3R|\sin\psi_A|,\qquad
 z=6R|\cos\psi_B|,\quad w=2\sqrt3R|\sin\psi_B|.
\]
Rename the groups for these equations so that \(x\ge z\). Either one can be the three-dimer group: all cross-offset levels occur as explained above. Then \(x^2+3y^2=z^2+3w^2=36R^2\) and \(w\ge y\). Translate the squared distances by \(B=3R^2+1/4\) and double. The within-coset nondiameter levels become \(1\pm x,1\pm z\) (ring levels) and \(\pm y,\pm w\) (crossed levels). The largest ring square is strictly less than 1, hence
\[
 12R^2+2x<1,\qquad
 w^2\le 12R^2<1-2x\le (1-x)^2.
\]
As \(x<1/2\), the ring and crossed sets are disjoint. When \(x>z\), they would provide eight distinct nondiameters unless \(y=0\) or \(z=0\). When \(x=z=0\), all ten endpoints are cocircular, excluded by the N17 at-most-eight-cocircular theorem used in the parent angular packet.

## Unequal radii across the cosets: \(x>z\)

### One vanishing coordinate

If \(y=0<z\) or \(z=0<y\), the internal palette has exactly seven distinct nondiameters. Every cross-orbit triple must therefore be a multiset of size three from this known palette. Define \(r=R^2\). On the \(y=0\) chart, use \((x,z)\in[0,1/2]^2\), \(r=x^2/36\), \(w=\sqrt{(x^2-z^2)/3}\). On the \(z=0\) chart, use \((w,x)\in[0,15/16]\times[0,1/2]\), \(r=w^2/12\), \(y=\sqrt{w^2-x^2/3}\). The improved upper limit \(w<15/16\) follows from the actual internal square \(B-w/2=(1-w)^2/4>1/1024\) and \(w<1\).

For signs \(a,b=\pm1\), the two orbit radius squares are \(A=r+1/4+ax/6\), \(C=r+1/4+bz/6\). A cross-orbit squared triple in ordinary coordinates has values \(A+C-2\sqrt{AC}\cos(\theta+2j\pi/3)\), \(j=0,1,2\). In the translated and doubled coordinates let its values be \(L_0,L_1,L_2\). Its sum and pair-difference square sum are
\[
 \sum_j L_j=\tfrac32-6r+ax+bz,\qquad
 \sum_{i<j}(L_i-L_j)^2=72AC.
\]
The second formula uses the sum of the three cosines being zero and their square sum being \(3/2\). These are necessary for some one of the 84 unordered triples with repetition, for every sign row. Exact bisection with rational interval endpoints discards a box if the ellipse square-root input has negative upper endpoint, the ring diameter inequality fails, or some sign row has no triple with both moment intervals overlapping. The square root is enclosed by rounding its endpoints outward on the \(2^{-32}\)-grid (the lower argument is clipped to zero). Put differently, no solving or selecting of floating-point roots is used. All closed boxes are covered, including their boundaries. The two charts require respectively 11 and 559 boxes.

### Both vanishing coordinates

If \(y=z=0\), write \(R=x/6\). The A endpoint orbits have radii \(p=1/2+R\), \(q=1/2-R\) and opposite rays at matched slots, whereas both B endpoint radii have square \(c=R^2+1/4\). The six known nondiameter squares are
\[
 {\cal K}=\{B,\ B-x\sqrt3/6,\ B+x\sqrt3/6,\ B+\tfrac12-x/2,\ B+\tfrac12,\ B+\tfrac12+x/2\}.
\]
There is at most one new square. At least one B orbit has all three cross-offset distances to A's outer orbit distinct. Indeed, a three-cosine triple degenerates exactly at phases that are multiples of \(\pi/3\). Both B orbit phases could be degenerate relative to A only if their difference were a multiple of \(\pi/3\). For B's two equal-radius orbits, the matched separation can be taken in \((2\pi/3,\pi]\): it is strictly farther than both other offsets, since only matched distances are diametral. The separation cannot be \(\pi\), as \(c>1/4\) and the diameter would exceed one. Thus the separation is not a multiple of \(\pi/3\). For the chosen B orbit the distances to the inner A orbit are also distinct, as reversing the rays just negates each cosine. In each of the two triples at most one position can use the hidden square. At one common offset the two squares \(K_i,K_j\) are both in \({\cal K}\).

At that offset their phase cancels:
\[
 q(K_i-p^2-c)+p(K_j-q^2-c)=0.
\]
The diameter inequality for the outer A orbit is \(0<x<2\sqrt3-3\). On that interval none of the 36 ordered candidate pairs satisfies the displayed equation. The checker forms these degree-at-most-two polynomials in the ordered field \(\mathbb Q[T]/(T^2-3)\) with the positive embedding \(T=\sqrt3\), and computes the three degree-two Bernstein coefficients after scaling this interval to \([0,1]\). Each coefficient triple has one weak sign and at least one coefficient strict. Every Bernstein basis function is positive in the open interval, so none of these polynomials vanishes there. The code represents field elements by rational pairs and decides opposite-sign comparisons by comparing rational squares; no approximate embedding is used.

## Equal radii across the cosets: \(x=z>0\)

In each coset let \(p>q>0\) be the two common endpoint radii. The ordinary squared same-orbit ring levels are \(3p^2,3q^2\). Since \(p^2+q^2=2R^2+1/2>1/2\) and \(p^2<1/3\), \(q^2/p^2>1/2\). Orient an A outer endpoint at angle 0, its matched inner endpoint at angle \(\delta\in(2\pi/3,\pi]\), and a B outer endpoint at angle \(\tau\). The orientation/reversal can always achieve the selected sign for A. The angle \(\delta\) is strictly farther than both other equilateral offsets because all other distances are strictly less than the matched diameter. The corresponding B inner angle is \(\tau+\delta\) or \(\tau-\delta\), as both matched distances are one.

There are two different cross-coset mixed-radius triples. They have the same sum and square sum as the within-coset mixed triple \(\{1,C_+,C_-\}\). Any two three-multisets with equal sum and square sum have the same first two elementary symmetric coefficients; their monic cubic root polynomials differ by a constant. Thus if they share any value, they are identical, including multiplicity. In particular no cross mixed triple includes a \(C\)-value because it cannot include the diameter.

Suppose the two cross mixed triples differ, so they are disjoint. This requires \(\delta<\pi\) and therefore \(C_+\ne C_-\): if \(\delta=\pi\), the two cross phases differ by a multiple of \(2\pi\) for either B sign. The internal palette has four values. Six distinct cross mixed values could not fit: at most two can be old (the ring levels), and at most three can be new. So one triple degenerates. A cosine triple that degenerates into two values gives either the near and middle mixed distances \(\{(p-q)^2,p^2+pq+q^2\}\), or the far and middle \(\{(p+q)^2,p^2-pq+q^2\}\). The latter is forbidden, because \((p+q)^2\) is at least the diameter square. Both triples cannot have the former profile, or they would coincide. Neither near nor middle value equals either ring level: the near value is below \(3q^2\) by \(q^2/p^2>1/2\), and \(3q^2<p^2+pq+q^2<3p^2\). The distinct triple of the other mixed pair must then contain **both** ring levels, since five total mixed values need at least two old. Those two values sum to \(3(p^2+q^2)\), the entire mixed triple sum, forcing its third square to be zero. This is impossible.

The two cross mixed triples therefore coincide. If the two internal phases are of the same sign with \(\delta<\pi\), their cross phases are \(\tau+\delta,\tau-\delta\) up to sign. The triple of cosines \(\cos(\theta+2j\pi/3)\) has monic polynomial \(X^3-3X/4-\cos(3\theta)/4\); equality then gives \(\sin(3\tau)\sin(3\delta)=0\). Here \(\sin(3\delta)\ne0\), so \(\tau\) is a multiple of \(\pi/3\), which would make the projective diameter cosets equal. Thus B is the reflected-phase case, with inner angle \(\tau-\delta\). This includes \(\delta=\pi\), where the two signs give the same angles.

Scale \(p\) to one and let \(v=q/p\in(1/\sqrt2,1)\), \(\epsilon=\pi-\delta\), \(\kappa=\tau+\epsilon\). As only the cyclic-offset supports matter, reduce \(\kappa\) modulo \(2\pi/3\) to \([-\pi/3,\pi/3]\). The squared labels now take the form
\[
\begin{array}{ll}
 D=1+v^2+2v\cos\epsilon,\quad A=3,\quad B_0=3v^2,
 & C_\pm=1+v^2+2v\cos(\epsilon\pm 2\pi/3),\\
 H_j=2\bigl(1-\cos(\kappa-\epsilon+2j\pi/3)\bigr),
 & L_j=2v^2\bigl(1-\cos(\kappa+\epsilon+2j\pi/3)\bigr),\\
 M_j=1+v^2+2v\cos(\kappa+2j\pi/3),
 & j=0,1,-1 .
\end{array}
\]
Because \(\max_j M_j<D\), we have \(|\kappa|>\epsilon\). We check both signs \(s=\operatorname{sgn}(\kappa)\) in closed boxes \(v\in[7/10,1]\), \((\epsilon,|\kappa|)/(\pi/3)\in[0,1]^2\). A box fails if the aperture is impossible, a nondiameter interval lies wholly at or above the diameter or at or below \(D/1024\), or eight nondiameter intervals are pairwise disjoint. The latter condition uses interval scheduling by increasing upper endpoint. The checker also uses two purely exact separation tests:

* Write \((U,V)=(H,L)\) for \(s=1\) and \((L,H)\) for \(s=-1\). For the seven groups
\[
 (U_0,M_s),\ (C_+,V_0),\ (C_-,V_{-s}),\ (U_{-s},M_{-s}),\
 (A,B_0),\ (U_s,M_0),\ (V_s),
\]
if their enclosing intervals are mutually disjoint, the actual inequality \(A\ne B_0\) produces an eighth nondiameter.
* For the five groups
\[
 (H_0,L_0,M_s),\ (C_+,C_-),\ (H_{-s},L_{-s},M_{-s}),\
 (A,B_0),\ (H_s,L_s,M_0),
\]
likewise require the five group enclosures to be mutually disjoint before applying the test. If \(\epsilon>0\), both \(C_+\ne C_-\) and \(A\ne B_0\). Seven allowed values would force each three-element group to be constant, including all three aligned \(H\)- and \(M\)-values. But \(\sum H_j=6\) and \(\sum M_j=3(1+v^2)<6\). If \(\epsilon=0\), then \(L_j=v^2H_j\ne H_j\) (all H-values positive), so these three groups each split, as does \((A,B_0)\).

These separation arguments use strict geometric inequalities for actual configurations, not interval nonintersection for the individual entries within each group. Thus they handle boxes meeting the boundary \(v=1\) or \(\epsilon=0\) without discarding a feasible limiting side.

The cosine enclosures reduce exact rational phases modulo six in units of \(\pi/3\), account for all internal extrema, and apply an alternating Taylor remainder with rational outward rounding to endpoints. The bound for \(\pi\) is itself checked from Machin's arctangent identity with explicit alternating-series errors. Exact bisection gives 5,617 boxes for \(s=1\), and 2,617 for \(s=-1\), all rejected. No high-distance gap, endpoint extension enumeration, or positivity test based on a floating-point root is needed. Together the asymmetric and symmetric cases exhaust the continuous coset family.
