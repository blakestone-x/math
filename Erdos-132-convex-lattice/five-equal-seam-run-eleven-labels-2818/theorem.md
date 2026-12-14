# Five consecutive equal-displacement selected seams force eleven distances

Normalize the two largest distances in a finite planar set to \(D>1\) and \(1\). Assume the original diameter graph is a forest. In its retained path notation a selected seam consists of an original diameter-isolate \(Y_i\) at unit distance from the two actual extreme mates of the retained pivot \(X_i\), with displacement \(q=|X_iY_i|\). Use the retained path and consecutive-pivot hypotheses of [2816][form].

**Theorem.** If five consecutive retained pivots have selected seams of one common displacement \(q\ge1/13\), the original set has at least eleven distinct distances. Thus an original ten-distance configuration, including an order-21 branch in which the five selected seam displacements are the common minimum \(m\ge1/13\), cannot have this roster. The four-pivot version is false as a local palette statement: the explicit configuration below has exactly ten distances and has \(q\) equal to its minimum, strictly greater than \(1/13\).

## 1. Original geometry and two scalar parameters

Take five consecutive pivots \(X_1,\dots,X_5\), their extreme-mate extension \(X_0,\dots,X_6\), and the five selected isolates. These are actual sites, not padded ranks. Let \(\rho\) and \(\lambda\in(0,1)\) be the common radius and contraction in [2816][form]. Write \(C\) for the cosine of the common signed step angle there, and put \(c=-C=1-\ell^2/(2D^2)\) where \(\ell=|X_{i-1}X_{i+1}|\) is the common spanning chord. A nonconsecutive chord cannot be a diameter, because together with the intervening diameter path it would create a cycle in the original forest. Therefore \(\ell\le1\) and \(1/2<c<1\). That the retained path has distinct vertices is part of a path in the original forest; the positive contraction also makes its five distinct selected isolates distinct on the smaller circle.

The diameter segments \(X_0X_1\) and \(X_4X_5\) have four cross distances at most one by the same cycle argument. The mean of their four squared cross distances is \(D^2/2\) plus the squared separation of the midpoints, so \(D^2\le2\). Since \(\rho=D/\sqrt{2(1+c)}\),
\[
  1-\lambda=\frac q\rho\ge\frac{\sqrt{3/2}}{13}>\frac9{100}.
\]
The last strict comparison follows from \(3\cdot10000>2\cdot169\cdot81\). Hence the closed rectangle \([1/2,1]\times[0,91/100]\) covers every physical \((c,\lambda)\).

All squared expressions below are in units of \(\rho^2\); conversion back to the original scale multiplies every entry by the same positive number. Put \(a_0=0\), \(a_h=2(1-T_h(-c))\), and write
\[
 d=(1-\lambda)^2,\quad U=d+\lambda a_1,\quad
 B_h=\lambda^2a_h,\quad C_h=d+\lambda a_h.
\]
Here \(a_h\) is the original–original squared distance at lag \(h\) in the path, \(B_h\) is isolate–isolate, and \(C_h\) is mixed. By [2816][form], \(a_1=D^2/\rho^2\), \(U=C_1=1/\rho^2\), and \(d=q^2/\rho^2\). The following closed inequalities are therefore necessary:
\[
 a_1/2\le U\le a_1,\qquad
 a_h\le U\ (2\le h\le6),\qquad
 169d\ge U.                                                     \tag{1}
\]
For an explicit rational evaluation put \(r=1-c^2\); the six polynomials are
\[
 (a_1,\dots,a_6)=
 \bigl(2(1+c),\ 4r,\ 2(1+c)(2c-1)^2,\ 16c^2r,\
      2(1+c)(4c^2-2c-1)^2,\ 4r(4c^2-1)^2\bigr).
\]
These follow by expanding the Chebyshev recurrence.

## 2. A complete small dyadic certificate

The following nine expressions are actual positive squared lengths strictly below the unit label:
\[
             B_1,B_2,B_3,B_4,\quad C_0,C_2,C_3,C_4,C_5 .
\]
Each allowed lag occurs in the seven active sites and five selected sites. For \(B_h\), use \(a_h\le a_1\) and \(\lambda^2a_1<U\). For \(C_0\), use \(d<U\). For \(h\ge2\), use \(C_h\le d+\lambda U<U\): the latter strict difference is \((1-\lambda)(U-(1-\lambda))>0\), since \(U-(1-\lambda)=\lambda(a_1-(1-\lambda))\) and \(a_1\ge3\). The extra candidates \(a_2,\ldots,a_6\) may be added wherever the particular interval proves them strictly smaller than \(U\). A candidate is not assumed distinct merely because its pair or formula is different.

The deterministic [verifier](verify.js) encloses each expression on every tested rectangle with integer endpoints in units of \(2^{-44}\). Rational ends open outward. Addition and negation are exact at this scale; multiplication rounds the minimum product down and the maximum up; squaring uses zero as the lower end exactly when the factor interval meets zero, and otherwise uses the smaller endpoint square rounded down. The bounds (1) reject only when two interval ends prove a strict contradiction. With or without extra \(a_h\) candidates, the checker then scans interval upper ends in increasing order, choosing the first interval and each next interval whose lower end strictly exceeds the last chosen upper end. Every chosen interval then represents a genuinely different label. The checker rejects a box when at least nine below-unit candidates are certified different in this way. Otherwise both closed halves in the longer coordinate are put on the stack, including their common boundary. The exceptional depth and work guards are hard errors, not rejections.

Run \(\texttt{node verify.js}\) and compare [replay.txt](replay.txt). The entire search has 409 visited boxes and depth at most 14. There are 128 leaf contradictions from a nonconsecutive active chord, 14 from the \(q\) bound, and 63 boxes certified to have at least nine different below-unit lengths (29, 21, 5, and 8 boxes with 9, 10, 11, and 12 disjoint intervals respectively). These are all 205 leaves of the complete binary subdivision. No box remains. The distinct original labels \(1,D\) then give at least eleven labels.

## 3. Exact four-pivot control

On the outer unit circle take \(X_j=\exp(6\pi i j/7)\) for \(0\le j\le5\). Add \(Y_j=(43/50)X_j\) for \(1\le j\le4\). Put \(\lambda=43/50\), \(c=\cos(\pi/7)\) and \(\rho=1\) in the squared formulas, before normalizing the second label. Modulo the heptagonal period \(a_2=a_5\) and \(a_3=a_4\), so also \(C_3=C_4\). The complete strict list is
\[
 d<B_2<C_2<a_2<B_3<C_3<a_3<B_1<U<a_1 .
\]
Indeed \(c\) is in \((9/10,451/500)\): the three nontrivial roots of \(8c^3-4c^2-4c+1\) are the cosines of \(\pi/7,3\pi/7,5\pi/7\), by \(T_7(c)+1=(c+1)(8c^3-4c^2-4c+1)^2\); the two latter cosines are less than \(1/2\). The polynomial takes opposite signs at the given rational endpoints. The verifier uses this bracket to certify each strict comparison in the list and \(169d>U\). Each displayed label occurs; among the six outer sites only consecutive edges have the diameter. The only mixed unit label is \(C_1\), so each added site has just its two intended outer unit supports. Dividing all lengths by \(\sqrt U\) normalizes the second largest to one and gives \(q=\sqrt{d/U}>1/13\) as the minimum. This ten-site example establishes sharpness only for the local palette condition, not a claim about rare multiplicities or a counterexample to the original conjecture.

No control on the spacing of nonconsecutive separate runs, no all-order bound on the number of seams, and no unrestricted order-21 theorem are asserted.

[form]: https://github.com/blakestone-x/math/blob/f886aef30b241aa9cd301d2273f948830b90a5dc/Erdos-132-convex-lattice/concentric-all-pair-seam-normal-form-2816/theorem.md
