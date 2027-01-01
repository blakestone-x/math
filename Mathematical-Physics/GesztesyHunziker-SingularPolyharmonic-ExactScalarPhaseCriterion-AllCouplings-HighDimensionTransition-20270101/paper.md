# Exact scalar phase criterion for singular polyharmonic self-adjointness, and the high-dimensional transition between a single threshold and nonmonotone coupling regions

## Abstract

We give an explicit single-channel criterion for essential self-adjointness of the strongly singular homogeneous polyharmonic operator, valid in every order, dimension, angular momentum and real coupling. It uses elementary sign tests at zero critical height and otherwise one strictly monotone real polynomial equation for the modulus, followed by a phase test that is itself algebraic. The proof lifts the argument of the characteristic polynomial along the critical line, and resolves endpoints by a one-sided boundary displacement and the Cauchy–Riemann equations. As a consequence, we determine the entire nonpositive-coupling region in all dimensions in closed form: it is empty for $n<4m$, the singleton zero for $n=4m$, and the interval from $-4^{-m}\prod_{j=0}^{m-1}(n-4m+4j)(n+4j)$ to zero for $n>4m$. Combining the phase criterion with monotonicity in angular momentum gives a full dichotomy for dimensions $n\ge4m$. For $m\le4$ these dimensions always have a single threshold; for every $m\ge5$ there is a unique continuous dimension transition $n_*(m)>4m$, with integer dimensions below it exhibiting nonmonotone coupling regions and dimensions at or above it having a single exact threshold. We obtain the refined asymptotic $n_*(m)=2m^2/\pi+2+2\pi/3+O(m^{-2})$. This extends the source's isolated higher-dimensional nonmonotone example and our general finite-algebraic algorithm with a simpler scalar criterion and an explicit high-dimensional phase diagram. No assertion is made that all positive coupling regions for $n<4m$ are single rays.

## 1. Statement and antecedents

For integers $m\ge1,n\ge2$, real $c$, let
$$
\mathcal L_{m,n}(c)
=\left((- \Delta)^m+c|x|^{-2m}\right)\big|_{C_c^\infty(\mathbb R^n\setminus\{0\})}
\tag{1}
$$
act on $L^2(\mathbb R^n)$. By [1, Proposition 4.1 and Eqs. (4.4)–(4.6)], its essential self-adjointness is equivalent to the same property for every angular half-line channel indexed by $\ell\in\mathbb N_0$, with the indicial criterion that exactly $m$ of its $2m$ roots (including multiplicities) lie on or to the left of $\operatorname{Re}z=-1/2$. This is the framework of Gesztesy and Hunziker's 2026 paper [1], which gives thresholds in the lowest orders and a nonmonotone example at $m=5,n=20$. Our companion [2] gives the exact finite angular reduction $0\le\ell<2m^2+2m+1$ over all potentially admissible couplings, a complete finite-algebraic classification procedure using signed Sturm counts, and an infinite nonmonotone family $n=4m,m\ge5$. We develop a more direct scalar phase criterion and further consequences.

Fix $m,n,\ell$ and put
$$
b_j=\ell+n/2-m+2(j-1),\quad
d_j=b_j^2-m^2,\quad
P(y)=\prod_{j=1}^m(y^2+d_j+2imy),\quad
p_0=\prod_j d_j,\quad A=|p_0|.
\tag{2}
$$
Write $k=\#\{j:d_j<0\}$. For $y>0$,
$$
F(y)=\sum_j\arg(y^2+d_j+2imy),
\tag{3}
$$
where each argument is in $(0,\pi)$ and the sum is unreduced.

**Theorem 1 (exact scalar channel criterion).** The fixed angular channel is essentially self-adjoint if and only if the applicable condition below holds.

* If $c\le0$: every $d_j\ge0$ and $|c|\le p_0$.
* If $0<c<A$: $k=0$.
* If $0<c=A$: (so $A>0$ and all $d_j\ne0$) either $k=0$, or $k=1$ and $\sum_j d_j^{-1}\le0$.
* If $c>A$: let $y>0$ be the unique solution of $|P(y)|=c$. Then $F(y)\le\pi$.

The last condition can be tested by solving one strictly increasing real polynomial equation in $y^2$ and checking the signs of partial product imaginary parts. In particular no complex indicial root isolation, and no decision about which labeled indicial root is critical, need be performed. The $c=A$ endpoint rule is included explicitly.

**Theorem 2 (nonpositive region, all dimensions).** The set of $c\le0$ for which (1) is essentially self-adjoint is exactly
$$
\begin{cases}
\varnothing,& n<4m,\\
\{0\},& n=4m,\\
[-D_{m,n},0],&n>4m,
\end{cases}
\qquad
D_{m,n}=4^{-m}\prod_{j=0}^{m-1}(n-4m+4j)(n+4j).
\tag{4}
$$
This is an exact necessity-and-sufficiency statement, including equality at the negative threshold. For $m=1,2,3$ it agrees with the prior formulas in [1]. We do not claim novelty for the sufficiency directions that can also be obtained from suitable sharp operator-norm Hardy–Rellich inequalities and self-adjoint perturbation results; the present point is the full equality criterion, the failure in all other nonpositive cases, and the unified scalar count.

**Theorem 3 (dimension transition for $n\ge4m$).** Allow a real dimension parameter $N\ge4m$ in the radial phase formula (2)–(3), using $b_j=N/2-m+2(j-1)$, and set
$$
\mathcal M_m(N)=\sup_{y>0}F_{m,N,0}(y).
\tag{5}
$$
For integer dimension $n\ge4m$, the full operator (1) has a single half-line of essential self-adjointness, namely $[-D_{m,n},\infty)$, if and only if $\mathcal M_m(n)\le\pi$. If this inequality fails, its region contains a nonempty initial interval starting at $-D_{m,n}$ (and including some positive couplings), contains a final ray, and fails on a nonempty intervening open interval of positive couplings. In particular:

* For $m\le4$, every $n\ge4m$ has the indicated single threshold.
* For every $m\ge5$, there is a unique real $n_*(m)>4m$ with $\mathcal M_m(n_*(m))=\pi$. For integer $n\ge4m$, the single-threshold property holds exactly when $n\ge\lceil n_*(m)\rceil$, and fails in the remaining dimensions $4m\le n<n_*(m)$.
* As $m\to\infty$,
$$
n_*(m)=\frac{2m^2}{\pi}+2+\frac{2\pi}{3}+O(m^{-2}).
\tag{6}
$$
For all integer dimensions $n\ge4m$ this is a complete threshold-versus-nonmonotonicity classification; it is not an assertion that nonmonotone cases have exactly two components or that the lower-dimensional positive coupling problem always has a single threshold.

The real $N$ in (5) is only a continuously varying polynomial offset parameter, not a differential operator on a space of fractional dimension.

## 2. Exact indicial product and root-count geometry

The source's indicial polynomial is
$$
D_{m,n,\ell}(c;z)=(-1)^m\prod_{j=1}^m
\left(z-\frac{n+2\ell+4j-5}{2}\right)
\left(z+\frac{n+2\ell-4j+1}{2}\right)+c.
\tag{7}
$$
It is symmetric about $z=m-1/2$; on centering $w=z-(m-1/2)$ its product part is $\prod_j(b_j^2-w^2)$. At $z=-1/2+iy$ it equals $P(y)+c$ from (2). For exact root counts including original boundary roots, displace this line to the right by a positive infinitesimal $\epsilon$. Write $a=m-\epsilon>0$; on the displaced line $z=-1/2+\epsilon+iy$ the shifted product is
$$
P_a(y)=\prod_{j=1}^m(y^2+b_j^2-a^2+2iay).
\tag{8}
$$
For all sufficiently small positive actual $\epsilon$, no root lies on the displaced line: the finite root multiset has positive distance from the original line for every root not on it, and roots on it now lie strictly to the left of the displaced line. Hence the number strictly left of the displaced line equals the required original boundary-inclusive left count.

Also choose $\epsilon>0$ small enough that every $e_j=b_j^2-a^2\ne0$ and $|P_a(0)|\ne|c|$. For fixed $b_j,c$, the exceptional equalities are zeros of nonconstant finite-degree polynomials in $a$, so they are avoidable for all sufficiently small positive $\epsilon$. There is no common-root or genericity assumption on the original indicial polynomial. We merely evaluate the count on a nearby line free of roots.

Define $F_a(y),G_a(y)$ as the phase sum and log modulus of (8), for $y>0$, in the same argument convention as (3). We use a different notation $\partial_a F_a$ for derivative with respect to the parameter $a$. Let $k_a=\#\{j:e_j<0\}$, so $F_a(0+)=k_a\pi$, since each factor approaches its signed real offset. The phase tends to zero at infinity, and the modulus strictly increases for $y>0$: the squared factor is $(y^2+e_j)^2+4a^2y^2$, with derivative $4y(y^2+b_j^2+a^2)>0$. In particular if $|c|>|P_a(0)|$ there is one positive crossing height $y_*$ of the modulus equation $|P_a(y_*)|=|c|$. The actual path $P_a(y)+c$ has no zero on the real $y$-axis, by the displaced-line choice.

Let $\theta(y)$ be a continuous argument lift of $P_a(y)+c$ for $y\ge0$. Its value at zero is an integer multiple of $\pi$, because $P_a(0)+c$ is real nonzero. Realness gives a continuous lift on the entire real line by
$\theta(-y)=2\theta(0)-\theta(y)$. The total argument variation from negative to positive infinity is therefore
$$
\Delta\arg=2(\theta(\infty)-\theta(0)).
\tag{9}
$$
Factor (7) into its $2m$ roots. On the displaced line a factor has the form $-x+i(y-t)$, where $x\ne0$ is the real displacement of the root from that line and $t$ is its imaginary part. Its argument variation from $y=-\infty$ to $+\infty$ is $+\pi$ when $x<0$, and $-\pi$ when $x>0$, as follows directly from the vertical motion to the right or left of zero. A constant leading coefficient contributes no variation. Adding over roots, including multiplicities, gives the left count
$$
N_{\rm left}=m+\Delta\arg/(2\pi).
\tag{10}
$$
We next evaluate (9) exactly by an explicit argument lift, rather than count roots.

### 2.1. Inside the zero-height modulus

If $|c|<|P_a(0)|$, strict modulus increase ensures $|c/P_a(y)|<1$ for all $y\ge0$, so $1+c/P_a(y)$ always lies in the open right half-plane. Take
$$
\theta(y)=F_a(y)+\arg(1+c/P_a(y)).
$$
The second term uses its argument in $(-\pi/2,\pi/2)$. At zero it is zero (the factor is positive real there), and at infinity it tends to zero too. Thus $\theta(0)=k_a\pi,\theta(\infty)=0$, and by (9)–(10)
$$
N_{\rm left}=m-k_a,\qquad |c|<|P_a(0)|.
\tag{11}
$$
No sign restriction on $c$ is needed here.

### 2.2. Outside the zero-height modulus, positive coupling

Suppose $c>0$ and $c>|P_a(0)|$, with unique height $y_*>0$ of $|P_a(y_*)|=c$. For $0\le y<y_*$, the path $P_a(y)+c$ lies strictly in the right half-plane. Choose its lift there in $(-\pi/2,\pi/2)$, so $\theta(0)=0$. Write
$$
F_a(y_*)=2\pi r+t,\qquad -\pi<t<\pi,\qquad r\in\mathbb Z_{\ge0}.
$$
The endpoints $t=\pm\pi$ would be a root on the displaced line, excluded by choice of $\epsilon$. At the height $y_*$, the path value is $c(1+e^{it})$ and hence has argument $t/2$, the limit of the right-half-plane lift. For $y>y_*$, use the principal right-half-plane argument in
$$
F_a(y)+\arg(1+c/P_a(y)).
$$
Its limiting value at $y_*$ is $2\pi r+t- t/2=2\pi r+t/2$. Thus subtract $2\pi r$ to match the first lift across $y_*$. It follows that $\theta(\infty)=-2\pi r$. Therefore
$$
N_{\rm left}=m-2r,\qquad
r=\left\lfloor\frac{F_a(y_*)+\pi}{2\pi}\right\rfloor,
\qquad c>|P_a(0)|.
\tag{12}
$$
In this generic displaced-line situation the channel criterion is exactly $F_a(y_*)<\pi$.

### 2.3. Outside the zero-height modulus, negative coupling

Suppose $c=-C<0$ with $C>|P_a(0)|$. For $0\le y<y_*$ where $|P_a(y_*)|=C$, the path $P_a(y)-C$ lies in the open left half-plane and its argument lift can be chosen in $(\pi/2,3\pi/2)$, with $\theta(0)=\pi$. Now write $F_a(y_*)=2\pi r+t$ with $0<t<2\pi,\ r\ge0$; the endpoints would again be shifted-line roots. At this height $P_a(y_*)-C=C(e^{it}-1)$, whose left-half-plane lift is $t/2+\pi/2$. For $y>y_*$, the lift $F_a(y)+\arg(1-C/P_a(y))$ initially gives $2\pi r+t/2+\pi/2$, so again subtract $2\pi r$. Its limit at infinity is $-2\pi r$. Equations (9)–(10) give
$$
N_{\rm left}=m-2r-1<m.
\qquad |c|>|P_a(0)|,\quad c<0.
\tag{13}
$$
In particular this outer negative region is never essentially self-adjoint. Formula (13) just says strictly fewer than $m$ roots, with no special value assigned at a genuine boundary root because we are using the displaced line.

These three lift computations provide the exact root count for a noncritical displaced line, using only real product geometry.

## 3. Return to the original line and prove Theorem 1

For the original $a=m$ let $d_j,p_0,A,k$ be as in (2). For sufficiently small $\epsilon>0$, $e_j=b_j^2-(m-\epsilon)^2>0$ whenever $d_j\ge0$, while $e_j<0$ whenever $d_j<0$. In particular $k_a=k$.

### 3.1. Nonpositive couplings

If any $d_j<0$, (11) is strictly deficient in the inside case, and (13) is strictly deficient in the outside case for $c<0$. At $c=0$ the inside case always applies for generic small displacement. Thus no such channel is essentially self-adjoint at a nonpositive $c$.

If all $d_j\ge0$, the displaced offsets $e_j$ are all strictly positive, so $P_a(0)=\prod_j e_j>p_0$ for sufficiently small positive displacement (strict increase also when $p_0=0$). Hence $|c|\le p_0$ implies the inside case and count $m$; if $|c|>p_0$, for small displacement we are in the strictly deficient outside negative case. This proves the first line of Theorem 1, equality included.

### 3.2. Strict inside and strict outside positive cases

If $0<c<A$ then $A>0$ and the inside case applies for all sufficiently small displacement, giving count $m-k$ by (11).

If $c>A$, let $y(a)>0$ solve the displaced magnitude equation $|P_a(y(a))|=c$ near $a=m$. The modulus has strictly positive height derivative, so $y(a)$ is smooth, and $y(m)>0$. We must determine on which side of a phase endpoint $\pi$ the shifted count lies. The function 
$$
\prod_j[b_j^2-(a-iy)^2]
$$
is holomorphic in $a-iy$; all factors are nonzero at $y>0$ near the curve. A local logarithm gives the Cauchy–Riemann identities
$$
\partial_a G_a=-\partial_y F_a,\qquad
\partial_a F_a=\partial_y G_a .
$$
They hold for the continuous unreduced phase as well, since local logarithm choices differ only by constants. Along the fixed-modulus curve, $G_a(y(a))=\log c$, we therefore obtain
$$
y'(a)=\frac{\partial_y F_a}{\partial_y G_a},\qquad
\frac{d}{da}F_a(y(a))
=\partial_yG_a+\frac{(\partial_yF_a)^2}{\partial_yG_a}>0 .
\tag{14}
$$
The strict sign follows from the modulus's positive height derivative. Thus decreasing $a$ to $m-\epsilon$ strictly lowers the phase at fixed modulus, not merely weakly. Formula (12) for the shifted-line count consequently gives exactly the criterion $F_m(y(m))\le\pi$ on the original line, with equality included. If the phase at the original line exceeds $\pi$, continuity keeps it above $\pi$ for sufficiently small displacement, and the shifted count is deficient.

### 3.3. The zero-height positive endpoint $c=A>0$

Here every $d_j\ne0$. The inside/outside comparison at $a=m-\epsilon$ depends on the sign of the change of $Q(a)=|P_a(0)|$ from $Q(m)=c$. For all sufficiently small $\epsilon>0$ its sign is fixed and nonzero, as noted above.

If $k=0$, all offsets are positive; decreasing $a$ increases them, so we are in the inside case with $k_a=0$ and the count is $m$.

If $k\ge2$, an inside displacement gives deficient count $m-k$. If the displacement gives the outside case, its required height tends to zero as $a\uparrow m$: P's modulus is strictly increasing from the zero-height value, so any positive limiting height would make the modulus at $a=m$ strictly larger than its fixed value $c$. The heights cannot diverge as the product modulus is polynomially divergent uniformly for $a$ near $m$. The phase then tends to $k\pi>\pi$ (all $d_j\ne0$), so (12) gives a deficient count for sufficiently small displacement. Thus $k\ge2$ always fails here.

Suppose $k=1$. An inside displacement fails by (11). An outside displacement has positive height tending to zero and phase tending to $\pi$; the fixed-modulus monotonicity (14) on that curve for $a<m$ near $m$ then makes the phase strictly less than $\pi$, giving count $m$ by (12). This case occurs if and only if $Q(m-\epsilon)<Q(m)$ for small $\epsilon>0$. We can characterize it without a limit operation. In a neighborhood of $m$ in which all factors are nonzero,
$$
(\log Q)'(a)=-2a\sum_j(b_j^2-a^2)^{-1},\qquad
(\log Q)''(a)=-2\sum_j\frac{b_j^2+a^2}{(b_j^2-a^2)^2}<0 .
\tag{15}
$$
Thus $\log Q(m-\epsilon)<\log Q(m)$ exactly when $(\log Q)'(m)\ge0$, including the stationary case by strict second derivative. Since $m>0$, this is precisely $\sum_j d_j^{-1}\le0$. This proves the last exceptional endpoint rule of Theorem 1 and completes every coupling case.

### 3.4. Algebraic implementation of the positive outside test

Let $X=4y^2$, and $D_j=4d_j\in\mathbb Z$. Define partial integer polynomials by $R_0=1,I_0=0$ and
$$
R_j=(X+D_j)R_{j-1}-4mX I_{j-1},
\qquad I_j=4mR_{j-1}+(X+D_j)I_{j-1}.
\tag{16}
$$
Then $4^m P(y)=R_m(X)+i\sqrt X I_m(X)$, and likewise a partial product over the first $j$ factors equals $R_j+i\sqrt X I_j$ in the scaled factors. At $c>A$ the modulus equation is
$$
\prod_j[(X+D_j)^2+16m^2 X]=4^{2m} c^2 .
\tag{17}
$$
Each factor is nonnegative on $X\ge0$, positive at $X>0$, and strictly increases there, since its derivative is $2X+2D_j+16m^2>0$. Thus (17) has a unique positive solution. The phase condition $F(y)\le\pi$ is exactly
$$
I_j(X)>0\quad(1\le j<m),\qquad I_m(X)\ge0.
\tag{18}
$$
To verify this, each individual phase is in $(0,\pi)$, so their partial sums strictly increase with the index. If the final sum is at most $\pi$, all intermediate sums lie strictly in $(0,\pi)$ and the final sum lies in $(0,\pi]$, giving the indicated imaginary signs. Conversely, if a partial sum first exceeds $\pi$, it is strictly below $2\pi$ at that step provided the preceding sum was below or equal to $\pi$, and its imaginary part is strictly negative. If a partial sum reaches exactly $\pi$ before the last step, its imaginary part already violates the strict intermediate sign. Thus (18) rules out any wrap of the total phase past $\pi$. It includes equality at the final phase as proved in §3.2.

For rational or real algebraic $c$, (17) and (18) are checked by univariate exact polynomial root isolation and sign determination. For general real $c$ they are an equivalent scalar inequality. In conjunction with the $O(m^2)$ uniform finite angular cutoff of [2], Theorem 1 furnishes an alternative all-dimensions decision procedure to that companion's signed Sturm root counts, with no complex root isolation at all. The rational endpoint tests in §3 cover precisely the cases where the positive-height modulus equation is not applicable.

## 4. Exact full nonpositive-coupling range

Apply the first line of Theorem 1 to all angular momenta. In the radial channel $\ell=0$,
$$
b_1=n/2-m.
$$
If $n<4m$, then $-m<b_1<m$ (using $n\ge2$), so $d_1<0$. That channel fails for every nonpositive $c$, hence the full operator does too.

If $n\ge4m$, every $b_j\ge m$ in every channel, so every $d_j\ge0$. In each channel the allowed negative-coupling magnitude is exactly $\prod_j d_j$ inclusive, by Theorem 1. Each factor weakly increases as $\ell$ increases because $b_j\ge m>0$, so the smallest product is attained in the radial channel. For $n=4m$, that radial product is zero. For $n>4m$, it is positive and equals
$$
\begin{aligned}
\prod_{j=1}^m \big[(n/2-m+2(j-1))^2-m^2\big]
&=\prod_{j=0}^{m-1}(n/2-2m+2j)(n/2+2j)\\
&=4^{-m}\prod_{j=0}^{m-1}(n-4m+4j)(n+4j).
\end{aligned}
$$
The full operator criterion is the intersection of the channel conditions, so this proves (4), including all equality cases.

## 5. Exact threshold-versus-nonmonotonicity dichotomy for $n\ge4m$

In this dimension range all offsets are nonnegative, and at every positive height the phase in (3) decreases strictly as any $b_j>0$ increases (derivative of the factor argument with respect to $d_j$ is negative). In particular
$$
F_{m,n,\ell}(y)\le F_{m,n,0}(y)\quad(y>0)
\tag{19}
$$
for every angular momentum.

If $\mathcal M_m(n)\le\pi$, Theorem 1 implies all positive couplings are admissible in all channels: for $c\le A$ this follows from nonnegative offsets, and otherwise the unique modulus height satisfies the phase bound by (19). With (4), the full region is precisely $[-D_{m,n},\infty)$.

If $\mathcal M_m(n)>\pi$, choose a positive $y$ with radial phase $>\pi$; its modulus $c=|P_0(y)|>A$ is then inadmissible by the radial outside criterion. The strict phase inequality and continuity of the monotone modulus inverse show inadmissibility on an open interval containing this coupling. For $n>4m$, every angular channel has $A_\ell\ge A_0=D_{m,n}>0$, so all couplings in $[0,D_{m,n}]$ are admissible. For $n=4m$, the radial initial phase tends to $\pi/2<\pi$, and radial zero-height modulus is zero, so sufficiently small positive couplings give phase $<\pi$ and are admissible there. Every nonradial channel has its positive product $A_\ell\ge A_1>0$, so every sufficiently small nonnegative coupling is also admissible in all those channels. Combined with the exact negative part from §4, this gives a whole initial interval from $-D_{m,n}$ extending into the positive couplings. The general finite angular theorem [2] and source's channel eventual positive property ensure a final accepted ray. Thus the intervening strict failure proves a nonmonotone region in the asserted sense. This establishes the dichotomy in terms of $\mathcal M_m(n)$.

## 6. Unique dimension transition and lowest orders

For real $N\ge4m$ set $b_j=N/2-m+2(j-1)$ in the radial phase. Every $b_j\ge m>0$. For fixed $y>0$, each factor argument strictly decreases as $N$ increases. For $N>4m$, all $d_j>0$, so $F_N(y)\to0$ as $y\downarrow0$ and $y\to\infty$; it attains its positive maximum at an interior height. Therefore $\mathcal M_m(N)$ strictly decreases on $(4m,\infty)$ and also strictly decreases when comparing $4m$ to any larger parameter: use an actual maximizing positive height at the larger parameter and compare phases pointwise. For $N>4m$, the phase tends uniformly to zero at both endpoints of the height range over any compact $N$-interval contained in $(4m,\infty)$, since $d_{\min}$ is bounded below locally and the large-$y$ estimate (7) of [2] tends to zero uniformly as $y\to\infty$. This proves continuity of the maximum there. Right continuity at $4m$ follows by pointwise continuous phase convergence for any fixed positive height $y$, and monotonicity: the limsup is at most $\mathcal M_m(4m)$, and taking any height sufficiently close to its supremum gives the complementary liminf.

For $N>4m$, the maximum argument of one factor with offset $b>m$ over $y>0$ is $\arcsin(m/b)$, by maximizing $2my/(y^2+b^2-m^2)$ at $y=\sqrt{b^2-m^2}$. Thus
$$
\mathcal M_m(N)\le m\arcsin\bigl(m/(N/2-m)\bigr)\longrightarrow0
\qquad(N\to\infty).
\tag{20}
$$

For $m\le3$ the source [1] already determines the half-line threshold in these dimensions and orders; for $n\ge4m$ it equals the negative product in (4), so $\mathcal M_m(n)\le\pi$ by the exact dichotomy above. We give an explicit direct check for the additional order $m=4$ at the smallest parameter $N=16$, after which pointwise phase decrease suffices. The radial offsets are $b_j=4,6,8,10$, $d_j=0,20,48,84$. If $y\ge12/5$, the first argument is $\arctan(8/y)\le\arctan(10/3)<5\pi/12$ since $\tan(5\pi/12)=2+\sqrt3>10/3$. The remaining three arguments are bounded by their separate maxima $\arcsin(2/3)<\pi/4,\ \arcsin(1/2)=\pi/6,\ \arcsin(2/5)<\pi/6$, with sum strictly less than $7\pi/12$. Thus the total is $<\pi$. If $0<y<12/5$, the first argument is $<\pi/2$. The other three are respectively bounded by $\arctan(24/25)<\pi/4,\ \arctan(2/5)<\pi/6,\ \arctan(8/35)<\pi/12$, using $2my<96/5$ and their positive $d_j$ denominators. The three sum to $<\pi/2$ (the last strict inequality uses $\tan(\pi/12)=2-\sqrt3>8/35$). Hence again the total is $<\pi$. These two ranges cover all positive heights, with a uniform strict phase gap. This proves the single-threshold statement for $m=4$, all $n\ge16$.

For $m\ge5$, our companion [2, Theorem 3] proves the strict radial phase excess at $N=4m$: at $m=6,y=6$ the scaled dimension $24$ product has negative imaginary part and total phase below $3\pi$, and for larger $m$ the sum at $y=m$ increases strictly termwise in (19) of [2]; at $m=5$ the exact rational height $45/8$ yields the same negative imaginary sign. Thus $\mathcal M_m(4m)>\pi$ for every $m\ge5$, while (20) shows it tends to zero. By the proved strict monotonicity and continuity, there is precisely one real $n_*(m)>4m$ with $\mathcal M_m(n_*)=\pi$, and the inequality in the full threshold criterion holds exactly at and above that parameter. For integer dimensions, the first single-threshold dimension in the range $n\ge4m$ is therefore $\lceil n_*(m)\rceil$, including any exact equality case. This proves all of Theorem 3 except the refined asymptotic.

## 7. Asymptotic critical dimension

Fix $m\ge5$ and write
$$
B=N/2-1,\qquad b_j=B+t_j,\qquad t_j=2j-m-1 ,
$$
so the $t_j$ are a symmetric arithmetic list of mean zero, with
$$
\sum_jt_j=0,\qquad
\sum_jt_j^2=m(m^2-1)/3,\qquad
|t_j|\le m .
\tag{21}
$$
We first localize the dimension scale of the root in (5), then refine to a constant term.

The minimum and maximum radial offsets are $b_{\min}=N/2-m$ and $b_{\max}=N/2+m-2$. From (20),
$$
\mathcal M_m(N)\le m\arcsin(m/b_{\min})\quad(N>4m).
$$
For a lower bound, choose $y=\sqrt{b_{\max}^2-m^2}>0$; at this height every factor argument is at least the maximal angle $\arcsin(m/b_{\max})$ of the factor with largest offset, since the other offsets are no larger. Hence
$$
\mathcal M_m(N)\ge m\arcsin(m/b_{\max}).
\tag{22}
$$
These inequalities at the unique transition imply
$$
2m/\sin(\pi/m)-2m+4
\ \le n_*(m)\le\
2m/\sin(\pi/m)+2m .
\tag{23}
$$
For the lower comparison use (22) when the lower dimension lies at or above $4m$, as eventually holds; if it lies below, the bound follows directly from $n_*>4m$. The thresholds follow because arcsine is increasing on $[0,1]$, and $\pi/m<\pi/2$ for the orders here. Expanding the sine in (23) gives $B=m^2/\pi+O(m)$ at the transition. In particular $B/m^2$ lies in a fixed compact subinterval of $(0,\infty)$ for all large $m$.

We now work uniformly whenever $B/m^2$ lies in such a compact interval. Define
$$
\rho=m/B,\quad s_j=t_j/B,\quad u=y/B,\quad H(u)=1+u^2.
$$
Then $\rho=O(m^{-1}), |s_j|\le\rho$, and the individual radial factor angle, for sufficiently large $m$, is
$$
\theta_j(u)=\arctan\frac{2\rho u}{H(u)+2s_j+s_j^2-\rho^2}.
\tag{24}
$$
The denominator is positive (indeed at least $H(u)/2$) uniformly over $u\ge0$ for large $m$. Expanding its reciprocal to first order and using $\arctan z=z+O(z^3)$ for small real $z$ gives, uniformly over $u\ge0$,
$$
\theta_j(u)=\frac{2\rho u}{H(u)}
-\frac{4\rho u\,s_j}{H(u)^2}
+O(\rho^3).
$$
To see uniformity, the denominator expansion error is $O(\rho^2/H(u)^2)$, the numerator has magnitude $2\rho u$, and $u/H(u)\le1/2$; the arctangent argument is $O(\rho)$ uniformly. On the compact interval $u\in[1/2,2]$ the same expansion is valid with its first derivative in $u$, with $O(\rho^3)$ remainder, by Taylor expansion of the jointly smooth rational and arctangent functions and uniform denominator lower bound there. Summing and using $\sum s_j=0$, we obtain
$$
F_N(Bu)=\frac{2m\rho u}{1+u^2}+O(m\rho^3)
=\frac{2m\rho u}{1+u^2}+O(m^{-2}),
\tag{25}
$$
uniformly on $u\ge0$, and in $C^1$ on $[1/2,2]$.

The leading term in (25) has a unique maximum at $u=1$, and because $m\rho=m^2/B$ is bounded above and below, it has a fixed positive gap from that maximum outside $[1/2,2]$. Thus any maximizing $u_*$ lies in $(1/2,2)$ for all sufficiently large $m$. The leading derivative is
$$
\frac{2m\rho(1-u^2)}{(1+u^2)^2}
$$
whose magnitude on $[1/2,2]$ is bounded below by a fixed positive constant times $|u-1|$. The $C^1$ estimate at a maximizer gives $u_*=1+O(m^{-2})$. Over the interval between $1$ and $u_*$, the derivative of the full phase is $O(m^{-2})$ again by (25). Integration yields the stronger value comparison
$$
\mathcal M_m(N)=F_N(B)+O(m^{-4}).
\tag{26}
$$

It remains to expand the phase at $u=1$ to sufficient accuracy. For $|s|\le\rho$ the function
$$
\theta(s,\rho)=\arctan\frac{2\rho}{2+2s+s^2-\rho^2}
$$
is jointly real analytic near zero and odd in $\rho$. Average its values at $s$ and $-s$, using the symmetric list in (21). The resulting analytic function is even in $s$ and odd in $\rho$, so after total degree three the next possible terms have total degree five. Its Taylor expansion through total degree three is
$$
\tfrac12(\theta(s,\rho)+\theta(-s,\rho))
=\rho+\tfrac12\rho s^2+\tfrac16\rho^3+O(\rho^5)
\tag{27}
$$
uniformly for $|s|\le\rho\to0$. The coefficients follow by expanding the reciprocal $1/(2+2s+s^2-\rho^2)$ and then $\arctan z=z-z^3/3+O(z^5)$; the averaging cancels all odd powers of $s$. Uniform remainder is supplied by the multivariable analytic Taylor estimate on a fixed small neighborhood. From (21),
$\sum s_j^2=m\rho^2/3-m/(3B^2)$.
Hence (27), summation, and (26) yield
$$
\begin{aligned}
F_N(B)&=m\rho+\frac{\rho}{2}\sum_j s_j^2+\frac{m\rho^3}{6}
+O(m\rho^5)\\
&=m\rho+\frac{m\rho^3}{3}+O(m^{-4}),\\
\mathcal M_m(N)&=\frac{m^2}{B}+\frac{m^4}{3B^3}+O(m^{-4}).
\end{aligned}
\tag{28}
$$
Here $\rho m/B^2=O(m^{-4})$ and $m\rho^5=O(m^{-4})$; all errors are uniform in the indicated compact range for $B/m^2$.

At the transition, $\mathcal M_m(n_*)=\pi$ and (23) supplies that range. Equation (28) first implies $B=m^2/\pi+O(1)$. Write $B=m^2/\pi+\beta$ with bounded $\beta$; then the same equation gives
$$
\pi=\pi-\frac{\pi^2\beta}{m^2}
+\frac{\pi^3}{3m^2}+O(m^{-4}),\qquad
\beta=\frac{\pi}{3}+O(m^{-2}).
$$
Since $N=2B+2$, this proves (6). The result describes the continuously interpolated critical parameter; the actual integer dimension threshold is its ceiling, as established exactly in §6. We do not replace this ceiling by the asymptotic expression at any particular integer order without an error/rounding check.

Theorems 1–3 are now complete.

## 8. Diagnostic and scope

The accompanying exact diagnostic implements Theorem 1 using (16)–(18) and univariate rational polynomial root and sign comparisons; it cross-checks the result against the independent displaced-line signed Sturm count from [2]. It tests 1,594 rational per-channel cases across different orders, dimensions, angular momenta and all three comparisons $c<A,c=A,c>A$, including negative and zero couplings, and all tests agree. For $c>A$ the sign comparisons at the unique positive root of (17) use exact gcd/Sturm root counts and rational bisection, not evaluation at a floating-point approximate root. The dimension transition asymptotic is proved by uniform Taylor and maximizer estimates in §7; it is not inferred from numerical transition curves.

The earlier source [1] treats exact lower-order thresholds and poses the general threshold problem; [2] gives the uniform all-order finite algorithm and the infinite example family from which we derive strict phase excess at $n=4m,m\ge5$. The new contributions here are the explicit scalar phase criterion (including the zero-height endpoint), closed formula for the entire nonpositive-coupling region, and the exact high-dimensional threshold/nonmonotonicity dichotomy with refined dimension-transition asymptotic. The scalar formula uses a standard argument-principle count but the specific argument lift and endpoint reduction are explicit here. We do not claim all positive coupling regions below dimension $4m$ have one component, and do not claim the exact number of components in intermediate nonmonotone cases. The source's $m=5,n=20$ example is credited.

Direct current searches under the source authors, negative-coupling threshold, all-order singular homogeneous polyharmonic and high-dimensional transition terms found the existing lower-order results, earlier one-dimensional theory and the radial asymptotic antecedent, not this combined scalar criterion or dimension-transition formula. A 2025 seminar abstract [5] discusses related essential self-adjointness sufficiency via Wüst's theorem and fractional Hardy–Rellich inequalities; no exact reverse implication or phase diagram is asserted there. Independent cold reconstruction of all mathematical proofs passed by three reviewers, with independent exact diagnostic replay of all 1,594 rational channel tests. Broad normalized own/registry and primary-source screening found no matching theorem.

## References

[1] F. Gesztesy and M. Hunziker, Essential Self-Adjointness of Strongly Singular Homogeneous Polyharmonic Operators, Annales Henri Poincaré, published 17 April 2026, [DOI:10.1007/s00023-026-01691-2](https://link.springer.com/article/10.1007/s00023-026-01691-2), [arXiv:2403.07160v2](https://arxiv.org/abs/2403.07160v2). Exact Proposition 4.1, Eqs. (4.5)–(4.12), questions (4.26)–(4.27), lower-order thresholds and Theorem 4.4.

[2] Companion, [Exact finite classification of singular polyharmonic self-adjointness in every dimension and order, and an infinite nonmonotone family](https://github.com/blakestone-x/math/blob/88e252c59f0dc5b8432a82d7fe59a697e48fc600/Mathematical-Physics/GesztesyHunziker-SingularPolyharmonic-AllDimensionsAllOrders-ExactFiniteAlgebraicClassification-InfiniteNonmonotoneFamily-20270101/paper.md) (2027).

[3] Companion, [The radial channel controls singular polyharmonic essential self-adjointness in three dimensions at every order](https://github.com/blakestone-x/math/blob/1183f1f7f2ddc9062ce2151719c7328e1d7876f2/Mathematical-Physics/GesztesyHunziker-PolyharmonicThreeDimensions-Conjecture4-5-ExactRadialAngularThreshold-AllOrders-20270101/paper.md) (2027).

[4] Companion, [Exact essential self-adjointness threshold and relative asymptotics for singular polyharmonic operators in two dimensions](https://github.com/blakestone-x/math/blob/1fa10b662231f124994c2df8c73b54587cba97a8/Mathematical-Physics/GesztesyHunziker-PlanarSingularPolyharmonicOperators-AllOrders-ExactRadialThreshold-RelativeAsymptotics-20270101/paper.md) (2027).

[5] F. Gesztesy, Essential self-adjointness for a class of pseudo-differential operators perturbed by strongly singular potential coefficients, [2025 seminar abstract](https://math.artsandsciences.baylor.edu/sites/g/files/ecbvkj1786/files/2025-04/Fritz_Abstract.pdf). Related sufficiency methods via Wüst and Hardy–Rellich; not the all-coupling criterion developed here.
