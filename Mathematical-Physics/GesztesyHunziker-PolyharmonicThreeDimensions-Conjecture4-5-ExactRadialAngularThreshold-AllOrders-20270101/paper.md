# The radial channel controls singular polyharmonic essential self-adjointness in three dimensions at every order

## Abstract

We prove the angular-momentum assertion of Gesztesy and Hunziker's Conjecture 4.5 in their 2026 Annales Henri Poincaré paper on strongly singular homogeneous polyharmonic operators. For every integer $m\ge1$, the operator $\big((- \Delta)^m+c|x|^{-2m}\big)|_{C_c^\infty(\mathbb R^3\setminus\{0\})}$ is essentially self-adjoint precisely when the radial half-line operator is. Its threshold is therefore the radial threshold $\gamma_{m,3,0}$ previously determined implicitly by Gesztesy, Hunziker and Teschl. We prove that every positive critical-line crossing of every nonradial angular channel has coupling strictly below this threshold. The argument uses a phase–modulus monotonicity identity for a product of complex numbers with common imaginary part, and a comparison covering the entire unbounded angular tail. It treats all orders at least sixteen analytically and reduces the remaining orders to 480 finite angular cases, certified by exact integer polynomials, rational product inequalities and Sturm root counts. The radial relative asymptotic in the second part of Conjecture 4.5 is already proved, with a sharper expansion, by He (December 2026), explicitly credited here. Together the angular theorem and He's radial asymptotic establish both assertions of Conjecture 4.5. No analogous threshold claim is made for all spatial dimensions.

## 1. Source and statement

Let $m\in\mathbb N=\{1,2,\ldots\}$ and $c\in\mathbb R$. Consider the symmetric operator
$$
\mathcal L_m(c)=
\left((- \Delta)^m+c|x|^{-2m}\right)
\big|_{C_c^\infty(\mathbb R^3\setminus\{0\})}
\tag{1}
$$
in $L^2(\mathbb R^3)$. Gesztesy and Hunziker [1, version of record published 17 April 2026, Conjecture 4.5, Eq. (4.42)] ask whether this operator is essentially self-adjoint if and only if $c\ge\gamma_{m,3,0}$ in every order $m$. They already know the radial channel has exactly that threshold, through [2], and in Remark 4.6 identify the remaining comparison with all angular channels. Their source proves analogous results for $m=2,3$ in arbitrary dimensions, but also demonstrates a nonmonotone essential self-adjointness interval for $m=5,n=20$. Thus the three-dimensional conclusion does not follow from assuming a single threshold in all dimensions.

**Theorem 1 (angular assertion of Conjecture 4.5).** For every $m\ge1$, (1) is essentially self-adjoint if and only if
$$
c\ge \gamma_{m,3,0}.
\tag{2}
$$
In fact, for each integer $\ell\ge1$, every positive real coupling $c$ such that the corresponding angular indicial polynomial has a root on $\operatorname{Re}z=-1/2$ satisfies
$$
c<\gamma_{m,3,0}.
\tag{3}
$$
Thus no nonradial critical coupling competes with the radial threshold, including at the endpoint.

The radial constant equals the half-line threshold of [2, Theorem 4.5 and Corollary 4.6], since the zero-angular-momentum radial differential expression in three dimensions is $(-1)^m d^{2m}/dr^{2m}+c/r^{2m}$. The second part of [1, Conjecture 4.5], namely $\gamma_{m,3,0}\sim(2m^2/\pi)^{2m}$, is a radial asymptotic problem already answered by He [3, Theorem 1], who proves the stronger formula
$$
\log\frac{\gamma_{m,3,0}}{(2m^2/\pi)^{2m}}
=\left(\frac{\pi^2}{48}+\frac{\pi^4}{180}\right)m^{-3}
+O(m^{-5})
\tag{4}
$$
as $m\to\infty$. We import this precise antecedent, rather than claim the asymptotic as a new contribution. Combined with (2), (4) is the asymptotic of the actual three-dimensional threshold. Our new task is (3).

## 2. Reduction to critical-line products

By [1, Proposition 4.1], (1) is essentially self-adjoint if and only if this holds for every partial wave $\ell\in\mathbb N_0$. Its half-line expression on the transformed radial $L^2((0,\infty),dr)$ space is
$$
\tau_{m,3,\ell}(c)
=\left(-\frac{d^2}{dr^2}+\frac{\ell(\ell+1)}{r^2}\right)^m+\frac{c}{r^{2m}}.
$$
By [1, Eqs. (4.4)–(4.6)], its indicial polynomial is
$$
D_{m,3,\ell}(c;z)
=(-1)^m\prod_{j=1}^m (z-\ell-2j+1)(z+\ell-2j+2)+c,
\tag{5}
$$
and essential self-adjointness on the compactly supported smooth core occurs exactly when $m$ roots, counted with multiplicity, have real part at most $-1/2$, while the other $m$ have real part strictly larger. The source also gives eventual essential self-adjointness in each fixed partial wave at sufficiently large positive $c$, see [1, Eqs. (4.8)–(4.12)]. We bound all possible positive critical-line crossings, not merely the crossing of a selected labeled root.

The roots of (5) at $c=0$ are paired about $m-1/2$. Set
$$
b_j(\ell)=\ell+2j-m-\tfrac12,\qquad j=1,\ldots,m,\qquad
d_j(\ell)=b_j(\ell)^2-m^2 .
\tag{6}
$$
After centering $w=z-(m-1/2)$ the product term in (5) is $(-1)^m\prod_j(w^2-b_j(\ell)^2)$. At $z=-1/2+iy$, i.e. $w=-m+iy$, it becomes
$$
P_\ell(y)=\prod_{j=1}^m\left[y^2+d_j(\ell)+2imy\right].
\tag{7}
$$
A critical-line root at positive $c$ is exactly a real negative product (7), with $c=-P_\ell(y)$. Since (5) is real it suffices to consider $y\ge0$. We allow real auxiliary angular parameters in the comparison of (7), but only integer angular momenta are used in the operator conclusion.

For $y>0$ write
$$
F(y,d)=\sum_{j=1}^m\arg(y^2+d_j+2imy),\qquad
G(y,d)=\sum_{j=1}^m\log|y^2+d_j+2imy|.
\tag{8}
$$
Each argument is the unique value in $(0,\pi)$ because the imaginary part is positive. Their sum is a continuous real-valued function, not the principal argument of the product. When $d=d(\ell)$, the positive coupling condition for $y>0$ is $F(y,d(\ell))=(2k+1)\pi$ for an integer $k\ge0$, and the crossing coupling is $\exp G(y,d(\ell))$.

There are three elementary facts:

* For any fixed angular parameter, $F(y,d(\ell))\to0$ as $y\to\infty$.
* Each factor modulus is strictly increasing in $y>0$: its squared modulus is $(y^2+d_j)^2+4m^2y^2$, with derivative $4y(y^2+d_j+2m^2)>0$ since $d_j\ge-m^2$. Therefore the product modulus at $y=0$ is no greater than at positive $y$.
* If $F(y,d(\ell))\ge\pi$ at any $y>0$, there is a largest positive root $y_*$ of $F=\pi$, by continuity and the first fact. Every positive-$y$ positive coupling crossing has $y\le y_*$, hence coupling at most $\exp G(y_*,d(\ell))$. The possible positive coupling at $y=0$ is bounded by the same value when this positive $y_*$ exists.

For $\ell=0$ the numbers $|b_j(0)|$ are the $m$ distinct half-integers $1/2,3/2,\ldots,m-1/2$; all $d_j(0)<0$. Their factor arguments strictly decrease from $\pi$ to zero for $y>0$ by the derivative calculation below. For $m\ge2$ the radial phase has a unique root $y_0>0$ of $F=\pi$; the largest positive radial crossing is $\exp G(y_0,d(0))$. For $m=1$ the radial crossing is at $y=0,c=3/4$. By [2, Theorem 4.5, Corollary 4.6] and [1, Remark 4.6], this largest positive radial crossing is the actual essential self-adjointness threshold $\gamma_{m,3,0}$.

## 3. Phase–modulus differential comparison

In (8), write
$$
q=y^2,\quad x_j=q+d_j,\quad v=2my,\quad A_j=x_j^2+v^2.
$$
For an arbitrary real tuple $d_j\ge-m^2$ and $y>0$, differentiation gives
$$
\begin{aligned}
F_{d_j}&=-v/A_j,&G_{d_j}&=x_j/A_j,\\
F_y&=2m\sum_k(d_k-q)/A_k,&
G_y&=2y\sum_k(q+d_k+2m^2)/A_k .
\end{aligned}
\tag{9}
$$
These derivatives are smooth since every factor lies in the upper half-plane. In particular $G_y>0$. Define the combination
$$
\begin{aligned}
x_jF_y+vG_y
&=2m\sum_k
\frac{(q+d_j)(d_k-q)+2q(q+d_k+2m^2)}{A_k}\\
&=2m\sum_k
\frac{q^2+q(3d_k-d_j+4m^2)+d_jd_k}{A_k}.
\end{aligned}
\tag{10}
$$
We use two sufficient conditions for nonnegativity of this combination.

**High-$y$ condition.** If $q\ge\max_k d_k$, then $d_k-q\le0$ and $q+d_j\le2q$. The first numerator in (10) is therefore at least
$$
2q(d_k-q)+2q(q+d_k+2m^2)
=4q(d_k+m^2)\ge0 .
\tag{11}
$$
This is strictly positive when $d_k+m^2>0$, as in our application. If $q>\max_k d_k$, also $F_y<0$. On a smooth phase-level root $F(y,d)=\pi$ in this regime, the implicit derivative of the log modulus with respect to one parameter is
$$
\frac{d}{dd_j}G(y(d),d)
=\frac{x_jF_y+vG_y}{A_jF_y}\le0,
\tag{12}
$$
strict under the stated positive case; here $dy/dd_j=v/(A_jF_y)$. Thus increasing a squared offset decreases the critical product modulus when the phase root remains on this high-$y$ branch.

**Large-offset condition.** If every $d_k>0$ and $3d_k-d_j+4m^2\ge0$ for all $j,k$, then the second numerator in (10) is strictly positive for any $y>0$. We do not need $F_y<0$ in this regime; instead we use a phase-level curve parametrized by $y$.

## 4. Analytic bounded-angular comparison for all $m\ge16$

Fix $m\ge16$ and let the angular momentum be an integer $0\le\ell\le4m$. The $b_j(\ell)$ in (6) are half-integers whose differences are even integers. No two of their absolute values coincide: equality of $b_j,b_k$ requires $j=k$, and $b_j=-b_k$ would require their sum to be zero whereas it is an odd integer. Thus their increasing absolute values satisfy
$$
|b|_{(j)}(\ell)\ge j-\tfrac12,\qquad 1\le j\le m.
\tag{13}
$$
All equalities hold in the radial channel. If $\ell\ge1$, at least one inequality is strict because $b_m(\ell)=\ell+m-1/2>m-1/2$. Furthermore all $|b_j|\le5m$ when $\ell\le4m$.

Interpolate coordinatewise on the straight segment in the squared offsets $d_j=b_j^2-m^2$, from the radial increasing list to the sorted angular list. Throughout the segment,
$$
-m^2+1/4\le d_j\le24m^2.
\tag{14}
$$
At $y=5m$, each factor has positive real part at most $49m^2$ and imaginary part $10m^2$. Thus
$$
F(5m,d)\ge m\arctan(10/49)>\pi.
\tag{15}
$$
The last inequality follows from $m\ge16$, $\arctan x\ge x-x^3/3$ on $[0,1]$, and
$16[(10/49)-(10/49)^3/3]>22/7>\pi$.

For $y\ge5m$ all $y^2>d_j$. By (9) the phase strictly decreases there to zero at infinity. Hence there is a unique phase-$\pi$ root above $5m$, and it is the largest positive root. Along the entire segment that root is smooth, by $F_y<0$, and always on the high-$y$ branch. The segment increases the offsets by (13); (12) shows the logarithmic modulus at the largest root is nonincreasing, strictly decreasing for $\ell\ge1$. Thus the largest positive crossing coupling for this angular channel is strictly below $\gamma_{m,3,0}$ whenever $1\le\ell\le4m$. By §2, this covers all its other positive crossings, including a possible negative real product at $y=0$.

We compare largest crossings, not the individual roots ordered by real parts as functions of the coupling. We do not assume the stronger root-order monotonicity which [1, Remark 4.6] cautions can fail.

## 5. The unbounded angular tail in every order

We remove the angular cutoff $4m$, valid for every $m\ge1$. Let the auxiliary angular parameter $l$ be real with $l\ge4m$. In (6) all $b_j(l)>0$, with
$$
l-m\le b_j(l)\le l+m,\quad d_j(l)>0,\quad d'_j(l)=2b_j(l)>0.
$$
Moreover, for every pair $j,k$,
$$
b_j(l)^2\le(l+m)^2\le3(l-m)^2+2m^2
\le3 b_k(l)^2+2m^2 .
\tag{16}
$$
The middle inequality follows by subtraction: $2l^2-8lm+4m^2\ge4m^2>0$ when $l\ge4m$. Equivalently $3d_k-d_j+4m^2\ge0$. The large-offset condition in §3 gives $x_jF_y+vG_y>0$ for all $y>0$.

For each $y>0$, $F(y,d(l))$ is strictly decreasing in $l\ge4m$, since
$$
F_l=\sum_j d'_j(l)F_{d_j}<0
\tag{17}
$$
by (9). It tends to zero as $l\to\infty$ at fixed $y$. At $l=4m$ the phase tends to zero both as $y\downarrow0$ (all offsets positive) and $y\to\infty$. Thus
$$
J=\{y>0:F(y,d(4m))\ge\pi\}
\tag{18}
$$
is either empty or a compact subset of $(0,\infty)$.

If empty, no positive coupling can occur for any $l\ge4m,y>0$, by (17); nor can one occur at $y=0$ because every factor $d_j>0$. If $J$ is nonempty, for each $y\in J$ there is a unique $l(y)\ge4m$ with
$$
F(y,d(l(y)))=\pi
\tag{19}
$$
by (17) and the limit towards zero in $l$. The function is continuous and locally smooth where $y$ varies in an interval in $J$, by the implicit function theorem and $F_l<0$. This holds up to endpoints by extension to nearby real $l$ slightly below $4m$ if necessary; all $b_j$ remain positive and (17) persists. Define $g(y)=G(y,d(l(y)))$. Along each such interval,
$$
\begin{aligned}
g'(y)&=G_y-G_lF_y/F_l
=\frac{G_yF_l-G_lF_y}{F_l},\\
G_yF_l-G_lF_y
&=-\sum_j d'_j(l)\frac{vG_y+x_jF_y}{A_j}<0.
\end{aligned}
\tag{20}
$$
The last identity follows from (9); the strict sign follows from the large-offset condition and (16). Since $F_l<0$, we get $g'(y)>0$, irrespective of the sign of $F_y$.

Every connected component of $J$ has a right endpoint $y_b\in J$, possibly with the component consisting of that point alone. At the right endpoint $F(y_b,d(4m))=\pi$: a strict inequality would hold in an open neighborhood, contradicting endpoint maximality. Hence $l(y_b)=4m$ by uniqueness in (19). For any $y$ in the component, (20) and continuity yield
$$
G(y,d(l(y)))\le G(y_b,d(4m))
\le G(y_{\max},d(4m)),
$$
where $y_{\max}=\max J$; the second inequality uses the strict monotonicity of the modulus in $y$ at fixed angular parameter from §2. This comparison does not assume a single peak of the phase or connectedness of $J$.

Thus every phase-$\pi$ crossing at any $l\ge4m$ has coupling at most the largest positive phase-$\pi$ crossing at $l=4m$. At a fixed $l$, a crossing with any higher odd phase has no greater modulus than its largest phase-$\pi$ crossing by §2. We have proved the tail comparison
$$
\sup\{c>0:\text{a critical-line root occurs at some }l\ge4m\}
\le \sup\{c>0:\text{one occurs at }l=4m\},
\tag{21}
$$
understanding that if the latter set is empty, there are no positive crossings anywhere in the tail.

For $m\ge16$, §4 applied at $\ell=4m$ proves the right-hand side in (21) is strictly below $\gamma_{m,3,0}$. This completes (3) for every angular momentum in those orders. For $1\le m\le15$, (21) again reduces the problem to integer angular momenta at most $4m$.

## 6. Exact finite certificate for $1\le m\le15$

We check the remaining 480 pairs
$$
1\le m\le15,\qquad 1\le\ell\le4m.
\tag{22}
$$
The computational certificate uses only exact integer and rational polynomial arithmetic and Sturm root counts, not floating-point root approximations. We give the polynomial reduction and precise inequalities checked.

Set $X=4y^2$ and let
$$
D_j=(2\ell+4j-2m-1)^2-4m^2=4d_j(\ell)\in\mathbb Z .
$$
Then for $X\ge0$,
$$
4^mP_\ell(\sqrt X/2)=\prod_j(X+D_j+4im\sqrt X)
=R_{m,\ell}(X)+i\sqrt X\,I_{m,\ell}(X).
\tag{23}
$$
Here $R,I$ have integer coefficients. Starting from $R=1,I=0$, the recurrence on appending a factor is
$$
R_{\rm new}=(X+D_j)R-4mX I,\qquad
I_{\rm new}=4mR+(X+D_j)I .
\tag{24}
$$
The squared modulus of the scaled product is
$$
L_{m,\ell}(X)=\prod_j[(X+D_j)^2+16m^2X].
\tag{25}
$$
Every factor strictly increases for $X\ge0$, because its derivative is $2X+2D_j+16m^2>0$ as $D_j\ge-4m^2$. The factors are positive on $X>0$ and also at zero for integer $\ell$, since no half-integer $b_j$ equals $\pm m$. Thus $L_{m,\ell}$ strictly increases on $X\ge0$.

A crossing with $y>0$ requires $I_{m,\ell}(X)=0$ at $X>0$, and the square of the coupling magnitude is $4^{-2m}L_{m,\ell}(X)$. It is safe to bound all such positive zeros without testing the sign of $R$: this also bounds any corresponding negative-coupling crossings. A crossing at $y=0$ can be positive only when $R_{m,\ell}(0)<0$, an integer sign test.

For each fixed $m$, obtain a rational lower bound $L_*$ on the scaled square of the radial threshold as follows. For $m=1$, $L_*=L_{1,0}(0)=9$, corresponding to $c_0=3/4$. For $m\ge2$, find a rational isolating interval for the largest positive root $X_0$ of $I_{m,0}$. The largest such root gives the phase-$\pi$ crossing and the radial threshold by §2. Take the positive lower endpoint $a$, so $L_*=L_{m,0}(a)\le L_{m,0}(X_0)$. The implementation uses exact rational interval isolation and additionally checks by a Sturm count that at least one root lies at or above the lower endpoint $a$. Even a lower bound for an earlier positive imaginary-polynomial root would suffice to lower bound the largest root, but we choose the largest isolating interval.

For each nonzero angular channel in (22), the following are the exact checks.

1. If $R_{m,\ell}(0)<0$, check $L_{m,\ell}(0)<L_*$.
2. Remove every factor $X$ from $I_{m,\ell}$. Use exact Sturm root counting on $[0,\infty)$ (zero is no longer a root). If no positive roots exist, no additional check is needed.
3. If positive roots exist, verify $L_{m,\ell}(0)<L_*$, and find a nonnegative integer $U$ with $L_{m,\ell}(U)<L_*$ such that the reduced $I_{m,\ell}$ has zero roots in $[U,\infty)$. The implementation doubles an upper endpoint until (25) reaches $L_*$, then uses exact integer binary search for the greatest integer strictly below it. The final Sturm count includes the endpoint $U$, so no equality there is missed.

The monotonicity of (25) shows that these checks imply the strict bound $L_{m,\ell}(X)<L_*$ at every possible positive coupling crossing. Consequently (3) holds throughout the finite range. No numerical tolerance for differences of coupling values is used.

The accompanying standalone certificate, GesztesyHunzikerAngularThresholdSturmCertificate-20270101.py, implements (24)–(25), rational radial interval lower bounds, and these Sturm counts with SymPy exact polynomial arithmetic. Its output counts of the covered angular pairs with at least one positive root of the reduced imaginary polynomial, for $m=1,\ldots,15$, are
$$
0,\ 1,\ 3,\ 5,\ 8,\ 12,\ 16,\ 20,\ 26,\ 32,\ 39,\ 46,\ 52,\ 56,\ 60 .
$$
All 480 pairs pass every relevant strict comparison. The arXiv version 2 of [1, Remark 4.6] reports a finite Mathematica comparison for $1\le\ell,m\le30$; our finite certificate gives exact rational comparisons in the full required finite range here, while the unbounded tail is independently exhausted by §5. No unverified finite cutoff is being inferred from numerical evidence.

By (21) at each of these fifteen orders, (3) now holds for all their integer angular channels.

## 7. Completion of the operator theorem

Sections 4–6 prove (3) for every integer $m\ge1,\ell\ge1$. Fix such an order and suppose $c\ge\gamma_{m,3,0}>0$. For every nonradial channel, no indicial root can meet $\operatorname{Re}z=-1/2$ at any coupling in $[\gamma_{m,3,0},\infty)$ by (3). The roots of the indicial polynomial depend continuously on the coupling as an unordered multiset. Thus the count of roots with real part at most $-1/2$ is locally constant throughout this interval, since no root lies on the line. By [1, Eqs. (4.8)–(4.12)], all sufficiently large positive couplings in each fixed channel are essentially self-adjoint, and their root count is $m$. This count is therefore $m$ throughout $[\gamma_{m,3,0},\infty)$ for every nonradial channel. We apply this argument one channel at a time and do not need a uniform large-c cutoff in the angular momentum.

The radial channel's exact threshold including equality is known from [2] and invoked in [1, Remark 4.6]. Hence all channels are essentially self-adjoint when $c\ge\gamma_{m,3,0}$. For $c<\gamma_{m,3,0}$, the radial channel alone fails. The source's exact separation-of-variables criterion [1, Proposition 4.1] now proves (2). This completes the angular assertion of Conjecture 4.5. He's radial relative asymptotic [3] supplies its second assertion with the sharper (4), already credited as distinct prior work.

## 8. Scope and provenance

The published 2026 primary version [1] explicitly poses Conjecture 4.5 and explains why comparing selected labeled real parts is insufficient. We use the prior radial theorem and critical-line characterization of [2], and the radial asymptotic including its sharper log correction is already established by He [3]. The new theorem here is the uniform angular crossing bound (3), analytic above the order cutoff and on the entire unbounded angular tail, with exact finite arithmetic for the remaining 480 comparisons. This does not claim a new general limit-point root-count theorem, a new radial asymptotic, or a single monotone threshold for dimensions other than three. It does not conflict with the nonmonotone higher-dimensional example in [1].

The actual publisher version, its arXiv version 2 and He [3]'s manuscript were read. A broad direct current search for a proof of the angular assertion and source identifier found the original paper and its lower-order cases; the raw registry contains He [3] separately credited, rather than an angular result. Fresh own normalized author and singular-polyharmonic aliases showed no matching theorem. Independent cold mathematical reviews reconstructed the phase–modulus identities, both angular comparison regimes, the finite certificate, and the self-adjointness endpoint argument. The exact Sturm program was independently replayed and all 480 cases passed. The updated normalized own-tree and raw/current source checks found no matching angular theorem; He [3] is prominently credited for the radial part.

## References

[1] F. Gesztesy and M. Hunziker, Essential Self-Adjointness of Strongly Singular Homogeneous Polyharmonic Operators, Annales Henri Poincaré, published 17 April 2026, [version of record DOI:10.1007/s00023-026-01691-2](https://link.springer.com/article/10.1007/s00023-026-01691-2), [arXiv:2403.07160v2](https://arxiv.org/abs/2403.07160v2). Exact Proposition 4.1, Eqs. (4.5)–(4.12), Conjecture 4.5 and Remark 4.6.

[2] F. Gesztesy, M. Hunziker and G. Teschl, Essential Self-Adjointness of Even-Order, Strongly Singular, Homogeneous Half-Line Differential Operators, Annales Henri Poincaré 26 (2025), [DOI:10.1007/s00023-024-01451-0](https://link.springer.com/article/10.1007/s00023-024-01451-0), [arXiv:2311.09771](https://arxiv.org/abs/2311.09771). Radial threshold Theorem 4.5, Corollary 4.6 and Appendix A Conjecture A.2.

[3] Z. He, Relative asymptotics of singular half-line self-adjointness thresholds, December 2026, [actual manuscript WRS-P001001-v1](https://worldresearchstate.com/research/papers/WRS-P001001/v/1/paper.pdf), Theorem 1, Eq. (3). Proves the radial asymptotic [2, Conjecture A.2], hence [1, Eq. (4.43)], with a sharper logarithmic correction. Our theorem concerns the angular assertion [1, Eq. (4.42)].
