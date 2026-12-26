# From a weak limit to every lattice mass in the critical Derrida–Retaux model

**Proof proposal.** This argument adapts the meeting-time sum in [the earlier finite-third-moment draft](https://github.com/blakestone-x/math/blob/c11d98f5c6b60487b26b17c7f371c291cedf7a48/Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226/local.tex). The new estimate below uses the critical product as a spatial weight. It replaces the third-moment bound in that draft.

## Statement

For an integer $m\ge2$, let $X_{j+1}$ have the law of the positive part of the sum of $m$ independent copies of $X_j$ minus one. Write $a=m-1$, $f_j(x)=m^x\Pr(X_j=x)$ for integers $x\ge0$, $p_j=f_j(0)$, $q_j=1-p_j$, $g_j=\sum_x f_j(x)$ and $P_j=\prod_{i<j}g_i^a$. Assume nonconstant nonnegative integer initial data with $a\sum_x x f_0(x)=g_0<\infty$. Suppose for some $\beta>0$ that

$$
a n(g_n-1)\longrightarrow\beta,\qquad
\nu_n=a n\sum_{k\ge1} f_n(k)\delta_{k/n}\ \Longrightarrow\ \nu,\qquad
\sup_{k\ge1} k^2 P_k f_0(k)<\infty .
$$

Here convergence of finite measures on $[0,\infty)$ is weak. The last bound holds, for example, for $f_0(k)=O(L(k)k^{-2-\beta})$ and $P_k=O(k^\beta/L(k))$ with $L>0$.

Then $\nu$ has a continuous density $\rho$ on $[0,\infty)$ and

$$
\sup_{k\ge1}|a n^2 f_n(k)-\rho(k/n)|\longrightarrow0,\qquad
\rho(0)=\frac{\beta(\beta+2)}{2},\qquad
n^2 q_n\longrightarrow\frac{\beta(\beta+2)}{2a^2}.
$$

In particular the law given $X_n>0$ converges in total variation to $\Pr(Y=k)=a m^{-k}$ on positive integers. No regularity of the weak limit is assumed.

## A bound over a time interval

Criticality propagates by the generating function recursion, so $\sum_x x f_j(x)=g_j/a$. We have $p_0>0$ by nonconstancy and criticality, and $p_{j+1}\ge p_j^m$. Put $h_j=g_j-1$. Since $a q_j\le h_j$ and $g_{j+1}=(g_j^m+a p_j^m)/m$,

$$
\sum_{x>0}f_j(x)=O((j+1)^{-1}),\qquad
\sum_{j\ge l}q_j=O((l+1)^{-1}).
$$

For the second bound sum $(a/m) q_j\le h_j-h_{j+1}+C h_j^2$. Thus $A_j=\prod_{i<j}p_i^a\downarrow A>0$. For integer $K>j\ge0$ write $H_j(K)=a A f_j(K-j)/A_j$, and hold $H_j(K)$ fixed after $j=K-1$. The exact positive-site recursion gives, for $0\le j\le K-2$,

$$
H_{j+1}(K)-H_j(K)=
\sum_{r=2}^m c_{j,r}
\sum_{\substack{b_i>j\\ \sum_i b_i=K+(r-1)j}}\prod_{i=1}^r H_j(b_i),
\qquad
c_{j,r}=\frac{\binom mr p_j^{m-r}A_j^r}{m A_{j+1}(a A)^{r-1}}.
$$

Indeed the single positive input contributes exactly $H_j(K)$. All coefficients are bounded, $c_{j,2}\to1/2$, and $H_j(K)$ is nondecreasing in $j$.

For $1\le l\le n$, the total of $H_n(b)$ over $b>l$ is $O(1/l)$. Use the first mass bound at time $n$ for $b>n$, and $H_{b-1}(b)\le am q_{b-1}$ otherwise. In summing the recursion over $l\le j<n$, each ordered tuple for fixed $r$ occurs at most once since $j=(\sum b_i-K)/(r-1)$. Its product is bounded by the product of the terminal envelopes $H_n(b_i)$. Thus the whole $r$-term is $O(l^{-r})$, uniformly in $K,n$. In particular, for $l\le n<K$,

$$
f_n(K-n)\le f_l(K-l)+C l^{-2}. \tag{1}
$$

The factor $A_n/A_l$ of the initial term is at most one.

## Pointwise control all the way to small times

Fix $\gamma=\beta/2$. From $a\log g_i\sim\beta/i$ we have constants $C_1,C_2$ such that

$$
P_l/P_K\le C_1((l+1)/(K+1))^\gamma,\qquad
\log(P_K/P_b)\le C_2(K-b)/b
$$

for $0\le l\le K$ and $1\le b\le K$. We prove by induction in $n$ that there are constants $D,M$ such that for all $K>n$,

$$
 f_n(K-n)\le M\frac{P_n}{K^2P_K}\exp(Dn/K). \tag{2}
$$

At time zero this is the initial pointwise hypothesis.

**Outer region.** Write $j=n-1$ and take $K\ge Bn$, with $B$ chosen below. The positive-site recursion for $f_n(K-n)$ is $1/m$ times the sum of products of the $m$ incoming weights $f_j(x_i)$ over nonnegative indices of sum $K-j$. Choose one largest input and bound by the sum over its $m$ possible positions, allowing ties. By symmetry this cancels the factor $1/m$. If the other $a$ inputs sum to $y$, the largest has shifted index $b=K-y\ge K/m$. Relative to the factor $MP_j\exp(Dj/K)/(K^2P_K)$, induction bounds its weight by

$$
(K/b)^2(P_K/P_b)\exp\{Dj(1/b-1/K)\}
\le \exp\big(m(2+C_2+D/B)y/K\big).
$$

Choose $D=\exp(m(3+C_2))-1$ and $B\ge\max(2,D)$. By convexity on $0\le y/K\le1$ the right side is at most $1+D y/K$. Now sum this linear majorant against the other $a$ weights over all their nonnegative indices. The total weight is $g_j^a$ and the mean of $y$ under normalization is exactly $a(g_j/a)/g_j=1$. Thus the extra factor is at most $g_j^a(1+D/K)\le g_j^a e^{D/K}$, as required for (2).

**Inner region.** For $n<K<Bn$, choose a fixed $R>2B$ so large that $C_1(2B/R)^\gamma\le1/2$. For $K\ge2R$ let $l=\lfloor K/R\rfloor<n$. In (1), induction bounds the first term by at most half the right side of (2) since $P_l/P_n\le C_1(2B/R)^\gamma$. The error is at most $4CR^2/K^2$. Since $P_K/P_n\le e^{C_2 B}$, a fixed sufficiently large $M$ absorbs the error. Increase $M$ once to include $K<2R$. This proves (2) and hence

$$
H_j(K)\le C K^{-2}((j+1)/(K+1))^\gamma,\qquad 0\le j<K . \tag{3}
$$

## Identification of the local limit

By (3), $q_n=O(n^{-2})$ after summing against $m^{-k}$. Thus $\nu$ has mass $\beta$ since $\nu_n$ has mass $a n(h_n+q_n)$. Bound (3) implies $\nu$ has a density $r(x)\le C(1+x)^{-2-\gamma}$ by comparison of integrals of nonnegative continuous test functions with Riemann sums. For $t>0$ set $V_t(u)=t^{-2} r(u/t-1)$ for $u>t$, zero elsewhere. If $l=\lfloor nt\rfloor$, then

$$
n\sum_{b>l}H_l(b)\delta_{b/n}\ \Longrightarrow\ V_t(u)\,du.
$$

This follows by translating and dilating the weak limit and using $A_l\to A$. On every compact positive time interval the functions $V_t$ are bounded in $L^\infty$ and vary continuously in $L^1$, by continuity of dilations in $L^1$.

Take any sequence $K>n$ with $K/n\to z\in[1,\infty)$. Fix $0<\epsilon<1$. By (3) the initial term $n^2 H_{\lfloor n\epsilon\rfloor}(K)$ has limsup at most $C\epsilon^\gamma$. The terms of arity $r\ge3$ after that time contribute $o(1)$ after multiplication by $n^2$, by the tuple bound. We claim the scaled quadratic increments over this interval tend to

$$
\frac12\int_\epsilon^1(V_t*V_t)(z+t)\,dt. \tag{4}
$$

Partition $[\epsilon,1]$ into intervals $[s,s']$ and write $l=\lfloor ns\rfloor$, $l'=\lfloor ns'\rfloor$. In a block $l\le j<l'$, first keep only pairs $b_1,b_2>l'$. Their meeting condition is $l\le b_1+b_2-K<l'$. The products are bracketed by those at $l$ and $l'$ by monotonicity. The omitted pairs have a coordinate in $(l,l']$, hence at most $2(l'-l)^2$ choices including the meeting time. Their scaled contribution is $O_\epsilon((l'-l)^2/n^2)$ by (3). Also $c_{j,2}\to1/2$ uniformly over the times considered.

For the retained sums, product weak convergence applies because the limiting measures have densities and the moving boundaries converge to straight lines. The limiting brackets before the coefficient are the integrals of $V_s(u)V_s(v)$ and $V_{s'}(u)V_{s'}(v)$ on $u,v>s'$ and $s\le u+v-z<s'$. In coordinates $t=u+v-z,u$, replacing either endpoint $V_d$ by $V_t$ in both factors costs at most $2\sup_{\epsilon\le w\le1}\|V_w\|_\infty\|V_d-V_t\|_1$ per unit time. This tends to zero uniformly as the mesh shrinks. Restoring the omitted strips $t<u\le s'$ or $t<v\le s'$ costs $O_\epsilon((s'-s)^2)$ per block. This proves (4).

Finally $\|V_t\|_1=\beta/t$ and $V_t(u)\le C t^\gamma u^{-2-\gamma}$ for $u>t$. One argument of the convolution in (4) must be at least $z/2$. Its integrand is therefore bounded by $C z^{-2-\gamma}t^{\gamma-1}$. Thus

$$
 n^2 H_n(K)\longrightarrow F(z)=\frac12\int_0^1(V_t*V_t)(z+t)\,dt .
$$

Each convolution is continuous by translation continuity in $L^1$ and boundedness of the other factor. Dominated convergence gives continuity of $F$ on $[1,\infty)$. At $K/n\to\infty$ both sides vanish by (3) and the integral bound. The sequential criterion now gives uniform convergence of $a n^2 f_n(k)$ to $F(1+k/n)$ for all $k\ge1$. By Riemann sums $\rho(x)=F(1+x)$ is a continuous version of $r$.

Summing against $m^{-k}$ yields $n^2 q_n\to\rho(0)/a^2$. The exact recursion gives $h_{j+1}-h_j=a h_j^2/2-aq_j+O(h_j^3+q_j^2)$. Sum from $n$ to infinity and multiply by $n$ to obtain $-\beta/a=\beta^2/(2a)-\rho(0)/a$. This gives the announced constant and the conditional law by geometric domination.
