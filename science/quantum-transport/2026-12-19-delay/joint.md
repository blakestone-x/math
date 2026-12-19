# Nearly minimum degree and order-optimal delay in one switch

**Proposed joint theorem.** Let $\varepsilon\downarrow0$, $L=\log(1/\varepsilon)$. There are reciprocal rational switches in the [normalized class](delay.md) with fraction $R\ge1-\varepsilon$, determinant pole count $d$ and peak proper delay $D$ satisfying
$$
 \boxed{\displaystyle d=\frac{L^2+2L\log L+O(L)}{\pi^2},
 \qquad D=O(\varepsilon^{-1/2}).}
$$
The first two degree terms are necessary by the [all-order power law](../2026-12-19-elliptic/optimum.md), and the order of delay is necessary by the [column speed bound](free.md). In fact for the optimal fixed-degree profiles, the required $X=\pi\sqrt{2n}$ satisfies $X=L+\log L+\log24+o(1)$ at the smallest adequate order. This follows from $1-R_n\sim24(1+X)e^{-X}$ and the vanishing spacing of successive $X$. Their best possible peak delay has order $\sqrt{L/\varepsilon}$ by the [proper-delay theorem](delay.md). Thus one can save a diverging factor in delay while adding only $O(L)$ determinant poles to the minimum count. This comparison leaves the best constants open.

## 1. The design

We refine the [tapered real-zero construction](../2026-12-19-resonances/sharp-order.md). The main change puts extra zeros at distances that depend on their position on a logarithmic scale. It suppresses the integrated power error away from the edges without concentrating too many poles at the smallest widths.

Take a large parameter $T>1$, write $\delta=e^{-T}$ solely for this spectral scale, and define for $v\ge0$
$$
 \rho(v)=\frac{2v+\min(2\log(1+v),\log T)}{\pi^2},\qquad
 H(v)=\int_0^v\rho(w)\,dw.
$$
Extend both by zero on the negative axis. Then $\rho$ is nonnegative, nondecreasing and 1-Lipschitz uniformly in $T$. For every positive integer $j$ let $H(v_j)=j$. Use one factor $a_j=\delta e^{v_j}$ for each $v_j\le T$, plus $\lceil\rho(T)+2\rceil$ copies of $a=1$. All factors satisfy $\delta\le a\le1$.

For this multiset of $m$ factors put
$$
 P(x)=x^2\prod_a((1+a)x^2-(1-a)),\qquad
 Q(x)=\prod_a((1+a)-(1-a)x^2),\qquad
 W=\frac{Q^2}{P^2+Q^2}.
$$
Use the commuting switch with transmission block $(iQI+P X)/\Delta$ where $X$ swaps the two coordinates and $\Delta$ is the lower factor of $P^2+Q^2$ with positive leading coefficient. It is rational, symmetric in this block representation, contractive in the upper half-plane and unitary on the line. The sets of polynomial roots are disjoint, even in the presence of repeated factors, and $W=O_T(x^{-4})$. The determinant has $d=4m+4$ poles counting multiplicity. Since the capped logarithm differs from $\log T$ only for $v<\sqrt T-1$,
$$
 m=\lfloor H(T)\rfloor+\lceil\rho(T)+2\rceil
   = (T^2+T\log T)/\pi^2+O(T).
$$

## 2. A bounded-error discretization of the logarithmic kernel

Put
$$
 f(r)=\log\frac{1+e^{-r}}{1-e^{-r}}\quad (r>0),\qquad f(0)=+\infty.
$$
Then $f'=-1/\sinh r$, $f$ is positive, decreasing and convex, and $\int_{\mathbb R} f(|r|)dr=\pi^2/2$ by expansion in odd exponentials. We need a lower bound with **bounded additive error**, even when the local density grows. For $0\le u\le T$ we claim
$$
 2\sum_a f(|u-T-\log a|)\ge\pi^2\rho(u)-O(1).
 \tag{1}
$$

First consider all positive indices with no truncation. Write $p=\rho(u)$. If $p<4$ the claim follows by positivity. Otherwise compare with a complete grid $r_j=|j-H(u)|/p$ for integers $j$ of both signs. For $r_j\le p/4$ the index is positive since $H(u)\ge p^2/2$ by Lipschitz continuity. Then
$$
 |v_j-u|\le r_j+2r_j^2/p.
$$
Indeed an interval of this length $b$ on either side of $u$ has mass at least $pb-b^2/2\ge p r_j$. Consequently the loss in replacing the grid term $f(r_j)$ by $f(|v_j-u|)$ is at most $2r_j^2/(p\sinh r_j)$ by convexity, with an exact hit giving infinite score. The sum of these errors is bounded uniformly. On each unit interval in $r$ there are at most $2p+2$ terms and the suprema of $r^2/\sinh r$ on these intervals are summable. The remaining grid tail $r_j>p/4$ costs $O((1+p)e^{-p/4})$ by geometric decay.

The complete grid sum is at least $2\sum_{k\ge0}f((k+1/2)/p)$ by pairing the terms at distances $(k+\alpha)/p,(k+1-\alpha)/p$ with $\alpha$ the fractional part of $H(u)$. Convexity bounds each pair from below by twice the midpoint value. This midpoint sum differs from $p\int_{\mathbb R}f(|r|)dr$ by at most a constant. On the first positive cell of width $h=1/p$ the excess of the integral average over the midpoint value is at most
$$
 h^{-1}\int_0^{h/2}\log((h/2)/r)\,dr=1/2
$$
using $|f'|\le1/r$. On the other positive cells bound the error of the midpoint tangent by $(h/2)$ times the oscillation of $f'$ on each cell. The sum telescopes to at most $h|f'(h)|/2\le1/2$. Include the negative cells by reflection.

Finally $f(r+w)\le e^{-w}f(r)$ for $r,w\ge0$ by the positive odd-exponential series. The sum of $e^{T-v_j}$ over discarded indices $v_j>T$ is bounded by
$$
 \int_0^\infty e^{-w}\big(1+H(T+w)-H(T)\big)\,dw\le \rho(T)+2,
$$
by counting points and using the Lipschitz bound. The extra copies at $a=1$ therefore cover the whole discarded tail. This proves (1).

## 3. The moment defect

For $x>1$ put $y=(x^2-1)/(x^2+1)$, $u=T+\log y$. The exterior transmission satisfies $W\le x^{-4}$. For $y\ge\delta$, (1) gives
$$
 W(x)\le x^{-4}\prod_a\left|\frac{y-a}{y+a}\right|^2
 \le C x^{-4}e^{-2u}\max((1+u)^{-2},1/T).
$$
As in the earlier construction $W(1/x)=1-W(x)$ for $x>0$. Thus
$$
 M_0=\int W=2+2\int_1^\infty(1-x^{-2})W(x)\,dx\ge2,\qquad
 M_2=\int x^2 W=2/3+2\int_1^\infty(x^2-x^{-4})W(x)\,dx .
$$
For $0<y\le1/2$, $(x^2-x^{-4})x^{-4}dx\le C y\,dy$ by the smooth change of variables. The region $y<\delta$ costs $O(\delta^2)$. Above it $y\,dy=\delta^2 e^{2u}du$ and
$$
 \int_0^T\max((1+u)^{-2},1/T)\,du\le2.
$$
For $1/2\le y<1$ use $e^{-2u}\le4\delta^2$ and integrability of $x^{-2}$. Hence $M_2=2/3+O(\delta^2)$ and $M_0=2+O(\delta^2)$ by the same comparison. Consequently $1-R=1-M_0^{3/2}/\sqrt{12M_2}=O(\delta^2)$.

## 4. All pole heights and the peak delay

For $|x|<1$ each factor in $P/Q$ has modulus below one. Indeed it has the form $(x^2-b)/(1-bx^2)$ for $0\le b<1$. For $|x|>1$ the reverse holds away from poles. Thus $P^2+Q^2$ has all its roots on the unit circle. For $x=e^{i\theta}$, $0\le\theta<\pi/2$, the continuous phase of $P/Q$ starting at zero is
$$
 \Phi(\theta)=2\theta+2\sum_a \arctan(\tan\theta/a).
$$
It increases strictly to $(m+1)\pi$. Thus the $m+1$ upper roots on this side have angles $\theta_j$ determined by $\Phi(\theta_j)=(j-1/2)\pi$. Reflection supplies the other $m+1$ upper roots, and conjugation completes the degree count. All are simple.

In each unit interval $l\le v_j<l+1$ there are $O(1+l)$ quantiles, uniformly even if the extra factors are included at $v=T$. Therefore
$$
 \sum_a\frac{1+\log(a/\delta)}a=O(\delta^{-1}).
$$
For $\theta\le\pi/4$, $\Phi(\theta)\le C(\theta+\sum_a\min(1,\theta/a))$. Hence $\theta_1\ge c\delta$ with some absolute $0<c<1$. The number $N(\theta)$ of positive-side angles up to $\theta$ is bounded by $2\Phi(\theta)/\pi$. Summing reciprocal angles by integration,
$$
 \sum_j\frac1{\sin\theta_j}
 \le C\left[m+1+\int_{c\delta}^{\pi/4}
              \frac{\Phi(\theta)}{\theta^2}\,d\theta\right]
 =O(\delta^{-1}).
$$
To see the last estimate, each factor costs at most $C(1+\log(a/\delta))/a$ by splitting at $a$. The linear term costs $O(1+T)$.

The derivative of phase of the block determinant is a sum of positive kernels of height at most $2/\sin\theta_j$ for each of the two reflected poles. It bounds the peak proper delay by positivity, as in the [free-order proof](free.md). The normalization rescales delay by $\sqrt{3M_2/M_0}=1+O(\delta^2)$. This proves $D=O(e^T)$.

Taking $T=L/2+C_0$ for a sufficiently large fixed constant makes $1-R\le\varepsilon$, $D=O(\varepsilon^{-1/2})$ and gives the claimed count. All limits are for static ideal spectra. The construction places no bound on precision of the polynomial data, finite-temperature drift, mean dwell time of the probes or the cost of a circuit with these poles.
