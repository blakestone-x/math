# Effective center-to-selected-cut nearest-pole dominance

For the ordinary Eulerian square on $u=-\log(-x)$, this proves **absolute nearest-pair dominance for every $n\ge1121$ and every $-12\le u\le0$**. Together with the [effective outer negative window](effective-negative-window-12.md), it proves dominance on the whole continuous interval $-2\sqrt n\le u\le0$, including the selected winding cut. Consequently all integer nearest-pair phase samples from that cut to $u=0$ have their alternating signs. This does not quantify the continuation to positive $u$, or supply the annular roots.

For $u=-v$ and positive odd $b\ge3$, denote by $R_b$ the modulus of the positive $b\pi$ pole divided by the modulus of the positive $\pi$ pole. The explicit bounds here are $\sum_b R_b<31/100$ for $0\le v\le1$ and $\sum_b R_b<1/1000$ for $1\le v\le12$. The endpoint $v=0$ is obtained by continuity of the individual pole ratios, whose denominators do not vanish. Since the same bounds apply to conjugates, they control the sum of absolute magnitudes from both sides relative to both nearest magnitudes.

## Effective small-coordinate tilt

Use the [outer negative-window](effective-negative-window-12.md) notation $T=v/(1+e^v)$, $\omega=\sqrt n$, $L=\log(n/T)$, and the factorial comparison weights $w_j=(n-j)!(j+1)^nT^j$ with log-ratio
$$
\ell(x)=n\log(1+1/(x+1))-L+\log(n/(n-x)).
$$
In this section take $1\le v\le12$. The facts needed for the new constants are
$$
L>8.29,\qquad L/\omega<.501,\qquad (L-v)/\omega<.222.
$$
The first holds because $T<7/25=.28$: its maximum for positive $v$ is at $e^v(v-1)=1$, where $T=v-1<.28$ by $e^{1.28}>25/7$. For the second, $L$ is maximized in this interval at $v=12$, since $T$ is unimodal and $T(12)<T(1)$. The upper bound then follows from $\omega\ge33$, $\log(1089/12)<4.51$, $e^{-12}<.001$, and that $(12+\log(\omega^2/12)+.001)/\omega$ decreases there. The third uses $\log n/\omega<7/33$ and $\log(1+e^{-1})<.314$. For $1\le v\le4$ the same monotonicity and endpoint argument give the extra bound $L/\omega<.3$, using $\log(1089/4)<5.61$ and $e^{-4}<.019$.

There is a unique zero $r$ of $\ell$ in $(0,n/8)$, because $\ell(0)>0$, $\ell(n/8)<8-8.29+\log(8/7)<0$, and its derivative is negative there. Set $R=r+1$, $\sigma=R/\omega$, $m=r+1/2$, and let $j_0$ be the nearest integer to $m$. As before,
$$
n/L-1\le R\le n/(L-.2),\qquad
\sigma>1.9,\qquad \sigma>3.3\ \ (1\le v\le4).
$$
Here the log correction is below $.2$, and the last two assertions follow from the respective upper bounds on $L/\omega$. In particular $R/n<.124$. On $|x-r|\le 5\sigma+.5$ one has $-\ell'(x)>.7/\sigma^2$ using $x+1<1.16R$, $x+2<1.176R$, and $1/(n-x)\le2/n<2/((8.09)^2\sigma^2)$. For $|x-r|\le3\sigma+.5$, $-\ell'(x)<1.25/\sigma^2$. In $1\le v\le4$ one can use $-\ell'(x)<1.16/\sigma^2$ on $|x-r|\le2\sigma+.5$. Both upper bounds follow from $x+1\ge R-|x-r|$, and $\omega\ge33$, $\sigma>1.9$ or $3.3$.

Set $z=(j-m)/\sigma$, $d=(j_0-m)/\sigma$. As in the outer window, summing the exact continued slopes bounds $w_j/w_{j_0}$ above by $e^{-.35(z^2-d^2)}$ for $|z|\le5$ and at the first step beyond each boundary. The lower weights on $|z|\le3$ are at least $e^{-.625(z^2-d^2)}w_{j_0}$, or $e^{-.58(z^2-d^2)}w_{j_0}$ for $|z|\le2$ in the smaller $v$ range. In each lower bound multiply by the following additional factor for the actual Eulerian coefficients:
* For $4\le v\le12$, the whole core $|z|\le3$ has Eulerian factor greater than $.72$. Indeed $\rho=(3\sigma+.5)/R<3.264/\omega$ gives $n/(j+1)\ge(L-.2)(1-\rho)>L-.926-.099v$. The first alternating term error is bounded by $(n+1)e^{-n/(j+1)}<1.001v e^{.926-.901v}<.28$, decreasing for $v\ge4$.
* For $1\le v\le4$, the whole core $|z|\le2$ has factor greater than $.365$. Now $\rho=(2\sigma+.5)/R<2.152/\omega$, hence $n/(j+1)>L-.68-.066v$. Then $Te^{.066v}<.32$: for $v\le2$ use $T<.28$, while for $v\ge2$ use the decreasing $v e^{-.934v}$. The bound $(n+1)e^{-n/(j+1)}<1.001\cdot.32e^{.68}$ gives the claim.
* On the left half $-2\le z\le0$ for $1\le v\le4$, use the better $j+1\le R+.5$ and $L/\omega<.3$, giving $n/(j+1)>L-.246$. Thus the factor is greater than $.64$, by $1.001\cdot.28e^{.246}<.36$.

These first-term errors give lower bounds, not merely formal asymptotics: the later Eulerian alternating terms are decreasing in absolute value, because their successive ratios are also bounded by $(n+1)e^{-n/(j+1)}<1$.

The normalized upper second-moment cost from the tails $|z|>5$ is less than $.01\sigma$ in units of $w_{j_0}$, with moment measured as $z^2$. Until $j=\lfloor n/2\rfloor$ on the right or $j=0$ on the left, the monotone continued log-ratio after the first point beyond the core gives a geometric ratio at most $e^{-3.5/\sigma}$ per step. Combining with the first-point bound and comparing the subsequent decreasing moment sum to its integral gives an upper limit
$$
2e^{-.35(25-1/(4\sigma^2))}
 (25+\sigma(25/3.5+10/(3.5)^2+2/(3.5)^3))<.009\sigma .
$$
This is the same Gaussian-to-geometric estimate as the outer proof. For the remaining right tail, $\ell'(x)$ has at most one sign change, from negative to positive, on $[0,n-1]$, since the sign is determined by the strictly decreasing difference $n(n-x)-(x+1)(x+2)$ with opposite sign. As $\ell(\lfloor n/2\rfloor)<0$, the weights from that index to $n-1$ are first decreasing, then possibly increasing. Their maximum is at an endpoint. The first endpoint has ratio to $w_{j_0}$ at most $e^{-9\sqrt n}$: the first right point beyond $m+5\sigma$ is below $.145n$, leaving more than $.354n$ geometric steps to $\lfloor n/2\rfloor$, with $\sigma<.124\sqrt n$. The last endpoint has ratio at most
$$
\exp[n(1+\log(2L)-.87L)]<e^{-3n}
$$
by the factorial bound, $R\ge n/L-1$, $L/n<.501/33$, and $n-1-j_0>.87n$. The exponent comparison uses $L>8.29$ and $\log(16.58)<3$. Thus the total remaining right-tail second moment is bounded by $n^3e^{-9\sqrt n}/\sigma^2<.001\sigma$.

The full upper lattice Gaussian moment obeys $\sum z^2e^{-.35z^2}<4.30\sigma$ by Poisson summation as in the outer window. The ratio of each nonzero Fourier term to the integral is $(1-2ak^2)e^{-ak^2}$ with $a=2\pi^2\sigma^2/.7>30$; the rational inequality in the replay includes the whole Fourier-error series bound. Likewise, the centered truncated Gaussian lower sums on $|z|\le3$ with exponent $-.625z^2$, or on $|z|\le2$ with exponent $-.58z^2$, are above $2.23\sigma$ and $2.17\sigma$, respectively, by the Gaussian Poisson bound and subtracting the two outer tails by an integral-plus-endpoint estimate (use $\sigma\ge1.9$ and $3.3$, respectively). At $-2\le z\le0$ the latter lower sum is above $.81\sigma$: the decreasing half-Gaussian lattice sum is at least its integral to 2 minus $1/\sigma$ after dividing out $\sigma$. In fact the first lattice point after 0 in the reflected variable is less than one mesh step from 0, and its left rectangles bound the integral from that point to 2. The omitted integral after 2 is at most $e^{-2.32}/2.32$.

Putting the inequalities together, the actual mean $\eta$ and variance $V$ of the positive coefficient tilt satisfy
$$
\eta<(107/100)n/(L-.2),\quad
V<\begin{cases}
 5n/(L-.2)^2,&1\le v\le4,\\
 3n/(L-.2)^2,&4\le v\le12.
\end{cases}
$$
In detail the upper normalized second moment around $m$ is bounded by $4.30e^{.35/(4\sigma^2)}+.01$ before dividing by the normalized lower mass. The lower mass is at least $.72\cdot2.23$ in the second range, or $.365\cdot2.17+(.64-.365)\cdot.81$ in the first range. These give $\mathbb E((J-m)^2)<3\sigma^2$ or $5\sigma^2$ by the exact replay. Also $\eta\le m+\sqrt5\,\sigma<(107/100)R$ since $\omega\ge33$.

## A small-coordinate gain inequality and full pole comparison

For $v>0$, set $a=\alpha_i/T$ for a root $-\alpha_i$ of the negative-rooted factorial polynomial. The [exact relative pole product](effective-cut-pole-overlap.md) is $R_b=S_b^{-2}\prod_i h_b(a)$ where $S_b^2=(v^2+b^2\pi^2)/(v^2+\pi^2)$. Let
$$
G_b(v)=\frac12\log\frac{1+v^2/\pi^2}{1+v^2/(b^2\pi^2)}.
$$
Every positive log cost is at most $(9/2)G_b(v)\,a/(1+a)^2$, including small $v$. For $a\ge2$ there is no positive cost; for $1/2\le a\le2$ use $\log h_b(a)\le G_b(v)$ and $a/(1+a)^2\ge2/9$. For $0\le a\le1/2$ write $q=2a-a^2\in[0,1]$, $A=v^2+\pi^2$, $B=v^2+b^2\pi^2$. Then
$$
\log h_b(a)=\tfrac12\log\!\left(\frac{B-v^2q}{A-v^2q}\frac AB\right)
$$
is convex in $q$, equals zero at 0 and $G_b(v)$ at 1. It is therefore bounded by $qG_b(v)\le2aG_b(v)\le(9/2)G_b(v)a/(1+a)^2$. The sum of these costs is at most $(9/2)VG_b(v)$.

At least $M=n-1-5\eta$ factors satisfy $a\ge4$ and give suppressions of at least
$$
\frac{4v^2}{9v^2+\pi^2}\frac{(b^2-1)\pi^2}{v^2+b^2\pi^2}
$$
each in their logarithms, using $\log(1-x)\le-x$ in the exact relative pole product. They are disjoint from all positive costs. Concavity of $\log$ gives $G_b(v)\le\tfrac12(1-1/b^2)\log(1+v^2/\pi^2)$. Thus the total log product divided by $(1-1/b^2)$ is at most
$$
-M\frac{4v^2}{9v^2+\pi^2}\frac{1}{1+v^2/(9\pi^2)}
  +\frac94 V\log(1+v^2/\pi^2).
$$

For $1\le v\le12$, the [exact replay](effective-central-negative-verify.py) covers all $v$ by 22 closed half-unit intervals $[a,b]$. On each, use a common lower $B_*=\max(8.09,a+\log(1121/a)-.2)$ for $L-.2$, evaluated with a rational lower enclosure to the logarithm. For the loss, take the lower endpoint in the increasing $4v^2/(9v^2+\pi^2)$ with $\pi^2<10$, and the upper endpoint in $1/(1+v^2/(9\pi^2))$ with $\pi>3.14$. For the gain, use the latter upper endpoint and $\pi>3.14$ in its logarithm. The difference between the certified negative loss and positive gain is over $.009n$ in each interval. Since $1-1/b^2\ge8/9$ for all pole indices, $\prod_i h_b(a)<e^{-.008n}$. Including $S_b^{-2}$ and bounding the sum by its decreasing integral as in the local overlap proof gives $\sum_b R_b\le7e^{-.008n}<1/1000$.

For $0<v\le1$, $T$ is increasing and $\eta$ monotone in $T$, so $\eta(T)\le\eta(T(1))<.133n$. Also $V\le\eta$ by the Bernoulli-tilt identities, and $M>.33n$. The last displayed log-product upper bound is nonpositive: divide by $nv^2$ and use the lower loss $.33\cdot(4/19)/(1+1/81)$ and the upper gain $(9/4)\cdot.133/9$. The prefactor now suffices, because $S_b^{-2}\le(10/9)/b^2$ and $\sum_{b\ge3,\ b\ {\rm odd}}b^{-2}\le1/9+1/6$. At $v=0$ each of these same summable bounds passes to the limit, with $\mathcal H_n(i\pi/2)$ nonzero. This proves the uniform bound including the central endpoint.
