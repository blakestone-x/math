# No nonreflected all-three-shared crossing with zero or one contact in the short middle chamber

**Theorem.** Let a planar set with at most eight distances have diameter vertex-cover number at least four and a degree-four diameter vertex \(O\) with successive short-arc gaps \((a,b,a)\), \(0<b<a\). Suppose a true crossing has all three novel squared labels on **both** its arc incidence lists, is not reflected about the arc bisector, and has zero or one extreme contact. Then it is impossible. This packet treats only zero- and one-contact profiles. Combined with [the reflected exclusions](../d4-symmetric-short-reflected-three-contactless/README.md), it excludes any short-middle full-palette crossing with all three novel labels shared under the seventeen-point and diameter-cover hypotheses: a double-contact pair with all three labels shared necessarily has identical near-to-far lists and is reflected. Other novel-visibility regimes remain open.

## Profiles and linear coordinates

Use the [degree-four lens geometry](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support) and the exact [short-middle profile sieve](../d4-symmetric-short-middle/README.md). The paired profile generator uses the same Fourier–Motzkin and inverse-arc monotonicity tests as that sieve, freezes its digestible output, and selects only profiles where all three novel labels occur on both lists, the two monotone lists differ, and at most one includes the unit. There are 20 zero-contact and 7 one-contact projected rows. Several rows have identical endpoint incidences but different palette orders; grouping them gives 12 and 4 distinct label pairs respectively. The grouping retains every projected order and radius-comparison sign. A pair with equal reversed lists would be reflected because distances to three distinct anchors determine a point, and is not part of this packet.

Adopt the [symmetric affine/radial coordinates](../d4-symmetric-long-middle-three-novel-fibers/README.md), but with the opposite chamber inequality. In midpoint coordinates the anchor angles are \((-c,-d,d,c)\) with \(c=a+b/2>3d\), \(d=b/2\), \(0<c<\pi/6\). Put
\[
 \lambda=\sin c/\sin d,\quad \mu=\cos c/\cos d,\quad
 D=\lambda^2-\mu^2,\quad H=(1-\mu^2)/D,\quad J=\lambda^2-1.
\]
The necessary phase constraints are \(\lambda>1,\ 0<\mu<1,\ \lambda^2H<1/4,\ \lambda>3-4H\). Here \(H=\sin^2d\), and once \(c<\pi/6\) we have \(3d<\pi/2\), so \(c>3d\) is equivalent to the displayed triple-angle sign. In particular \(d<\pi/18\) gives \(\sin d<1/5\) and \(\lambda>71/25\). The ordered old chord-square numerators over \(D\) are
\[
 4(1-\mu^2),\quad 2(D-\mu J-\lambda(1-\mu^2)),\quad
 2(D-\mu J+\lambda(1-\mu^2)),\quad 4\lambda^2(1-\mu^2),
\]
followed by \(D\) for the unit.

Each endpoint list obeys the linear affine row \(W=(1,-\lambda,\lambda,-1)\). Its squared radius \(\rho\) obeys the linear equation with row \(U=(1,-\mu,-\mu,1)\), whose right side is \(2(1-\mu)(1+\rho)\). The palette is complete, so the radius chooses one of the seven nonunit labels. There are just two placements of the shared three novel labels relative to the old slots. The two affine rows are independent throughout the chamber. Augmenting by either radial row gives two three-column determinants, linear in \(\mu\); at least one is nonzero at every physical phase. The rank script checks all \(2\cdot4^2=32\) coefficient types (old versus any of three novel choices at each radius). Strip common factors only from the nonvanishing factor list justified in the affine toolkit. Exact resultants and specialization give four candidate root occurrences; only two fall in the box, both belonging to the same cubic \(\lambda^3-2\lambda^2-\lambda-2\) at its root below \(14/5\). Neither satisfies the short chamber test. The phase rank check searches all \(\lambda>1\), with no upper cap of three.

## Exact bivariate projection

For each distinct label pair and each of the \(7^2\) ordered radial choices, use both charts given by the two radial minors. In a chart \(\Delta\ne0\), Cramer's rule supplies all three novel label numerators over \(K=D\Delta\), and the unused radial row gives one remaining polynomial. If \(N_0,\ldots,N_3\) are arc numerators, put \(X'=N_0+N_3-N_1-N_2\), \(Y'=N_0-N_3\). The scaled coordinates are \(X=x\cos d=X'/[4(1-\mu)K]\), \(Y=y\sin d=Y'/[4\lambda K]\). With \(T=1-\mu^2\), the cleared metric equation for a radial numerator \(N_\rho\) is
\[
 D\lambda^2T(X')^2+D(1-\mu)^2J(Y')^2-
 16\lambda^2(1-\mu)^2TJK\,N_\rho=0.
\]
The crossing equation uses the differences of the two numerator coordinates and replaces \(N_\rho\) by \(K\). Strip only factors of the known nonzero product \(\lambda\mu DTJ\Delta\) from the four necessary equations.

The projection protocol is the same as in the [one-old-each exact specialization](../d4-symmetric-long-middle-three-novel-fibers/one-old-exclusion.md): use any condition univariate in \(\lambda\) if present; otherwise factor a polynomial of least \(\mu\)-degree, and for each factor take the gcd of its nonzero \(\mu\)-resultants with the other equations. Every simultaneous root must annihilate all these necessary resultants, including on degree-drop specializations; an unprojected common factor would hard-fail rather than be dropped. Isolate every real root of every retained phase factor above one. For each exact phase field take the common gcd in \(\mu\) of all the original stripped equations. The only surviving scalar gcds are linear or quadratic; both real branches are handled. Signs are certified over the phase field and its real quadratic extensions using Sturm-refined isolating intervals and comparisons of \(A^2\) with \(B^2E\) for opposing summands in \(A+B\sqrt E\). An all-zero scalar system or higher degree would be reported as unresolved, not accepted.

The physical filter checks the two strict chamber inequalities, chart denominator, open unit-radius condition, strict arc orders, distinct positive novel labels against all old labels, and at least one permitted global palette order and radius sign for the incidence pair. Its oriented ray conditions are
\[
 \mu(1-H)Y_P+\lambda H X_P<0,\qquad
 \mu(1-H)Y_Q-\lambda H X_Q>0,
\]
obtained by scaling the cross-products with the two extreme anchor rays by the positive number \(\sin d\cos d\). In 1,568 charts, 877 carry some phase factor; 114 distinct irreducible factors give 906 chart/factor specializations. **No physical support remains**, so no extension test or heuristic clustering is needed.

**Replay.** With Node, Python 3 and SymPy 1.14, run the profile generator, exact rank check, then the exact phase verifier and compare their concatenated output to the paired receipt. Both Python programs derive their input from the same logged, digest-checked profile generator.
