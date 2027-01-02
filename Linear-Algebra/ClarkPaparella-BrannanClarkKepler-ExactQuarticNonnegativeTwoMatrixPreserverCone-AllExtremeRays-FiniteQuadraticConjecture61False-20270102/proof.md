# Exact quartic cone and all extreme/exposed rays of two-by-two nonnegative-matrix polynomial preservers; no finite quadratic boundary description

January 2, 2027.

## 1. Source questions and scope

B. J. Clark and P. Paparella, *Polynomials that preserve nonnegative matrices*, Linear Algebra Appl. 637 (2022), 110–118, arXiv:2109.03360, https://arxiv.org/pdf/2109.03360 [CP1], ask in Problem 5.3 (printed p.7) to identify the extreme rays of the classical Loewy–London polynomial-preserver cone \({\cal P}_n\). Their Corollaries 4.2 and Theorem 4.11 show that in degree at most four and order n=2, only the center coefficient x² can be negative. Their companion *Polynomials that preserve nonnegative matrices of order two*, arXiv:2109.13365, https://arxiv.org/pdf/2109.13365 [CP2], Theorems 4.3 and 5.4, characterizes all \({\cal P}_2\) by scalar polynomial inequalities (based on Bharali–Holtz). We explicitly credit and use that result. 

J. Brannan, B. J. Clark and G. Kepler, *Properties of the cone of polynomials of fixed degree that preserve nonnegative matrices*, arXiv:2402.04508, August 2024 revision, https://arxiv.org/pdf/2402.04508 [BCK], show the cone \({\cal P}_{2,4}\) is non-polyhedral (credited to Loewy) and discuss the higher-order analogous cones. Their concluding Conjecture 6.1 on printed p.9 proposes a description of \({\cal P}_{n,2n}\) via finitely many quadratic forms; the authors' explicit explanatory sentence says that finitely many quadratic forms describe its boundary. We prove that such a finite quadratic description is impossible already for n=2. We interpret that sentence as an exact boundary or membership description, not a merely sufficient collection of inequalities (a one-way sufficient condition alone is trivially available by requiring every coefficient nonnegative). 

We also give a continuous exact coefficient-amplitude description and identify **all** extreme rays of \({\cal P}_{2,4}\), answering the fixed-order/fixed-degree version of CP1 Problem 5.3. We do not claim the extreme rays of the full \({\cal P}_2\), of arbitrary degrees, or of higher order.

Write
\[
 {\cal P}_{2,4}=\{p\in\mathbb R[x],\deg p\le4:
                  p(A)\ge0\text{ entrywise for every }A\in\mathbb R_{\ge0}^{2\times2}\}.
\]
Here p(A) is the ordinary matrix functional calculus, not an entrywise map. Use the coefficient convention
\[
 p(x)=a_0+a_1x-bx^2+c x^3+d x^4 .
\tag{1}
\]

**Theorem 1 (exact numerical quartic cone).** Membership in \({\cal P}_{2,4}\) requires \(a_0,a_1,c,d\ge0\). Subject to these conditions, if \(b\le0\) the polynomial automatically belongs to the cone. If \(b>0\), membership is equivalent to \(d>0\) and the two explicit scalar constraints
\[
 a_0\ge\frac{b^2}{4d},\qquad
 a_1\ge 3c r^2+8d r^3,\qquad
 r=\frac{-3c+\sqrt{9c^2+24db}}{12d}>0.
\tag{2}
\]
Equivalently r is the unique positive solution of \(b=3cr+6dr^2\).

**Theorem 2 (all extreme rays and the exact exposed subset).** Up to positive scaling, the complete extreme-ray list is the five monomials \(1,x,x^2,x^3,x^4\), together with the family
\[
 \begin{split}
 d&>0,\quad c\ge0,\quad r>0,\quad b=3cr+6dr^2,\\
 a_0&=\frac{b^2}{4d},\qquad a_1=3cr^2+8dr^3
 \end{split}
\tag{3}
\]
in coefficient convention (1). Every member of this family spans an exposed ray. Of the five monomial rays, precisely (1,x,x^2,x^3) are exposed; the (x^4) ray is extreme but not exposed. This is a classification of the extreme rays of the fixed quartic cone only; it does not assert that these rays are extreme after embedding into higher-degree cones, although that could separately be checked.

**Theorem 3 (negative finite-quadratic-boundary answer).** The set \({\cal P}_{2,4}\) cannot be defined by finitely many real polynomial inequalities of degree at most two in its five coefficient coordinates. More generally it cannot be defined by **any finite Boolean combination of sign conditions of such polynomials**. In particular, no finite family of quadratic forms can describe its boundary in the sense of BCK Conjecture 6.1. A two-dimensional affine section contains a smooth boundary arc not lying in any finite union of zero loci of nonzero bivariate quadratics.

## 2. Exact numerical cone from prior two-by-two characterization

The required signs \(a_0,a_1,c,d\ge0\) follow from CP1 Corollary 4.2 and Theorem 4.11. For clarity, the first two coefficients are nonnegative by the nilpotent size-two shift and the scalar zero matrix: \(p(0)=a_0\ge0\) and \(p(\begin{smallmatrix}0&1\\0&0\end{smallmatrix})\) has offdiagonal a1. The last two follow by taking the size-two cycle \(C\) with \(C^2=I\) and large input \(tC\): its diagonal polynomial has largest even coefficient d and its offdiagonal polynomial largest odd coefficient c. If either is negative, the corresponding entry is negative for large t. If b≤0, all coefficients are nonnegative, proving sufficiency in that case.

Assume b>0. We use CP2's exact Theorem 5.4, printed p.5, which states that a real polynomial p belongs to \({\cal P}_2\) if and only if
1. \(p'(x),p_{\mathrm e}(x),p_{\mathrm o}(x)\) are all nonnegative on \(x\ge0\), where \(p_{\mathrm e},p_{\mathrm o}\) denote its even and odd parts; and
2. \(u p(\lambda)+\lambda p(-u)\ge0\) for \(0<u\le\lambda\).
These are precisely conditions (5)–(6) in CP2 Theorem 4.3 in their decomposed form. They follow by spectral interpolation for positive two-by-two matrices, and continuity to nonnegative matrices. Their characterization is a prior theorem, not claimed here.

For (1),
\[
 p_{\mathrm e}(x)=a_0-bx^2+d x^4,\quad p_{\mathrm o}(x)=a_1x+c x^3.
\]
The odd part is nonnegative since \(a_1,c\ge0\). For b>0, the even part is nonnegative for all \(x\ge0\) exactly when \(d>0\) and \(a_0\ge b^2/(4d)\), by minimizing the quadratic in \(x^2\) at \(x^2=b/(2d)>0\).

The second spectral condition is automatically satisfied once the even part is nonnegative and the indicated coefficient signs hold. Indeed for \(0<u\le\lambda\) an exact algebraic cancellation gives
\[
 \frac{u p(\lambda)+\lambda p(-u)}{u\lambda(u+\lambda)}
 =\frac{a_0}{u\lambda}-b+c(\lambda-u)
       +d(\lambda^2-\lambda u+u^2).
\]
Because \(c,d\ge0\), \(\lambda-u\ge0\), and \(\lambda^2-\lambda u+u^2=(\lambda-u)^2+\lambda u\), the right side is at least
\[
 \frac{a_0}{u\lambda}+d u\lambda-b
 \ \ge 2\sqrt{a_0d}-b\ge0
\]
by the even-part condition. In the other direction the even-part condition is already necessary from CP2 (or the scalar two-cycle), so no constraint has been lost.

It remains to require the cubic derivative
\[
 p'(x)=a_1-2bx+3cx^2+4d x^3\ge0\quad(x\ge0).
\]
Its derivative is \(-2b+6cx+12d x^2\), which is strictly increasing on \([0,\infty)\), starts negative, and grows to infinity. Hence \(p'\) has a unique minimum at the positive root \(r\) of \(b=3cr+6dr^2\); solving gives r in (2). Its minimum equals \(a_1-3cr^2-8dr^3\). Therefore its nonnegativity is exactly the second inequality (2). This completes the precise reduction of the prior general two-by-two characterization to the closed numerical amplitude formula for quartics.

## 3. Complete quartic extreme ray classification

A ray through a nonzero polynomial p of a convex cone is extreme when each decomposition \(p=p_1+p_2\) inside the cone has both summands in that same ray (allowing zero). It is exposed if the cone intersects a supporting hyperplane in exactly the ray.

If all coefficients are nonnegative, a polynomial with at least two nonzero coefficients decomposes into distinct positive monomials and is not extreme. Conversely each single positive monomial is extreme: in a decomposition into two elements of the cone, all coefficients except that at x² are nonnegative in both summands. Thus no summand can have a nonzero noncentral coefficient absent from the original monomial. A negative x² summand would require \(a_0>0,a_1>0,d>0\) by (2), which is impossible if at most one other degree is present. Consequently both summands are nonnegative-coefficient multiples of the same monomial. This reproduces the special monomial assertion of CP1.

The monomials 1, x, x², x³ are exposed as follows. The sum of all noncentral coefficients is nonnegative, and its zero set in the cone is exactly the nonnegative x² ray. To expose 1, use the sum \(a_1+c+d+p'(1)\), each summand nonnegative. Its zeros force \(a_1=c=d=0\) and then \(p'(1)=-2b=0\), leaving exactly constants \(a_0\ge0\). To expose x, use \(a_0+c+d+p_{\mathrm e}(1)\), which likewise forces all coefficients except \(a_1\) to vanish. To expose x³ use \(a_0+a_1+d+p_{\mathrm e}(1)\).

The quartic monomial \(x^4\), in contrast, is not exposed. For any \(d>0\), choose \(b=1,c=0\) and both inequalities in (2) tight, i.e.
\[
 r=(6d)^{-1/2},\quad a_0=\frac1{4d},\quad a_1=8d(6d)^{-3/2}.
\]
These polynomials \(p_d\) belong to the cone and have the form \(d x^4-x^2+o(1)\) in the remaining coefficient coordinates as \(d\to\infty\). If a supporting linear functional L is nonnegative on the cone and vanishes at \(x^4\), then
\[
 0\le L(p_d)=a_0L(1)+a_1L(x)-L(x^2)
\]
for all d. Hence \(L(x^2)\le0\). Because \(x^2\) itself belongs to the cone, \(L(x^2)\ge0\); thus L also vanishes on the different monomial ray \(x^2\). No supporting hyperplane can expose \(x^4\) alone.

Now suppose b>0 so that conditions (2) apply. If \(a_0>b^2/(4d)\), subtract a sufficiently small positive multiple of the polynomial 1 to obtain another element of the cone, still with the same negative center coefficient. The decomposition into these two nonproportional cone elements shows p is not extreme. Likewise if \(a_1>3cr^2+8dr^3\), subtract a small positive multiple of x. Consequently every extreme ray with b>0 must lie at both equalities (3).

Conversely suppose both equalities hold. Put \(t=\sqrt{b/(2d)}>0\). Then
\[
 p_{\mathrm e}(t)=0,\qquad p'(r)=0.
\]
The linear functional \(L(q)=q_{\mathrm e}(t)+q'(r)\) on quartic coefficient space is nonnegative throughout \({\cal P}_{2,4}\) by CP2 and is zero on p. It is not identically zero on the cone (evaluate at the constant polynomial 1).

We show \(\ker L\cap{\cal P}_{2,4}\) equals the ray of p. For any q in this intersection, each of the two nonnegative terms in L must vanish. Write its coefficients \(A_0,A_1,-B,C,D\) in the same convention as (1), with \(A_0,A_1,C,D\ge0\). Since \(q_{\mathrm e}(x)=A_0-Bx^2+D x^4\) is nonnegative on \(x\ge0\) and vanishes at an interior point t>0, its derivative there vanishes as well. The two equations force
\[
 B=2D t^2,\qquad A_0=D t^4 .
\tag{4}
\]
Likewise \(q'(x)\ge0\) on \(x\ge0\) and \(q'(r)=0\) with r>0, so \(q''(r)=0\). These yield
\[
 -2B+6Cr+12Dr^2=0,\qquad
 A_1-2Br+3Cr^2+4Dr^3=0.
\tag{5}
\]
Equations (4)–(5) uniquely express \(A_0,B,C,A_1\) as scalar multiples of D, with proportionality constants depending only on t and r. If D=0, all coefficients vanish; if D>0, the reference polynomial p with leading coefficient d>0 satisfies the same equations, hence \(q=(D/d)p\). The ray is therefore exposed by L and in particular extreme. This completes the classification; all nonmonomial extreme rays are exposed, and the preceding monomial analysis gives exactly the one nonexposed extreme ray (x^4).

## 4. Finite quadratic boundary description is impossible

Use fixed coefficients \(a_0=10000,\ c=d=1\) and consider the two-dimensional affine plane of remaining parameters (a1,b). On the open rectangle
\[
 \mathcal R=\{1<a_1<100,\quad 1<b<40\}
\]
the even-part inequality in (2) is automatically strict, since \(b^2/(4d)<400<10000\). All coefficient sign restrictions are satisfied. Thus the relative boundary of the cone within this rectangle is the exact graph
\[
 b=3r+6r^2,\qquad
 a_1=3r^2+8r^3.
\tag{6}
\]
In particular the arc \(1<r<2\) lies inside \(\mathcal R\): b runs between 9 and 30, a1 between 11 and 76. Each point of the arc is a genuine boundary point of the affine section, because increasing a1 by a sufficiently small positive amount gives membership and decreasing it by such an amount violates the derivative condition.

No nonzero polynomial Q(a1,b) of total degree at most two vanishes identically on this arc. Indeed write a general such polynomial as
\[
 Q=A a_1^2+B a_1 b+C b^2+D a_1+E b+F.
\]
Substituting (6), the six listed monomials, in that order, have respective highest powers of r of degrees \(6,5,4,3,2,0\), each with nonzero leading coefficient. If the substituted polynomial vanishes on the open real interval \(1<r<2\), it is identically zero. In descending degree the coefficients A,B,C,D,E,F must each vanish in turn, proving the claim. Consequently each nonzero quadratic has at most finitely many zeros along the arc (at most six). A finite union of their zero loci cannot cover the arc.

This is already a contradiction to any finite membership representation by quadratic inequalities, even nonhomogeneous ones, in the original five coefficient variables. Restrict those finitely many polynomials to our affine plane, obtaining bivariate polynomials of degree at most two. Those that restrict identically to zero may be ignored as constant sign tests, since their values never change in that plane. Outside the union of the zero sets of the remaining nonconstant/nonzero tests, all their signs are locally constant by continuity. Thus any set described by a finite Boolean combination of those tests must have its relative boundary contained in that union. But (6) contradicts this. The argument proves the stronger finite-Boolean impossibility in Theorem 3, not merely non-polyhedrality.

For geometric clarity the curve actually has the cubic equation
\[
 27(a_1+b/2+1/8)^2=8(b+3/8)^3 .
\]
Indeed substituting \(u=r+1/4\) gives \(b+3/8=6u^2\) and \(a_1+b/2+1/8=8u^3\). We did not need algebraic irreducibility of this cubic for the quadratic impossibility, since the explicit polynomial substitution already proved that no nonzero quadratic covers an open arc.

This precisely refutes the BCK Conjecture 6.1 finite quadratic boundary description already at order two. The theorem does not deny that finitely many polynomial inequalities of higher degrees may describe the cone; indeed a semialgebraic characterization is consistent with the quartic formula above. It also does not deny that some finite sufficient quadratic tests yield proper subcones. The source's intended exact boundary claim is what fails.

## 5. Verification and reference scope

Actual CP1 source arXiv:2109.03360, Corollary 4.2, Theorems 4.11–4.12 and Problem 5.3 were directly read. Actual CP2 arXiv:2109.13365 Theorem 4.3 and Theorem 5.4 (printed pp.4–5) were directly reopened to verify exact inequalities and assumptions. Actual BCK arXiv:2402.04508 Conjecture 6.1 and the following finite-quadratic explanatory sentence, printed p.9, were directly read. Loewy's 2023 strict containment and nonpolyhedral antecedent, and BCK's previous numerical-bound and nonpolyhedral discussions, are credited. The exact numerical cone here is a specialized algebraic deduction from CP2, not a new general classification of \({\cal P}_2\); the complete fixed-quartic extreme rays and finite-quadratic-boundary obstruction are the new claims. Independent focused prior and mathematical cold checks pending.


### Final independent audit receipt
Director, physics, combinatorics and prior-review independently cold reconstructed the numerical inequalities, all extreme/exposed-ray arguments including the unique x⁴ nonexposed ray, and finite Boolean quadratic obstruction via the explicit cubic arc; all HARD. Fresh WRS14,045/AIRR5,372 broad title/abstract gate at 10:27 UTC found no exact Loewy–London quartic cone/finite quadratic result. Independent current direct BCK Conj6.1 queries and alternate topic titles found the actual BCK source and CP primary characterization only, no later quartic exposed-ray classification or exact conjecture counterexample, scoped GREEN. Root complete-tree category-independent gate no duplicate. No mathematical change following these audits.
