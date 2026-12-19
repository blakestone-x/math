# More heat favors the directional design locally

**Corollary.** At temperatures 2 and 1 with two probes and one mode at each terminal, write $P_R(q),P_D(q)$ for maximum reciprocal and directional power with heat cap $q$. In some open neighborhood of the direct maximum-power heat $q=Q_*$, both optima are unique up to the previous symmetries, are real analytic, use the full heat, and preserve the same ordering of active bands as at $Q_*$. Both power curves are strictly increasing and strictly concave. The **absolute directional advantage is strictly increasing and strictly convex** there. Its percentage advantage is also strictly increasing.

The following values at $Q_*$ have absolute errors below $10^{-14}$. Here $v$ denotes the unique positive optimal bias in each class. A prime means a derivative with respect to heat.

| Quantity | Reciprocal | Directional |
|---|---:|---:|
| Power | 0.37038077406153 | 0.37428424456118 |
| Marginal power $P'$ | 0.05937024008830 | 0.06712767460491 |
| Curvature $P''$ | $-0.29840056571127$ | $-0.27357511272084$ |
| Bias response $v'$ | $-1.08662149296451$ | $-0.98845259967217$ |

In particular $(P_D-P_R)''=0.02482545299043\ldots$ and $(P_D/P_R)'=0.01925512241497\ldots$ to the displayed precision up to rounding. This proof gives no numerical lower bound on the size of the neighborhood.

## Analytic continuation and global control

Use the [reciprocal root](../2026-12-19-local/frontier.md) and [directional root](../2026-12-19-directional-heat/directional.md). For each, let $L(w;q)$ be its price functional with the heat term replaced by $\lambda q$. The coordinates are the five states, five prices ending with $\lambda$, and in the reciprocal case two extra cut positions.

The band integrals are real analytic near the roots. All finite cuts are either variables or explicit intersections with nonzero denominator. The Fermi primitives at finite arguments are real analytic by integration of real analytic functions. At infinite endpoints the centered formulas use only complete moments and elementary parameter dependence. The earlier interval contraction tests imply nonsingularity of $H=L_{ww}$, so $L_w=0$ has a unique nearby analytic solution $w(q)$ through each root. The heat multipliers stay positive. The price equations give exact balance and heat. In the reciprocal problem the two cut equations retain the strict maximizing intersections, by the uniform topology check and the nonzero crossing derivatives. In the directional problem the sorting order persists. The value on this branch is attained by the corresponding permutations and equals $L$.

For states $y$ nearby, use the five prices $k(q)+K(y-y(q))$, where $K$ is the fixed matrix from the respective original root proof. In the reciprocal problem maximize also in the two cut positions by solving the two transverse crossing equations. This gives a smooth upper bound in $y,q$ with zero state gradient at $y(q)$. Its state Hessian at the original root is negative definite by the original local checks. This remains true throughout a small neighborhood by continuity. The price bound therefore gives strict local optimality for all these $q$. Equality at the optimal state requires the unique routing probabilities almost everywhere by the same strict rankings or strict matching tests as at $Q_*$.

To exclude other states use the [reciprocal global bound](../2026-12-19-two-probe-optimum/optimum.md) and [directional global bound](global.md). Fix any sufficiently small state neighborhood as above, including the allowed symmetries. Outside it, at the original cap $Q_*$ each class has a uniform power gap. At $q<Q_*$ the same gap holds relative to the original maximum by inclusion. At $q>Q_*$ multiply all currents by $Q_*/q$ by mixing the routing probabilities with the identity. This keeps the states and the probe balances.
The earlier upper bounds allow the resulting relaxed probabilities, symmetric or doubly stochastic respectively. Thus the new power outside the neighborhood is bounded by $q/Q_*$ times the old maximum less its uniform gap, with the factor applied to the difference. The branch value tends to the old maximum. This proves globality on some open interval.

## Replaying the derivative bounds

Let $u$ be the coordinate vector for the heat price. Differentiating the stationary equations gives
$$
  w'=-H^{-1}u,\qquad P'=\lambda,\qquad P''=-u^\top H^{-1}u.
$$
The [checker](sensitivity.py) imports the two root calculations, using their previously certified boxes. For each center $c$ and corresponding radius $r$, choose a rounded inverse $M$ of the center Hessian. By the mean value integral, the true root belongs to
$$
       c-M L_w(c)+(I-M[H])[-r,r]^n ,
$$
where $[H]$ encloses Hessians on the original box. Recompute a rounded inverse $M$ on the tighter box. For $\epsilon=\|I-M[H]\|_\infty<1$ there, the error in $-Mu$ for $w'$ is at most $\epsilon\|Mu\|_\infty/(1-\epsilon)$. The program checks the table against outward interval bounds. It also checks both differences quoted above, using the quotient rule for relative gain. The decimal printout in the [log](sensitivity.txt) is diagnostic. The assertions on interval endpoints establish the signs and enclosures. Continuity gives the strict properties on a common neighborhood.
