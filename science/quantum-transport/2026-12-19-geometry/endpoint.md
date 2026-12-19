# The endpoint and the normalization constant

Use the notation of the [Jacobi representation](disk.md). Write
$$
 F_n(z)=e_1^\top(I-zJ_0)^{-1}e_1,\qquad
 F_\infty(z)=\exp\left(\frac4{\pi^2}\sum_{k\ge1}\frac{h_kz^k}{k^2}\right).
$$
In fact the convergence holds uniformly on the closed unit disk. Moreover
$$
 F_n(1)\longrightarrow e^{7\zeta(3)/\pi^2},
 \qquad Q(0)\longrightarrow e^{-7\zeta(3)/\pi^2}=0.426323514323\ldots.
$$
The polynomials are normalized with $P$ monic, $Q(0)>0$ and $\sqrt3\sigma=1$.

## Controlling the endpoint

The finite determinant quotient gives
$$
 \log F_n(1)=\int_0^1 \frac{2x D_n(x)}{1-x^2}\,dx .
$$
By reciprocal interlacing, $D_n$ is supported up to endpoints on $(0,a_m)$ and the disjoint intervals $(1/b_j,a_j)$ for $1\le j<m$. The first interval remains away from one for all sufficiently large $n$ by the asymptotic for $a_m$.

Let $r_i=(1-a_j)/(1+a_j)$ and $r_o=(b_j-1)/(b_j+1)$. Each paired interval contributes
$$
 \log\frac{1-b_j^{-2}}{1-a_j^2}
 =\log\frac{r_o}{r_i}-2\log\frac{1+r_o}{1+r_i}
 \le\log(r_o/r_i)
$$
since $r_o>r_i$. For each fixed $j$ this tends to zero by the fixed-index limits for the two lists. For large $j$, put $u_j=s-\pi\sqrt j$ and $r_0=e^{-u_j}$. Whenever $r_0\le1/2$, the uniform large-index estimate (1) of the [real-axis analysis](roots.md) gives
$$
 0<\log(r_o/r_i)
 \le C\left(\frac{e^{-u_j}(1+u_j)}{\sqrt j}+j^{-3/2}\right).
$$
Indeed each of the two numerators in (1) equals $-\pi^2/6+O(r_0(1+|\log r_0|))$ by the dilogarithm derivative. Both denominators are $2\pi\sqrt j+O(r_0|\log r_0|)$.

For $0<\delta<1/4$, a paired interval meeting $(1-\delta,1)$ has $r_i<\delta$. Estimate (1) also gives $|\log(r_i/r_0)|=O(1/\sqrt j)$ uniformly without the restriction $r_0\le1/2$, so $r_0\le2\delta$ once $j$ is large enough. Restrict first to $j\ge J$ above that threshold. As $u_{j-1}-u_j=\pi/(\sqrt j+\sqrt{j-1})$, the sum of the first error terms is bounded by a constant times
$$
 \int_{\log(1/(2\delta))}^\infty e^{-u}(1+u)\,du
 =O(\delta(1+|\log\delta|)).
$$
Here each summand is compared with the integral on $[u_j,u_{j-1}]$, whose length is bounded and comparable to $1/\sqrt j$. The other errors sum to $O(J^{-1/2})$. Take $n\to\infty$ first, eliminating the finitely many indices below $J$, then $J\to\infty$ and $\delta\downarrow0$. This proves uniform tail control in the limit. The weak integral convergence of $D_n$ on compact intervals now extends to this weight. Consequently $\log F_n(1)\to\log F_\infty(1)$, by monotone convergence for the limiting power series.

The logarithms have nonnegative Taylor coefficients by interlacing. Coefficientwise convergence and convergence of the sums imply convergence in the sum of absolute coefficient differences, by separating an arbitrary finite initial segment from its tail. This implies uniform convergence of the logarithms, then of the functions, on the closed unit disk.

## Evaluation

Summing over positive odd integers $p,q$ and symmetrizing,
$$
 \sum_{k\ge1}\frac{h_k}{k^2}
 =4\sum_{p,q}\frac1{p(p+q)^2}
 =2\sum_{p,q}\frac1{pq(p+q)}
 =2\int_0^1\frac{\operatorname{artanh}^2x}{x}\,dx
 =4\int_0^\infty\frac{t^2}{\sinh(2t)}\,dt
 =\frac74\zeta(3).
$$
The first equality takes $p+q=2k$, the substitution is $x=\tanh t$, and all series may be integrated by positivity. Finally $Q(0) F_n(1)=Q(1)/P(1)\to1$ by the edge estimate $W(1)\to1/2$ and positivity at one.
