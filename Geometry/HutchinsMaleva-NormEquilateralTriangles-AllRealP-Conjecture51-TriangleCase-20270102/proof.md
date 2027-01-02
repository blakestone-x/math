# Norm-equilateral triangles in planar ℓ_p: strict nonconstancy for every non-Euclidean exponent

**Exact scope.** This resolves the entire triangle case \(n=3\) of Hutchins–Maleva's Conjecture 5.1, including all even integer exponents \(p>2\). It does not resolve the other open polygon sizes.

## 1. Source and result

Ricky Hutchins and Olga Maleva, *Norm-equilateral polygons in Minkowski planes*, arXiv:2612.49966v1, 31 December 2026, https://arxiv.org/pdf/2612.49966v1 , §5, p.40, Conjecture 5.1, asks whether the maximum and minimum side lengths of norm-equilateral \(n\)-gons inscribed in the unit circle of \(\ell_p^2\) are equal if and only if \(p=2\) or \(n=6\), for all \(1<p<\infty\), \(n\ge3\). Their following Theorem 5.2 treats \(4\mid n\) for non-even-integer \(p\), and the introduction to §5 also states they establish \(n=4,8\) for all exponents. The triangle case is not included in those results.

We prove:

**Theorem.** Fix \(1<p<\infty\), \(p\ne2\). There are two equilateral triangles in the metric \(\|x\|_p=(|x_1|^p+|x_2|^p)^{1/p}\), each with all vertices on the unit circle, whose side lengths differ. In fact the side length is not locally constant as a function of the first vertex near \((1,0)\). Thus \(J(3,\ell_p^2)>S(3,\ell_p^2)\). For \(p=2\), every such triangle has side length \(\sqrt3\).

We only use existence of a triangle through each prescribed boundary point, as established for all Minkowski planes in the cited source (the discussion on pp.2–3 and Lemma 2.28). The following proof is elementary and does not need differentiability of the actual third-side-length function. We instead demonstrate an obstruction to keeping the side length fixed.

## 2. Exact axis triangle

For any \(p>1\), there is a unique \(a\in(0,1)\) with
\[
 (1+a)^p=(2^p-1)(1-a^p).
 \tag{1}
\]
Indeed, the left side is strictly increasing on \([0,1]\), the right side strictly decreasing, and their inequalities at the endpoints are opposite. Put \(b=(1-a^p)^{1/p}>0\). Equation (1) says that the three distinct points
\[
 z_0=(1,0),\quad z_+=(-a,b),\quad z_-=(-a,-b)
\]
form an equilateral triangle of side length \(t=2b\): the other two edge lengths raised to the power \(p\) equal \((1+a)^p+b^p=(2b)^p\). In particular \(t<2\).

Two sign observations drive the proof. At \(a=1/2\), the difference between left and right in (1) equals \(2^{-p}[3^p-(2^p-1)^2]\). Writing \(s=p/2\), the function \(4^s-3^s\) is strictly increasing for \(s>0\) (differentiate). Its value at \(s=1\) is \(1\). Equivalently,
\[
 a>1/2\quad(p>2), \qquad a<1/2\quad(1<p<2).
 \tag{2}
\]
Define
\[
 A=(1+a)^{p-1},\quad D=a^{p-1},\quad B=b^{p-1},\quad C=A-D>0.
\]
The difference
\[
 \Xi=a(1+a)C-b^p
   =a\big[(1+a)^p-a^p\big]-1
 \tag{3}
\]
has strictly the sign of \(p-2\). The last expression is strictly increasing separately in \(a>0\) and \(p>1\), for \(0<a<1\): the \(a\) derivative of \(a[(1+a)^p-a^p]\) is the sum of positive terms, and the \(p\) derivative is \(a[(1+a)^p\log(1+a)-a^p\log a]>0\). At \((a,p)=(1/2,2)\) it is zero. Now use (2).

## 3. Fixed-length analytic branches

Suppose, toward a contradiction, that every norm-equilateral triangle whose first vertex is sufficiently near \(z_0\) on the unit circle has the same side length \(t\). The source provides existence of a triangle through every such point. We show this contradicts (3).

For arbitrary Cartesian parameters \((x,y)\) in an open neighborhood of \((1,0)\), solve for the upper candidate vertex \((u(x,y),v(x,y))\) near \((-a,b)\) from
\[
 (-u)^p+v^p=1,\qquad (x-u)^p+(v-y)^p=t^p.
 \tag{4}
\]
The real powers appearing in (4) have positive bases in this neighborhood, hence define real-analytic functions for every real \(p>1\). The Jacobian in \((u,v)\), after dividing each row by \(p\), has rows \((-D,B),(-A,B)\) at the base point. Its determinant is \(BC>0\). The implicit function theorem therefore gives unique analytic \(u,v\). By reflection the lower candidate is \((u(x,-y),-v(x,-y))\).

There is no hidden selection issue. At the axis, any point \((U,V)\) of unit norm at distance \(t\) from \(z_0\) has
\[
 (1-U)^p-|U|^p=t^p-1 .
\]
The left side is strictly decreasing on \([-1,1]\) for \(p>1\), so \(U=-a\) and \(V=\pm b\). If triangles of side \(t\) exist arbitrarily close to the axis, compactness of the circle and the fixed nonzero mutual distance \(t\) force their other vertices, up to labeling, into the respective IFT neighborhoods. Otherwise a subsequence would limit to another axis configuration or a repeated vertex. Hence the purported local constancy implies that for all sufficiently small \(y\) with \(x=x(y)=(1-|y|^p)^{1/p}\), the remaining side condition is
\[
 |H(x,y)|^p+V(x,y)^p=t^p,
 \tag{5}
\]
where
\[
 H(x,y)=u(x,y)-u(x,-y),\qquad
 V(x,y)=v(x,y)+v(x,-y)>0.
\]
Here \(H\) is odd in \(y\), \(V\) is even, and \(V(1,0)=2b=t\). All the differentiations below take place at the base point \((x,y)=(1,0)\), with \(x,y\) independent Cartesian variables.

Differentiating (4) gives
\[
 u_x=A/C,\qquad v_x=DA/(BC),\qquad
 u_y=-B/C,\qquad v_y=-D/C.
 \tag{6}
\]
For instance the differential equations are \(-D\,du+B\,dv=0\) and \(A(dx-du)+B(dv-dy)=0\), which give (6).

## 4. Lower exponents: \(1<p<2\)

We have \(x(y)=1-|y|^p/p+O(|y|^{2p})\). By parity and analyticity,
\[
 H(x(y),y)=-2B\,y/C+o(|y|),\qquad
 V(x(y),y)=2b-\frac{2DA}{pBC}|y|^p+o(|y|^p).
\]
The latter uses \(y^2=o(|y|^p)\) and the mixed Taylor remainder. Substitution into (5) yields
\[
 0=2^p\left[\frac{B^p}{C^p}-\frac{DA}{C}\right]|y|^p+o(|y|^p).
 \tag{7}
\]
Indeed the vertical term has coefficient \(-p(2b)^{p-1}\cdot2DA/(pBC)=-2^pDA/C\).

But the bracket in (7) vanishes exactly when \(B^p=DA C^{p-1}\). Taking positive \((p-1)\)-th roots of both sides shows this is equivalent to \(b^p=a(1+a)C\), or \(\Xi=0\), contrary to (3). In fact the bracket is positive for \(p<2\), because \(b^p>a(1+a)C\). Thus the putative third side is strictly longer than \(t\) for all sufficiently small nonzero \(y\).

## 5. Higher exponents: \(p>2\)

Now \(x(y)=1+o(y^2)\). Also \(H(x(y),y)=O(y)\) and \(|H|^p=o(y^2)\). Consequently (5) requires \(V_{yy}(1,0)=0\), equivalently \(v_{yy}(1,0)=0\). We compute this derivative exactly and show it is strictly positive.

Differentiating (4) twice in \(y\) with \(x\) fixed, and using the notation in §2, gives
\[
 -D u_{yy}+Bv_{yy}
 +(p-1)(a^{p-2}u_y^2+b^{p-2}v_y^2)=0,
 \tag{8}
\]
\[
 -A u_{yy}+Bv_{yy}
 +(p-1)((1+a)^{p-2}u_y^2+b^{p-2}(v_y-1)^2)=0.
 \tag{9}
\]
Subtract (8) from (9), insert (6), and solve for \(u_{yy}\):
\[
 u_{yy}=\frac{p-1}{C^3}\left[
  ((1+a)^{p-2}-a^{p-2})B^2+
  b^{p-2}(C^2+2DC)\right].
\]
Then from (8),
\[
 v_{yy}=
 \frac{(p-1)DA b^{p-2}}{BC^3}
 \left[C-\frac{b^p}{a(1+a)}\right]>0.
 \tag{10}
\]
For completeness, the terms involving \(B^2\) before factoring are
\(DB^2(A/(1+a)-D/a)-(D/a)B^2C=-DAB^2/[a(1+a)]\), and the transverse terms are \(b^{p-2}(DC^2+2D^2C-D^2C)=b^{p-2}DAC\). Use \(B^2/b^{p-2}=b^p\) to get (10). Positivity follows from \(\Xi>0\) in (3).

By the even Taylor expansion of \(V\), \(V(x(y),y)=2b+v_{yy}(1,0)y^2+o(y^2)\); hence the third side to power \(p\) is \(t^p+p(2b)^{p-1}v_{yy}(1,0)y^2+o(y^2)>t^p\) for small nonzero \(y\). This contradicts (5) for every real \(p>2\), including all even integers. No nonanalyticity argument is needed here.

Together with §4 this proves the theorem. The Euclidean case follows from the elementary Euclidean circumradius formula.

## 6. Scope and audit status

This resolves the \(n=3\) portion of the recent Conjecture 5.1, not the full conjecture for all polygon sizes. No priority claim is made for the universally constant hexagon edge, the Euclidean case, or for the authors' existing \(n=4,8\), \(4\mid n\) results. The manuscript does not assert a global minimum at the axis or identify the maximum. It establishes a strict local obstruction to keeping the axis side length.

Own repository screen: current main recursive tree at daf6836e229d28f5a90136993c4e0e85cda068bd directly retrieved, no path matching Hutchins, Maleva, norm-equilateral; unrelated Hutchinson and tangent cylinder records only. The current external prior and independent cold checks are pending.


## 7. Actual side-length asymptotics and strict local minimum

The same proof yields quantitative local nonconstancy without holding the edge length fixed. Write \(s=t^p\) and \(s_0=(2b)^p\), and make \(s\) an additional free variable in (4). The same positive Jacobian determinant produces analytic branches \(u(x,y,s),v(x,y,s)\) and the reflected lower branch. Differentiating the two equations in \(s\) gives \(u_s=-1/(pC)\), \(v_s=-D/(pBC)\) at \((1,0,s_0)\). Let
\[
 \mathcal F(x,y,s)=|H(x,y,s)|^p+V(x,y,s)^p-s ,
\]
where \(H,V\) are the same odd/even combinations as before. Since \(p>1\), this function is continuously differentiable (the absolute-power term need not be analytic at zero). At the base point its \(s\)-derivative is
\[
 \partial_s\mathcal F(1,0,s_0)
 = -1-2^pD/C <0 .
\]
The ordinary \(C^1\) implicit function theorem yields \(s=S(x,y)>0\) near the base point, with \(\mathcal F(x,y,S(x,y))=0\). On \(x=x(y)=(1-|y|^p)^{1/p}\), the three constructed distinct vertices form a genuine equilateral triangle. By the source's side-length uniqueness for this strictly convex norm, \(S(x(y),y)^{1/p}\) is the side length through \(z(y)\); it is also the unique solution among the nearby labeled branches regardless of that global uniqueness result.

Put \(s(y)=S(x(y),y)\). The fundamental theorem of calculus in \(s\) gives
\[
 s(y)-s_0=\frac{\mathcal F(x(y),y,s_0)}{1+2^pD/C+o(1)}.
\]
The fixed-\(s_0\) expansions already established in §§4–5 therefore give the exact positive leading coefficients:
\[
 s(y)=s_0+
 \begin{cases}
 \displaystyle\frac{2^p(B^p/C^p-DA/C)}{1+2^pD/C}\,|y|^p
      +o(|y|^p),&1<p<2,\\[6pt]
 \displaystyle\frac{p(2b)^{p-1} v_{yy}(1,0,s_0)}{1+2^pD/C}\,y^2
      +o(y^2),&p>2 .
 \end{cases}
\]
Each coefficient is strictly positive, by (3), (7), and (10). Thus a triangle containing an axis point has a strict local minimum of its edge-length function for every non-Euclidean \(p\in(1,\infty)\), with the precise first nonzero asymptotic above. The same holds by the fourfold isometries at all axis points. This assertion is local; it does not require or assert a global minimum or monotonicity away from the axes.


## 8. Final verification and priority scope (2 January 2027)

- Primary source actual PDF arXiv:2612.49966v1, 31 December 2026, p.40 Conjecture 5.1 and p.41 Theorem 5.2 directly read; §5 explicitly records existing n=4,8 for all p and all multiples of four for non-even p. Corollary 2.27 and Lemma 2.28 supply existence and side-length uniqueness outside the exceptional 3-rectilinear case, which is absent for p>1. The theorem here settles n=3 only.
- Own canonical main daf6836e229d28f5a90136993c4e0e85cda068bd direct tree aliases Hutchins, Maleva, norm-equilateral had no relevant matching path. Independent current prior at 09:54 UTC: live WRS 14,045 and AIRR 5,369 records, broad author/norm/Minkowski/equilateral/triangle/polygon aliases no exact result; current direct searches only actual source and author’s 2024 polygonal-norm thesis. Scoped GREEN, no priority claim beyond this checked scope.
- Director/root, comb, prior and discovery independently cold reconstructed the exact 8,180-byte mathematical core (all HARD). All three independent peers comb, prior, discovery also cold reconstructed the integrated 10,341-byte strict-local-minimum §7 delta (all HARD), including the exact variable-length derivative and first nonzero coefficient. The distinction between strict local minimum and global extremal location is maintained.

Frozen manuscript for release. No claim for other open polygon sizes, no claim of Lean verification.
