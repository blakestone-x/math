---
title: "Matching the pole and delay tradeoff even for slowly growing overhead"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Write $D_*(\varepsilon,p)$ for the infimum of the normalized peak proper delay of rational switches attaining $R\ge1-\varepsilon$ with determinant pole count at most $d_0+p$, where $d_0=d_{\min}(\varepsilon)$ is the exact minimum count without a delay ceiling. Use $L=\log(1/\varepsilon)$ and allow any integer overhead $p\ge0$.

**Proposed theorem.** Uniformly as $\varepsilon\downarrow0$,
$$
 \boxed{\displaystyle
 D_*(\varepsilon,p)\asymp
 \frac{1}{\sqrt\varepsilon}\max\left\{1,\sqrt{\frac{L}{p+1}}\right\}.} \tag{1}
$$
More precisely for every $p\to\infty$, the quantity
$$
 U=\varepsilon D_*(\varepsilon,p)^2
       \big(1-e^{-\pi^2 p/(2L)}\big)
$$
satisfies
$$
 1.226\le\liminf U\le\limsup U\le 24 A^2 I<2.24267. \tag{2}
$$
Here $A,I$ are the two positive constants from the [faster edge grid](grid.md) built on the [reflected grid construction](mirror.md). We have not proven the sharp prefactor. If $p\to\infty$ arbitrarily slowly with $p=o(L)$, (2) still applies. In this regime the excess loss available after paying the minimum loss at the specified order is only of relative size $p/L$.

The lower estimates are the [necessary overhead theorem](overhead.md), including its entropy extension. They apply to a budget by replacing the true overhead by its upper bound in the proof. For bounded $p$ the upper rate follows by taking the [optimal profile at count $d_0$](../2026-12-19-delay/delay.md). To prove the upper estimate in (2) requires an error bound for the reflected construction uniform as its density parameter varies. We retain its notation for the construction, using $p$ only for overhead.

## 1. Required two-scale estimate

Let $M,b\to\infty$ with $e^b=O(M)$. Use the reflected density
$$
 \rho(v)=\frac{2v+\min(v,b)}{\pi^2}
 \quad(0\le v\le M),\qquad \rho(2M-v)=\rho(v),
$$
extended by zero. Let $H$ be its cumulative integral, with $H(M)=m$ an integer. Put $V=b$. Use the twelve fixed initial positions in the faster edge grid and the positive quantiles $H^{-1}(i)$ for $13\le i\le m$. Take the same polynomials and switch as in that proof, with $d=4(m+1)$ poles and $X=\pi\sqrt d$. We claim
$$
 \begin{aligned}
 X&=2M+b+O((1+b^2)/M),\\
 e^{2M}(1-R)&=48M e^{-b}+24I+o(1),\\
 e^{-M}D&=A+o(1).
 \end{aligned} \tag{3}
$$
The first line follows from $\pi^2 m=M^2+Mb-b^2/2$. For the last line the proof of the reflected construction goes through unchanged. Indeed the individual positive positions $v_i$ for $i\ge13$ eventually agree with the corresponding quantiles of $3v/\pi^2$ on the positive ray, and are always at least as large. The first twelve agree by construction. These are the only density comparisons used for convergence of the phase roots and domination of the delay sum. The mass and second moment converge as shown below, so the final standardization factor tends to one.

The middle line needs **additive** $o(1)$ error even when $M e^{-b}$ diverges. The main point will be to bound the integrated error in the affine part of the grid independently of its length.

## 2. Local estimate for the reflected quantiles

Put $f(t)=\log\coth(t/2)$ for $t>0$. As in the reflected construction let
$$
 S_M(u)=\sum_{j=1}^{2m-1}f(|u-v_j|)+f(|u-M|),
 \qquad v_{2m-j}=2M-v_j\quad(1\le j<m).
$$
The envelope $S_M(u)\ge\pi^2\rho(u)/2-O(1)$ on $[0,M]$ is uniform in the present parameters, by the same Lipschitz argument there and the bounded contribution of the twelve edits for $u\ge12$. On the remaining bounded interval use nonnegativity.

For $V+1\le u\le M-1$ write $P=\rho(u)$ and $\gamma=2/\pi^2$. Off quantile hits we claim
$$
 S_M(u)=\frac{\pi^2 P}{2}-\log(2|\sin\pi H(u)|)
      +O(P^{-2}+e^{V-u}+e^{u-M}). \tag{4}
$$
The constants are absolute. In this region $P\asymp u$ and $P$ tends uniformly to infinity.

First use the regular grid $r_j=(j-H(u))/P$, $j\in\mathbb Z$. Its sum of $f(|r_j|)$ has the first two terms in (4) with error $O(P^{-2})$. Indeed the proof of the regular-grid formula in the reflected construction improves by one power using the second derivative in the Fourier estimate. For the even kernel, with transform using $e^{-i\xi t}$,
$$
 \widehat f(\xi)=4\sum_{k\ge0}\frac1{(2k+1)^2+\xi^2}
 =\frac{\pi}{|\xi|}+O(|\xi|^{-3})\quad(\xi\ne0).
$$
For the error, compare each midpoint with the mean over $[2k,2k+2]$. Their difference is bounded by a constant times the integral of the absolute second derivative over that cell by Taylor's formula. The full integral of this derivative is $O(|\xi|^{-3})$ by scaling. Thus the nonzero Fourier coefficients of the periodized sum differ from $1/(2|j|)$ by $O(P^{-2}|j|^{-3})$, proving the stated uniform remainder away from the logarithmic hits.

Next compare to an auxiliary density on the line given by
$$
 \rho_a(v)=\max\{0,P+\gamma(v-u)\},
 \qquad H_a(v)=H(u)+\int_u^v\rho_a(s)\,ds .
$$
Take one quantile for every integer strictly above $H_a(-\infty)$. In the displacement $q=v-u$ its quantile equations are
$$
 r_j=q+\gamma q^2/(2P),\qquad q>-P/\gamma .
$$
The true and auxiliary grids agree on $(V,M)$ including all hits there, since $V\to\infty$ places the initial edits to its left and the reflected edits beyond $M$. On the outer rays their counting functions measured outward from $V$ or $M$ differ at distance $t$ by $O(1+t^2)$, since the densities agree at each endpoint and are globally 1-Lipschitz. Integer rounding, the finitely many edits, treatment of endpoints and the duplicate center contribute only $O(1)$. Partial summation with $|f'(t)|=1/\sinh t$ bounds the difference of their sums by $O(e^{V-u}+e^{u-M})$ in the indicated region.

It remains to compare the auxiliary and regular grids. The inverse relation near zero is
$$
 q(r)=\frac{2r}{1+\sqrt{1+2\gamma r/P}} .
$$
Choose a smooth cutoff $\chi$ equal to one for $|s|\le1/4$ and zero for $|s|\ge1/2$, and define by smooth continuation at zero
$$
 G(r)=\chi(r/P)\big[f(|q(r)|)-f(|r|)\big]
$$
on its support, zero elsewhere. The difference of the two grid sums is $\sum_j G(r_j)$ up to an exponentially small error $O(e^{-cP})$ for some $c>0$. Indeed outside $|r|\le P/4$ the displacements of both grids have size at least a fixed positive multiple of $P$, and the number in a unit interval of displacement $t$ is $O(1+P+|t|)$. Also
$$
 P\int_{\mathbb R}G(r)\,dr=O(e^{-c'P}).
$$
For the first integral change variable to $q$, with $dr=(1+\gamma q/P)dq$. Up to exponential tails we may integrate on the whole line without the cutoff. The linear term integrates to zero by oddness, and the remaining integral cancels the regular one.

Finally $\|G''\|_{L^1}=O(1/P)$. For $|r|\le1$, write $f(|r|)=-\log|r|+g(r)$ with $g$ smooth and even. The logarithmic difference is $-\log(q(r)/r)$ with a smooth positive ratio depending on $r/P$. The smooth term difference is $O(1/P)$ through two derivatives. Elsewhere on the support, $|q(r)|\asymp|r|$,
$$
 |q(r)-r|\lesssim r^2/P,\qquad
 |q'(r)-1|\lesssim|r|/P,\qquad |q''(r)|\lesssim1/P .
$$
Using exponential decay of $f$ and its first three derivatives away from zero gives $|G''(r)|\lesssim(1+r^2)e^{-c''|r|}/P$ there. The trapezoidal error on a shifted grid of mesh $1/P$ satisfies
$$
 \left|\sum_j G(r_j)-P\int G\right|\lesssim
 P^{-1}\|G''\|_{L^1}=O(P^{-2})
$$
by linear interpolation on each cell. This proves (4). Exponentiation with multiplier $-2$ extends the resulting bounds to hits with value zero.

## 3. Integrating the power defect

For $x>1$, use $w=(x-1)/(x+1)=e^{u-M}$. The probability and its reciprocal symmetry are
$$
 W(x)=\frac{x^{-4}e^{-2S_M(u)}}{1+x^{-4}e^{-2S_M(u)}},
 \qquad W(1/x)=1-W(x).
$$
By evenness, inversion, and the uniform envelope, the errors of the mass and second moment relative to the ideal box are $O(e^{-2M}(1+M e^{-b}))$. Indeed the common scaled majorant for the errors in the $u$ variable is a constant times $e^{2u}$ on the negative ray and $\max\{e^{-u},e^{-b}\}$ for $0\le u\le M$, as in the reflected proof. Squared errors are $o(e^{-2M})$. The same moment expansion therefore gives
$$
 e^{2M}(1-R)=12\int_{-\infty}^M
 \frac{1+x^{-4}}{(1+w)^4}
 \frac{e^{2u-2S_M(u)}}{1+x^{-4}e^{-2S_M(u)}}\,du+o(1).
$$

The portion $u\le V$ tends to $24I$ by dominated convergence, using the integrable majorant $O(e^{-u})$ up to $V$ on the positive side. For each fixed $u$ the same quantile limit as in the reflected construction applies. The strips $[V,V+1]$ and $[M-1,M]$ cost $O(e^{-b})$.

On $[V+1,M-1]$ formula (4) gives
$$
 e^{2u-2S_M(u)}
 =4e^{-b}\sin^2(\pi H(u))
 \left[1+O(P^{-2}+e^{V-u}+e^{u-M})\right].
$$
The bracket error has uniformly bounded integral. Replacing the remaining prefactors in the integrand by their limits adds only $O(e^{-b})$ after integration, since their pointwise errors are $O(e^{u-M}+e^{-2u})$. The integral of $\sin^2(\pi H)$ on this interval is $(M-V-2)/2+O(1)$ by integration by parts using the positive increasing $H'=P$. Consequently the main contribution is $48M e^{-b}+O((1+V)e^{-b})=48M e^{-b}+o(1)$. This proves (3).

## 4. Meeting the pole budget

Suppose first $p\to\infty$ and $p=O(L)$. Take $d$ the largest multiple of four at most $d_0+p$. Write
$$
 X_0=\pi\sqrt{d_0},\qquad X=\pi\sqrt d,\qquad
 z=X-X_0\sim\frac{\pi^2p}{2L}.
$$
Fix $0<\eta<1$ and define $b$ by
$$
 e^b=(1-\eta)\frac{X(e^z-1)}{I}.
$$
This tends to infinity and is $O(L)$. Solve $M^2+Mb-b^2/2=\pi^2(d/4-1)$ for $M>0$. Then $M\sim L/2$, $V<M$ eventually, and (3) applies.

The exact minimum count gives $\varepsilon=24(1+X_0)e^{-X_0}(1+O(1/L))$. Therefore
$$
 \varepsilon e^{2M}
   =24 X e^{z-b}+o(1),\qquad
 48 M e^{-b}=24 X e^{-b}+o(1).
$$
The first error is additive $o(1)$ because $z$ is bounded and the error in $2M=X-b+O((1+b^2)/M)$ costs only $O((1+b^2)e^{-b})$ after multiplication by $X e^{-b}$. The $O(1/L)$ relative uncertainty at the exact minimum count also costs $o(1)$. Thus
$$
 e^{2M}[\varepsilon-(1-R)]
   =\frac{24I}{1-\eta}-24I+o(1)>0
$$
eventually. This meets the tolerance without rounding a continuously optimized order upward. Moreover
$$
 \varepsilon D^2(1-e^{-\pi^2p/(2L)})
    \longrightarrow\frac{24 A^2 I}{1-\eta},
$$
since $(1-e^{-\pi^2p/(2L)})/(1-e^{-z})\to1$. Taking the infimum and then sending $\eta\downarrow0$ proves the required upper bound.

For arbitrary $p\to\infty$, use the same proof at the smaller budget $\min\{p,\lfloor K L\rfloor\}$ with $K$ fixed. The ratio of the original and truncated exponential factors is at most $(1-e^{-\pi^2 K/2})^{-1}+o(1)$. Let $K\to\infty$. This proves (2) for all diverging overheads. Together with the bounded-overhead estimates it proves the uniform statement (1), since any sequence violating uniform comparability has a subsequence with bounded or diverging overhead.

## 5. A finite-order precaution and numerical replay

For this finite-order variant take $m\ge13$ and $0\le b<M$, leaving the central quantile fixed. When the cutoff is still below nine, imposing the first twelve positions as absolute locations can leave a large gap before the thirteenth. A simple extension of the asymptotic construction avoids that gap. Write $w_i=\pi\sqrt{2i/3}$ and let $V_i$ denote the limiting positions from the faster grid, so $V_i=w_i$ from index thirteen onward. For all $i$ set
$$
 v_i=V_i+H^{-1}(i)-w_i .
$$
This uses the same displacements from the natural quantiles for every cutoff. It is exactly the preceding construction as soon as $b\ge w_{12}$. It preserves strict ordering, since the added correction is zero for $w_i\le b$ and is
$$
 \sqrt{3w_i^2/2+3b^2/4}-b/2-w_i
$$
otherwise, nondecreasing in $w_i$ by differentiation.

The optional [NumPy replay](uniform_check.py) uses these displacement edits at all cutoffs. It integrates $e^{2M}$ times three quarters of the raw weighted defect between successive quantiles in the $u$ variable. The result differs from $e^{2M}(1-R)$ by $o(1)$ as in Section 3. The [diagnostics](uniform_check.txt) compare the residual after subtracting $48M e^{-b}$ and dividing by 24 with its limit $I$. Convergence can be slow. The two quadrature orders and the numerical truncations supply no certified error estimate. All finite values in this replay are illustrative.
