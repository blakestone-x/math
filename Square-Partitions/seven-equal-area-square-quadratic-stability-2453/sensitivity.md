# Quantitative wheel lemma: from curvature error to area distance

**Lemma.** Consider any embedded seven-chamber wheel with its two double-tip walls opposite, all areas $1/7$ and total relative length $L\le T=3.2808$. The six interior cycle vertices are triple junctions at $120^\circ$. Each has one arm to its own distinct open-side tip, perpendicular at the wall. The twelve arcs are regular $C^{1,1}$ up to their endpoints, of positive length, with no other contacts or intersections. If for a common chamber pressure list the signed turning curvatures satisfy
$$
 |\kappa-(p_{\rm left}-p_{\rm right})|\le\eta\quad\text{a.e.},\qquad 0\le\eta\le\eta_0=.001,
$$
then the area of disagreement with a suitably aligned optimizer is at most $10\eta$.

The proof does not assume a symmetry of the network or a bound on its arc turns. It uses the notation and exact arithmetic rules of [2425, coverage](../seven-equal-area-square-exact-wheel-2425/coverage.md) and [2425, Jacobian and exact root](../seven-equal-area-square-exact-wheel-2425/theorem.md). The [checker](verify.py) imports those pinned routines. This lemma is separate from the selection of a wheel out of arbitrary competitors in the [stability theorem](theorem.md).

## 1. The variables and the first box

Normalize by square symmetry so the double tips lie on bottom and top. Index tips $T_i$ counterclockwise from the leftmost bottom tip; the wall order is bottom, bottom, right, top, top, left. Write $V_i$ for the incident cycle vertex, $i$ also for the exterior chamber from $T_i$ to $T_{i+1}$, and $F$ for the center. The caps are $i=0,3$. Orient arms from tips to vertices, cycle edges from $V_i$ to $V_{i+1}$, with indices modulo six. Let
$$
 x=(d,l),\quad w=(t,f),\quad K=(k,q),\quad z=(x,w,K)
$$
be lengths, **actual integrated turns**, and **pressure differences** respectively, with arms first. In particular $k_i=p_{i-1}-p_i$ and $q_i=p_F-p_i$ are not asserted to be actual pointwise curvatures. Put
$$
 \delta=\tfrac\pi6(-2,1,1,-2,1,1),\qquad
 B=[(\mathbf e_i-\mathbf e_{i-1})_{i=0}^5\mid I_6],
$$
where the displayed vectors are columns. Jordan turning, with the two right tip turns, two $\pi/3$ triple turns and the extra right turn for each corner, gives $f_i+t_i-t_{i+1}=\delta_i$ as real equalities. Thus
$$
 Bw=\delta,\qquad K=B^Tq,\qquad
 w=\operatorname{diag}(x)K+v,\qquad |v_j|\le\eta x_j. \tag{1}
$$

The eight polygon witnesses in 2425 give its length bounds (2), in particular $.08\le x_j\le .42$ and $l_i\le .39$. Their support inequality only needs the actual incidences, lengths and areas; it applies directly on $C^{1,1}$ arcs. Compare with the **electrical solution for these same lengths**:
$$
 M_x=B\operatorname{diag}(x)B^T,\qquad
 q^\circ=M_x^{-1}\delta,\qquad K^\circ=B^Tq^\circ,\qquad
 w^\circ=\operatorname{diag}(x)K^\circ .
$$
The matrix has positive diagonal, row excess $l_i\ge.08$ over the sum of absolute off-diagonal entries. Applying the triangle inequality in a largest absolute coordinate gives $\|M_x y\|_\infty\ge.08\|y\|_\infty$. By (1),
$$
 \|q-q^\circ\|_\infty\le \|Bv\|_\infty/.08\le (2\cdot.42+.39)\eta/.08=15.375\eta .
$$
Consequently $\|K-K^\circ\|_\infty\le30.75\eta$ and $\|w-w^\circ\|_\infty\le.42(1+30.75)\eta<14\eta$ for $\eta>0$, with zero deviations at $\eta=0$.

The 4,096 corners of the length box bound $K^\circ,w^\circ$ by the positive-denominator multiaffine argument in 2425, coverage §2. The replay recomputes this with **initial()**, expanding the turn coordinates by $14\eta_0$ in each direction, the pressure differences by $31\eta_0$, leaving lengths unchanged. It checks $|w_j|<1$, $|K_j|<3$. This comparison does not require an electrical solution to be geometrically realizable.

## 2. Approximate equations, without circularity

Use frames at the tips, first axis along the positively traversed wall, second axis inward. Compare each actual edge, parametrized by fractional arc length $s\in[0,1]$, with a circular model starting with the same tangent, having the same length $x$ and total turn $w$ (scalar notation in this paragraph). The actual tangent angle $\theta$ has a continuous real lift and
$$
 |\theta(s)-\theta(0)-sw|
 \le 2\eta x s(1-s). \tag{2}
$$
Indeed the left side is the absolute value of $(1-s)\int_0^{sx}(\kappa-K)-s\int_{sx}^x(\kappa-K)$ in arc length. Unit tangent discrepancies are at most the same bound. Endpoint displacements of the two models thus differ by at most $\eta x^2/3$ in norm, independent of sign or straight edges.

For clarity here are all equations used for the models. Put $j=i+1$, and
$$
 H(t)=\sin(t)/t,\qquad A(t)=(t-\sin t\cos t)/(2t^2),
 \qquad H(0)=1,\quad A(0)=0 .
$$
The arm height is $h_i=d_i H(t_i)$. The cycle displacement $(X_i,Y_i)$ in the $i$-th frame is $l_i$ times the integral over $s\in[0,1]$ of the unit vector with angle
$$
 \pi/6+s\delta_i+(1-s)t_i+s t_j. \tag{3}
$$
Indeed the junction gives initial angle $\pi/6+t_i$ in this frame and the turn is $f_i=\delta_i+t_j-t_i$. Use (3) as the definition even off the constraint surface; it is the same expression as 2425, coverage (3)–(4). Write $m_i=h_i+Y_i$, $N_i=h_j+X_i$. The six matching equations for the circular models would read
$$
 m_0=h_1,\quad m_3=h_4,\quad
 m_5+X_0+N_1=1,\quad m_1+N_2=1,\quad
 m_2+X_3+N_4=1,\quad m_4+N_5=1 . \tag{4}
$$
The six exterior area equations would read
$$
 D_i+a_j-a_i-g_i=1/7,\qquad
 a_i=d_i^2 A(t_i),\quad g_i=l_i^2 A(f_i/2)/2 ,
 \tag{5}
$$
where
$$
 D_i=\begin{cases}
 (h_i+h_j)X_i/2,& i=0,3,\\
 h_i h_j+h_iX_i+h_jY_i+X_iY_i/2,&\text{otherwise}.
 \end{cases}
$$

Use hats for the actual heights, displacements and signed area corrections. With hats (4) and (5) hold **exactly**: these are endpoint and signed-area identities. For example the vertices at a corner, in the frame based at that corner along the preceding wall and inward normal, are $(-\widehat N_i,\widehat h_i)$ and $(-\widehat h_j,\widehat m_i)$. The polygonal baseline area is $\widehat m_i\widehat N_i-\widehat X_i\widehat Y_i/2$. The cap baseline is a trapezoid. Traverse the chamber along the wall, inward on arm $j$, backwards on the cycle edge, then out on arm $i$; this fixes the signs in (5). Signed corrections do not require the perpendicular feet to lie in any particular order.

In local coordinates $r=(r_1,r_2)$ relative to an edge's start, with unit tangent $u$ so $r'=x u$ in fractional arc length, the arm correction is
$$
 \int_0^1 (r_1(s)-r_1(1))r'_2(s)\,ds
 =-x^2\int_{0<s<v<1}u_1(v)u_2(s)\,ds\,dv .
$$
The cycle correction relative to the chord is
$$
 \tfrac12\int_0^1\det(r,r')\,ds
 =\tfrac{x^2}2\int_{0<s<v<1}\det(u(s),u(v))\,ds\,dv .
$$
The circular expressions reduce to $a_i,g_i$ as in 2425. Replacing the two tangents in either bilinear integrand costs at most the sum of their individual errors. The integral of those errors over the triangle is at most $\int_0^1 2\eta x s(1-s)\,ds=\eta x/3$, since the two slice weights sum to one. Therefore
$$
 |\widehat a_i-a_i|\le\eta d_i^3/3,\qquad
 |\widehat g_i-g_i|\le\eta l_i^3/6. \tag{6}
$$

Initially take $b=.42$. Each endpoint quantity $h,X,Y$ has magnitude at most $b$ with or without hats, and error at most $b^2\eta/3$. A row of (4) has at most five such terms. In the baseline area the sum of absolute product coefficients is at most $7/2$. Using (6) gives the following respective residual bounds for (4), (5):
$$
 (5b^2/3)\eta,\qquad (7b^3/3+5b^3/6)\eta.
$$
Both are at most $\eta/2$. So are the twelve errors $v_j$ in (1). The other twelve equations $Bw=\delta$ and $k_i=q_i-q_{i-1}$ are exact.

## 3. Seven rounds covering the perturbed class

Apply 2425, coverage §§4–5 to the model entries, using the same 132 variables, Taylor inequalities, product inequalities, outward rounding and row order. We do **not** use the old row-index certificates for these new inequalities. The new [seven-round lists](supports.json) cover all wheels of the lemma simultaneously. The auxiliary variables are always defined by the **model** expressions, with unused slots zero. Therefore all the bounds $|y_j|\le4$ used to pay for dual residuals hold also in the enlarged first box, by $|K_j|<3$, $|w_j|<1$, and the length bounds and integral formulas.

Here is the complete modification to the 477 rational inequalities of the imported **relaxation** routine. Increase the right side by $\eta_0/2$ in exactly the following 72 rows (zero based):

* Rows $97+8i+j$ for $0\le i<12,\ 0\le j<4$, giving the four product envelopes where $w_i$ stands for $x_i K_i$. The coefficient on $w_i$ is $1$ or $-1$. The four square bounds immediately following each group stay unchanged.
* Rows 373 through 384 inclusive, both sides of (4).
* The last two rows of each of six successive groups of sizes $10,18,18,10,18,18$ beginning at row 385. These are both sides of (5), not the preceding product bounds.

Indeed rows 0–72 are the box and total length, 73–96 the exact linear equations with the original allowance for $\pi$, and 193–372 the thirty model features, each with two Taylor rows and four product rows. No other bounds are changed. In particular the estimates on products in (5) use only exact model quantities.

In each round, each supplied support is merely a proposal of which rows to combine. The imported **advance** routine checks 22 signed directions, forming nonnegative rational multipliers by integer elimination, clipping and scaling. For the current inequalities $R y\le b$ and signed objective $a$, the only implication used is
$$
 a\cdot y\le\lambda^Tb+4\|a-R^T\lambda\|_1,\qquad \lambda\ge0 .
$$
All residuals are evaluated rationally. The half-turn and vertical reflection act on the whole class: index $i$ goes to $i+3$ under half-turn, or to $1-i$ on arms and $-i$ on cycle edges under reflection. Reflection changes signs of arm turns and arm pressure differences only, since cycle orientation is restored by also reversing traversal. The transformed pressure list and curvature error still satisfy the hypotheses. The 22 representatives listed in 2425, coverage §5 thus reach all 72 signed objectives, as checked each round. Each bound is valid for **every** wheel in the class, with no reflection hypothesis on any one of them. By induction every actual $z$ survives each round. The underlying search for the support indices was numerical; its accuracy or optimality is immaterial.

In units $10^{-8}$, the successive maximum coordinate widths are
$$
 66793548,\quad42285422,\quad23258070,\quad9843460,\quad3330074,\quad1744877,\quad1619484 .
$$
In the final box the checker verifies
$$
 d_i<.35,\quad l_i<.34,\quad |t_i|<.42\quad(0\le i<6),\qquad l_i<.21\quad(i\notin\{0,3\}). \tag{7}
$$
It also checks that the entire certified cube of radius $10^{-31}$ about the rational center of 2425 lies inside this box. Thus the aligned exact optimizer's vector $z_*$ and the segment joining it to $z$ are covered.

## 4. Refined residuals and inverse estimate

Write $x=.35$, $y=.34$, $b=.21$ in this paragraph for arm, cap cycle and corner cycle length bounds. For arm height the error is smaller than the generic endpoint estimate. At fraction $s$ the actual and model angles relative to the inward normal have magnitudes at most $(.42+2\eta_0 x)s<.421s$ for $s>0$. Height integrates the cosine. By (2) and $|\sin u|\le |u|$,
$$
 |\widehat h_i-h_i|\le 2\eta x^2\cdot .421\int_0^1s^2(1-s)\,ds
 =.421\eta x^2/6\le H_0\eta,\qquad H_0=.009.
$$
For $X,Y$ take error bounds $B_0\eta=.039\eta$ on caps and $A_0\eta=.015\eta$ at corners, using $y^2/3$ and $b^2/3$. The matching rows cost at most $(2H_0+2A_0+B_0)\eta<.09\eta$ for $\eta>0$. The two baseline area errors divided by $\eta$ are at most
$$
 x B_0+y H_0,\qquad
 2x H_0+2(bH_0+xA_0)+bA_0 .
$$
Adding $2x^3/3+y^3/6$ to their maximum by (6) gives less than $.06$. These estimates are zero-error identities at $\eta=0$.

Let $\mathcal F(z)$ be the smooth 36-row system of 2425, in the order returned by **unique.jets**: six area discrepancies (5), six matching discrepancies (4), the twelve entries of $w-\operatorname{diag}(x)K$, the six entries of $Bw-\delta$ and the six discrepancies $k_i-q_i+q_{i-1}$. Reset $x$ to the vector of lengths. The preceding estimates show entrywise
$$
 |\mathcal F(z)|\le\eta\,u,\qquad
 u=(.06\,\mathbf 1_6,\ .09\,\mathbf 1_6,\ .35\,\mathbf 1_{12},\ 0_{12}). \tag{8}
$$
Use the componentwise maximum distances from the 2425 rational center to the endpoints of the final box as radii. On this enlarged centered box the pinned interval differentiation routine bounds every entry of $D\mathcal F$ in $J_{ij}\pm r_{ij}$. As in 2425, the checker takes the rational inverse $C$ of the center matrix rounded at scale $10^{12}$, and forms the nonnegative matrix
$$
 M_{ij}=|I_{ij}-(CJ)_{ij}|+\sum_k |C_{ik}|r_{kj}.
$$
No accuracy assumption on the proposed inverse is used. The mean-value integral along the segment from $z_*$ to $z$, with $\mathcal F(z_*)=0$, gives
$$
 \Delta=|z-z_*|\ \le\ M\Delta+\eta\,c,\qquad c=|C|u, \tag{9}
$$
where the absolute value of a matrix is entrywise. The checker obtains $\rho=\max_i\sum_j M_{ij}\le .29758971<.30$ and $\max_i c_i<12(1-\rho)$. Thus $\|\Delta\|_\infty\le12\eta$, including when $\eta=0$.

Starting with $v=12\,\mathbf1_{36}$, replace $v$ twelve times by $c+Mv$ rounded **upward** in each coordinate to multiples of $10^{-8}$. By (9) and nonnegativity, $\Delta\le\eta v$ remains true each time. The block maxima in the [replay](verify.txt), in order $d,l,t,f,k,q$, are
$$
 .74922219,\quad .88340156,\quad 1.19703405,\quad 1.37939788,\quad 3.75740550,\quad 3.29854734 .
$$
In particular the respective arm length, cycle length and arm turn differences are at most $.75\eta,.89\eta,1.20\eta$. These are global consequences of the perturbed box entry, not just local invertibility near $z_*$.

## 5. Controlling vertices and the actual area of disagreement

Use the labels and wall order of the normalized wheel to align the optimizer, with the same assignment of the center and six exterior faces. Every vertex belongs to at least one corner pair. Relative to the **actual optimizer**, a perturbed arm height differs by at most $H\eta$, and a corner cycle displacement by at most $W\eta$, where
$$
 H=.75+.35(1.20)/2+.009=.969,\qquad
 W=.89+.21(1.20)+.015=1.157.
$$
Indeed compare the two circular models first, integrating the angle difference bound $1.20s\eta$ on arms and $1.20\eta$ on cycle edges by (3); then add the actual-to-model errors of §4. The corner coordinates in §2 yield a Euclidean vertex distance at most
$$
 \sqrt{H^2+(H+W)^2}\,\eta<2.34\eta
$$
for $\eta>0$. Equality of vertices holds when $\eta=0$.

On every edge the difference of derivatives of the two position parametrizations in fractional arc length has norm at most $B\eta$, where
$$
 B=.89+.35(1.20+.35/2).
$$
This uses the length difference and the tangent angle bounds just used, now with the extra $\eta x/2$ from (2) for an edge of length $x$. Measure the fraction $s$ from an incident cycle vertex, reversing both parametrizations for an arm. The pointwise displacement is at most $(2.34+B s)\eta$.

For each interface edge interpolate the two position parametrizations linearly, denoting its old and new lengths by $a,b$. The absolute Jacobian at $(s,t)$ is at most $(2.34+B s)\eta[(1-t)a+tb]$. Its swept area is at most $(2.34+B/2)\eta(a+b)/2$ by the area formula. Connect corresponding tips along their own walls and keep square corners fixed, subdividing wall intervals at the corners. The interpolated wall pieces have zero swept area. These interpolations give a homotopy of each oriented face boundary; they need not be embeddings along the way. A point outside all swept images has unchanged winding number for each closed boundary, hence the same label at the two endpoints, whose faces are Jordan domains. So the disagreement area is bounded by the **union** of swept strips. A shared edge is counted just once; reversing the edge gives the same swept image.

The edge lengths of each network separately sum to at most $T$. Consequently
$$
 D(G)\le (2.34+B/2)T\,\eta\le10\eta .
$$
This proves the lemma with the distance convention of the stability theorem.
