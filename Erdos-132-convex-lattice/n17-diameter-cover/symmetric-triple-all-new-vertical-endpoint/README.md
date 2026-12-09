# A reflected triple core: the all-novel outside endpoint has no completion

**Proposition.** Suppose a planar set of diameter 2 determines at most eight distances and its only diameter edges are four disjoint pairs. Suppose three of them have common midpoint and six unit-circle endpoints
\[
\pm(1,0),\qquad \pm(c,d),\qquad \pm(c,-d)
\]
with \(c,d>0,\ c^2+d^2=1,\ c\notin\{1/2,1/\sqrt2\}\). The six anchors give exactly five old distances. If an endpoint of the fourth diameter lies outside this circle and uses **no old radius** to the six anchors, the full set consists of just the eight diameter endpoints. Thus this geometric subtype cannot occur in a 17-point counterexample to Erdős–Pach #132.

This leaves the symmetric five-old subtype in which all outside endpoints of the fourth diameter use at least one old radius. It is distinct from the [perpendicular six-old exclusion](../perpendicular-triple-midpoint-fourth-diameter/README.md) and the [seven-old antipodal theorem](../../erdos132-six-circle-antipodal-seven-chord-sharp.md).

## 1. Why the outside point is vertical

Write \(e_0=(1,0),e_1=(c,d),e_2=(c,-d)\). The four old squared nondiameter values are \(2\pm2c,\ 2\pm2(c^2-d^2)\). They are distinct under the hypotheses; \(4\) is the old squared diameter. There are at most three novel squared lengths.

For a nonzero point \(P\), group its six squared radii into the three pairs to antipodal anchors. Their sums agree. Two distinct unordered pairs sharing a value would therefore be identical, a contradiction. A repeated pair cannot be a loop (equal values on its two axes), since that would force both projections to be zero. Nor can all three pairs be identical, since the absolute projection of a fixed nonzero vector assumes any given value on at most two distinct unoriented unit directions.

If \(P\) has no old radius, its six values use at most three new labels. Thus it must have two identical mixed pairs and one novel loop: three distinct pairs with only three labels would all be loops, and two distinct pairs with a repeated mixed pair leave one label for the other pair. Consequently \(P\) is perpendicular to one axis and has equal absolute projections to the other two. If the perpendicular axis is \(e_1\) or \(e_2\), the other absolute projection ratios are \(d\) and \(2cd\), forcing \(c=1/2\), excluded. Hence \(P=(0,R)\), \(R>1\) after a reflection in the horizontal axis. Denote the other endpoint of its diameter by \(Q\). It is not the origin, since if \(Q=0\), the diameter forces \(|P|=2\) and some anchor radius from \(P\) exceeds 2.

## 2. Exact profile and angle equations for the mate

Each squared nondiameter length is written \(2+2\lambda\). Set
\[
A=1+t^2,\ C=1-t^2,\ D=2t,\qquad
c=C/A,\ d=D/A,\quad 0<t<1.
\]
Work in half-offsets multiplied by \(A^2\). The old alphabet is \(\{CA,-CA,C^2-D^2,D^2-C^2\}\). The three novel symbols from \(P\) are
\[
H,\ H+J,\ H-J,\qquad H=\frac{A^2(R^2-1)}2,\quad J=AD R .
\]
All seven symbols are distinct with values in \((-A^2,A^2)\). In particular \(H,J>0\). No additional radius values are available to \(Q\).

Enumerate the mate's three opposite-radius pairs over that seven-symbol alphabet, just as for \(P\). Let \(S\) denote their common sum in scaled units and \(Z_i\) their oriented signed differences. Then
\[
A(Z_1+Z_2)=2CZ_0,\qquad
Q_x=\frac{Z_0}{2A^2},\quad Q_y=\frac{Z_1-Z_2}{4AD}.
\]
Here the displayed coordinates are for one chosen global orientation of \(Q\); keep both \(Q\) and \(-Q\) by a sign \(\epsilon=\pm1\) in the mate condition. Put \(Y=Z_1-Z_2\). The remaining equations are
\[
\begin{aligned}
J^2-D^2(2H+A^2)&=0,\\
4D^2Z_0^2+A^2Y^2-16A^4D^2-16A^2D^2 S&=0,\\
2D^2(S+2H-2A^2)-\epsilon JY&=0.
\end{aligned}
\]
They encode the relation of \(H,J\) to \(R\), the norm of \(Q\), and \(|P-\epsilon Q|^2=4\), respectively.

There are 10,710 oriented rows before the global mate sign. Take the three linear equations in \(H,J\) (two pair-sum equalities and the displayed projection relation), over \(\mathbb Q(t)\). An inconsistent row gives a nonzero augmented minor vanishing at every feasible angle. In full rank, solve the two symbols and take a nonzero residual numerator from the three remaining equations. Include the pivot roots as exceptions. For rank one with \(J\) determined directly, use the first equation to determine \(H\) and check a residual numerator. Otherwise solve \(H\) affine in \(J\). Each branch has a nonzero resultant in \(J\) of the first remaining equation with the second plus \(k\) times the third for some \(k\in\{0,1,2\}\). These are exact per-row checks; any actual solution forces that resultant zero. Again retain pivot roots. In the sole generically consistent rank-zero row, \(Q=\pm P\), which cannot be the mate at distance 2 for \(R>1\). The audit counts 8,562 generically inconsistent, 2,032 full-rank, 115 rank-one, and one rank-zero rows.

Factoring the resulting 738 monic obstruction or pivot polynomials and selecting factors with a root in \(0<t<1\), other than the known angular degeneracies, leaves 329 irreducible angle factors and 8,560 associated row/sign clauses. The angular degeneracies here are \(t=0,1\), \(t^2+2t-1=0\) (the excluded bisector value \(c=1/\sqrt2\)), and \(t^2=1/3\) (the excluded hexagon value \(c=1/2\)).

## 3. Exact angle fibers and the full-palette completion check

For each angle factor \(g\), work over \(\mathbb Q[t]/(g)\) without discarding any real embedding in the physical interval. Substitute
\[
H=(J^2-D^2A^2)/(2D^2)
\]
in the mate equations. Take the exact polynomial gcd in \(J\), and remove repeated factors. Divide off factors forcing a novel value to coincide with an old one or a strict radius guard to be zero. At each remaining real root impose
\[
J>0,\quad H>0,\quad -A^2<H-J,\quad H+J<A^2 .
\]
These are sufficient for the eight anchor endpoints to obey all physical radii of the recorded profile, since the mate uses those seven known nondiameter values. The normalized denominator \(D\) is nonzero in the angular domain. The signs in the single and quadratic \(J\)-fibers are tested exactly: on a quadratic root, reduction modulo its equation gives an expression whose sign follows from the signs of \(a,b,a^2-b^2\Delta\) in \(a+b\sqrt\Delta\). Those number-field signs are certified by rational refinement of the isolating interval for \(t\). The audit finds 22 nonconstant specialized \(J\)-polynomials before the zero guards, eight after them, and two physically admissible oriented rows.

Both rows use the \(t^4-2t^2+1/5=0\) angular factor, at its smaller positive root. This has \(c=\cos36^\circ\). The mate is one of two reflected sites on the same unit circle, at angles \(-72^\circ\) or \(-108^\circ\) from \((1,0)\). The result does not require those two oriented rows to be distinct up to similarity.

For either row, the eight vertices already use the entire eight-distance palette. Any extra point has three known nondiameter radii to the fixed noncollinear anchors \(e_0,-e_0,e_1\), since no additional diameter edge is permitted. Those three assigned radii determine at most one point by two linear differences of circles and a check of one original circle equation. Check all eight radii against the seven already known nondiameter values. This is done in the same polynomial coordinate field and chosen real-quadratic branch, with no extra orientation assumptions or numerical evaluation. Both endpoint rows have **zero** admissible isolate points, giving the claimed no-ninth-point result.

Run `python verify.py` using SymPy. The checker needs no external datasets.
