# Exact shape transitions for the longest shortest fence among trapezoids

17 December 2026. Author freeze v1. This is a restricted optimization over trapezoids (including parallelograms), not a claim over all quadrilaterals except at small fractions and at the already known bisecting endpoint.

Let \(Q\) be a convex quadrilateral of area one. For a fraction \(c\in(0,1)\), set \(p=\min(c,1-c)\) and compare the squared relative isoperimetric profile, i.e. the squared length of the shortest internal fence realizing \(c\). Define
\[
 U(t)=t(\cot t+\tan t),\qquad
 F(t)=\frac{U(t)-1}{t}+\frac{4}{\pi-2t}-2.
\]
Let \(t_*\) be the unique root of \(F\) in \((0,\pi/2-1)\), and let \(p_*=(\pi-2t_*)^{-1}\).

**Theorem.**
1. For \(0<p\le1/\pi\), among all convex quadrilaterals the maximum is \(\pi p\). The maximizers are exactly the rectangles with shorter squared side at least \(\pi p\).
2. Among trapezoids, for \(1/\pi<p<p_*\) the unique maximizer up to isometry is the square, with value \(1\).
3. At \(p=p_*\) exactly two trapezoid shapes maximize: the square and a nonrectangular isosceles trapezoid with height \(1\) and acute angle \(\pi/2-t_*\). Both have value \(1\).
4. For \(p_*<p\le1/2\), the unique maximizing trapezoid is nonrectangular and isosceles, with squared height \(L\) and acute angle \(L/(2p)\). Here \(L\in(1,\pi p)\) is determined by the unique solution
\[
 t=\frac{\pi-L/p}{2},\qquad
 t\bigl(L\tan t+1/(L\tan t)+4p-2\bigr)=L.
\]
All three types of fence bounds are active at this trapezoid. At \(p=1/2\) the equation reduces to the Bogosel–Bucur–Fragalà bisecting equation. The theorem is an all-fraction result within trapezoids; no proof of trapezoid optimality among arbitrary quadrilaterals for \(1/\pi<p<1/2\) is supplied.

**Proof.** Use Bogosel–Bucur–Fragalà, [Remark 7(ii), formula (13)](https://arxiv.org/html/2609.07929v1#S2), which expresses the squared profile of a convex polygon as the minimum of one term for each pair of sides: adjacent sides with angle \(\alpha\) contribute \(2\alpha p\); a nonparallel opposite pair contributes \(2\theta(p+A_0)\), with \(\theta\) the supporting wedge aperture containing the polygon and \(A_0\) the added area of its hull with the wedge apex; parallel sides contribute the squared separation. No assertion of term-by-term minimizer realizability is needed, only the minimum formula.

The smallest angle of a quadrilateral is at most \(\pi/2\), with equality only for a rectangle. Thus the profile squared is at most \(\pi p\), and equality requires a rectangle. For a rectangle with shorter side squared \(D\le1\), the exact value from the same formula is \(\min(\pi p,D)\). This proves part 1; for \(p>1/\pi\) only the square among rectangles attains \(1\).

A parallelogram has a pair of supporting parallel sides at separation \(h\le1\): if an edge length is at least \(1\) use its pair since the area is one, and at least one edge has length at least \(1\) because the area is at most the product of neighboring edge lengths. If both edge lengths are at most \(1\), area one forces a square. Thus every other parallelogram has score strictly below \(1\).

For a trapezoid with unequal parallel bases, let its height be \(h>0\), \(H=h^2\), and write \(s_1,s_2\) for the horizontal inward displacement per unit height of its left and right legs when moving from the longer base to the shorter base; one displacement may be negative. Put \(s=(s_1+s_2)/2>0\). The longer and shorter widths are \(1/h+s h\) and \(1/h-s h\); the latter is positive exactly when \(sH<1\). The minimum of its four interior angles is \(\pi/2-\max_i|\arctan s_i|\), which is at most \(\pi/2-\arctan s\) with strict inequality if \(s_1\ne s_2\). The two leg lines meet above the shorter base; their wedge aperture is \(\arctan s_1+\arctan s_2\). At fixed sum \(2s>0\) this aperture is maximized uniquely at \(s_1=s_2=s\): the derivative of \(x\mapsto \arctan x+\arctan(2s-x)\) is positive for \(x<s\) since \(|x|<|2s-x|\), and negative for \(x>s\). The added hull area is the triangle beyond the shorter base, with base \(1/h-s h\) and height \((1/h-s h)/(2s)\). Hence it is \((1/h-s h)^2/(4s)\), independent of unequal leg displacement. The squared separation of the parallel lines is unchanged by centering. Therefore making the trapezoid isosceles at these widths and height increases the angle and wedge terms (strictly for an off-center trapezoid) and preserves the separation term.

For the centered shape let \(t=\arctan s>0\). Its three candidate bounds are
\[
 p(\pi-2t),\qquad H,\qquad
 W_p(t,H)=t\bigl(H\tan t+1/(H\tan t)+4p-2\bigr),
\]
where the last expression follows by inserting the added triangle area and the wedge aperture \(2t\). At \(t=0\) the last expression extends by \(W_p(0,H)=1/H\), and the three-term formula agrees with the centered rectangle.

For a target score \(L\in[1,\pi p]\) when \(p>1/\pi\), put \(T_L=(\pi-L/p)/2\). Necessarily \(0\le t\le T_L\) and \(H\ge L\). All choices \(H=L\) in this \(t\)-interval give legal positive shorter bases, because
\[
 L\tan t\le p(\pi-2t)\tan t
 \le \tfrac12(\pi-2t)\tan t
 \le \cot 1<1.
\]
Indeed \(T_L\le \pi/2-1\), the derivative of \((\pi-2t)\tan t\) has the sign of \(\pi-2t-\sin(2t)>0\) on this interval, and \(\pi/4<1<\pi/2\). At \(t>0\), \(W_p(t,H)\) strictly decreases with \(H\) for \(H\tan t<1\), as differentiation gives \(t\tan t[1-(H\tan t)^{-2}]<0\). The same monotonicity holds at \(t=0\) by continuity. Thus whenever \(L\) is achieved at some \(H\ge L\), it is also achieved at \(H=L\). It remains to test \(W_p(t,L)\ge L\).

For \(L\ge1\), this function is strictly convex in \(t\in[0,T_L]\) in the sense of the strict chord inequality. In fact, for \(t>0\),
\[
 (t\cot t)''=2\csc^2t(t\cot t-1)>-2,\qquad
 (t\tan t)''=2\sec^2t(1+t\tan t)>2.
\]
The first estimate is equivalent to \(t>\sin t\cos t\) using \(\cos t>0\). Consequently \(W_p''(t,L)>-2/L+2L\ge0\); at zero use the continuous extension. Endpoint \(0\) has value \(1/L\). For \(L>1\), feasibility is therefore equivalent to \(W_p(T_L,L)\ge L\). If \(W_p(T_1,1)\le1\), no \(L>1\) can be feasible, since a shape with \(H\ge L>1\) would require \(W_p(t,1)>W_p(t,H)\ge L>1\) for \(0\le t\le T_1\), contradicting the chord bound on \([0,T_1]\). If \(W_p(T_1,1)<1\), only the square attains \(1\). In the equality case strict convexity permits \(1\) only at \(0\) or \(T_1\) and strict height monotonicity forces \(H=1\). At \(T_1\), the angle term equals \(1\), which strictly decreases under any off-center displacement, so this second maximizing shape is isosceles.

If \(W_p(T_1,1)>1\), continuity makes some \(L>1\) feasible, while at \(L=\pi p\) there is only \(T_L=0\) and \(1/L<L\). Thus the maximal feasible \(L\in(1,\pi p)\) solves \(W_p(T_L,L)=L\). The root is unique: for \(1<L<L'\le\pi p\) with \(L'\) feasible, \(T_{L'}<T_L\) and \(W_p(T_{L'},L)>W_p(T_{L'},L')\ge L'>L\). The endpoint \(t=0\) gives \(1/L<L\), so convexity forces \(W_p(T_L,L)>L\). This excludes two distinct roots \(>1\). At the maximizing root the strict endpoint test and strict height monotonicity force \(t=T_L\) and \(H=L\). Here the angle term is also equal to \(L\), and any off-center displacement makes it strictly smaller, proving uniqueness in the full trapezoid class.

To locate the phase transition, at \(L=1\) write \(t=T_1\) so \(p=(\pi-2t)^{-1}\). Then \(W_p(T_1,1)-1=tF(t)\). The function \(U\) is strictly convex by the inequalities above and has \(U(0)=1\) and \(U'(0)=0\). Hence \((U(t)-1)/t\) is strictly increasing for \(t>0\). The second term \(4/(\pi-2t)-2\) also increases strictly. Thus \(F\) is strictly increasing, with limit \(4/\pi-2<0\) at zero; at \(t=\pi/2-1\) its second term is zero and \(U(t)=2t/\sin(2t)>1\). This proves existence and uniqueness of \(t_*\) and all stated cases.

**Prior scope.** B. Bogosel, D. Bucur and I. Fragalà, [*Symmetry breaking in the polygonal Szegö–Weinberger inequality as \(p\to1^+\): the longest shortest-fence quadrilateral*](https://arxiv.org/html/2609.07929v1), Theorem 1, settles the bisecting optimizer even over all quadrilaterals. The arbitrary-fraction profile formula is used as stated, not reproved. The claims here concern its consequences for shape optimization at general fixed fractions; no priority claim is made.