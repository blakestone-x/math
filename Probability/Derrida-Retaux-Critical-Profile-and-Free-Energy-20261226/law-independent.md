# Independent audit of the proposed spectral law

This derivation was produced from the statement alone. Let $D=V_r(0)/(4r)=(r+2)/8$, $e_j=d_r\Lambda_{r,j}$ with multiplicities and $H(w)=\sum_j e^{-w e_j}$. Assume the entrance, uniqueness, wave operator criterion, scaling, and a nonnegative variable $W$ with $\mathbb E e^{zW}=V^z(1,0)/V_r(0)$ near zero. I recover the proposed law, including the absence of an atom at zero. The regularization at $r\le1$ requires care. The argument works with positive forward differences of arbitrary order $q>1/r$ and uses no unregularized trace of an inverse at the limiting scale.

## A scalar change of the restart

At $u>0$ start the continuum evolution from $(1+z u^r)v_u$, $0\le z\le z_0$ bounded. Call this solution $Y$. On $[u,\tau]$ for $\tau$ small independently of $u$ it differs from $v_t$ by a nonnegative $E$. Write $F=\int E$, $M=\int xE$ and $B=\int x^{1+\delta} E$, where $0<\delta<\min(1,r)$ is sufficiently small. The mild equation and first-moment balance give

$$
 F(t)\le M(s)/(t-s)+\int_s^t F(h)(r/h+F(h)/2)\,dh,\quad
 M(t)=zt^r\exp\int_u^t F(h)\,dh .
$$

The first term in the first inequality can also be replaced by $F(s)$. The first moment of $v$ is one, canceling the transport loss $-F$. Bootstrap $F(t)\le C t^{r-1}$. With $C$ temporarily fixed choose $\tau$ small so $M\le 2z_0 t^r$ and $tF(t)\le1$ under the bootstrap. Take $s=\max(u,(1-\theta)t)$ and choose $\theta$ sufficiently small that the integral costs at most $C t^{r-1}/2$. When $s=u$ use $F(u)=zr u^{r-1}$. Otherwise $M(s)/(t-s)\le2z_0 t^{r-1}/\theta$. Choosing $C$ large before shrinking $\tau$ closes the bootstrap. This argument is justified first on the local existence interval in weighted $L^1$ with continuous bounded density. Translation to the left is a contraction there, and convolution is bounded by the product of weighted norms times a constant. The uniform mass bounds on each fixed $[u,\tau]$ continue the bounded density by Gronwall. For $B$ use $(x+y)^{1+\delta}\le x^{1+\delta}+C_\delta(x^\delta y+y^{1+\delta})$ for the $v*E$ term with $x$ from $E$, and a constant times the sum of powers for $E*E$. Since $\int x^\delta E\le F^{1-\delta}M^\delta$, this gives

$$
 B'\le(r/t+CF)B+Ct^{r+\delta-1}
$$

in integrated form. Hence $B=O(t^{r+\delta})$, $M=zt^r+O(t^{2r})$, $F=O(t^{r-1})$ uniformly.

One only needs convergence of $Y(t,0)$ to $V^z(t,0)$ in distributions on $(0,\tau)$. For a direct stability argument set
$X_u(t)=t^{-r}\|Y(t)-V^z(t)\|_1$ in the first moment norm and $Z_u(t)=t^{1-r}\|Y(t)-V^z(t)\|_0$ in mass. Both are uniformly bounded. Put $X(t)=\limsup_{u\downarrow0}X_u(t)$ and define $Z(t)$ similarly. For $z=0$ convergence is immediate. Otherwise the signed cancellation proof gives
$X_u(2s)\le X_u(s)+Cs^r$. If $X_u(s)\ge\epsilon$ for fixed $\epsilon>0$ and $s$ small this improves by a fixed $c_\epsilon>0$. Indeed, outside $[\gamma s,Rs]$ the first moments of the deviations cost $O((\gamma+R^{-\delta})s^r)$. Their signed difference has first moment $O(s^{2r})$. Each sign thus has mass at least $c s^{r-1}$ in the interval. The same one-convolution mixing applies because both laws dominate $v$. If $\limsup_{t\downarrow0} X(t)>0$, choose $2s$ realizing it and take near-optimal $u$ for $X(2s)$. The strict improvement contradicts the bound for $X(s)$.

To conclude, the dyadic first-moment estimate in its more precise form is $X_u(2s)\le(1+Cs^r) X_u(s)+Cs^r Z_u(s)$. This follows by evolving the absolute deviation linearly under the half-sum kernel over $[s,2s]$ and bounding its mass there by $C s^{r-1} Z_u(s)$. Likewise $Z_u(t)\le C X_u((1-\theta)t)/\theta+C\theta Z_u((1-\theta)t)$ by short transport and the same mass estimate. Taking pointwise upper limits, then summing over dyadic scales for $X$, gives $\sup_{v\le t} X(v)\le C t^r\sup_{v\le t} Z(v)$ and $\sup_{v\le t} Z(v)\le C_\theta\sup_{v\le t} X(v)$ for small fixed $\theta$. Thus both vanish near zero. Writing $B_Y=\int Y$ we have $Y(t,0)=B_Y(t)^2/2-B_Y'(t)$ by the mild equation. Dominated convergence on compact time intervals gives the required distributional limit.

## Traces and forward differences

Write $\kappa_{u,j}$ for the decreasing eigenvalues of the critical operator $K_{u,l}$ from $v_u$. They are nonnegative because $1-H_*(k)=\int(1-\cos(2kx))(-V_r'(x))\,dx/(4k^2)$ and $V_r$ is decreasing. The operator is trace class with trace $\int_0^l K(x,x)\,dx=O(l/u)$ by this integrable multiplier and Plancherel, or by Mercer's theorem. The proof of the small-time spectral theorem gives by min-max
$u^{-r}(1-\kappa_{u,j})\to e_j/l^r$ for fixed $j$. Use trial spaces of fixed dimension for the upper bound and extract the orthonormal eigenvectors in the bounded form regime simultaneously for the lower bound, retaining orthogonality by strong compactness.

There is a uniform lower bound $1-\kappa_{u,j}\ge c\min((ju/l)^r,1)$. Indeed if $j$ orthonormal eigenvectors have form at most $c_0\epsilon^r$ for $0<\epsilon\le1$, each has at least half its squared sine transform below $\epsilon/u$, using $H_*(uk)\gtrsim\min(1,(uk)^r)$. Bessel's inequality bounds the sum of their squared transforms pointwise by $2l/\pi$. Hence $j\le4l\epsilon/(\pi u)$, giving the asserted estimate by choice of $\epsilon$. Thus $e_j\gtrsim j^r$, and for every integer $q>1/r$,

$$
 \sum_j b_{u,j}^q\to l^{rq}\sum_j e_j^{-q},\qquad
 b_{u,j}=\frac{u^r\kappa_{u,j}}{1-\kappa_{u,j}}.
$$

For $j\le l/u$ use domination by $C(l/j)^{rq}$, and above that threshold use $\sum_j\kappa_{u,j}=O(l/u)$, costing $O(l u^{rq-1})$. The bounds hold uniformly on compact $l$ intervals separated from zero.

For $\mathcal L_u(z,l)=-\log\det(I-(1+zu^r)K_{u,l})$ the wave identity gives $\partial_l^2\mathcal L_u=Y(u+l,0)/4$. Indeed expand the negative log into the sum of traces of powers divided by their order, differentiate in $l$, and use symmetry under cyclic permutations to get the resolvent at $(l,l)$. Uniform convergence on compact subintervals follows from the norm criterion and bounded kernel. The exact scalar restart makes

$$
 \mathcal L_u(z,l)-\mathcal L_u(0,l)
   =\sum_{n\ge1}\frac{z^n}{n}\sum_j b_{u,j}^n .
$$

Use the $q$th forward difference in $z$ at zero, step $h$, so that all terms below $q$ disappear. For small $h$ the remaining series converges uniformly in $u$ on compact $l$ intervals by the $q$th-power bounds and a uniform bound on $\sup_j b_{u,j}$. Let $u\to0$ distributionally in $l$ after taking two derivatives in $l$, then divide by $h^q$ and let $h\downarrow0$. The right side gives $(q-1)!rq(rq-1)l^{rq-2}\sum_j e_j^{-q}$. The left side gives $\frac14 V_r(0)l^{rq-2}\mathbb E W^q$ by the scaling relation. This agrees with the claimed moments.

## Density and heat trace

Set $f(w)=D^{-1}(rwH''(w)+(r+1)H'(w))$. Direct gamma integration produces all the preceding moments. For any integer $q>1/r$, $w^q f(w)\,dw$ has finite total variation and a positive exponential moment by summing absolute values term by term, since $e_j\gtrsim j^r$. Its moments identify it with $w^q\,\mathbb P(W\in dw)$ by uniqueness of the analytic Laplace transform, so $f$ is a nonnegative density on the positive half-line. Integration gives

$$
 \mathbb P(W>w)=D^{-1}\big(-rwH'(w)-H(w)\big).
$$

If the Laplace relation is available for all negative parameters, there is no atom at zero by the following short argument. For $V^{-1}$ let $B(t)$ denote mass and $M(t)$ first moment. The deficit $1-M$ is positive at some small time by the entrance. It evolves by $(1-M)'=B(1-M)$ and stays at most one, so $\int_a^\infty B<\infty$ for every $a>0$. The moment balances here follow by comparison with $v_t$ and cutoff. If $W$ has an atom at zero, $t^2 V^{-1}(t,0)=V_r(0)\mathbb E e^{-t^r W}$ stays bounded below by a positive constant. However $B\le r/t$ implies $\int_t^{2t}B^2=o(1/t)$. Thus $B(t)-B(2t)=\int_t^{2t}(V^{-1}(s,0)-B(s)^2/2)\,ds\gtrsim1/t$, a contradiction. The heat trace comparison below independently excludes an atom from the positive density formula alone.

A useful equivalent formula follows on integrating the survival equation from $w$ to infinity,

$$
 H(w)=D\,\mathbb E\left[\left((W/w)^{1/r}-1\right)_+\right].
$$

Consequently $xH(x^r)=D\mathbb E[(W^{1/r}-x)_+]$ is decreasing and convex. The leading heat coefficient gives $\mathbb E W^{1/r}=\Gamma(1+1/r)/(\pi D d_r^{1/r})$. The identity also recovers the second term $-D$ by dominated convergence. Equivalently the Mellin formula for moments extends to every real $q>1/r$ by Tonelli from this nonnegative hinge representation.

## Comparison with fractional-Laplacian results

I checked [Dyda, Kuznetsov and Kwaśnicki, Proposition 1 and Theorem 2](https://arxiv.org/abs/1509.08533) and [Kwaśnicki, Theorem 1](https://arxiv.org/abs/1012.1133). The first identifies the odd interval spectrum with the three-dimensional radial spectrum, and its lowest member with the second eigenvalue of the full interval. The second gives the full interval asymptotic
$\lambda_n=(n\pi/2-(2-r)\pi/8)^r+O(1/n)$ for $n\ge1$ and $0<r<2$, without $d_r$. By summing exponentials, the $O(1/n)$ discrepancy costs only $O(w\log(1/w))$. The shifted Riemann sum gives the full trace $2Aw^{-1/r}-r/4+o(1)$, $A=\Gamma(1+1/r)/(\pi d_r^{1/r})$. For example apply the first Euler summation formula to $\exp(-x^r)$, whose derivative is integrable. The periodic error tends to zero by approximation of the derivative by step functions.

For clarity one does not need to assume alternation of parity for every eigenvalue. The odd trace equals half the difference between the full trace and the trace with reflection $x\mapsto-x$. The killed symmetric stable process representation (see the proof of Proposition 2 of Kwaśnicki) gives the reflected trace as $\int_{-1}^1 p_{d_r w}^{(-1,1)}(x,-x)\,dx$. By scaling this equals $\int_{-b}^b p_{1}^{(-b,b)}(x,-x)\,dx$ with $b=(d_r w)^{-1/r}$. It tends to $\int_{\mathbb R}p_1(2x)\,dx=1/2$. To justify convergence one can split the kernel at time $1/2$ by the semigroup identity. At each fixed starting point the killed time-$1/2$ density converges in $L^1$ to the free one as the probability to exit by that time tends to zero. The densities are uniformly bounded by the supremum of the corresponding free kernel. This gives pointwise convergence of the time-one kernels, then dominate by $p_1(2x)$. This proves $H(w)=Aw^{-1/r}-D+o(1)$ independently, including the constant $D=(r+2)/8$. Comparison to the hinge representation rules out an atom at zero. This argument works at $r=2$ as well with the elementary interval spectrum.

The two leading heat coefficients alone are therefore not evidence of originality. The probabilistic representation and all-time shape constraints are distinct claims. I searched OpenAlex for combinations of "heat trace", "convexity", "monotonicity", "stable process", "fractional Laplacian", "Derrida-Retaux" and "spectral". Among titles and abstracts accessible in this check I found no prior identification with an open count for the discrete model. This is a limited search, not a priority certificate. At $r=2$ the formula is a classical theta-series identity. It is consistent with $W$ having the distribution of $2/\pi^2$ times the squared maximum of the normalized Brownian excursion.

## Review of the manuscript proof

After deriving the scalar-restart argument, I read the 249-line version of heattrace.tex. The manuscript uses the actual restart $V^\lambda$ instead of the scalar trial density. The Schatten estimates remove the higher coefficients without evolving a trial solution. I found no mathematical gap in that proof, conditional on the entrance, boundary identity, and marked-count theorem.

- The uniform majorant on nonnegative Taylor coefficients follows by scaling the fixed small-time bound for $V^1$ to time one. One may use any critical input satisfying the pointwise hypothesis with the same $r$ here, since the continuum law is universal. The analytic coefficient statement needs all root values $x$, which the marked theorem supplies.
- The compressed sine multiplier need not be positive for every coefficient. Its $L^1$ norm is controlled by Plancherel at high frequency and the first moment at low frequency, giving the rank-one trace norm bound without assuming positivity. For the analytic family and the boundary formula, real parameters in a neighborhood of zero suffice before coefficient extraction.
- Cyclic differentiation and the evaluation at the diagonal are valid for the continuous kernel on compact intervals. At degree $q$ the integral $ \int_0^1 (1-t)(u+t)^{rq-2}dt$ tends to $1/[rq(rq-1)]$ precisely in the claimed range.
- The norm convergence of $C_u$ does not silently use compactness at positive $u$. The bounded form estimates force tight frequency tails along $u\to0$. The low-spectrum projections have rank $O(1/u)$ by Bessel's inequality, and the high complement has norm $O(u^r)$. For $p=q/j$ the bad exponent after including a multiplier is $rj-j/q>0$. The borderline finite sum of powers introduces a logarithm only, absorbed for $j>1$. Strong convergence of $M_{1,u}$ suffices on the left of a Schatten-convergent sequence by finite-rank approximation.
- The trace expansion for the product $(K-K^0)A_u^{-1}$ does not require commutation, since $I-K=(I-(K-K^0)A_u^{-1}) A_u$. Cyclicity under differentiation recovers the required identity. The final density identification legitimately uses weighted finite measures. The nonzero large-$w$ tail plus analyticity excludes intervals of zero density. Both Jensen arguments for the leading coefficient have the correct direction.
