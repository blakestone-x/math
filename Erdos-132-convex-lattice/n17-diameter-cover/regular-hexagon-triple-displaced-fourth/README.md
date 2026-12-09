# A regular hexagonal antipodal triple cannot have a displaced fourth diameter

**Theorem.** Suppose the diameter graph on eight planar points is exactly four disjoint edges. Suppose three edges are the opposite diagonals of a regular hexagon, and the fourth has a different midpoint. Then the eight points determine more than eight distances. Thus the regular-hexagon, three-old-distance subcase of the 17-point four-diameter residual is excluded. This is an eight-point theorem and does not use a distance-multiplicity bound.

The exact finite arithmetic is in `verify.py` (Python 3 and SymPy); `replay.txt` is its deterministic output.

## 1. Outside point and old-incidence guard

Normalize the diameter to 2 with the hexagon on the unit circle, and label its anchors
\[
 E=\{\pm(1,0),\pm(1/2,\sqrt3/2),\pm(1/2,-\sqrt3/2)}.
\]
The squared old nondiameter values are 1 and 3. There are at most five novel squared nondiameter values. Write the displaced diameter \(PQ\) with \(|P|>1\); such a choice exists since two points in the closed unit disk at distance 2 are a co-centered antipodal pair. All twelve squared anchor radii of \(P,Q\) are strictly between 0 and 4.

The first exact check excludes an outside \(P\) that has at least two old incidences, or one old incidence and any repeated anchor radius. For the former choose two distinct anchors \(A,B\) and their old squared radii \(R,S\in\{1,3\}\). Set \(v=B-A\), \(N=|v|^2\), \(J(x,y)=(-y,x)\), and \(h=(R-S+N)/(2N)\). Every candidate has the form
\[
 A+h v\pm\sqrt{R/N-h^2}\,Jv .
\]
For the latter choose the equal-radius anchor pair \(A,B\) (which puts \(P\) on the line through 0 with direction \(v=J(B-A)\)), the old anchor \(C\), and its old radius \(R\). With \(N=|v|^2\), \(h=v\cdot C\), the candidates are
\[
 \frac{h\pm\sqrt{h^2+N(R-1)}}{N}\,v .
\]
The signs, reality, and all strict squared-radius bounds are computed in \(\mathbb Q(\sqrt3)\) and one added square root by comparing squares only when signs are opposite. Of 120 and 360 signed rows, 48 and 156 have a real outside point, respectively; none satisfies the strict bounds to every anchor.

## 2. Two complete outsider charts

There are two remaining possibilities.

**One old, no repeat.** By dihedral symmetry put the old anchor at \((1,0)\), with \(P_y>0\): the sign is selectable by reflection, and \(P_y=0\) cannot exceed unit norm and still satisfy both horizontal anchor bounds. For \(R=1\) or 3 parametrize the circle about that anchor by
\[
 H=1+r^2,\qquad
 P=\frac{(H+\sqrt R(1-r^2),\,2\sqrt R r)}H,\qquad r>0.
\]
The other five squared radii at \(P\) are novel and distinct. Together with 1 and 3 they give the entire nondiameter palette for \(Q\). They can be written with common denominator \(H\) and polynomial numerators using \(|P|^2+1=2P_x+R\).

**No old.** Six anchor radii draw from at most five values, giving a repeat. All equal-radius bisectors through the center of a regular hexagon lie either along an anchor axis or perpendicular to one; the former does not support a strict outside point. By dihedral symmetry choose \(P=(0,r)\), \(r>1\). Its three novel squared radii are \(1+r^2,1+r^2\pm\sqrt3\,r\). The norm guard \(1+r^2<4\) follows by averaging an antipodal pair, so \(1<r<\sqrt3\). At most two globally unmeasured values remain. The mate \(Q\ne0\), because \(|P|<\sqrt3\) and \(|P-Q|=2\). Each unmeasured value occurs at most twice at the six circle anchors (intersection of two distinct circles), hence some two of \(Q\)'s anchor radii are known. Any two distinct anchor centers and \(P\) are noncollinear. Indeed a chord line not parallel to the vertical axis has its vertical-axis intercept either between \(-\sqrt3/2\) and \(\sqrt3/2\) if its endpoint abscissas have opposite sign, or at \(\pm\sqrt3\) if they have the same sign and unequal abscissas. The remaining vertical chord lines have nonzero abscissa. No intercept belongs to \((1,\sqrt3)\).

## 3. Algebraic mate ledger

In the one-old chart, assign three radii of \(Q\) at a fixed noncollinear anchor triple from the seven known entries. Subtracting the first circle equation from the others gives two independent linear equations determining \(Q\) rationally in \(r\). Clear denominators in the first original circle and in \(|P-Q|^2=4\). In the zero-old chart choose a pair of anchors with known radii and use \(|P-Q|^2=4\) as the third circle. Subtracting again determines \(Q\); only the first original circle remains. Neither determinant vanishes in the stated physical chart. The code checks the strict geometric guards again at all retained roots.

The resulting 343+343 one-old assignments and 375 zero-old assignments have no all-identity survivor. Each nonconstant gcd over \(\mathbb Q(\sqrt3)\) divides its product with its quadratic conjugate. The checker factors these products over \(\mathbb Q\), isolates their positive real roots, and rechecks each gcd for the fixed positive \(\sqrt3\) embedding, evaluating elements \(A+B\sqrt3\) by exact rational-root sign refinement and the comparison of \(A^2\) and \(3B^2\) when signs oppose. At each surviving profile it checks \(|P|>1\), the positive, pairwise distinct known palette below 4, and all six bounds and permitted new values at \(Q\). The 228 distinct gcds give 121 rational irreducible factors, covering 19+44 one-old positive profile occurrences and 642 zero-old occurrences. Ten zero-old rows pass the strict outsider and first-palette guards, while none passes the check at \(Q\). No one-old row passes the outsider guards. This proves the theorem.
