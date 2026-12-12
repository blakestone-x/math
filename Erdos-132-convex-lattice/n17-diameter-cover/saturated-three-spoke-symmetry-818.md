# Mirror symmetry in the three-component saturated diameter-tree case

Assume a putative 17-point counterexample to Erdős #132 has one nontrivial diameter tree with seven diameter edges and three nonempty components of second-distance chords whose endpoints are diameter-isolated. Normalize the second-largest distance to \(d=1\); the global diameter \(D\) is strictly greater than 1. [The saturated-hull theorem](saturated-hull-817/proof.md) and [batch 803](https://github.com/blakestone-x/math/blob/c6d06885ac795b33fe43a94983fe48a1e1929f59/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md) give the cyclic order of all fourteen strict hull vertices:
\[
 A_1,A_2,A_3,A_4,\ X_1,X_2,X_3,\ B_1,B_2,B_3,B_4,\ Y_1,Y_2,Y_3 .
\]
The \(A,B\) vertices are diameter-active, and the three components are just the individual edges \(X_iY_i\). For \(i=1,2\), the two mixed distances \(X_iY_{i+1},X_{i+1}Y_i\) both have the third-largest length \(t<1\), and the side distances \(a_i=|X_iX_{i+1}|,\ b_i=|Y_iY_{i+1}|\) satisfy \(a_i b_i=1-t^2=:F>0\).

**Claim.** The three spokes are mirror symmetric about the *middle second-distance chord* \(X_2Y_2\): reflection exchanges \(X_1,X_3\) and \(Y_1,Y_3\). The far mixed lengths \(|X_1Y_3|,|X_3Y_1|\) coincide and are globally fourth largest.

**Rank restriction.** Each global diameter crosses every isolated spoke. Therefore neither of the two closed hull caps of a spoke contains a global diameter; its side has maximum length \(d\). A pair disjoint from the spoke with both endpoints in the same cap has length strictly below \(d\), since disjoint maximum pairs with four distinct endpoints in a convex polygon must cross. Thus any hull pair of length at least \(d\) must meet or cross every isolated spoke.

Consider the two seven-vertex caps
\[
  (Y_2,Y_3,A_1,A_2,A_3,A_4,X_1),\qquad
  (Y_3,A_1,A_2,A_3,A_4,X_1,X_2).
\]
Each has mixed side of length \(t\) and no pair of length \(d\) or \(D\). To see this last assertion directly, a pair of active vertices in the same bank misses a spoke. An active \(A\) can meet or cross all spokes by joining an isolated endpoint only if that endpoint is \(X_3\) or \(Y_1\) (read the cyclic order). Neither lies in either listed cap. Isolated-isolated pairs among the listed vertices are not any of the three spokes and have length below \(d\). Exactly the same argument applies to the other-bank caps
\[
  (X_2,X_3,B_1,B_2,B_3,B_4,Y_1),\qquad
  (X_3,B_1,B_2,B_3,B_4,Y_1,Y_2);
\]
the only isolated endpoints attainable at length \(\ge d\) from bank \(B\) are \(X_1,Y_3\). In the first pair of caps \(U=|Y_3X_1|\) is a near-full (span-five) diagonal; in the other pair \(V=|X_3Y_1|\) is such a diagonal. If either is strictly below \(t\), [Altman's longest-side descent, Lemma 1](https://doi.org/10.1080/00029890.1963.11990057) produces five distinct lengths at or below it, with \(t,d,D\) all larger. Since there are at most eight lengths, any such near-full diagonal is fourth largest.

**Force strictness and symmetry.** Set \(X_2=(0,0),Y_2=(1,0)\), and rotate or reflect so \(X_1\) is in the upper half-plane. The ordered crossing quadrilaterals from 803 have corresponding sides parallel with opposite directions along each bank, so write
\[
 \begin{aligned}
 X_1&=a_1w_1,&Y_1&=(1,0)-b_1w_1,\qquad w_1=(\cos\beta_1,\sin\beta_1),\\
 X_3&=a_2w_2,&Y_3&=(1,0)-b_2w_2,\qquad w_2=(\cos\beta_2,-\sin\beta_2).
 \end{aligned}
\]
For a direct verification of the signs: \(X_1,Y_1\) lie on opposite sides of \(X_2Y_2\) since the two chords cross in the convex hull; likewise for \(X_3,Y_3\), while \(X_1,X_3\) lie on opposite sides. Equal mixed length \(t\) gives \(2a_i\cos\beta_i=1+a_i^2-t^2=a_i(a_i+b_i)\). The analogous x-coordinate of \(Y_i\), its radius \(b_i\) from \(Y_2\), and its half-plane fix the displayed location. Hence \(\cos\beta_i=(a_i+b_i)/2\), which is positive. The two side lengths \(a_i,b_i\) are strictly below \(d\) because their ends belong to distinct isolated components, hence at most \(t\). Thus \(F\le t^2\), \(t\ge1/\sqrt2\), and from \((t-a_i)(t-b_i)\ge0\) obtain \(a_i+b_i\le(t^2+F)/t=1/t\le\sqrt2\). Therefore \(\beta_i\ge\pi/4\), and \(c=w_1\cdot w_2=\cos(\beta_1+\beta_2)\le0\).

Expanding the two squared far distances gives
\[
 U^2=1-2F+2F(a_1/a_2)c,\qquad V^2=1-2F+2F(a_2/a_1)c .
\]
They are both at most \(1-2F<1-F=t^2\). Both are thus globally fourth largest, giving \(U=V\). If \(c=0\), both \(\beta_i=\pi/4\); all inequalities above are equalities, \(t=1/\sqrt2,\ a_i=b_i=t\), which would even give \(U=0\), impossible. Therefore \(c<0\) and \(a_1/a_2=a_2/a_1\). The positive side lengths satisfy \(a_1=a_2=a\), \(b_1=b_2=b\); the explicit coordinates now prove the reflection claim.

**A two-scalar palette.** Put \(g=a+b,\ k=\sqrt{4-g^2}\). Reflection gives \(|X_1X_3|=ka,\ |Y_1Y_3|=kb\), and the complete six-site distance palette is
\[
 \left\{1,\quad t=\sqrt{1-ab},\quad C=\sqrt{1-k^2ab},\quad a,b,ka,kb\right\},
\]
where \(C\) is fourth largest. The six sites are cocircular exactly when \(a=b\): a circle through \((0,0),(1,0)\) and symmetric pairs at nonzero heights has center \((1/2,0)\); substituting \(X_1\) yields \(a^2-a(a+b)/2=0\). The converse follows by substitution for both pairs.

Both \(ka,kb\le t\) because their endpoints are in different isolated components. If \(a\ge b\), this gives \(k^2a^2+ab\le1\), whose left side is \((k^2-1)a^2+ga\), increasing in \(a\) for fixed \(g\) since \(k^2\ge2\). At \(a\ge g/2\) it is at least \(g^2(5-g^2)/4\). As \(g^2\le2\) we obtain \(g\le1\), so \(\sqrt3\le k<2\). If both \(ka,kb<t\), they must both be \(\le C\); then \(k^2a(a+b)\le1\) implies \(g^2(4-g^2)\le2\), i.e. \(g\le\sqrt{2-\sqrt2}\). None of these shape restrictions asserts that the surviving two-scalar family itself is empty.

[Independent cyclic order checker](verify-three-spoke-caps-818.py) verifies that only known mixed pairs of length t meet or cross all spokes in the four caps, as used in the rank restrictions.
