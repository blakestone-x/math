# Finite two-label special phases with three supports and no special reuse

**Theorem.** Consider eight diameter endpoints with diameter graph \(P_4+2K_2\), normalized diameter one. They have exactly three distinct cross supports, in the sense of the [five-edge dimension reduction](../diameter-forest-five-edges-eight-endpoints-rank/README.md). The special pair, formed by the two outer matching edges of \(P_4\), has a support \(S\) of size two, and none of the five ordinary pairs uses \(S\). Then the following are finite:

- The normalized turn gaps, hence the special \(P_4\) geometry, of the nonedge-gap case in any endpoint configuration with at most eight distances.
- The same data in the equal-gap case for any extension of at least 15 points with at most eight distances and no additional diameter endpoints. This applies to the 17-point residual.

The proof constructs explicit necessary univariate polynomials for the phase. It does not claim a finite list of all full endpoint coordinates at a singular phase. Special reuse, the special support of size three, and configurations with more than three distinct supports are outside this theorem.

## 1. Axis and core reductions

Orient the special \(P_4\) as the signed consecutive unit vectors \(1,-e^{i\alpha},e^{ih}\), where \(h=\alpha+\beta\), \(0<\alpha,\beta<\pi/3\). The special axes are \(0,h\) and the other two do not lie in their intervening \(h\)-arc, by the [forest staircase](../diameter-forest-staircase/README.md). Let the two ordinary supports be \(U,T\). The [ordinary-support rigidity lemma](../diameter-forest-five-edges-eight-endpoints-singleton-three-support/README.md) gives each a single multiset of cross squares and one shorter projective angle. These two angles differ, since a direction of ordinary degree three cannot have all three neighbors at one fixed shorter angle.

Use units of \(\pi\) temporarily. The four axes are \(0,p,q,h/\pi\), with \(h/\pi<p<q<1\). For each of the five nonspecial pairs take its directed difference in \((0,1)\) or its complement in 1 as its shorter angle. Assign each ordinary angle to one of two names, using both and fixing the name on pair \(01\). The 480 rational linear systems give three isolated charts (whose \(h/\pi\) values lie in \(\{1/5,1/4\}\)) and three affine charts. The latter have two axis patterns:
\[
\begin{array}{c|c|c|c}
 &p&q&\text{3-edge path of one ordinary support}\\ \hline
I&1/3+2h/(3\pi)&2/3+h/(3\pi)&0,2,1,3\\
II&1/3+h/(3\pi)&2/3+2h/(3\pi)&0,1,2,3 .
\end{array}
\]
In I the other support is the matching \((01,23)\), and in II it is \((02,13)\). The affine I charts lie on the two sides of \(h/\pi=1/4\); II has \(h/\pi<1/2\). Retain \(h= \pi/4\) as one of the isolated opportunities. All affine-chart ordinary angles are nonperpendicular away from that value. The coefficient count is an exact necessary angle test, not a realizability assertion.

The three special nonunit squared chords have squares
\[
x=2-2\cos\alpha,\quad y=2-2\cos\beta,\quad
z=3-2\cos\alpha-2\cos\beta+2\cos h .
\]
Exactly two are equal. If \(x=y\) then \(\alpha=\beta=h/2\). Otherwise reverse the path if needed so \(z=x\), giving
\(\cos\beta=1/2+\cos h\), hence \(\pi/3<h<\pi/2\).

## 2. Explicit Laurent and quadratic arithmetic

Put \(Z=e^{ih/6}\) and \(\omega=e^{i\pi/3}\). Work with Laurent polynomials in \(Z\) over the canonical quotient \(\mathbb Q[\omega]/(\omega^2-\omega+1)\). Conjugation sends \(Z\) to \(Z^{-1}\) and \(\omega\) to \(1-\omega\). The four oriented axes are
\[
(1,\omega Z^4,\omega^2 Z^2,Z^6)\quad\text{or}\quad
(1,\omega Z^2,\omega^2 Z^4,Z^6).
\]
For equal gaps the middle unit is \(Z^3\). For the nonedge-gap case, put \(r=e^{i\beta}\) and \(M=1+Z^6+Z^{-6}\). Then
\[
r^2-Mr+1=0,\qquad \overline r=M-r,\qquad e^{i\alpha}=Z^6/r .
\]
Use the explicit second quotient with basis \(1,r\) over the Laurent ring. The discriminant, multiplied by \(Z^{12}\), is \((Z^{12}-Z^6+1)(Z^{12}+3Z^6+1)\). The first factor is squarefree and has no common root with the second, so the discriminant is not a square even in \(\mathbb C(Z)\). Consequently the norm of every nonzero expression \(A+Br\) is the nonzero Laurent polynomial \(A^2+MAB+B^2\). The verifier uses this explicit norm, never a shared-symbol algebraic-number field.

In each ordinary group, the common multiset determines the same ordering orbit under endpoint flips and exchanging dimers. This is the [opposite-pair orbit lemma](../diameter-forest-five-edges-eight-endpoints-singleton-three-support/README.md). Thus comparing two pairs gives a possible isometry of their dimer positions. If their oriented reference axis vectors are relabeled to \(u,v\) and the target axes are \(u',v'\), the linear part is either \(w\mapsto u'\overline u\,w\), if it carries \(v\) to \(v'\), or \(w\mapsto u'u\,\overline w\), if this carries \(v\) to \(v'\). The center displacement changes sign when the order of the two reference dimers is swapped. There are exactly four compatible choices for each comparison off the perpendicular phase: the sign of the nonzero axis dot product specifies the relative endpoint flip, and distinct nonparallel axes determine the linear part uniquely. Three comparisons give 64 routes per affine chart.

Scale center displacements by two and let \(d\) denote the first one along the three-edge path. Its end-to-end displacement is \(\tau=1-2e^{i\alpha}+Z^6\), nonzero since \(|1+e^{ih}|<2\). The displacement formulas on a route give
\[
a d+b\overline d=\tau,\qquad x_0d+y_0\overline d=0.
\]
The second equation matches the other support's two dimer pairs. All coefficients are canonical Laurent polynomials.

If \(x_0\overline{x_0}-y_0\overline{y_0}\) is generically nonzero, it is a necessary vanishing polynomial since \(d=0\) would contradict \(\tau\ne0\). If the determinant is identically zero but the match relation is not trivial, let \(L=a y_0-b x_0\). Away from \(L=0\), \(d=\tau y_0/L\), and the conjugate equation requires
\[
\tau x_0\overline L+\overline\tau\,\overline{y_0}L=0 .
\]
If this expression is nonzero as a field element, take its norm. Otherwise use the displayed rational formula for \(d\). If the matching relation is identically trivial, use the path determinant \(a\overline a-b\overline b\) and solve for \(d\); the checker asserts this is generically nonsingular in these routes. All zeros of any used nonzero denominator are put in the exceptional polynomial set, so no singular phases are silently lost. The checker verifies the generic route counts and forms the squared cross labels with a common denominator \(D=4|L|^4\) (or the corresponding path determinant).

## 3. Metric and anchor projection

The generic rational-coordinate routes in the nonedge-gap case have nine or ten formally different nonunit squared labels. Choose any eight different coefficient vectors for their numerators. At a physical phase at most seven nonunit labels are present, so a difference vanishes. Add the nonzero norms of these differences to the witness set. Each affine family has 70 distinct nonzero Laurent polynomials after stripping monomial powers, with maximum degree 96.

In the equal-gap case eight routes in each family already have eight different generic nonunit labels, and the same pigeonhole test applies. There are eight other routes with exactly seven different generic nonunit labels. First put all pair-difference polynomials of those seven in the witness set. Away from their zeros the endpoint palette is complete for any at-most-eight-distance extension: all seven nonunit labels are different, and the endpoint diameter supplies the eighth.

For an extra point, use anchors \(0,1,C\), where \(C=1-Z^3\), and set \(s=|C|^2\). The three assigned squared radii \(a,b,c\) determine at most one point, because these anchors are noncollinear. Necessarily
\[
[\,2a-2c+2s-s(a-b+1)\,]^2
=s(4-s)[\,4a-(a-b+1)^2\,].
\]
This is the identity obtained from subtracting the first circle equation and using \(\operatorname{Re} C=s/2\), \((\operatorname{Im} C)^2=s(1-s/4)\). On each seven-label generic route the verifier substitutes all \(7^3\) assignments (using the common denominator \(D\)); exactly six yield a formal identity. Put the other nonzero numerators in the witness set. An extension by at least seven isolates cannot use only those six assignments. Hence at least one witness polynomial must vanish. There are 990 distinct nonzero Laurent polynomials per affine family after stripping monomial powers, with maximum degree 94.

The isolated angle charts and the zeros of these finitely many nonzero polynomials give finitely many \(h\), hence finitely many \(\alpha,\beta\) from the explicit core equations. The direction data are then finite by the same angle ledger. This is a finite phase result, not a claim that the necessary polynomials are irreducible or that every root yields a geometry.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The checker constructs the Laurent coefficients, norms and nonidentity anchor numerators directly in the displayed quotients; it does not isolate any roots. The proof and replay do not need the global distance-frequency inequalities.
