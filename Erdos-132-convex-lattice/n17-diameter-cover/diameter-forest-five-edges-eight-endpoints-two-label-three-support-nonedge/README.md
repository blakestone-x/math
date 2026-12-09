# The nonedge-gap special two-label branch is impossible

**Theorem.** Consider eight diameter endpoints with diameter graph \(P_4+2K_2\) and at most eight endpoint distances. Suppose there are exactly three cross supports, the special \(P_4\) support \(S\) has two labels, and no ordinary pair reuses \(S\). If the nonedge chord on the special four points equals one of their two gap lengths while the two gaps differ, this branch is impossible. This is an endpoint-only theorem. The equal-gap case is not excluded here; its finite phase reduction at 17 points is in the [base packet](../diameter-forest-five-edges-eight-endpoints-two-label-three-support-phase/README.md).

## 1. Specialize the exact phase projection

Use the [base Laurent verifier](../diameter-forest-five-edges-eight-endpoints-two-label-three-support-phase/verify.py), which has two affine axis charts and 64 dimer routes in each. Reverse the \(P_4\) if needed: with turn gaps \(\alpha,\beta\) and \(h=\alpha+\beta\), the nonedge equality gives \(\cos\beta=\frac12+\cos h\). From \(0<\beta<\pi/3\) it follows that \(\pi/3<h<\pi/2\). The isolated angle charts from the base packet have \(h=\pi/5\) or \(\pi/4\), so they need no check here. In each affine chart the base generates 70 explicit nonzero Laurent witnesses over \(\mathbb Q[\omega]/(\omega^2-\omega+1)\), with \(\omega=e^{i\pi/3}\), for \(Z=e^{ih/6}\).

Put \(t=\tan(h/12)\), so \(Z=(1+it)/(1-it)\). The physical interval is contained in \((87/1000,132/1000)\): the lower bound uses \(\tan x>x\) and \(\pi>157/50\); the upper bound uses \(\pi<22/7\) and the alternating Taylor bounds for tangent's numerator and denominator at the resulting rational argument \(11/84\). For each shifted Laurent witness, multiply by the necessary power of \(1-it\) and substitute \(\omega=(1+i\sqrt3)/2\). The cleared result times two is
\[
A(t)+iB(t)+\sqrt3[C(t)+iD(t)]
\]
with rational polynomial coefficients. The code builds the real and imaginary coefficient arrays directly by binomial expansion. A physical root must belong to the rational polynomial
\[
\gcd(A^2-3C^2,\ B^2-3D^2).
\]
This gcd is nonzero: a polynomial with rational \(A,C\) has \(A^2=3C^2\) only if both are zero, and likewise for \(B,D\); the original witness was nonzero. Squaring the terms here only enlarges the candidate set. Factoring over \(\mathbb Q\) gives the same 40 nontrivial irreducible factors in both charts after discarding \(t\) and \(1+t^2\).

## 2. Exact removal of boundary and singleton faces

Let \(G=2\operatorname{Re}(1+it)^{12}\) and \(H=(1+t^2)^6>0\), so \(G/H=2\cos h\). Remove any factor dividing \(G-H\) or \(G\), corresponding to the two forbidden angle faces \(h=\pi/3,\pi/2\) in the physical interval. Remove also any factor dividing \(G^2+GH-H^2\). At a possible physical root of this last polynomial, \(r=\cos h\in(0,1/2)\) satisfies \(4r^2+2r-1=0\). Then
\[
(r+1/2)^2=(1+r)/2,\qquad
\cos\beta=r+1/2=\cos(h/2).
\]
It follows that \(\alpha=\beta=h/2\), contrary to the two-label nonedge-gap hypothesis. These exclusions are by exact divisibility in \(\mathbb Q[t]\), not by identifying nearly equal numerical angles. Ten factors are removed altogether. Exact rational isolation of all real roots of the others in the covering interval leaves 19 root boxes.

## 3. Directed interval reconstruction

For each root box evaluate \(Z=(1+it)/(1-it)\) in complex rational intervals, evaluate the fixed \(\omega=(1+i\sqrt3)/2\), and form \(W=Z^6\). The positive sine with \(\cos\beta=1/2+\operatorname{Re}W\) gives \(e^{i\beta}\), and \(e^{i\alpha}=W e^{-i\beta}\). All intervals are rounded outward on a rational grid; square roots use enclosing integer square roots. In each of the 64 routes, write the base equations
\[
a d+b\overline d=\tau,\qquad x_0 d+y_0\overline d=0
\]
as four real equations in the two coordinates of \(d\). Here \(\tau=1-2e^{i\alpha}+W\) is the twice-center special displacement. Solve any pair whose determinant interval excludes zero, and test that the two recovered coordinates can satisfy all four rows. This gives an interval superset of any dimer placements. No root box and route has an unresolved rank.

If the rows still agree, compute all 20 ordinary cross squares from the center displacement and the two oriented half-vectors. A cross-square interval entirely outside \((0,1)\) rejects the route. The three special nonunit intervals and the ordinary interval list must take at most seven values; eight intervals with pairwise disjoint ranges reject this. The checker obtains a disjoint subfamily by sorting by right endpoint and greedily choosing intervals whose left endpoint is strictly greater than the last chosen right endpoint. Keeping closed boxes throughout makes every rejection a necessary failure.

Across the 19 boxes in each axis chart the tallies are:

| Axis chart | Incompatible rank-two systems | Invalid cross squares | Too many labels | Remaining routes |
|---|---:|---:|---:|---:|
| I | 1178 | 31 | 7 | 0 |
| II | 1178 | 38 | 0 | 0 |

Thus there is no nonedge-gap endpoint geometry in the stated scope.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The verifier imports the sibling base phase checker to regenerate the explicit Laurent witnesses, factors their rational projections, and prints the 19 directed box decisions for each chart. Its only square root evaluations are outward rational interval enclosures. No shared-symbol algebraic-number fields, host enumeration, or ambient frequency constraints are used.
