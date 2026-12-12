# How many spatial scales does heat transport need?

## A uniform estimate in the sparse regime

Use the periodic slab and gradient budget of the [main paper](../stochastic-wall-transport/paper/Heat-Transport.pdf). Fix $N\ge1$. Allow at most $N$ distinct positive horizontal Fourier magnitudes in the vertical components. Directions, multiplicities and profiles are free. Denote the supremum of mean flux by $S_N(B)$ and its reciprocal by $R_N(B)$. Logarithms are natural.

**Proposition.** For sufficiently large $B$, write $m=\min(N,\lfloor\log B\rfloor)$. With constants independent of $N,B$ and dimension,

$$
 R_N(B)\asymp (m/B)^{2m/(m+1)}.
$$

In particular one magnitude gives order $B$ for flux, two give $B^{4/3}$, and each fixed $N$ gives $B^{2N/(N+1)}$. A number of magnitudes proportional to $\log B$ suffices to get the unrestricted order. Any $N=o(\log B)$ loses an unbounded factor. This estimates order only. Achieving the sharp leading coefficient or matching the next term is a finer problem.

## Lower bound on resistance

By Section 2 of the main paper it suffices to consider **unnormalized** real clamped profiles with

$$
 q=\sum_i w_i^2,\qquad \sum_i E_{k_i}(w_i)\le B^2,\qquad
 E_k(w)=\int_0^1 (k^{-2}|w''|^2+2|w'|^2+k^2w^2).
$$

The reduced resistance $R=\int_0^1(1+q/2)^{-1}dz$ is a lower bound for the actual resistance and is attained by phase pairs for smooth lists. Ignore an empty list, for which $R=1$. On the lower half set $x=-\log z$, $v=q/z$, $d(x)=\min_i|x-\log k_i|$. Then

$$
 \int_{\log2}^\infty e^{2d(x)}v(x)\,dx
 \le\sum_i\int_0^{1/2}\left(\frac{w_i^2}{k_i^2 z^4}+k_i^2w_i^2\right)dz\le\frac{16}{9}B^2.
$$

Indeed, integration by parts and Cauchy give $\int w^2/z^4\le(4/9)\int(w')^2/z^2$ and $\int(w')^2/z^2\le4\int(w'')^2$ on this half. The upper endpoint terms have favorable signs. Smooth approximation and Fatou extend both estimates to clamped Sobolev data.

On $[\log2,\log(1/R)]$ retain the set $G$ where $q\ge1$. Its complement in the interval has length at most $3/2$ in $x$ since $z\ge R$ and the resistance density there exceeds $2/3$ in $z$. Thus $L=|G|\ge\log(1/R)-\log 2-3/2$, also when the interval is empty. On $G$, $\int_G v^{-1}dx=\int_{z(G)}q^{-1}dz\le3R/2$. Cauchy and $|\{d\le t\}|\le2Nt$ give

$$
 C B\sqrt R\ge\int_G e^{d(x)}dx
 \ge L+\int_0^{L/(2N)}e^t(L-2Nt)dt
 =2N(e^{L/(2N)}-1).
$$

For $N\le\lfloor\log B\rfloor$ and $L\ge N$, absorb the subtraction into an absolute factor. Then $B\sqrt R\gtrsim N R^{-1/(2N)}$, as required. For $L<N$ one has $R\gtrsim e^{-N}\ge1/B$. The target is at most $1/B$ for sufficiently large $B$, since this is equality for $N=1$ and $2N/(N+1)\ge4/3$, $N\le\log B$ otherwise. For larger $N$ simply use $C B\sqrt R\ge L$. If $R<1/B$ this gives $R\gtrsim(\log B/B)^2$ and otherwise the same conclusion holds immediately. This last expression is comparable to the target at $m=\lfloor\log B\rfloor$.

## Construction

Put $\lambda=(B/m)^{2/(m+1)}$, which is at least $(B/\log B)^{2/(\log B+1)}\to e^2$. In particular $\lambda\ge 2$ for all sufficiently large $B$ uniformly in $m$. At each wall with inward distance $s$, for $j=1,\dots,m$ set

$$
 a=\lambda^{-j},\quad b=\lambda^{1-j},\quad D=\sqrt{ab},\quad k=\operatorname{round}(1/D).
$$

Use a horizontal coordinate direction, so all these frequencies are available in every dimension. At both walls take the same list of frequencies. For each shell use one real profile

$$
 w(s)=A D F(s/D)\chi(s/a)\psi(s/b)\theta(s),\qquad A^2=c B^2/(m b).
$$

Take smooth nonnegative cutoffs bounded by one. Use $\chi=0$ below $1/2$ and $1$ above $1$, $\psi=1$ below $1$ and $0$ above $2$, and $\theta=1$ up to $1/2$ and $0$ from $3/4$. Take $F(t)$ smooth and comparable to $\min(t,1)$ for $t\ge0$, equal to $t$ up to $1/2$ and one from 2 onward. The opposite plate is thus clamped even for the outermost shell. On $a\le s\le\min(b,1/2)$, $w\gtrsim A\min(s,D)$.

The support has length at most $2b$, hence $\int w^2\lesssim A^2D^2 b$. The inner cutoff contributes at most $O(A^2a)$ to $\int |w'|^2$ and $O(A^2/a)$ to $\int |w''|^2$, since there the uncut amplitude is $O(Aa)$. The transition of $F$ gives bounds $O(A^2 D)$ and $O(A^2/D)$ including the linear part. The outer cutoff gives $O(A^2D^2/b)$ and $O(A^2D^2/b^3)$ including mixed terms, since there $s\asymp b\ge D$ and $F'$ vanishes unless $b\lesssim D$. Derivatives of $\theta$ meet the support only for $b\ge 1/4$, have unit scale and satisfy the same overall bounds. Thus the two derivative integrals are at most constant multiples of $A^2D$ and $A^2/a$ respectively. As $k\asymp1/D$, one gets $E_k(w)\lesssim A^2 b$. Choose $c>0$ fixed and small so all $2m$ profiles fit the budget.

Each shell costs at most $C A^{-2}(1/a+b/D^2)\lesssim m\lambda/B^2$ in resistance. The two wall tails cost at most $2\lambda^{-m}$. Since $m^2\lambda/B^2=\lambda^{-m}$, phase-pair realization gives the matching upper bound. Repeated radii do not increase the count.

Finally, writing $u=(\log B)/N$, the ratio of the lower estimate to unrestricted resistance for $N\le\log B$ is comparable to $u^{-2}\exp(2\log(B/N)/(N+1))$, which diverges when $u\to\infty$. No statement here identifies the exact finite-budget support.
