# Exact essential self-adjointness threshold and relative asymptotics for singular polyharmonic operators in two dimensions

## Abstract

For every positive integer $m$, we characterize the essential self-adjointness of $\big((- \Delta)^m+c|x|^{-2m}\big)|_{C_c^\infty(\mathbb R^2\setminus\{0\})}$ for every real coupling $c$: it holds exactly above one positive threshold, determined entirely by the zero angular momentum channel. This answers the general threshold questions (4.26)–(4.27) of Gesztesy and Hunziker in spatial dimension two, extending their previously known orders $m=1,2,3$ to all orders. We prove a radial crossing monotonicity theorem for both coupling signs, and compare every nonradial coupling crossing to the radial threshold. The comparison uses even/odd angular offsets, a continuous displacement argument across the first angular step, and the unbounded-tail phase comparison developed in the three-dimensional companion. All orders $m\ge16$ and the entire unbounded angular tail are treated analytically; the remaining 480 finite comparisons are exactly certified by integer polynomials and Sturm root counts. An explicit one-variable arctangent equation determines the planar threshold, and its relative asymptotic satisfies $\log(c_m/(2m^2/\pi)^{2m})=(\pi^2/12+\pi^4/180)m^{-3}+O(m^{-5})$. The planar first correction differs from He's previously established three-dimensional radial correction. We do not claim the threshold property in arbitrary dimensions.

## 1. Statement and source scope

For $m\in\mathbb N$ and $c\in\mathbb R$, consider
$$
\mathcal L_{m,2}(c)=
\left((- \Delta)^m+c|x|^{-2m}\right)\big|_{C_c^\infty(\mathbb R^2\setminus\{0\})}
\tag{1}
$$
in $L^2(\mathbb R^2)$. Gesztesy and Hunziker [1, §4, Eqs. (4.26)–(4.27)] ask whether the analogous operator in dimensions $n\ge2$ has a single essential self-adjointness threshold and whether that threshold is the zero-angular-momentum threshold $\gamma_{m,n,0}$. They answer positively in the lowest orders $m=1,2,3$; for higher order and dimension they provide counterexamples to the unrestricted single-threshold statement. The question remains meaningful in individual fixed dimensions. Their explicit Conjecture 4.5 concerns dimension three, proved in our companion [2] (its radial asymptotic part was already established by He [4]). We treat the distinct planar case.

**Theorem 1.** For every $m\ge1$, (1) is essentially self-adjoint if and only if $c\ge c_m^{(2)}$, where $c_1^{(2)}=1$; for $m\ge2$, let $y_m>0$ be the unique solution of
$$
\sum_{j=1}^m \arctan\frac{2j-1}{y_m}=\frac{\pi}{2}.
\tag{2}
$$
Then
$$
c_m^{(2)}=\prod_{j=1}^m\left(y_m^2+(2j-1)^2\right).
\tag{3}
$$
This is precisely the radial essential self-adjointness threshold. Every positive coupling at which a nonradial angular indicial root meets the critical line $\operatorname{Re}z=-1/2$ is strictly smaller than $c_m^{(2)}$.

**Theorem 2.** The planar threshold has relative asymptotic expansion
$$
\log\frac{c_m^{(2)}}{(2m^2/\pi)^{2m}}
=\left(\frac{\pi^2}{12}+\frac{\pi^4}{180}\right)m^{-3}+O(m^{-5}).
\tag{4}
$$
In particular $c_m^{(2)}\sim(2m^2/\pi)^{2m}$, with an explicit correction that differs from the known three-dimensional radial one in [4].

## 2. Indicial product

We use [1, Proposition 4.1 and Eqs. (4.4)–(4.12)], with $n=2$. Essential self-adjointness of (1) is equivalent to that of every angular half-line channel $\ell\in\mathbb N_0$ in $L^2((0,\infty),dr)$, whose indicial polynomial is
$$
D_{m,2,\ell}(c;z)=(-1)^m\prod_{j=1}^m
(z-\ell-2j+3/2)(z+\ell-2j+3/2)+c.
\tag{5}
$$
The source proves the exact criterion of $m$ roots, with multiplicities, on or to the left of $\operatorname{Re}z=-1/2$, with all the other roots strictly to the right. For each fixed angular channel the middle ordered real part tends to $m-1/2$ as $c\to-\infty$ and to $-\infty$ as $c\to+\infty$, [1, Eqs. (4.9)–(4.10)]. This implies eventual failure for sufficiently negative and eventual essential self-adjointness for sufficiently positive couplings in any fixed channel.

Center $w=z-(m-1/2)$, and set
$$
b_j(l)=l+2j-m-1,\qquad d_j(l)=b_j(l)^2-m^2,\qquad j=1,\ldots,m.
\tag{6}
$$
The centered product in (5) is $(-1)^m\prod_j(w^2-b_j(\ell)^2)$. Its value on $z=-1/2+iy$, i.e. $w=-m+iy$, is
$$
P_l(y)=\prod_{j=1}^m(y^2+d_j(l)+2imy).
\tag{7}
$$
A critical-line crossing at real $c$ is equivalent to $c=-P_\ell(y)$ with this product real. It is enough to consider $y\ge0$ by conjugation. We use a real auxiliary angular parameter $l$ in the comparisons; actual channels have integer $\ell$.

For $y>0$ let
$$
F(y,d)=\sum_j\arg(y^2+d_j+2imy),\qquad
G(y,d)=\sum_j\log|y^2+d_j+2imy|.
\tag{8}
$$
The arguments are chosen in $(0,\pi)$; their sum is real, not reduced modulo $2\pi$. For a positive coupling and $y>0$, the phase is an odd positive multiple of $\pi$ and $c=e^G$. At fixed offsets $d_j\ge-m^2$, every factor modulus is strictly increasing in $y>0$ because the derivative of its squared modulus is $4y(y^2+d_j+2m^2)>0$. Also $F\to0$ as $y\to\infty$. Thus whenever a positive-$y$ crossing exists at positive coupling, a largest positive root of $F=\pi$ exists, and the modulus there is at least that of every other positive crossing, including any at $y=0$. In what follows it is sufficient to compare these largest positive phase-$\pi$ crossings, treating the possible zero-height crossings directly when needed.

## 3. The complete radial threshold, including negative couplings

At $l=0$, the integers $b_j(0)$ form the symmetric list $-m+1,-m+3,\ldots,m-1$, so $d_j(0)<0$ for all $j$. In particular $P_0(0)\ne0$. Define $q=y^2,\ x_j=q+d_j,\ v=2my,\ A_j=x_j^2+v^2$. Direct differentiation gives
$$
F_y=2m\sum_j(d_j-q)/A_j<0,\qquad
G_y=2y\sum_j(q+d_j+2m^2)/A_j>0\qquad(y>0).
\tag{9}
$$
Since $F(0+,d(0))=m\pi$ and $F(\infty,d(0))=0$, the radial phase decreases strictly. For $m\ge2$ there is a unique positive root of $F=\pi$; its modulus is the largest positive radial crossing. For $m=1$, the positive crossing is at $y=0$, with $c=1$.

We next prove that this largest positive crossing is the actual radial threshold, without assuming monotonicity of the root count from the source. On the critical line $P_0(y)=-c$ at any real coupling crossing. Here $c\ne0$ since no critical-line radial root exists at $c=0$. For $y>0$, differentiation yields
$$
P'_0(y)=-c(G_y+iF_y),\qquad
D'_z(c;z)=P'_0(y)/i=-c(F_y-iG_y)
$$
at $z=-1/2+iy$. This nonzero derivative proves the root is simple. By the holomorphic implicit function theorem, the local root as a function of real coupling obeys
$$
\operatorname{Re}\frac{dz}{dc}
=\frac{F_y}{c(F_y^2+G_y^2)} .
\tag{10}
$$
Its sign is negative for positive $c$ and positive for negative $c$, since $F_y<0$. The conjugate root has the same real-part derivative. At a radial crossing with $y=0$, these formulas extend by the one-sided limit: $G_y(0)=0$, $F_y(0)=2m\sum_j1/d_j<0$, the product is nonzero, and $D'_z\ne0$ still. Thus the same crossing direction holds there. The product's negative real value at $y=0$ occurs for odd $m$; its positive real value for even $m$ corresponds to a negative coupling, and both cases are covered.

All critical-line crossings of the radial channel are therefore transverse. There are finitely many: $F$ is strictly decreasing from $m\pi$ to zero on $y>0$, so its integer-multiple-$\pi$ crossings there are finite, together with at most the one at zero. No two distinct heights give the same absolute coupling, by strict modulus monotonicity. At $c=0$, the roots in (5) for $\ell=0$ are $2j-3/2>0$, each occurring twice, so no root is on or to the left of the critical line. For negative couplings, (10) shows every crossing moves roots from left to right as $c$ increases; at the crossing the boundary roots are still counted on the left by the source convention. Since sufficiently negative $c$ has fewer than $m$ roots on the left by [1, Eq. (4.9)], all negative couplings fail the criterion. At positive couplings all crossings move roots from right to left as $c$ increases, and at the crossing the boundary roots are already counted on the left. Sufficiently large positive $c$ has exactly $m$ roots on the left by [1, Eqs. (4.8),(4.10)]. Therefore the left count reaches $m$ precisely at the last positive coupling crossing and stays $m$ thereafter. This proves the exact radial threshold, including equality and the absence of any earlier disjoint interval.

To identify the phase formula explicitly, factor the planar radial product as
$$
P_0(y)=\prod_{j=1}^m
(y+i(m+b_j(0)))(y+i(m-b_j(0)))
=\prod_{j=1}^m(y+i(2j-1))^2 .
\tag{11}
$$
Each pair of factors has arguments summing in $(0,\pi)$ at positive $y$, so the full phase is $2\sum_{j=1}^m\arctan((2j-1)/y)$. The modulus of (11) gives (3), and the phase condition gives (2). In the rest of the proof $c_m^{(2)}$ denotes this largest radial crossing coupling.

## 4. Uniform phase–modulus comparison tools

We restate the comparison from [2] for the offsets in (6), so the planar proof is explicit. With $q,x_j,v,A_j$ as in §3, for general offsets
$$
F_{d_j}=-v/A_j,\quad G_{d_j}=x_j/A_j,\quad
F_y=2m\sum_k(d_k-q)/A_k,\quad
G_y=2y\sum_k(q+d_k+2m^2)/A_k .
\tag{12}
$$
Consequently
$$
\begin{aligned}
x_jF_y+vG_y
&=2m\sum_k\frac{(q+d_j)(d_k-q)+2q(q+d_k+2m^2)}{A_k}\\
&=2m\sum_k\frac{q^2+q(3d_k-d_j+4m^2)+d_jd_k}{A_k}.
\end{aligned}
\tag{13}
$$
When $q\ge\max d_j$ the first numerator is at least $4q(d_k+m^2)\ge0$, since $d_k-q\le0$ and $q+d_j\le2q$. If $q>\max d_j$, then $F_y<0$, and at the root $F=\pi$, varying one offset gives
$$
\frac{dG}{dd_j}=\frac{x_jF_y+vG_y}{A_j F_y}\le0.
\tag{14}
$$
The sign is strict if some $d_k+m^2>0$, as always here when $m\ge2$. A second sufficient condition for strict positivity of (13) is that all $d_k>0$ and $3d_k-d_j+4m^2\ge0$ for all pairs $j,k$; this does not assume any sign of $F_y$.

For $m\ge16$, and for any tuple in the range $-m^2\le d_j\le24m^2$, at $y=5m$ each factor has positive real part at most $49m^2$ and imaginary part $10m^2$. Hence
$$
F(5m,d)\ge m\arctan(10/49)>\pi
$$
by the elementary rational comparison $16[(10/49)-(10/49)^3/3]>22/7>\pi$. For $y\ge5m$ the phase strictly decreases to zero, because $y^2>\max d_j$. Thus there is a smooth unique largest phase-$\pi$ root $y>5m$, and (14) applies throughout any continuous interpolation of such tuples.

## 5. The bounded-angular comparison: parity and the first step

Let $m\ge16$ and integer $0\le\ell\le4m$. The absolute values of $b_j(\ell)$ now need not be distinct, and the argument for distinct half-integers from [2] cannot simply be copied. We compare each angular parity separately. Increasing $\ell$ by two shifts the entire arithmetic list $b_j$ by two, deleting the term $\ell-m+1$ and adding $\ell+m+1$. The absolute value of the added term is strictly larger than that of the deleted term for every $\ell\ge0$. The remaining multiset is unchanged. Sorting absolute values before and after the replacement therefore yields a weak increase in every coordinate and a strict increase in at least one coordinate. It follows by induction that within each parity class the squared-offset lists increase coordinatewise with $\ell$.

All these offsets lie in $[-m^2,24m^2]$ for $0\le\ell\le4m$. The interpolation from the parity's initial list ($\ell=0$ for even, $\ell=1$ for odd) to any later list of that parity is within that box. By §4, the largest phase-$\pi$ crossing stays on the branch $y>5m$, and (14) shows its modulus strictly decreases if the list changes. Thus in the bounded range, the even and odd angular classes are controlled by their respective first elements. It remains to compare $\ell=1$ to zero.

For this, use the continuous interpolation $l\in[0,1]$ in (6), without sorting. The unshifted $b_j(0)$ are symmetric under sign reversal. Throughout the interpolation $|b_j(l)|\le m$ and $y>5m$ on the largest phase-$\pi$ branch, so $q>25m^2$. At a fixed point along this branch let
$$
\Lambda=\frac{vG_y}{-F_y}
=2q\frac{\sum_k(q+b_k^2+m^2)/A_k}{\sum_k(q-b_k^2+m^2)/A_k}.
$$
All denominators are positive. Since $0\le b_k^2\le m^2\le q/25$,
$$
2q\le\Lambda\le2q(1+2m^2/q)\le\frac{54}{25}q.
\tag{15}
$$
In terms of $\Lambda$, (14) reads $(x_j-\Lambda)/A_j$. At this fixed point (with $q,v,\Lambda$ held fixed), introduce the odd scalar function
$$
\varphi(b)=\frac{b(x-\Lambda)}{x^2+v^2},\qquad x=q+b^2-m^2 .
$$
It is strictly decreasing for $|b|\le m$. Indeed its derivative has numerator
$$
(x-\Lambda)(x^2+v^2)+2b^2(-x^2+2\Lambda x+v^2)
\tag{16}
$$
over the positive denominator $(x^2+v^2)^2$. In our range $24q/25\le x\le q$, $x-\Lambda\le-q$, $v^2=4m^2 q\le4q^2/25$. The first term of (16) is therefore at most $-576q^3/625$. Dropping the negative term $-x^2$ and using (15), the second term is at most
$$
2(q/25)\left(2(54/25)q^2+(4/25)q^2\right)
=224q^3/625.
$$
The sum is strictly negative, proving the assertion.

Along the continuously shifted tuple $b_j(l)=b_j(0)+l$, the full derivative of the logarithmic modulus at the phase root is
$$
\frac{d}{dl}G(y(l),d(l))=2\sum_j\varphi(b_j(0)+l)
\tag{17}
$$
by (14) and $d'_j(l)=2b_j(l)$. Although $q,v,\Lambda$ vary between points of the curve, at each point the odd decreasing function $\varphi$ just proved is used for the entire sum. For each pair $b_j(0)=t,-t$, oddness and strict decrease give $\varphi(t+l)+\varphi(-t+l)\le \varphi(t)+\varphi(-t)=0$, strict for $l>0$. If the unshifted list contains zero, the remaining term $\varphi(l)$ is also strictly negative for $l>0$. Thus the largest phase-$\pi$ crossing modulus strictly decreases from $l=0$ to $l=1$. Combined with the parity comparison, all integer $1\le\ell\le4m$ have their largest positive crossing strictly below the radial one $c_m^{(2)}$. Any other positive crossing, including at $y=0$, is bounded by that largest crossing, since it exists above $5m$.

## 6. All larger angular momenta in every order

We use the same unbounded-tail argument as in [2], which depends only on the width and location of the offset list; it applies to the present integer offsets without change. For clarity, let the real auxiliary parameter $l\ge4m$. Then $l-m\le b_j(l)\le l+m$, all $d_j(l)>0$, and $d'_j(l)=2b_j(l)>0$. Moreover
$$
b_j(l)^2\le(l+m)^2\le3(l-m)^2+2m^2\le3b_k(l)^2+2m^2 .
$$
This implies $3d_k-d_j+4m^2\ge0$. Thus (13) is strictly positive for every $y>0$, and $F_l=\sum_jd'_jF_{d_j}<0$ by (12).

For each $y>0$, $F(y,d(l))\to0$ as $l\to\infty$. The set $J=\{y>0:F(y,d(4m))\ge\pi\}$ is compact or empty, since the boundary phase tends to zero at both $y=0$ and infinity. If it is empty the entire tail has no positive crossings (also none at $y=0$, as all $d_j>0$). Otherwise for each $y\in J$ there is a unique $l(y)\ge4m$ of phase $\pi$, by strict monotonic decrease in $l$. Along each interval component of $J$ the implicit function theorem and (12)–(13) give
$$
\frac{d}{dy}G(y,d(l(y)))=\frac{G_yF_l-G_lF_y}{F_l}>0,
\quad
G_yF_l-G_lF_y=-\sum_j\frac{d'_j(vG_y+x_jF_y)}{A_j}<0.
\tag{18}
$$
At every right endpoint of a component of $J$, including an isolated point, $F(y,d(4m))=\pi$ by continuity and the definition of the set, so $l(y)=4m$. The function (18) is therefore bounded in each component by its right endpoint value, which is at most the value at the largest endpoint of $J$ because the fixed-$l=4m$ modulus increases with $y$. This treats even disconnected feasible phase-level regions. Every positive crossing of higher odd-multiple phase is bounded by the largest phase-$\pi$ crossing at its own fixed angular parameter, as in §2. Thus no positive crossing anywhere in the tail $l\ge4m$ has larger coupling than the largest one at $l=4m$, and if there is none at $4m$, the entire tail has none.

By §5 this comparison finishes the angular assertion for every $m\ge16$. For smaller orders it reduces the problem to $1\le\ell\le4m$.

## 7. Exact finite certificate

For $1\le m\le15,\ 1\le\ell\le4m$, use the same exact real-polynomial construction as [2], with the present integer offsets. Let $X=4y^2$, $D_j=(2\ell+4j-2m-2)^2-4m^2$. Then
$$
4^mP_\ell(\sqrt X/2)=\prod_j(X+D_j+4im\sqrt X)
=R_{m,\ell}(X)+i\sqrt X I_{m,\ell}(X).
$$
The integer polynomial recurrence starts from $R=1,I=0$ and appends each factor by
$$
R_{\rm new}=(X+D_j)R-4mXI,\qquad I_{\rm new}=4mR+(X+D_j)I.
$$
The squared modulus polynomial is
$$
L_{m,\ell}(X)=\prod_j[(X+D_j)^2+16m^2X].
$$
Each factor has positive derivative on $X\ge0$, since $D_j\ge-4m^2$. The product is strictly increasing there, even if a factor vanishes at zero (unlike the three-dimensional case such zeros may occur in integer offsets).

For each order take a rational lower bound $L_*$ on the scaled square of the radial threshold: for $m=1$, $L_*=L_{1,0}(0)=16$; otherwise isolate the largest positive root of the radial imaginary polynomial (which gives phase $\pi$), take its rational positive lower endpoint $a$ and set $L_*=L_{m,0}(a)$. An exact Sturm count checks that a root exists at or above $a$. For each of the 480 remaining angular channels, if $R(0)<0$ check $L(0)<L_*$. Then remove every factor $X$ from the imaginary polynomial and count positive roots exactly. If any exist, verify $L(0)<L_*$, choose an integer $U$ with $L(U)<L_*$ by exact doubling and integer binary search, and check by Sturm counting that the reduced imaginary polynomial has no roots in $[U,\infty)$. Monotonicity of $L$ shows that every possible positive crossing (indeed every crossing at positive height of either sign) has scaled squared modulus strictly below $L_*$. This also covers root multiplicities without numerical root estimates.

The accompanying GesztesyHunzikerPlanarAngularSturmCertificate-20270101.py implements this procedure with exact integer polynomials and rational intervals/Sturm root counts. Its output counts of covered angular pairs with a positive imaginary-polynomial root for $m=1,\ldots,15$ are
$$
0,\ 1,\ 3,\ 6,\ 9,\ 12,\ 16,\ 21,\ 26,\ 32,\ 39,\ 46,\ 52,\ 56,\ 60 .
$$
Every one of the 480 angular pairs passes all relevant strict comparisons. Thus the bounded-angular range in small orders is certified exactly, and §6 proves the remainder of the infinite angular tail for these orders. There is no precision tolerance on the coupling comparison and no inferred numerical cutoff.

Sections 5–7 prove the stated strict angular crossing bound for all orders. For any integer $m$, if $c\ge c_m^{(2)}$ then all nonradial channels have no critical-line crossings in $[c_m^{(2)},\infty)$. Their root count stays constant there and equals the eventual large-c count $m$ from [1, Eqs. (4.8)–(4.12)], separately for every channel. The radial channel's exact threshold including both sides and equality was established in §3. For $c<c_m^{(2)}$, it alone precludes essential self-adjointness of the full operator. The source's Proposition 4.1 therefore establishes Theorem 1 in full.

## 8. Relative asymptotic expansion

For completeness we derive the distinct planar relative asymptotic. We adopt the same expansion method used by He [4] for the radial three-dimensional half-line product, but the integer factors are now doubled odd positive numbers in (11), leading to a different correction coefficient.

Let $a_1,\ldots,a_{2m}$ denote the double list of the positive odd integers up to $2m-1$, and set $S_k=\sum_j a_j^k$. Equation (2) is exactly
$$
\sum_{j=1}^{2m}\arctan(a_j/y)=\pi,\qquad y=y_m.
$$
The elementary power sums are
$$
S_1=2m^2,\quad S_2=\tfrac83m^3-\tfrac23m,\quad S_3=4m^4-2m^2,\quad
S_4=\tfrac{32}{5}m^5+O(m^3),\quad S_5=\tfrac{32}{3}m^6+O(m^4).
\tag{19}
$$
The first three are standard sums of odd powers, verifiable by summing integer powers. For the latter two, regard each odd integer $2j-1$ as the midpoint of the interval $[2j-2,2j]$, expand $x^k$ at that midpoint and note the linear term integrates to zero. The total error between the doubled midpoint sum and the integral of $x^k$ over $[0,2m]$ is $O(m^{k-1})$ by the second-derivative bound, proving the stated leading terms. In addition $S_k=O(m^{k+1})$ for any fixed $k$.

Put $Y=2m^2/\pi$ and $a=y/Y-1$. Since $\arctan x\le x$, the phase equation implies $y\le Y$. At $Y/2$, the lower bound $\arctan x\ge x-x^3/3$ implies phase at least $2\pi-O(m^{-2})>\pi$ for all large $m$, so $y>Y/2$ by monotonicity. Hence $a_j/y=O(1/m)$ uniformly. The phase expansion first gives $a=O(m^{-2})$, using $S_1/y=\pi+O(m^{-2})$, and then
$$
1=(1+a)^{-1}-A(1+a)^{-3}+B(1+a)^{-5}+O(m^{-6}),
\tag{20}
$$
where
$$
A=\frac{S_3}{3 S_1Y^2}=\frac{\pi^2}{6m^2}-\frac{\pi^2}{12m^4},
\qquad
B=\frac{S_5}{5 S_1Y^4}=\frac{\pi^4}{15m^4}+O(m^{-6}).
$$
Indeed the arctangent remainder through degree five is $O((a_j/y)^7)$, whose sum is $O(S_7/y^7)=O(m^{-6})$. Expanding (20), using $a=O(m^{-2})$, yields
$$
0=-a+a^2-A+3Aa+B+O(m^{-6}),\qquad
a=-A-2A^2+B+O(m^{-6}).
$$
Hence
$$
\log(y/Y)=-A-\tfrac52 A^2+B+O(m^{-6})
=-\frac{\pi^2}{6m^2}+
\left(\frac{\pi^2}{12}-\frac{\pi^4}{360}\right)m^{-4}+O(m^{-6}).
\tag{21}
$$

The threshold modulus (3), or the modulus of (11), gives
$$
\log\frac{c_m^{(2)}}{Y^{2m}}
=2m\log(y/Y)+\frac12\sum_{j=1}^{2m}\log(1+a_j^2/y^2).
\tag{22}
$$
The remainder of the logarithmic expansion through its quadratic term is $O(\sum_j a_j^6/y^6)=O(m^{-5})$. Using (19) and $a=-\pi^2/(6m^2)+O(m^{-4})$, we obtain
$$
\begin{aligned}
\frac12\sum_j\log(1+a_j^2/y^2)
&=\frac{S_2}{2y^2}-\frac{S_4}{4y^4}+O(m^{-5})\\
&=\frac{\pi^2}{3m}+
\left(-\frac{\pi^2}{12}+\frac{\pi^4}{90}\right)m^{-3}+O(m^{-5}).
\end{aligned}
$$
The $m^{-1}$ contributions cancel between this expression and twice $m$ times (21); the $m^{-3}$ contributions sum to $\pi^2/12+\pi^4/180$. This proves (4), with error bounds uniform in the growing order. We are not using a fixed-order large-c root approximation as if it were uniform. The different planar coefficient comes from the different lower terms in $S_2,S_3$ in (19); the three-dimensional radial expansion already proved by He [4] has $\pi^2/48$ instead.

## 9. Scope and provenance

The source [1] poses the general threshold question (4.26)–(4.27), and its lower order cases and exact root-count and separation criteria are credited. The three-dimensional Conjecture 4.5 is distinct and proved in [2] with the already-known asymptotic from He [4]. The present result concerns spatial dimension two, including the exact radial crossing dynamics for both signs of the coupling, the even/odd angular-momentum comparison through the first angular step, and the planar relative asymptotic. The unbounded angular-tail inequality is explicitly inherited from [2], not a separate priority claim. No threshold claim in arbitrary dimensions is made, and the source's higher-dimensional nonmonotone example is entirely compatible with these results.

A broad current search for the singular planar all-order threshold, the source and general questions, and the raw registry check found the earlier $m=1,2,3$ results, the three-dimensional/radial antecedents credited, and adjacent but different polyharmonic spectral inequalities; no matching planar all-order criterion was found. The broad normalized own-tree, raw registry and current-source checks found no matching planar all-order theorem. Independent cold reviews reconstructed the radial crossings at both signs, first angular displacement and parity comparison, finite certificate and asymptotic expansion.

## References

[1] F. Gesztesy and M. Hunziker, Essential Self-Adjointness of Strongly Singular Homogeneous Polyharmonic Operators, Annales Henri Poincaré, published 17 April 2026, [version of record DOI:10.1007/s00023-026-01691-2](https://link.springer.com/article/10.1007/s00023-026-01691-2), [arXiv:2403.07160v2](https://arxiv.org/abs/2403.07160v2). Exact Proposition 4.1, Eqs. (4.5)–(4.12), general questions (4.26)–(4.27), and lower-order threshold theorems.

[2] Companion, [The radial channel controls singular polyharmonic essential self-adjointness in three dimensions at every order](https://github.com/blakestone-x/math/blob/1183f1f7f2ddc9062ce2151719c7328e1d7876f2/Mathematical-Physics/GesztesyHunziker-PolyharmonicThreeDimensions-Conjecture4-5-ExactRadialAngularThreshold-AllOrders-20270101/paper.md) (2027).

[3] F. Gesztesy, M. Hunziker and G. Teschl, Essential Self-Adjointness of Even-Order, Strongly Singular, Homogeneous Half-Line Differential Operators, Annales Henri Poincaré 26 (2025), [DOI:10.1007/s00023-024-01451-0](https://link.springer.com/article/10.1007/s00023-024-01451-0), [arXiv:2311.09771](https://arxiv.org/abs/2311.09771). The radial half-line threshold and analytic framework antecedent for dimension three; the planar radial expression is different.

[4] Z. He, Relative asymptotics of singular half-line self-adjointness thresholds, December 2026, [actual manuscript WRS-P001001-v1](https://worldresearchstate.com/research/papers/WRS-P001001/v/1/paper.pdf), Theorem 1. Exact earlier relative expansion for the three-dimensional radial half-line problem. Our planar doubled-odd-integer factor structure gives the different coefficient in (4).
