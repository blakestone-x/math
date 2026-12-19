---
title: "A reflected grid trades linear pole overhead for peak delay"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

We use the normalized rational switch model and proper delay $D$ of the [delay papers](../2026-12-19-delay/README.md). Let $R$ be the power fraction, $d$ the determinant pole count, and $d_{\min}(\varepsilon)$ the minimum such count for $R\ge1-\varepsilon$ with unrestricted delay. Write $L=\log(1/\varepsilon)$.

**Proposed theorem.** For every fixed $\eta>0$ there are switches with $R\ge1-\varepsilon$ and
$$
 \boxed{\begin{aligned}
 d &= d_{\min}(\varepsilon)+\eta L+o(L),\\
 \lim_{\varepsilon\downarrow0}\varepsilon D^2
   &=\frac{C}{1-\exp(-\pi^2\eta/2)},\qquad 0<C<11/4.
 \end{aligned}}
$$
The constant $C$ is the same for all $\eta$. Thus the linear overhead in the [joint degree and delay theorem](../2026-12-19-delay/joint.md) can have **arbitrarily small positive coefficient**. As that coefficient tends to zero, this construction's delay prefactor grows like $\eta^{-1/2}$. These are sufficient costs. Optimality of the tradeoff remains open.

In particular, with free rational order and the definition of $\mathcal R(D)$ in the [free-order paper](../2026-12-19-delay/free.md),
$$
 \limsup_{D\to\infty}D^2(1-\mathcal R(D))\le C<11/4 .
$$
Indeed at fixed $\eta$ choose $\varepsilon=(C/(1-e^{-\pi^2\eta/2})+\xi)/D^2$ for arbitrary fixed $\xi>0$. The switch fits the ceiling eventually. Let $\xi\downarrow0$ and then $\eta\to\infty$. This improves the repeated-pole upper bound at the cost of many different pole locations.

# Construction

Fix any real $B$. Let $M$ be large, $b=\log M-B$ and
$$
 \rho(v)=\frac{2v+\min(2\log(1+v),b)}{\pi^2},\qquad 0\le v\le M .
$$
Reflect the density about $M$ onto $[M,2M]$, extending it by zero on both exterior rays. Let $H(v)=\int_{-\infty}^v\rho(s)\,ds$. We choose $M$ so that $H(M)$ is an integer $m$. Indeed
$$
 \pi^2 H(M)=M^2+Mb-2(e^{b/2}-1)+b.
$$
This is strictly increasing eventually with derivative $2M+O_B(\log M)$. Thus all sufficiently large integers $m$ admit a unique large $M=M_m$ and $M_{m+1}-M_m\to0$.

For $1\le i\le m$ let $H(v_i)=i$. Use exactly the polynomials and commuting switch of the joint theorem, with
$$
 a_i=\operatorname{sech}(M-v_i),\qquad
 P(x)=x^2\prod_i((1+a_i)x^2-(1-a_i)),\qquad
 Q(x)=\prod_i((1+a_i)-(1-a_i)x^2).
$$
Thus $W=Q^2/(P^2+Q^2)$. There is one factor at $a=1$ and no supplemental copies. The degrees and normalization follow as before, giving
$$
 d=4(m+1),\qquad X=\pi\sqrt d=2M+\log M-B+o(1). \tag{1}
$$

For $x>1$ set
$$
 w=e^{u-M}=\frac{x-1}{x+1},\qquad
 y=\frac{x^2-1}{x^2+1}=\operatorname{sech}(M-u),\qquad -\infty<u<M .
$$
Write $f(r)=\log\coth(r/2)$ for $r>0$, $f(0)=+\infty$. The addition formulas for $\cosh$ give the exact reflection identity
$$
 \log\left|\frac{y+a_i}{y-a_i}\right|
   = f(|u-v_i|)+f(2M-u-v_i).
$$
Define $S_M(u)$ by summing these right sides. The reflection completes the grid. Its terms are exactly the quantiles $H(v_i)=i$ for $1\le i\le2m-1$ plus one extra copy of the center $M$. Then
$$
 W(x)=\frac{x^{-4}e^{-2S_M(u)}}{1+x^{-4}e^{-2S_M(u)}}. \tag{2}
$$
This accounts for the infinite exterior tail without losing an order-$M$ number of degrees to endpoint copies.

# Uniform envelope and interior asymptotic

The bounded-error argument of the joint theorem gives
$$
 S_M(u)\ge\pi^2\rho(u)/2-O(1)\qquad (0\le u\le M). \tag{3}
$$
For clarity, both sides of the grid are available now. With $p=\rho(u)$, the reflected density is 1-Lipschitz on the whole line. There is cumulative mass at least $p^2/2$ on either side of $u$. For $p\ge4$ and $r_j=(j-H(u))/p$, the indices with $|r_j|\le p/4$ are interior quantiles and
$$
 |v_j-u|\le |r_j|+2r_j^2/p.
$$
This follows by integrating the lower bound $p-t$ up to the proposed distance. The total loss relative to the corresponding regular grid terms $f(|r_j|)$ is bounded by summing $2r_j^2/(p\sinh |r_j|)$, using convexity and $f'=-1/\sinh$. Each unit interval contains at most $p+1$ grid points and the unit-interval suprema of $r^2/\sinh r$ are summable. The remaining grid tail costs $O((1+p)e^{-p/4})$. For bounded $p$ the desired bound follows from nonnegativity.

Here is a more precise regular-grid calculation. For $p>0$ and $\alpha\notin\mathbb Z$ we have
$$
 \left|\sum_{j\in\mathbb Z}f(|j-\alpha|/p)
       -\frac{\pi^2 p}{2}+\log(2|\sin\pi\alpha|)\right|
 \le\frac1{3p}. \tag{4}
$$
The Fourier transform of $f(|r|)$ with factor $e^{-i\xi r}$ is
$$
 4\sum_{k\ge0}\frac1{(2k+1)^2+\xi^2}
$$
by the odd-exponential series. At zero this is $\pi^2/2$. At $\xi\ne0$ it differs from $\pi/|\xi|$ by at most $4/\xi^2$, by comparing each midpoint value with the average over $[2k,2k+2]$ and telescoping the oscillations. The periodized grid sum has Fourier coefficients $p\widehat f(2\pi j p)$, so for $j\ne0$ these differ from $1/(2|j|)$ by at most $1/(\pi^2j^2p)$. The coefficients $1/(2|j|)$ and zero constant belong to $-\log(2|\sin\pi\alpha|)$ by expanding $-\log|1-r e^{2\pi i\alpha}|$ and taking $r\uparrow1$ in $L^1$. Domination follows from the integrable logarithmic singularity at the integers. The remaining series is absolutely summable with the stated norm bound. Uniqueness of Fourier coefficients and continuity away from the integers prove (4), completing (3).

In the interior interval
$$
 J_M=[M^{2/3},M-M^{2/3}]
$$
the density is affine with slope $\gamma=2/\pi^2$ on a growing neighborhood. Uniformly on $J_M$ away from quantile hits,
$$
 S_M(u)=\frac{\pi^2p}{2}-\log(2|\sin\pi H(u)|)+o(1).
 \tag{5}
$$
To justify uniformity even arbitrarily close to hits, restrict first to $|r_j|\le p^{1/4}$. The exact relation $r_j=q_j+\gamma q_j^2/(2p)$ for $q_j=v_j-u$ gives
$$
 q_j=r_j-\frac{\gamma r_j^2}{2p}+O(|r_j|^3/p^2).
$$
Use $|f'(t)|\le1/t$ and $|f''(t)|\le C/t^2$ on $t>0$. Taylor expansion then gives
$$
 f(|q_j|)=f(|r_j|)+\frac{\gamma}{2p}\frac{r_j^2}{\sinh r_j}
                       +O(r_j^2/p^2).
$$
The remainders sum to $O(p^{-1/4})$. The middle terms sum to $O(1/p)$, since the odd function $r^2/\sinh r$ truncated symmetrically has uniformly bounded variation and zero integral. The error of its shifted Riemann sum is bounded by its variation times the mesh. Both omitted tails are $o(1)$. In fact $|r_j|>p^{1/4}$ implies $|q_j|>p^{1/4}/2$ by the Lipschitz bound on the density. There are $O(M^2)$ quantiles and $p\ge c M^{2/3}$, while the regular grid tail is a geometric sum. This proves (5) by (4). Upon exponentiating with multiplier $-2$, the formula extends to hits with value zero.

# Power constant

Define $\rho_\infty(v)=2(v+\log(1+v))/\pi^2$ on the positive ray. Let $V_i$ be its positive integer cumulative quantiles. Put
$$
 S_\infty(u)=\sum_{i\ge1}f(|u-V_i|),\qquad
 I=\int_{-\infty}^\infty\frac{e^{2u}}{1+e^{2S_\infty(u)}}\,du .
$$
These expressions are well defined, allowing the summand singularities. Indeed $V_i\ge c\sqrt i$ by the linear density bound. At each fixed $u$ we have $S_M(u)\to S_\infty(u)$ because each fixed quantile eventually agrees exactly, the other ordinary quantiles obey $v_i\ge V_i$, and the reflected tail is $O_u(M^2e^{-M})$. Estimate (3) gives integrability and $I>0$.

Use the raw moments $M_0,M_2$ of $W$. The reciprocal symmetry $W(1/x)=1-W(x)$ holds. As in the joint theorem, $M_0=2+O_B(e^{-2M})$ and $M_2=2/3+O_B(e^{-2M})$. Indeed for the moment errors use (2) and
$$
 (x^2-x^{-4})x^{-4}\frac{dx}{du}\le C w^2,
$$
by $x=(1+w)/(1-w)$. For $u\ge0$ the integrable majorant after multiplying by $e^{2M}$ is a constant times $\max((1+u)^{-2},e^B/M)$ on $[0,M]$, of bounded integral. For $u<0$ use $e^{2u}$.

Expanding $R=M_0^{3/2}/\sqrt{12M_2}$ at the rectangular window gives
$$
 1-R=\tfrac32\int_1^\infty(x^2-1)(1+x^{-4})W(x)\,dx+O_B(e^{-4M}).
$$
Thus
$$
 e^{2M}(1-R)=12\int_{-\infty}^M
  \frac{1+x^{-4}}{(1+w)^4}
  \frac{e^{2u-2S_M(u)}}{1+x^{-4}e^{-2S_M(u)}}\,du+o(1).
$$
Up to $u=M^{2/3}$ this tends to $24I$. For example, truncate first at fixed $u=N>0$. The omitted portion to $M^{2/3}$ is $O_B(1/N+M^{-1/3})$ by (3). The terminal strip $[M-M^{2/3},M]$ also costs $O_B(M^{-1/3})$.

On $J_M$ we have $x\to1$, $w\to0$, $e^{-2S_M}\to0$ uniformly. Equation (5) gives
$$
 e^{2u-2S_M(u)}=\frac{4e^B}{M}\sin^2(\pi H(u))(1+o(1)).
$$
The integral of $\sin^2(\pi H)$ over $J_M$ is $M/2+o(M)$ by integration by parts, since $H'=p$ increases and is bounded below there by $c M^{2/3}$. The resulting limit is
$$
 \boxed{\displaystyle e^{2M}(1-R)\to24I+48e^B.} \tag{6}
$$

# Proper delay constant

Let $Y_j>0$ be the unique solution of
$$
 \Psi(Y_j)=(j-1/2)\pi,\qquad
 \Psi(Y)=2\sum_{i\ge1}\arctan(Y e^{-V_i}).
$$
The sum converges locally uniformly, increases strictly from zero and tends to infinity. Put $A=\sum_{j\ge1,\ j\ {\rm odd}}1/Y_j$.

For clarity, the first-quadrant roots of $P^2+Q^2$ are $z_j=e^{i\theta_j}$, $1\le j\le m+1$, as in the joint theorem. The increasing phase of $P/Q$ gives
$$
 2\theta_j+2\sum_i\arctan(\tan\theta_j/a_i)=(j-1/2)\pi.
$$
Use $Y=e^M\tan\theta/2$. In this variable the left side is
$$
 \Psi_M(Y)=2\arctan(2Ye^{-M})
 +2\sum_{i=1}^m\arctan\left(Ye^{-v_i}(1+e^{-2(M-v_i)})\right).
$$
It converges to $\Psi$ locally uniformly by the quantile bounds. Hence for each fixed $j$, $Y_{j,M}=e^M\tan\theta_j/2\to Y_j$.

Uniformly in $M$ the phase is $O(Y)$ for $Y\le1$ and $O(1+\log^2 Y)$ for $Y>1$. Indeed, the number of $V_i\le r=\log Y$ is $O(r^2)$ and the sum of $e^{r-V_i}$ over $V_i>r$ is $O(1+r)$ by counting in unit intervals. Use $v_i\ge V_i$ in the ordinary half of the grid. Thus $Y_{j,M}\ge c\exp(c'\sqrt j)$ with fixed positive constants. In particular $A$ is finite and
$$
 \frac{2e^{-M}}{\sin\theta_j}\le \frac1{Y_{j,M}}+2e^{-M}
$$
has a summable first term and an aggregate second term tending to zero.

The commuting switch diagonalizes by a constant unitary matrix. Its two delays, each doubled, are phase derivatives of $(P\pm iQ)/\Delta$. A first-quadrant upper root contributes to exactly one scalar phase derivative, with contribution
$$
 \frac{2\sin\theta_j}{(x-\cos\theta_j)^2+\sin^2\theta_j}.
$$
The two subsets alternate by parity because $P/Q=i(-1)^{j-1}$ at $z_j$. The reflection $-\bar z_j$ contributes to the opposite subset. On $x\ge0$ each fixed reflected term vanishes uniformly after scaling by $e^{-M}$. Each ordinary fixed term has scaled peak and scaled value at $x=1$ both tending to $1/Y_j$ since $(1-\cos\theta_j)/\sin\theta_j\to0$. The summable tail bound above permits passage to the full sums. The odd subset dominates the even subset term by term. Negative $x$ exchanges the two. Finally the standardization factor $\sqrt{3M_2/M_0}$ tends to one. This proves
$$
 \boxed{\displaystyle e^{-M}D\to A.} \tag{7}
$$

# Eliminating the parameters

For a given $B$ use the first sufficiently large integer $m$ with $1-R\le\varepsilon$. The gaps are positive at finite order and their consecutive ratios tend to one by (6) and the spacing of $M_m$. Thus $(1-R)/\varepsilon\to1$ without any monotonicity assumption. Write $C_B=24I+48e^B$. Then $2M=L+\log C_B+o(1)$, whereas $\pi\sqrt{d_{\min}}=L+\log L+\log24+o(1)$ by the [exact fixed-order law](../2026-12-19-elliptic/optimum.md). Equation (1) yields
$$
 \pi\sqrt d-\pi\sqrt{d_{\min}}
     =\log(1+I/(2e^B))+o(1).
$$
Hence
$$
 \frac{d-d_{\min}}L\to\frac{2}{\pi^2}\log(1+I/(2e^B)),
 \qquad \varepsilon D^2\to A^2 C_B .
$$
For any $\eta>0$ set $e^B=I/(2(e^{\pi^2\eta/2}-1))$. This gives the theorem with $C=24A^2I$. There is no assertion of uniformity in $\eta$.

An elementary diagonal choice gives another consequence. For every function $h(\varepsilon)\to\infty$ there are profiles with $d=d_{\min}(\varepsilon)+o(L)$ and $D=o(h(\varepsilon)/\sqrt\varepsilon)$. Indeed, apply the fixed-parameter theorem successively to $\eta=1/j$. Take thresholds decreasing to zero below which the excess degree is at most $2L/j$ and $D\sqrt\varepsilon/h(\varepsilon)\le 1/j$. On each successive interval use the corresponding design.

# Certifying the numerical bound

Run `python3 constants.py` with the Python standard library and assertions enabled. It verifies $A<0.185$ and $I<3.34$, giving $24A^2I<11/4$. The arguments below specify all truncations. The program uses outward decimal arithmetic at 45 significant digits, expanding the correctly rounded logarithm and exponential by one representable neighbor. The bounds on $\pi$ use Machin's formula with alternating arctangent sums.

## Bounding the angle sum

For each odd $j=1,3,\ldots,25$ the script proves $\Psi(y)<(j-1/2)\pi$ at the respective value
$$
 \begin{gathered}
 6.11,\ 64,\ 275,\ 900,\ 2500,\ 6500,\ 15000,\ 32000,\ 65000,\\
 140000,\ 260000,\ 500000,\ 800000 .
 \end{gathered}
$$
The quantiles through $V_i\le60$ are bracketed by bisection, retaining only certified lower endpoints. Use $\arctan z\le z-z^3/3+z^5/5$ for $0\le z\le1$ and $\arctan z\le\pi/2-z^{-1}+z^{-3}/3$ above one. For any $r\ge0$,
$$
 \sum_{V_i>r}e^{r-V_i}
 \le 1+\rho_\infty(r)+1\le2+0.41r
$$
by the point count of the joint theorem, integrated against the exponential weight. This bounds the omitted sum at 60 by $30e^{-60}$ before multiplication by $2y$.

For $y\ge800000$ put $r=\log y$. The number of $Y_j\le y$, even counting both parities, is at most
$$
 \frac12+\frac{\Psi(y)}\pi
 \le\frac12+\frac{2r^2}{\pi^2}+\frac2\pi(2+0.41r)
 \le0.21r^2+0.3r+2.
$$
Here the first term in the phase estimate counts the $V_i\le r$ and the second uses the preceding tail estimate. Integrate the count against $y^{-2}dy$ above $800000$, using $\log(800000)<14$ at the lower endpoint. This bounds all reciprocal terms starting with $j=25$. The first twelve odd terms use the listed lower bounds separately.

## Bounding the integral tail

For $u\ge100$ put $p=\rho_\infty(u)\ge20$. Then $u\ge4p$. Compare $S_\infty(u)$ to the regular grid in (4). For $|r_j|\le p/2$ with $r_j=(j-H_\infty(u))/p$, the quantile is positive, where $H_\infty$ is the cumulative integral of $\rho_\infty$. If $r_j>0$ the true distance is at most the grid distance. If $r_j<0$ write $s=|r_j|$. On the segment of length $1.07s$ to the left of $u$ the slope of $\rho_\infty$ is at most $0.21$ since all arguments exceed 50. The mass there is at least $1.07ps-0.105(1.07s)^2\ge ps$. Thus the true distance $q$ is at most $1.07s$ and $q-s\le0.105q^2/p\le0.121s^2/p$.

By convexity the total loss on the short grid is at most $0.121$ times the shifted Riemann sum with mesh $1/p$ of $h(s)=s^2/\sinh s$ on the positive ray. Its integral is $7\zeta(3)/2<4.375$ by the odd series and $\zeta(3)<5/4$ by integral comparison. Its variation is at most $2.45$ since $s\coth s$ increases, and $h(s)\le s/(1+s^2/6)\le\sqrt6/2$. Thus the Riemann sum is at most $4.375+2.45/p$. Dropping the long grid costs at most $6(1+p)e^{-p/2}$ by geometric decay. Including the error $1/(3p)$ of (4) gives a combined loss below $0.6$. Hence
$$
 S_\infty(u)\ge \pi^2p/2-\log 2-0.6,
 \qquad
 \int_{100}^\infty\frac{e^{2u}}{1+e^{2S_\infty(u)}}\,du\le\frac{4e^{1.2}}{101}.
$$

## Bounding the finite integral

Below $-4$ use $e^{-8}/2$. For $[-4,100]$ use cells of width $1/400$. The checker locates all quantiles below 115 on this same grid using
$$
 \pi^2 H_\infty(v)=v^2-2v+2(1+v)\log(1+v).
$$
A quantile in cell $k$ is at distance at most $(1+|i-k|)/400$ from every point of cell $i$. Evaluate $2f$ at that larger distance and round down to a multiple of $10^{-8}$. Terms with distance bound above 15 are omitted. Their contributions are nonnegative. If $s$ denotes the resulting lower sum for $2S_\infty$, the cell integrand is at most
$$
 \frac{\exp(2(i+1)/400-s)}{1+\exp(-s)}.
$$
Summing gives an upper bound below $3.198$ on this interval. The rounded replay diagnostics are in `constants.txt`.

An optional numerical illustration, `python3 trial.py`, requires NumPy and SciPy. It integrates the moment defects in the reflected coordinate and evaluates the positive phase kernels at one and at their individual maxima. The output in `trial.txt` gives finite-order estimates of $(e^{2M}(1-R)-48e^B)/24$ and $e^{-M}D$. These proxies can converge slowly, particularly at positive $B$. They carry no certification and are separate from the proof.

All conclusions concern normalized spectra and static coherent scattering. The proof gives no manufacturing tolerance, finite-efficiency remainder or optimality of the prefactor.
