# Selecting the stable profile from the discrete initial law

**Research draft, 26 December 2026.** This proof uses the [canonical systems lemma](canonical.md) and the [lattice lemma](lattice.md). All limits below are proposed mathematical results. The estimates concern the untruncated recursion.

## Statement

Fix an integer $m\ge2$ and put $a=m-1$. Let $X_0$ be a nonconstant, nonnegative integer random variable. Each $X_{j+1}$ is distributed as $(X_j^{(1)}+\cdots+X_j^{(m)}-1)^+$ for independent copies at time $j$. Write

$$
 f_j(k)=m^k\Pr(X_j=k),\quad g_j=\sum_{k\ge0}f_j(k),\quad
 p_j=f_j(0),\quad q_j=1-p_j,\quad P_j=\prod_{i=0}^{j-1}g_i^a .
$$

Assume criticality $a\sum k f_0(k)=g_0<\infty$. Assume also that

$$
 T(x)=\sum_{1\le k\le x} k^3 f_0(k)\longrightarrow\infty,
 \qquad T(cx)/T(x)\longrightarrow c^d\quad(c>0),\qquad 0\le d<2 .
$$

Set $\beta=2-d$, $V(x)=x^2/T(x)$ for large $x$, and $\eta=(1+\beta)/2$. The proposed limits are

$$
 \frac{P_n}{V(n)}\to
 C_\beta=\frac{\sqrt{\pi}\,\beta(\beta+1)}
 {2^{\beta+1}a\,\Gamma((1+\beta)/2)\Gamma(2-\beta/2)},
 \qquad a n(g_n-1)\to\beta .
 \tag{1}
$$

The finite measures $\nu_n=a n\sum_{k\ge1}f_n(k)\delta_{k/n}$ converge weakly on $[0,\infty)$ to a measure whose Laplace transform, for $s>0$, is

$$
 \widehat\nu(s)=\beta-s+s\frac{K_{\eta-1}(s/2)}{K_\eta(s/2)} .
 \tag{2}
$$

Here $K_\eta$ denotes the modified Bessel function of the second kind. For the **local conclusion** make the further assumption $k^4 f_0(k)=O(T(k))$ as $k\to\infty$. Then $\nu$ has a continuous density $\rho$ and

$$
 \sup_{k\ge1}|a n^2f_n(k)-\rho(k/n)|\to0,\qquad
 n^2 q_n\to\frac{\beta(\beta+2)}{2a^2}.
 \tag{3}
$$

The [tail argument](tails.md) removes the extra local assumption when $1<\beta\le2$. For each $0<\beta\le1$ it gives examples showing why some extra control matters.

In particular, if $f_0(k)\sim c k^{-\alpha}$ with $2<\alpha<4$, then $T(n)\sim c n^{4-\alpha}/(4-\alpha)$. At $\alpha=4$ one has $T(n)\sim c\log n$. Both satisfy the local hypothesis. In either case $\beta=\alpha-2$.

## Centering before iteration

The generating function $G_j(z)=\mathbb E[z^{X_j}]$ satisfies $G_{j+1}(z)=p_j^m+(G_j(z)^m-p_j^m)/z$. Differentiating at $m$ propagates criticality. In particular $g_j$ is uniformly bounded. Indeed, under the probability weights $f_j(k)/g_j$ the mean is $1/a$, so $1/g_j\ge m^{-1/a}$ by Jensen. Put

$$
 F_j(u)=e^{u/a}G_j(me^{-u}),\qquad
 R_j(u)=\frac{F_j(u)-g_j}{u^2},\qquad u>0.
$$

Then $F_j$ is convex with $F'_j(0)=0$. For $0<u\le1$, $0\le F_j(u)-g_j\le (e^{u/a}-1)g_j\le C u$. The exact recursion is

$$
 F_{j+1}(u)=F_j(u)^m/m+p_j^m(e^{u/a}-e^{mu/a}/m).
$$

Consequently

$$
 R_{j+1}(u)=g_j^a R_j(u)+Q_j(u)+p_j^m B(u),
 \qquad B(u)=\frac{e^{u/a}-e^{mu/a}/m-a/m}{u^2},
 \tag{4}
$$

$$
 Q_j(u)=\frac1m\sum_{l=2}^m\binom ml g_j^{m-l}u^{2l-2}R_j(u)^l .
$$

For $0<u\le1$ we have $B(u)=-1/(2a)+O(u)$ and $0\le Q_j(u)\le C u^2R_j(u)^2$. Importantly $Q_j$ is nondecreasing. Each term has a factor $u^{l-2}((F_j(u)-g_j)/u)^l$, and the secant slope of the convex function is nonnegative and nondecreasing.

## What survives from time zero

Let $\phi(x)=(e^{-x}-1+x)/x^2=\int_0^1(1-v)e^{-vx}dv$, extended at zero. For every fixed $s>0$,

$$
 \frac{aN}{T(N)}[R_0(s/N)-R_0(1/N)]\to
 K(s)=a\int_{[0,\infty)}\frac{\phi(sx)-\phi(x)}x\,d\mu_d(x),
 \tag{5}
$$

where $\mu_d([0,x])=x^d$ for $x>0$, so $\mu_0$ is a unit atom at zero. The integrand is extended at zero by $-(s-1)/6$.

To see this, expand $R_0$ as the sum of $f_0(k)(k-1/a)^2\phi(u(k-1/a))$ using the centering. The $k=0$ term in (5) costs $O_s(1/T(N))$. For $k\ge1$ the normalized weights $k^3 f_0(k)/T(N)$ at $k/N$ converge on compact intervals with positive right endpoint starting at zero to $d\mu_d$, including mass accumulating at zero. The shifted argument $(k-1/a)/N$ and factor $(1-1/(ak))^3$ do not affect the limit, by uniform continuity on compact sets and by first discarding any fixed finite set of indices, of vanishing mass. The integrand is $O_s(x^{-2})$ at infinity. On successive dyadic shells starting at $L\ge 2$, the total tail is $O_s(L^{d+\epsilon-2})$ for any $0<\epsilon<2-d$, by the power bounds for regular variation. These bounds follow here by iterating $2^{d-\epsilon}\le T(2x)/T(x)\le2^{d+\epsilon}$ for large $x$ and using monotonicity between dyadic endpoints.

Dilation in (5) gives $K(s/b)-K(1/b)=b^{1-\beta}K(s)$ for $b>0$. For later use the explicit values are

$$
 K(s)=
 \begin{cases}
 a(2-\beta)\Gamma(1-\beta)(s^{\beta-1}-1)/(\beta(\beta+1)),&\beta\notin\{1,2\},\\
 -a(\log s)/2,&\beta=1,\\
 -a(s-1)/6,&\beta=2 .
 \end{cases}
 \tag{6}
$$

For $0<\beta<2$ differentiate the integral in (5) using the formula for $\phi$. Integrating first in $x$ gives $K'(s)=-a(2-\beta)\Gamma(2-\beta)s^{\beta-2}/(\beta(\beta+1))$. Absolute convergence is uniform on compact positive $s$ intervals. Use $K(1)=0$. At $\beta=2$ evaluate the atom.

## Two-sided product control

We prove $P_n\asymp V(n)$. For clarity we give the critical upper bound directly, following [Chen et al., (29) and Lemma 7](https://arxiv.org/pdf/1705.04787#page=16) and [Chen and Shi, Lemma 5.1](https://arxiv.org/pdf/2006.06140#page=20). We will also use the reverse comparison at short times.

For $1/2<x<1$ put $M_j(x)=G_j(mx)$, $W_j=ax M'_j-M_j$ and $\Delta_j=-W_j-x(1-x)W'_j$. By criticality the weights $(ak-1)f_j(k)$ over $k\ge1$ sum to $p_j$. Thus

$$
 \Delta_j(x)=\sum_{k\ge1}(ak-1)f_j(k)[1-(1+k(1-x))x^k],\qquad
 0\le\Delta_j\le p_j .
$$

Cauchy–Schwarz gives $W_j^2\le2p_j\Delta_j$ since $(1-x^k)^2\le2[1-(1+k(1-x))x^k]$. Indeed $\sum_{r=0}^{2k-1}x^r\ge2kx^k$ by the arithmetic-geometric mean inequality. The generating function recursion and differentiation give

$$
 \Delta_{j+1}=\frac{M_j^a}{x}\left(\Delta_j-\frac{1-x}{M_j} W_j^2\right).
$$

Using $M_j\ge p_j$ and Jensen's $g_j x^{1/a}\le M_j\le g_j$ yields

$$
 (2x-1)^j P_j\Delta_0(x)\le\Delta_j(x)\le x^{-j}P_j\Delta_0(x).
 \tag{P}
$$

At $x=1-1/(3n)$, $(2x-1)^n\ge1/3$ and $\Delta_0(x)\asymp T(n)/n^2$. For the lower estimate sum $2\le k\le n$ and use $1-(1+v)e^{-v}\ge v^2/(2e)$ for $v=k(1-x)\le1$. For the upper estimate the bracket is bounded by $\min(1,k^2(1-x)^2)$ by Bernoulli's inequality. Sum over $k\le n$ and then dyadic shells above $n$ using $d<2$. Hence $P_n\le C V(n)$. The upper side of (P) will also bound large spatial tails in the [extension](tails.md).

For the lower bound we use the difference of centered transforms.

Suppose the lower bound fails. Choose arbitrarily large record minima $n$ of $P_i/V(i)$ over $i_0\le i\le n$, for a fixed sufficiently large $i_0$, with $P_n/V(n)\to0$. Then $P_n/P_{\lfloor n/2\rfloor}$ stays bounded. Writing $h_j=g_j-1$, the exact recursion gives

$$
 h_{j+1}\le h_j+C h_j^2,\qquad h_j>0 .
$$

It follows that $h_{n-l}\ge h_n/(1+C l h_n)$ for $0\le l\le n$. The sum of $h_j$ over the last half of the indices before $n$ is bounded by the logarithm of the product ratio times a constant, since $g_j$ is uniformly bounded. Summing the displayed lower estimate gives $h_n=O(1/n)$ along these records.

As $a q_n\le h_n$, the total positive tilted mass is $O(1/n)$ there. Its first moment is $g_n/a\ge1/a$, so for a fixed small $c>0$ the portion of the first moment from $k\ge cn$ is at least $1/(2a)$. Hence

$$
 U_n:=R_n(1/(2n))-R_n(1/n)\ge c_1 n
$$

for some $c_1>0$. Indeed $x[\phi(x/2)-\phi(x)]$ has a positive infimum on $[c/2,\infty)$ by strict decrease of $\phi$ and limit one of this product at infinity. Apply this with $x=(k-1/a)/n$. Other $k\ge1$ contribute nonnegatively and $k=0$ costs $O(1/n)$.

Iterate (4) at the same two fixed arguments up to time $n$. The difference of the $Q_j$ terms is nonpositive. By (5) and smoothness of $B$ at zero,

$$
 c_1 n\le U_n\le C\frac{P_n}n\left(T(n)+\sum_{i=1}^n\frac1{P_i}\right).
$$

Divide by $n$. The first term tends to zero by choice of records. The finitely many $i<i_0$ also give a vanishing term. The remaining sum is bounded, up to a constant, by

$$
 \sum_{i=i_0}^n\frac{T(i)}{i^2 T(n)}\longrightarrow0
$$

by dominated convergence, since $T(n)\to\infty$. This is impossible. With two-sided product control, the same half-interval argument now gives $h_j=O((j+1)^{-1})$ for every $j$.

## Compactness and the boundary condition

For $n=\lfloor Nt\rfloor$ define the following step functions of $t>0$.

$$
 P^{(N)}(t)=P_n/V(N),\qquad H_N(t)=aN h_n,\qquad
 D_N(t,s)=aN(F_n(s/N)-g_n)=\frac{a s^2}N R_n(s/N).
$$

On compact intervals of positive times $P^{(N)}$ is bounded above and away from zero. Its increments are $O(1/N)$. The functions $H_N$ are bounded there and of bounded variation uniformly, since their upward increments are $O(1/N)$. For $s$ in compact positive intervals, $D_N$ is uniformly Lipschitz in $s$ by the tilted first moment. The bound for $F_n-g_n$ implies $0\le D_N\le s+O_s(N^{-1})$ on the same time intervals. Expanding (4), uniformly on those compact sets, gives

$$
 D_N(t+1/N,s)-D_N(t,s)
 =\frac1N\left(H_N(t)D_N(t,s)+\frac{D_N(t,s)^2-s^2}2\right)+O(N^{-2}).
$$

Here $q_n=O(1/N)$ suffices in the term with $B$. Thus on any sequence $N\to\infty$ we can extract a subsequence with locally uniform limits $P,D$ for $P^{(N)},D_N$ and a local $L^1$ limit $H$ for $H_N$, by interpolation, compactness and diagonal selection. The integrated equations for $\log P^{(N)}$ and $D_N$ give local absolute continuity in time and

$$
 P(t)\asymp t^\beta,\qquad H=P'/P,\qquad
 \partial_t D=HD+(D^2-s^2)/2,\qquad 0\le D\le s .
 \tag{7}
$$

The comparison is global, since $P_n\asymp V(n)$ has fixed constants and $V(\lfloor Nt\rfloor)/V(N)\to t^\beta$ for each $t>0$.

The crucial assertion is that the time-zero difference (5) passes to this singular limiting equation. A Taylor expansion using a third moment would be invalid here. Instead divide (4) by $P_{j+1}$ and sum differences at $s/N$ and $1/N$. For $0<t\le1$ this gives

$$
 \frac{D_N(t,s)/s^2-D_N(t,1)}{P^{(N)}(t)}
 =\frac{aN}{T(N)}[R_0(s/N)-R_0(1/N)]+\mathcal E_N(t,s).
$$

The contribution of $B$ to the error has absolute value bounded by

$$
 \frac{C_s}{T(N)}\sum_{j=1}^N P_j^{-1}=o(1),
$$

using product control and the same dominated convergence as for the record minima. For the nonlinear term we work **backwards** from generation $N$. Since $R_N(s/N)\le C_s N$, $Q_j\ge0$ and $B$ is bounded, (4) implies

$$
 \frac{R_j(s/N)}{P_j}\le C_s\left(\frac{N}{P_N}+\sum_{i=j+1}^N\frac1{P_i}\right),\qquad j<N .
$$

Let $y_j=(j+1)/N$, $v_j=P_j/V(N)$ and $b_j(s)=R_j(s/N)/(N v_j)$. Fix $0<\epsilon<\min(1/6,\beta/2)$. By the dyadic power bounds after (5), uniformly for $0\le j<N$ including the finitely many small indices,

$$
 c y_j^{\beta+\epsilon}\le v_j\le C y_j^{\beta-\epsilon},\qquad
 b_j(s)\le C_s y_j^{\min(0,1-\beta)-2\epsilon}.
$$

The last estimate follows by comparison of the sum with the integral of $y^{-\beta-\epsilon}$ from $y_j$ to one, absorbing any logarithm. Since $Q_j(s/N)\le C_s R_j(s/N)^2/N^2$, its scaled contribution is at most

$$
 \frac{C_s}N\sum_{j<n}v_j b_j(s)^2
 \le \frac{C_s}N\sum_{j<n} y_j^{\beta+2\min(0,1-\beta)-5\epsilon}
 \le C_s t^{1-5\epsilon}.
$$

The same holds for the argument $1/N$. The exponent before subtracting $5\epsilon$ is nonnegative on the full range $0<\beta\le2$. Taking the subsequence limit and then $t\downarrow0$ proves

$$
 \lim_{t\downarrow0}\frac{D(t,s)/s^2-D(t,1)}{P(t)}=K(s).
 \tag{8}
$$

## Identification, constants and convergence

Apply [the uniqueness lemma](canonical.md) to (7)–(8). In short, subtracting a common primitive of $-1/(2P)$ from $D/(s^2P)$ produces a regular canonical system at zero. Its boundary response fixes the Hamiltonian, and the differential relation for the primitive fixes the time coordinate. The scaling identity for $K$ forces $P(t)=C t^\beta$ and $H(t)=\beta/t$ almost everywhere.

For this $H$ and $s>0$ set $u(t)=t^\eta K_\eta(st/2)$. The modified Bessel equation gives $u''-(\beta/t)u'=s^2u/4$. Hence

$$
 D(t,s)=-2u'(t)/u(t)=s K_{\eta-1}(st/2)/K_\eta(st/2).
$$

This solution lies between zero and $s$ by the integral representation with $\cosh(\eta v)$, since $|\eta-1|<\eta$. It is unique by the comparison in the lemma. See [DLMF §§10.25–10.32](https://dlmf.nist.gov/10.25), especially [10.27.4](https://dlmf.nist.gov/10.27.E4), [10.29](https://dlmf.nist.gov/10.29), [10.31](https://dlmf.nist.gov/10.31) and [10.32.9](https://dlmf.nist.gov/10.32.E9).

To check $C$, for $\eta\ne1$ the two series for $x^\eta K_\eta(x)$ give, up to the constant factor $2^{\eta-1}\Gamma(\eta)$,

$$
 1+\frac{x^2}{4(1-\eta)}+O(x^4)
 +\frac{\Gamma(-\eta)}{2^{2\eta}\Gamma(\eta)}x^{2\eta}(1+O(x^2)).
$$

The series may be differentiated termwise. Taking the logarithmic derivative at $x=st/2$ yields

$$
 \lim_{t\downarrow0}\frac{D(t,s)/s^2-D(t,1)}{t^\beta}
 =\frac{\Gamma(1-\eta)}{4^\beta\Gamma(\eta)}(s^{\beta-1}-1).
$$

Indeed the term linear in $t$ in $D(t,s)/s^2$ cancels. For $\eta=1$, use $K_0(x)=-\log(x/2)-\gamma_{\rm E}+o(1)$ and $K_1(x)=1/x+O(x|\log x|)$ to get $-(\log s)/2$ for the limit. Equate these answers to $C K(s)$ in (6) using any $s\ne1$. The gamma duplication identity gives (1), including $C_1=1/a$ and $C_2=3/(2a)$ at the exceptional indices.

Every convergent subsequence has the same limits, so compactness gives convergence of the whole sequence. In addition $H_N\to\beta/t$ locally uniformly. On a slightly larger compact interval one has $H_N(v)-H_N(u)\le C(v-u+1/N)$ for $v\ge u$. A fixed positive discrepancy persists to the left and a negative one to the right on intervals of positive length, contradicting local $L^1$ convergence to a continuous limit. In particular $a n h_n\to\beta$ and the identity $h_{n+1}-h_n=a h_n^2/2-aq_n+O(h_n^3+q_n^2)$ gives $n q_n\to0$.

The measures $\nu_n$ have masses tending to $\beta$ and bounded first moments $g_n$. Hence they are tight. At $N=n$, their Laplace transforms are

$$
 a n(e^{-s/(an)} F_n(s/n)-p_n)=a n(h_n+q_n)+D_n(1,s)-s+o(1).
$$

This proves (2) by uniqueness of Laplace transforms. Finally the additional pointwise hypothesis gives $\sup_{k\ge1} k^2 P_k f_0(k)<\infty$ by (1). The [lattice lemma](lattice.md) applies and proves (3), including convergence in total variation to the positive geometric law after conditioning on survival.
