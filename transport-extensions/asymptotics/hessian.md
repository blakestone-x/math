# Curvature of the stirring fields changes the exponent

In the same covariance model replace the gradient cost by $\sum_j\int_\Omega |D^2u_j|^2\le B^2$, counting ordered derivative pairs, with the same no-slip traces. Let $S_2$ denote the supremum. Then
$$
 S_2(B)\sim \frac{B^{2/3}}{2^{4/3}J_2}.
$$
The constant below is dimension independent and strictly between zero and infinity. In particular, the logarithmic penalty disappears. The same result holds after adding any fixed nonnegative multiples of the squared first-derivative and velocity norms.

For a smooth compactly supported half-line profile f with $f(0)=f'(0)=0$, real $p>0$, define
$$
 D_p(f)=\int_0^\infty[p^{-2}(f''')^2+3(f'')^2+3p^2(f')^2+p^4 f^2]dt .
$$
Let $j(M)$ be the infimum of $\int_0^M(1+\sum f_i^2/2)^{-1}dt$ over finite lists with $\sum D_{p_i}(f_i)\le1$, and $J_2=\lim_{M\to\infty} j(M)$. Monotonicity gives existence. The estimate $\sum f_i^2\le t^3/9$ by two integrations gives $J_2\ge 18^{1/3}2\pi/(3\sqrt3)$. For finiteness take a smooth bump $\phi$ supported in $(1/2,7/4)$ equal to one on $[1,3/2]$, and $f_s=c s\phi(t/s), p_s=1/s$ for $s=(3/2)^j, j\ge0$. Its cost is $c^2D_1(\phi)/s$. Choose c small enough for the summable budget and truncate after covering M. Each covered interval contributes at most $1/(c^2s)$ to resistance.

A simple explicit enclosure follows from the continuous family $f_s=s F(t/s)/\sqrt3,\ F(t)=t^2 e^{-t},\ p_s=1/s$, with measure $ds/s$ for $s\ge4$. Since $D_1(F)=12$, its integrated cost is $\int_4^\infty 4s^{-2}ds=1$. Integrated variance is
$$
 \frac{t^2}{12}[1-(1+t/2)e^{-t/2}].
$$
For each finite M these data are admissible in the limit by truncating s, taking Riemann sums with square-root weights, cutting off far out in t and scaling amplitudes down if necessary. Exponential decay for each fixed finite list gives cost convergence under cutoff. For $t\ge4$ the bracket is at least $1-3e^{-2}$. Thus
$$
 18^{1/3}2\pi/(3\sqrt3)\le J_2\le 4+\sqrt{24/(1-3e^{-2})}\left[\pi/2-\arctan\left(4\sqrt{(1-3e^{-2})/24}\right)\right].
$$

## Two independent walls

Parseval and the forced longitudinal velocity in Section 2 of the paper give exactly the stated form D on the slab for each vertical coefficient and its longitudinal partner. The quadrature pairs attain it and the series resistance simultaneously. Write $H=(B^2/2)^{1/3}$, use $t=Hz$, $p=k/H$ and unchanged amplitudes. Cost in physical coordinates is $H^3 D_p$ on this rescaled interval. Thus the scaled budget is 2 and the scaled resistance is H times physical resistance. We show its infimum tends to $2J_2$.

For the lower bound discard frequencies $p<H^{-1/2}$ temporarily. Their summed variance on each fixed end window of length M is $O(M^4 H^{-1/2})$ since
$$
 \|f''\|_\infty^2\le H^{-1}\|f''\|_2^2+2\|f''\|_2\|f'''\|_2\lesssim(H^{-1}+p)D_p(f)
$$
and f is clamped. Near each end multiply the remaining profiles by a fixed smooth cutoff in inward distance divided by H, one up to 1/4 and zero from 1/2 onward, then extend by zero. Their combined half-line cost is at most $2(1+O(H^{-1/2}))$. Indeed the terms without cutoff derivatives have disjoint supports across walls and norm bounded by the original energy norm. Each term with j derivatives on a cutoff is bounded in that norm by $C(pH)^{-j}$ times the original norm, by the four derivative weights.

Pass along a subsequence so the two costs tend to $e_+, e_-$ with sum at most 2. A half-line list with budget e has finite-window infimum $e^{-1/3}j(Me^{1/3})$ by dilation of distance and frequency. For each fixed positive $\epsilon$ use budgets $e_\pm+\epsilon$ for all sufficiently large H. The negligible discarded variance changes scaled window resistance by o(1) for fixed M. Send H, then M to infinity and finally $\epsilon$ to zero. Convexity gives the lower bound $J_2\sum e_\pm^{-1/3}\ge2J_2$, with divergence for zero shares. Equality forces equal shares.

For the upper bound use a fixed near-optimal half-line list on $[0,M]$ at each end with cost at most $1-\epsilon$ per end. Its support fits for large H. Round each p to a nearest positive integer multiple of $1/H$, changing total cost by o(1). Cover the rest of each half by the preceding bumps with $c=1, s=M(3/2)^j\le H/2$ and frequency $\lceil H/s\rceil/H$. Each bump vanishes before the opposite wall and rounding changes frequency by a factor at most 3/2. Combined additional cost and scaled tail resistance are each $O(1/M)$ per wall. Overlap between lists only helps resistance. First choose M large enough for the slack, then send H to infinity, M to infinity and $\epsilon$ to zero. This gives the matching upper bound. Fixed lower-order penalties add o(1) in scaled units on the fixed lists. On the bumps they cost at most a constant times the existing tail bound since every physical frequency is at least one (compare horizontal derivatives). The same slack argument applies.

## Interpretation and precedents

This provides a benchmark for a designer penalizing spatial roughness of the velocity gradients. The near-wall lengths are of order $B^{-2/3}$ and a geometric family fills the gap to the bulk. A fixed finite number of horizontal frequencies bounded independently of B cannot attain this order, by the discarded-frequency estimate on arbitrarily long fixed windows. The theorem does not predict a turbulent-fluid exponent. The deterministic transport exponent reported in [Doering and Tobasco](https://doi.org/10.1002/cpa.21832) concerns a first-derivative budget and an advective equation. [Flandoli, Lange and Nobili](https://arxiv.org/abs/2611.41078) provide the stochastic setting. The present proof changes the cost on the covariance modes. No priority claim is made.
