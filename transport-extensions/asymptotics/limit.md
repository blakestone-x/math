# Existence of the finite correction by inserting a frequency interval

> **Proof correction, 13 December 2026.** A later private simplification using only (L^1) denominator error is false; a narrow-well counterexample is given in the [reciprocal-sewing audit](sewing-audit-2026-12-13/README.md). The limit conclusion here survives conditionally only with the stronger run-8 H1--H5 statement, which uses simultaneous (L^\infty) and (L^1) tail control. The finite bridge/rounding/quadrature construction supplies both controls uniformly in insertion length. The inherited reference floor, local trace theorem and analytic one-sided tails remain separate dependencies.

This argument uses the normalization, Fourier equivalence, half-slab localization and half-line gap proved in Heat-Transport.tex, Sections 2, 3 and 5.1. All infima below may use finite clamped Sobolev lists since smooth approximation at fixed parameters gives the same value. The horizontal lattice can be that of any fixed dimension in the paper.

For a list before energy normalization write $q=\sum_i w_i^2, E=\sum_i E_{k_i}(w_i)$, and set
$$
 R_T(q)=\int_0^1(q+e^{-T})^{-1} dz,\quad P(T)=\inf(E/8+R_T),\quad C=\lim_{T\to\infty}(P(T)-4T).
$$
**Claim.** The limit exists and is finite. With $S(B)$ the flux optimum in the paper,
$$
 \lim_{B\to\infty}\left(\frac B{16\sqrt{S(B)}}-\log B+\frac12\log\log B\right)
 = C/8-\tfrac12\log64 .
$$
The final section encloses the constant. The convergence rate remains open.

## Local bounds uniform in the length

Use $x=-\log r\ge l=\log2$ separately at each wall, $p=(1-2e^{-x})^2,\ v=q/r,\ a=v+e^{x-T}$. Thus resistance is the sum over walls of integrals of $1/a$. Write $I=[l,T]$. The paper's consecutive construction with $n=\lfloor e^T\rfloor$, amplitudes multiplied by 2, gives $E/8=2T+O(1), R_T\le 2T+O(1)$ by the stated mesh and tail estimates. Localization gives $E/8\ge\sum\int_l^\infty p^2v$. For a list within $1/T$ of optimality each of the following nonnegative terms is bounded uniformly:
$$
 E/8-\sum\int_l^\infty p^2v,\quad
 \sum\int_I (pa-1)^2/a,\quad
 \sum\int_T^\infty(p^2v+1/a).
$$
Indeed their sum equals the objective minus $\sum\int_I(2p-p^2e^{x-T})$, and the subtracted integral equals $4T+O(1)$. In particular $P=4T+O(1)$. On every unit interval in the half-line the integrals of $p^2v$ and $1/a$ are bounded.

Put $y_i=\log k_i$. On each side let $f_i(t)=\sqrt{k_i}(p w_i)(t/k_i)$ using inward distance and zero extension as in Section 5.1, and let $\gamma_i$ be the energy projection coefficient onto $u(t)=t^2 e^{-t}/\sqrt2$. The first bound and the paper's gap give
$$
 \sum_{\pm,i} E_1(f_i-\gamma_i u)=O(1),\qquad
 \sum_i(E_{k_i}(w_i)-\sum_\pm\gamma_i^2)=O(1)
$$
with each parenthesis nonnegative. Here $E_1$ is on the half-line. Define one measure per wall $\mu=\sum_i(\gamma_i^2/8)\delta_{y_i}$. The projected density is $K*\mu$, where $K(s)=4e^{-3s-2e^{-s}}$ has integral one. Its unit-interval masses are bounded on the whole line since $\int (\sqrt{K*\mu}-p\sqrt v)^2=O(1)$ by the Hilbert norm triangle inequality and the gap estimate (extend $p\sqrt v$ by zero). Positivity of $K$ on compact intervals bounds all unit-interval masses of $\mu$, hence also those of $\sum_i E_{k_i}(w_i)\delta_{y_i}$.

For later use each component $g_i=w_i/\sqrt r$ satisfies
$$
 |g_i|^2\lesssim E_{k_i}(w_i)\min((k_i r)^2,(k_i r)^{-1}),\qquad
 |g_i' (x)|^2\lesssim E_{k_i}(w_i)(1+k_i r).
$$
Indeed integrate twice from the plate or use $\|w_i\|_\infty^2\le 2\|w_i\|_2\|w_i'\|_2$, and similarly $\|w_i'\|_\infty^2\le 2\|w_i'\|_2\|w_i''\|_2$. For $k_i r\le1$ the derivative bound improves to $O(E_{k_i}(w_i)(k_i r)^2)$ by integrating from the plate. Thus $v\lesssim1$, and any partial sum's square root is uniformly Hölder-1/2 in x. For increments $d\le1$, sum squared derivative bounds times $d^2$ on $k_i r\le d^{-1}$, and squared value bounds above, giving $O(d)$ by geometric series. On I this also applies to $\sqrt a$. Consequently $a\ge c>0$ everywhere, since on any adjacent half-unit interval in I a value $a_0$ forces an integral of $1/a$ at least $\int_0^{1/2}(2a_0+C s)^{-1}ds$, and beyond T the molecular term suffices. The defect estimate now implies $\int_I(a-1)^2=O(1)$ per wall, so $R_T=2T+O(\sqrt T), E=16T+O(\sqrt T)$.

## A cut with universal one-sided traces

Consider any sequence of these lists with $T\to\infty$. Pick $Y\in[T/3,2T/3]$ so on $[Y-\sqrt T,Y+\sqrt T]$ the total integral of $(a-1)^2$ and of
$\sum_i |f_i(t_i)-\gamma_i u(t_i)|^2/t_i$, $t_i=e^{y_i-x}$, over both walls tends to zero. Averaging gives this since the global error integral is bounded by the half-line inequality. Hence $v(Y+s)\to1$ locally uniformly by Hölder continuity, and $(K*\mu)(Y+s)\to1$ locally in $L^1$.

The translated measures $\mu(Y+\cdot)$ converge vaguely to Lebesgue measure. Indeed uniform local masses give subsequential compactness and exponential tails permit passing the convolution to any limit. Its difference from Lebesgue measure is tempered and annihilated by convolution with the Schwartz function K. Its Fourier transform vanishes on every compactly supported smooth test by dividing that test by $\widehat K(\xi)=2^{-1-i\xi}\Gamma(3+i\xi)$, which has no zeros. This proves uniqueness. Restricting to either half-line is valid since zero has no limiting atom. Applying the same projection error and Hölder bounds to each sublist shows locally uniformly
$$
 v_{\rm low}(Y+s)\longrightarrow\int_{-\infty}^0 K(s-y)dy,\quad
 v_{\rm high}(Y+s)\longrightarrow\int_0^\infty K(s-y)dy,
$$
where low means $y_i\le Y$. Moreover $v_{\rm high}(x)\lesssim e^{x-Y}$ for $x\le Y$, and $v_{\rm low}(x)\lesssim e^{-2(x-Y)}$ for $x\ge Y$, by the component estimates.

## Insertion

For arbitrary $h\ge0$, keep low profiles unchanged. Split each high profile into the two localized profiles $p w_i$ on the two halves, and at each wall use $e^{-h/2}(p w_i)(e^h r)$ with zero extension and frequency a nearest positive integer to $e^h k_i$. Before rounding the cost does not increase by localization and scaling. Rounding costs at most $O(e^{-Y})$ total by the relative error $O(e^{-y_i-h})$ and bounded energy per unit log interval. On $x\ge l+h$ their density is exactly $p(x-h)^2 v_{\rm high}(x-h)$, zero otherwise.

Insert, at each wall, a continuum of profiles with measure $dy$ on $[Y,Y+h]$ given by
$$
 \sqrt8\,e^{-y/2}u(e^yr)\chi(r)
$$
with fixed smooth cutoff one on $[0,1/4]$, zero near and beyond $1/2$, using nearest integers to $e^y$. Before cutoff and rounding the half-line energy per dy is 8. Exponential decay and rounding make the total added cost at most $16h+O(e^{-Y})$. Its density is exactly $\chi^2\int_Y^{Y+h}K(x-y)dy$. For each finite T,h ordinary Riemann sums with square-root weights approximate both energy and variance uniformly in height as needed, splitting at rounding jumps. Since the molecular floor is positive this suffices for the infimum, with no requirement on the number of profiles.

Compare the new denominator $a_{\rm new}$ for parameter $T+h$ with the reference
$$
 A(x)=\begin{cases}
 a(x)&x<Y,\\
 1&Y\le x<Y+h,\\
 a(x-h)&x\ge Y+h .
 \end{cases}
$$
On the left the absolute error is $O(e^{x-Y})$ by the high-frequency tail, the kernel tail and the molecular change. On the right it is $O(e^{-(x-Y-h)})$ by the low tail, kernel tail and $1-p(x-h)^2=O(e^{-(x-h)})$. In the middle it is $O(e^{-(x-Y)}+e^{-(Y+h-x)})$ by both tails and the missing parts of the kernel integral. In every fixed-width neighborhood of either join the error tends uniformly to zero. Indeed along subsequences with bounded h tending to a limit the two one-sided traces and the inserted integral partition the full kernel integral. For $h\to\infty$ the distant trace vanishes by the tail bounds and the bridge supplies the missing half-line at each join. The molecular term tends to zero near both joins. These facts and the uniform positive lower bound for A imply $\int |1/a_{\rm new}-1/A|=o(1)$ uniformly in h, first taking fixed large join widths and then increasing them. Thus
$$
 P(T+h)\le P(T)+4h+o(1)
$$
uniformly for all h, with $2h$ from the energy term and $2h$ from resistance. Taking the starting sequence along the liminf proves existence.

## Returning to the fixed budget

Let $b=B^2/2=16T e^T$. The exact Fourier equivalence gives $b/S=16T\inf_{E=16T} R_T$, hence $b/S\ge16T(P(T)-2T)$. Conversely normalize a near-minimizer of P by its energy. Then
$$
 b/S\le E\int (q+E/b)^{-1}\le E R_T+o(T)\le 2(P(T)+1/T)^2+o(T).
$$
Indeed $E/(16T)=1+O(T^{-1/2})$, while $\int e^{-T}(q+e^{-T})^{-2}=\sum\int e^{x-T}/a^2=O(1)$ using the uniform floor on I and the molecular term beyond. The last inequality is AM–GM. Thus $b/S=32T^2+16CT+o(T)$. Expanding $T=2\log B-\log\log B-\log64+o(1)$ proves the claim.

## Explicit endpoints for the correction

Let $c_*=C/8-\frac12\log64$. A simultaneous two-wall identity gives the lower endpoint below. The upper endpoint uses a single extra central profile. Put $x=\sqrt{7/8}$ and
$$
 S_0(r)=\sum_{k\ge1} k^2 e^{-2kr},\qquad
 V(r)=4r^3(1-r)^4[S_0(r)+S_0(1-r)+36],\quad
 G(t)=e^{-2t}(1+2t+2t^2),
$$
$$
 A=\int_0^{1/2}(V^{-1}-1)\frac{dr}{r},\quad
 I_0=\int_0^\infty\left[\frac{1}{1+t(1-G(t))}-\frac{\mathbf1_{t\ge1}}{t}\right]dt,
$$
$$
 d_k=\frac{k^4-6k^3+24k^2-54k+54-(k^4+6k^3+24k^2+54k+54)e^{-2k}}{k^5},\quad
 E_0=\gamma_{\rm Euler}+\sum_{k\ge1}(d_k-1/k).
$$
Then
$$
 -x\operatorname{atanh}x-\tfrac12\log(1-x^2)
 \le c_*+\tfrac12\log64
 \le (E_0+247/250+A+I_0-\log2)/4 .
$$
Numerically the endpoints for $c_*$ are about −2.630 and −2.260. The exact expressions are the rigorous bounds. The displayed decimals are estimates only.

For the lower endpoint set $H(z)=\sqrt{1-7z(1-z)/2}/[z(1-z)]$. The identity follows by writing $P_t w=w''-4w'/t+(6/t^2-k^2)w$ in either inward coordinate t, with derivatives taken inward. Expansion gives
$$
 (P_t w)^2=k^2 e_k(w)-8k^2w^2/t^2+\partial_t J_t,
 \quad J_t=-4(w')^2/t+12ww'/t^2+(4k^2/t-12/t^3)w^2-2k^2ww'.
$$
Integrate against $1-t$ on the whole slab and sum over the two inward coordinates. Clamping kills all boundary terms and $\int J_t=4\int(k^2 w^2-(w')^2)/t$. Rearranging yields
$$
 k^2(E_k-8\int H^2 w^2)=\sum_t\int[(1-t)(P_t w)^2+4(w')^2/t]\ge0.
$$
Thus $E/8\ge\int H^2 q$. Pointwise minimization of $H^2 q+1/(q+e^{-T})$ gives $2H-e^{-T}H^2$ for $H<e^T$ and $e^T$ otherwise. The two boundary intervals each have length $e^{-T}+O(e^{-2T})$, so the latter integral cancels the subtracted term up to o(1). The remaining integral is $4T+2\int_0^1(H-1/[z(1-z)])dz+o(1)$. The integral equals $-4x\operatorname{atanh}x-2\log(1-x^2)$ by differentiating with respect to x.

For the upper endpoint take $T=\log n$, both sets of consecutive profiles multiplied by 2 as above, and additionally $w=12z^2(1-z)^2$ at radius 5. Integrating $(w''/k-kw)^2$ gives $E_k/8=d_k$ per consecutive profile and $E_5/16=247/250$ for the added profile. Thus $E/16=T+E_0+247/250+o(1)$. For the resistance on one side, let $V_n$ truncate both series in V at n. The integrand is $(V_n+1/(nr))^{-1}dr/r$. On $[0,M/n]$ with fixed $M>1$ the substitution $t=nr$ gives the integral of $(1+t(1-G(t)))^{-1}$ up to M in the limit, by Riemann summation and domination by 1 in dt. On $[M/n,1/2]$, V is bounded below and $V-V_n=O((1+(nr)^2)e^{-2nr})$ by geometric summation. Hence for large M replacing the integrand by $V^{-1}dr/r$ costs $O(1/M)$ uniformly. Since $V=1+O(r)$ near zero, this part contributes $T-\log(2M)+A+O(1/M)+o_n(1)$. Sending M to infinity gives $R_T/2=T-\log2+A+I_0+o(1)$ and the asserted bound.

### Rational enclosure

The standalone Python script certify.py verifies the weaker strict bounds
$$
 -2.630<c_*<-2.258
$$
with rational arithmetic. It uses $N=8192$, bounding $e^{1/N}$ by Taylor expansion through degree eight with remainder bounded by twice the eighth term divided by N. Powers are rounded outwards on a grid of denominator $10^{30}$. Logarithms use the positive atanh series with geometric tail bounds. For the lower endpoint, $1-x^2=1/8$ simplifies the expression to $-x\operatorname{atanh}x-\frac32\log2$.

* Since $d_k\le 1/k$ for $k>N$, $E_0\le\sum_{k\le N}d_k-\log N$. Drop the negative exponential terms after k=20.
* On the first A cell, $V(r)\ge (1-r)^4 e^{-3r^2}$ since $4r^3 S_0(r)=\cosh r/(\sinh r/r)^3$ and $\sinh r/r\le e^{r^2}$ by series. Hence $V^{-1}\le e^{5r}\le1+6r$ here. On later cells use monotonicity of cosh, sinh(r)/r and $S_0(1-r)$ to bound V from below, then choose the denominator endpoint according to the sign of the resulting numerator.
* On [0,8] the positive integrand before subtraction in $I_0$ decreases, so the left sum is an upper bound. The tail after 8 is at most $-\log(9/8)+\int_8^\infty G(t)dt\le-2/17+82e^{-16}$ by comparing the positive integrand with $1/(1+t)$.

Only printed diagnostics use floating point. The endpoint comparisons use exact fractions. This checks the enclosure conditional on the preceding arguments, not the functional-analytic proof.
