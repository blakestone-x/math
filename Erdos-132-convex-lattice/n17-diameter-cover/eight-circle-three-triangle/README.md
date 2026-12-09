# Eight cocircular points: three triangle cosets with one hole

**Proposition.** Let B consist of eight points on a circle in a planar set determining at most eight distinct positive distances. Suppose their normalized angle set A occupies three cosets of the stabilizer H of \(A-A\), where \(|H|=3\). Then at most two points of the planar set lie off the original circle. More precisely the three coset offsets form a three-term progression in the quotient. If the missing vertex is in an outer coset of this representation, only the center can lie off the circle; if it is in the middle coset, at most one noncentral point in addition to the center can lie off it.

In particular, this case cannot occur in a seventeen-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132), where the pair/diameter bound permits at most eight distinct distances and the [previous nine-circle exclusion](../nine-circle-bound.md) would force nine points off the original circle. Neither of those earlier restrictions is needed for the stand-alone geometric proposition beyond its stated eight-distance hypothesis.

## 1. Geometry of the three cosets

Normalize to radius 1. Eight anchors in three order-three cosets fill two triangles and leave exactly one hole in the third. After taking quotient by H, the three occupied angle classes have at most five signed differences. Indeed \(A-A\) is a disjoint union of their difference cosets, and \(|A-A|\le17\) because every one of the at most eight physical chord lengths gives an angle-difference class up to sign. Equivalently each difference coset is filled: translating any of the coset occupations to \(\mathbb Z/3\mathbb Z\), two such occupations have size sum at least four, so one meets every translate of the other.

The three unoriented nonzero quotient differences cannot be different classes. Otherwise at most one could be the unique order-two singleton, and the other two contribute two elements each; together with zero that would give at least six signed differences. Two of the three unoriented differences therefore agree. Orienting these two incident pairs successively shows that their common vertex is the middle of a three-term progression. In physical angle units put \(\gamma=2\pi/3\). After rotation and reflection the full nine vertices have angles
\[
          r\theta+j\gamma,\qquad
          r=-1,0,1,\quad j=0,1,2,\qquad
          0<\theta<\gamma/2=\pi/3.
\]
The endpoints are excluded because distinct cosets would coincide. Also \(\theta=\gamma/4,\gamma/3,\gamma/5,2\gamma/5\) are excluded. Their quotient difference sets \(\{0,\pm\theta,\pm2\theta\}\) would be entire subgroups of order \(4,3,5,5\), respectively; their lifted stabilizers would then be larger than three.

For remaining phases the five quotient difference cosets are distinct. There is no antipodal difference: modulo the original order-three subgroup such a difference would require \(\theta=\gamma/2\) or \(2\theta=\gamma/2\). All fourteen nonzero signed differences therefore form sign pairs, giving exactly seven old squared lengths. These old values occur in the actual eight anchors, not merely in the full nine, by the occupation argument above. At most one new squared length is available. Any noncentral off-circle point has a given distance to at most two anchors, hence has at least six old incidences among the occupied eight. The exact check below first uses the weaker necessary condition of six old incidences among the full nine, independently of where the hole is.

## 2. Three-anchor reconstruction and the six-old constraint

Put \(e=\exp(2\pi i/3)\) and \(Y=\exp(i\theta)\). A full anchor has complex coordinates \(a_i/Y^2,b_i/Y^2\), where 
\[
            a_i=e^jY^{2+r},\qquad b_i=e^{-j}Y^{2-r}.
\]
Here the anchors are numbered by increasing r, then \(j=0,1,2\). Write \(W_u/Y^2\) for the old squared lengths. The seven scaled polynomials are \(3Y^2\) and
\[
            2Y^2-e^jY^{2+d}-e^{-j}Y^{2-d},
            \qquad j=0,1,2,\quad d=1,2.
\]
Choose three initial old anchors \(i<j<k\) and the assigned old length indices \(u,v,w\). We may choose the first three of a sorted list of six old anchors, so \(k\le5\) and there are \(\binom63\cdot7^3=6860\) initial assignments. Squared-distance subtraction gives
\[
   (b_j-b_i)x+(a_j-a_i)y=W_u-W_v
\]
and its counterpart at k, in complex coordinates \(x=P_\mathrm{geom},y=\overline{P_\mathrm{geom}}\). Cramer's rule gives \(x=P/\Delta,y=Q/\Delta\) in the coefficient field \(\mathbb Q(e)[Y]\) after clearing denominators. The geometric denominator is nonzero for every genuine phase because any three distinct circle anchors are noncollinear.

Impose the original condition at i and each further old condition by the respective polynomial equations
\[
\begin{split}
 (Y^2P-a_i\Delta)(Y^2Q-b_i\Delta)-Y^2 W_u\Delta^2&=0,\\
 (b_\ell-b_i)P+(a_\ell-a_i)Q-(W_u-W_s)\Delta&=0.
\end{split}
\]
The second equation assigns old index s to anchor \(\ell\). The check tries every increasing choice of three further indices and every old assignment to those. A candidate with more than six old incidences also gives a qualifying six-element list.

Take the exact polynomial gcd over \(\mathbb Q(e)\), using coefficients in the power basis modulo \(e^2+e+1\) and fraction-free arithmetic. Constants rule out a row. Strip powers of \(Y\ne0\), factors shared with the determinant (singular reconstruction), \(PQ-\Delta^2\) (point on original circle), and \(\gcd(P,Q)\) (the center). The latter two exclusions refer only to the noncentral off-circle candidate list. Also remove factors shared with \(Y^d-1\) for \(1\le d\le6\), since the open angular arc excludes them, and for \(d=9,12,15\), whose roots within that arc are precisely the forbidden phases \(\theta=\gamma/3,\gamma/4,\gamma/5,2\gamma/5\).

The initial stage eliminates 344 identically forbidden profiles and 1,872 other rows before the extra-old test. The 4,644 surviving initial assignments give just 72 nonconstant phase rows after the six-old constraint, with no generic (identically vanishing) residue. These are rows of an algebraic overcount, not distinct geometric points.

## 3. Exact real-phase test and the one-new palette

Put \(\lambda=1+2e=i\sqrt3\) and use the Cayley substitution
\[
         Y=\frac{1+\lambda T}{1-\lambda T},
         \qquad T=\frac{\tan(\theta/2)}{\sqrt3}\in(0,1/3).
\]
For each nonzero phase polynomial, clear the Cayley denominator and take the gcd of the two rational coefficient polynomials on the basis \(1,e\). Both must vanish at the real T because \(1,e\) are linearly independent over \(\mathbb R\). As a safe further arc test, use \(T=U/(3(1+U))\) with \(U>0\) and multiply away the positive denominator. If all nonzero coefficients have the same sign there can be no root in this arc. Otherwise retain the full possible phase polynomial: no root approximation or irreducibility assumption is needed.

This leaves 15 rows supported on the following four **pairwise coprime** rational polynomials, with respective row multiplicities:
\[
\begin{array}{c|r}
 \text{phase polynomial}&\text{rows}\\\hline
 21T^3+9T^2+3T-1 &6\\
 12T^3+9T^2-1 &3\\
 T^2+4T-1 &3\\
 21T^2-1 &3
\end{array}
\]
Even this overcount gives at most six noncentral points and at most one center at any particular allowed phase, since a row reconstructs only one point and the four phase polynomials share no root.

For the sharper bound, use the actual one-hole anchors and at most one new squared length. Rotation by a multiple of \(\gamma\) moves a hole to \(j=0\) in its coset, and reflection exchanges the two exterior cosets. The representatives are therefore hole 0 (outer triangle) and hole 3 (middle triangle) in the numbering of Section 2. At each occupied anchor after the initial known assignments, branch over an old value, equality with the already chosen novel value, or the choice of its distance as the sole novel representative if none has been chosen. Equality of the squared distances to anchors \(\ell,\ell'\) is the exact equation
\[
            (b_\ell-b_{\ell'})P+(a_\ell-a_{\ell'})Q=0.
\]
If an initial known assignment concerned the omitted vertex, it causes no omission of an actual anchor condition; the point is already fixed by the initial equations, and the hole is not tested in the palette. Allowing extra assignments on the hole from the preliminary full-nine check is an overcount, safe for this restriction. Each palette branch again takes exact gcds and applies the real-phase test.

The final check leaves no outer-hole row and just these three middle-hole rows:
\[
        12T^3+9T^2-1,\qquad T^2+4T-1,\qquad 21T^2-1.
\]
They are part of the pairwise-coprime list above and each occurs once. For a given phase, the middle-hole case therefore has at most one noncentral off-circle point and the outer-hole case none. Adding a possible center proves the proposition.

## Replay

Run erdos132-n17-eight-cocircular-three-triangle.js with Node.js 16 or later, without dependencies. Its companion replay text reports both the six-old and palette counts, the phase multiplicities, and the three surviving middle-hole rows with their anchor and old-length indices. All geometry beyond the circle normalization is checked in exact BigInt polynomial arithmetic, not by sampling phases.
