# An entropy bound on loss at fixed peak delay

**19 December 2026 · Proposed computer-assisted bound.** For the [normalized two-pair switch](../2026-12-19-delay/delay.md) let $\mathcal R(D)$ denote the supremal fraction of ideal output over rational lossless switches of unrestricted finite order with peak proper delay at most $D$. We obtain
$$
 \boxed{\displaystyle\liminf_{D\to\infty} D^2(1-\mathcal R(D))>1.226.}
$$
The [column speed bound](../2026-12-19-delay/free.md) alone gives $3(\pi^2/4-2)/2\approx0.7011$. Analyticity also charges for making the transmission too small far from a transition. The argument below expresses that additional cost as an integral of binary relative entropy. It does not identify the optimal constant.

## 1. What analyticity costs

Work in an energy coordinate with peak delay at most one. Let $T$ be a rational two-by-two transmission block, contractive above the real axis and unitary on it, with through probability $W=|T_{11}|^2$. The two input columns have respective output distributions $(W,1-W)$ and $(1-W,W)$. Assume $W$ nonconstant. The full switch repeats the delays of $T$ since the other block is its transpose. Write $Q=-iT^\dagger T'$ on the real axis, so $0\preceq Q\preceq I$.

For $p,q\in[0,1]$ use the binary relative entropy in natural units
$$
 K(p,q)=p\log(p/q)+(1-p)\log((1-p)/(1-q))
$$
with the lower semicontinuous convention at the endpoints. Put $\alpha=\arccos(2W-1)$. For almost every real $u$,
$$
 \int_{\mathbb R}\frac{K(W(u),W(t))}{(t-u)^2}\,dt
 \le 2\pi-\pi|\alpha'(u)|. \tag{1}
$$

To prove (1), take a column $j$ with entries $s_i$ and probabilities $p_i=|s_i|^2$. Choose a point $u$ with both probabilities positive. For $y>0$, each $\log|s_i(u+iy)|^2$ is at most the Poisson average of $\log p_i(t)$ on the real line. This is the half-plane Poisson–Jensen inequality. Equivalently, remove the upper Blaschke factors, whose log moduli are nonpositive, and apply the Poisson formula to the remaining logarithms of linear factors with zeros on or below the line. Logarithmic singularities and logarithmic growth at infinity are integrable with the Poisson weight.

Subtract $\log p_i(u)$, multiply by $p_i(u)$, sum both entries and divide by $y$. As $y\downarrow0$ the left side tends to $-2Q_{jj}(u)$ by analytic differentiation. The right side is
$$
 -\frac1\pi\int_{\mathbb R}\frac{K(W(u),W(t))}{(t-u)^2+y^2}\,dt
$$
for either column. Monotone convergence after changing sign bounds the integral in (1) by $2\pi Q_{jj}$. Averaging the two bounds gives $\pi\operatorname{tr}Q$.

Since $T'=iTQ$, the first squared amplitude satisfies $|W'|\le 2\sqrt{W(1-W)}|Q_{21}|$. The eigenvalue spread of $Q$ is at least $2|Q_{21}|\ge|\alpha'|$ and its larger eigenvalue is at most one. This proves (1). It also proves $|W'|\le\sqrt{W(1-W)}$. Integrating between isolated extrema and using continuity gives a globally one-Lipschitz angle.

## 2. Reduction to a symmetric edge on the line

Return to the original normalized coordinate $x$ and the delay ceiling $D$. The mean under $W_D/\int W_D$ is zero and its variance is $1/3$. Thus $R=\int W_D/2$ and exactly
$$
 1-R=\frac34\int_{\mathbb R}(x^2-1)(W_D(x)-\mathbf1_{|x|<1})\,dx .
$$
For an arbitrary sequence with $D\to\infty$ take the edge coordinates
$$
 W_D^+(t)=W_D(1+t/D),\qquad W_D^-(t)=W_D(-1-t/D).
$$
The negative edge uses the reflected analytic block $\overline{T_D(-1-\bar z/D)}$. Both blocks have peak delay at most one. Extract locally uniformly convergent subsequences by the Lipschitz bound, starting on a subsequence realizing the lower limit of the scaled loss. Splitting the nonnegative integral at zero and applying Fatou in the two coordinates gives
$$
 \liminf D^2(1-R)\ge\tfrac32\big[J(W^+)+J(W^-)\big],\quad
 J(W)=\int_0^\infty t[W(t)+1-W(-t)]\,dt ,
$$
where $W^\pm$ are the limiting profiles. It suffices to bound each finite $J$ from below.

Fix one edge, suppress its sign and put $P_D(t)=(W_D^\pm(t)+1-W_D^\pm(-t))/2$. Denote the limit by $P$. This symmetrization preserves $J$ and gives $P(-t)=1-P(t)$. Let
$$
 d(t)=1-2P(t),\qquad \omega(t)=\arcsin d(t).
$$
By concavity of $\sqrt{p(1-p)}$, the speed bound holds also for $P_D$. Hence $\omega$ is odd, one-Lipschitz and valued in $[-\pi/2,\pi/2]$.

For every $b>0$ the following integrated consequence of (1) holds:
$$
 \int_0^b\int_{\mathbb R}\frac{K(P(u),P(t))}{(t-u)^2}\,dt\,du
 +\pi d(b)\le 2\pi b . \tag{2}
$$
Indeed apply (1) before taking the limit, first at $u$ and then at $-u$ with reversed integration variable and complemented probabilities. For the selected edge profile $V$ these right sides are bounded by $2\pi(1+V'(u))$ and $2\pi(1+V'(-u))$, respectively, since $|\alpha'|\ge2|V'|$. Average using joint convexity of relative entropy, which follows from the log-sum inequality. The resulting right side is $2\pi(1+P_D'(u))$. Integrate from $0$ to $b$ and apply Fatou's lemma to the left side. This step uses $P_D(0)=1/2$ and avoids differentiating the limit.

## 3. Separating the band and its two tails

Take $b=0.55$, $A=1.45$ and $g(t)=\arctan(b/t)/t$ for $t>0$. Write
$$
 J_T=2\int_A^\infty tP(t)\,dt,\qquad
 J=J_T+\int_0^A t(1-d(t))\,dt.
$$
Set
$$
 H=\frac{b-2b^3/15}{A},\quad B=\log 2\log\frac{A+b}{A-b},\qquad
 V(d)=\sum_{j=1}^6\frac{d^{2j}}{2j-1}.
$$
We claim the double integral in (2) is at least
$$
 \int_0^A g(t)V(d(t))\,dt+H\log(2A^2e^3/J_T)-B . \tag{3}
$$

### Interior pairs

For $u,t>0$, $t\ne u$, pair the contributions from $t$ and $-t$. Put $l=(t-u)^{-2}$, $r=(t+u)^{-2}$, $k=(l-r)/(l+r)$ and $y=\operatorname{arctanh} d(t)$. At a given $t$ minimize the pair over $P(u)$. The minimum is
$$
 (l+r)\left[\log\cosh y-\log\cosh(ky)\right].
$$
For example, writing $p=P(u)$, the pair is $lK(p,P(t))+rK(p,1-P(t))$. Its minimum is at $1-2p=\tanh(ky)$ by differentiation. The difference of log coshes is the integral of $y\tanh(vy)$ from $k$ to 1. By concavity of $\tanh$ on the positive half-line and oddness, this is at least $(1-k^2)y\tanh y/2$. As $(l+r)(1-k^2)/2=1/(t^2+u^2)$, the pair is at least
$$
 \frac{d(t)\operatorname{arctanh} d(t)}{t^2+u^2}\ge\frac{V(d(t))}{t^2+u^2}.
$$
The values at $|d|=1$ follow by limits or the infinite entropy of the pair. Integrating in $u$ gives the first term of (3).

### Tail pairs

For $t>A$ and $0<u<b$, put $p=P(u)$. Dropping a nonnegative cross-entropy term and bounding binary entropy by $\log2$ gives the pair lower bound
$$
 [lp+r(1-p)]\log(1/P(t))-(l+r)\log2 .
$$
With $z=u/t$ the coefficient of the logarithm satisfies
$$
 t^2[lp+r(1-p)]=\frac{1+z^2-2z d(u)}{(1-z^2)^2}\ge1-\frac25u^2.
$$
Indeed $d(u)\le u$. After clearing the denominator the difference is at least $(2/5)u^2+(5/2)z^2-2uz\ge0$ because $3-(4/5)b^2-(b/A)^2>5/2$. Under the probability density $A/t^2$ on $t>A$, Jensen's inequality applied to $t^3P(t)/A$ and $\mathbb E\log(t/A)=1$ yield
$$
 \int_A^\infty\frac{\log(1/P(t))}{t^2}\,dt
 \ge \frac1A\log(2A^2 e^3/J_T).
$$
A zero tail would contradict (2), so $J_T>0$. Integrating the coefficient and the term $-(l+r)\log2$ over the two variables gives the remaining terms in (3).

## 4. A finite scalar certificate

Let $\lambda=0.1568$, $L=\lambda H$ and $z=d(b)\in[-b,b]$. Add $\lambda$ times the nonpositive left-minus-right difference in (2) to $J$, then use (3). Minimizing $J_T+L\log(2A^2 e^3/J_T)$ at $J_T=L$ yields
$$
 J\ge L[1+\log(2A^2e^3/L)]+\lambda[\pi(z-2b)-B]
 +\int_0^A [t(1-d(t))+\lambda g(t)V(d(t))]dt. \tag{4}
$$

We bound the remaining integral from below using elementary functions. On $0<t<a=0.35$, replace $V(d)$ by $d^2$ and minimize over all real $d$. On $a\le t\le b$, use $d(t)\le t$ and $2\lambda g(a)<1$ in that quadratic. The two bounds on the integrand are respectively
$$
 t-\frac{t^2}{4\lambda g(t)},\qquad
 t-t^2+\lambda g(t)t^2 .
$$

For $b\le t\le A$ the angle bound gives
$$
 d(t)\le\sin(\arcsin z+t-b)=z\cos(t-b)+\sqrt{1-z^2}\sin(t-b).
$$
This uses $\arcsin z+t-b\le t\le A<\pi/2$. The right side is concave in $z$. Take its tangent at $c=12/37$ with $s=\sqrt{1-c^2}=35/37$. Set
$$
 f(t)=c\cos(t-b)+s\sin(t-b),\qquad
 M(t)=\cos(t-b)-(c/s)\sin(t-b).
$$
Thus $d(t)\le f(t)+M(t)(z-c)$. The integrand in (4) is convex in $d$. Its tangent at $f(t)$ has slope $-t+\lambda g(t)V'(f(t))\le0$ as verified below. Consequently the final integrand is bounded below by
$$
 t(1-f(t))+\lambda g(t)V(f(t))
 -(z-c)M(t)[t-\lambda g(t)V'(f(t))].
$$
All dependence on $z$ in the resulting lower bound is affine. Checking the two values $z=-b,b$ therefore suffices.

Run **python3 edge_check.py** with assertions enabled. The [standard-library verifier](edge_check.py) gives $3J>1.226$ at both endpoints using exact fractions. [Recorded output](edge_check.txt) includes rounded diagnostics. The resulting rational lower bounds are uniform over both edges and all sequences. Applying them to switches within $o(D^{-2})$ of the supremum proves the claim.

### Rounding and integration details

The verifier uses 4,000 equal cells on each of $[0,a]$, $[a,b]$ and $[b,A]$. It integrates the polynomial terms on the first two intervals exactly, then bounds the remaining terms by monotonicity. On the third interval, $M$ decreases and is positive at $A$, so $f'=sM>0$. On every cell $[l,r]$ the factor $t-\lambda g(t)V'(f(t))$ lies between $l-\lambda g(l)V'(f(r))$ and $r-\lambda g(r)V'(f(l))$ since $g$ decreases and $V'$ increases. The lower endpoint is checked positive before multiplying bounds. The script rounds a lower bound down and an upper bound up at scale $10^{12}$ where indicated.

Machin's formula encloses $\pi$. The evaluation of $\arctan(b/t)$ uses $\pi/2-\arctan(t/b)$ below $a$, and $\pi/4+\arctan((b-t)/(b+t))$ elsewhere. The alternating arctangent series is bounded by consecutive truncations, as are sine and cosine on $[0,A-b]$. Positive logarithmic series for $2\operatorname{arctanh}$ with geometric tail bound enclose $B$. The last logarithm uses $\log(2A^2/L)>4.299$ checked by the exponential series through degree 30 with remainder bounded by twice the next term.
