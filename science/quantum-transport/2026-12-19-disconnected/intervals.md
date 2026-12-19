# Joint budgets for probes, modes and constant swap intervals

Use the [matching model](matching.md), allowing at most $N$ probes with at most $M$ total probe modes. Budget at most $B$ consecutive intervals partitioning the **whole** energy line. Within each interval use a single constant permutation of modes made of disjoint swaps and reflections. Count an interval once regardless of how many disjoint swaps it carries. Retain one mode at each lead and at most one internal neighbor for each probe.

**Proposed sharp order.** For upper budgets $M\ge N$ and $\min(N,B)\to\infty$, the optimal shortfall from the matched reciprocal ceiling satisfies
$$
 \boxed{\Delta_{N,M,B}\asymp \max\{N^{-2},\,M^{-1/2},\,B^{-2}\}.}      \tag{1}
$$
With the additional requirement of one mode per probe the corresponding order is
$$
 \boxed{\Delta^{(1)}_{N,B}\asymp\max\{N^{-1/2},\,B^{-1/2}\}.}          \tag{2}
$$
Both conclusions apply at exact heat $Q_*$ and under the cap. The lower bounds permit all positive probe temperatures. The designs have every probe temperature strictly between 1 and 2, and each probe contacts just one lead.

The difference between (1) at $M=N$ and (2) is that (1) can group modes into fewer than $N$ independently balanced reservoirs. It can use order $N^{1/4}$ intervals at that mode budget while maintaining loss of order $N^{-1/2}$. With one mode per probe, order $N$ intervals are necessary at the same loss.

## Lower bounds

There are at most $2B$ probes contacting a lead on a set of positive measure. Delete components with no lead contact. The remaining graph has at most $4B$ vertices, because each component has at most two. Apply the [probe-count bound](matching.md) to at most $\min(N,4B)$ probes. The [forest diameter bound](diameter.md) gives loss at least of order $M^{-1/2}$ since the diameter is at most one and the sum of internal capacities is at most $M/2$. In the one-mode case replace $M$ in this last bound by $\min(N,4B)$. The [one-mode band construction](bands.md) attains (2), using a sufficiently small constant times $\min(N,B)$ as its working count.

## A shell for each share

We show that the joint construction of [the matching proof](matching.md) with $h=1/k$ needs only $O(k)$ constant swap intervals. Keep the original bins, full-bin means $(\xi_i,\zeta_i)$, multipliers $\alpha_i$, assignment of shares to groups, and two probe logits in each group. In particular the unshifted chord $L$ for lead $l$ goes through both full-bin means of the corresponding group. We use the notation and estimates of that proof, including its $r_i,u_i,w_i,\ell_i$.

In a bin $i$ with ideal absolute density $f=|j_l^*|$ partition the mass into shares in the proportions $f_i$ assigned to the groups. Give each share its own set $S_i$, consisting of at most two intervals, with
$$
 \int_{S_i} f=f_i|J_i|,\qquad \int_{S_i}(x-\xi_i)f=0 ,
 \qquad J_i=\int_i j_l^* .
$$
Here and below the group index on $f_i,S_i$ is implicit. These sets are disjoint up to endpoints. Indeed the centered absolute moments to the left and right of $\xi_i$ agree. Starting at $\xi_i$, expand the left and right intervals so that each captures the same amount of its centered absolute moment. As this common amount increases, the mass grows continuously from zero to $|J_i|$. The density is positive in the interior by the removal of current zeros. Cut at the successive cumulative share masses and take consecutive differences. The resulting sets are the shells used in the one-mode band construction.

There are at most four shares per group and $O(k)$ groups. A single bin may support many groups. The estimates below are uniform in all positive shares, however small.

## The second-order cancellation survives restriction

On $S_i$ write $\mathbb E_S$ for expectation under normalized $f$. Write $\mathbb E_i$ for the analogous full-bin expectation. The two means of $x$ coincide, and $L$ is affine. Therefore
$$
 \mathbb E_S(L-Z_l)=\zeta_i-\mathbb E_S Z_l
                   =\mathbb E_i Z_l-\mathbb E_S Z_l=O(\ell_i^2).       \tag{3}
$$
Indeed expand $Z_l$ at $\xi_i$. The constant and linear terms cancel and the second derivative is uniformly bounded by [the contact estimates](../2026-12-19-resource-rates/resources.md), equation (12). The full-bin estimate $|L-Z_l|\le s_i\ell_i$, with $s_i=\sup_i |L'-Z_l'|$, still holds pointwise.

In the original lead sign convention let $j'=F(a_l)-F(L+\sigma)$ on this shell, where $\sigma=0$ on the hot side and $h^2$ on the cold side. Set
$$
 J'_{i,S}=\int_{S_i}j',\qquad
 \xi'_{i,S}=\frac{\int_{S_i}xj'}{J'_{i,S}}.
$$
The pointwise relative error estimate of the matching proof gives the required sign and
$$
 |\xi'_{i,S}-\xi_i|
 \le C\ell_i(s_i\ell_i+h^2)/r_i
 \le C h^2u_i^{5/2}.
$$
For the farther member $j$ of a pair with $u_j>4u_i$, the same proof of its equation (6) gives
$|\xi'_{j,S}-\xi_j|\le C h^2u_j^{7/4}$. Only the full-bin chord slope and a pointwise estimate enter that improvement.

For the mass estimate use $g=-F'$. On bin $i$ the function $g(Z_l)/f$ is $O(1/r_i)$ with derivative $O(1/r_i^2)$ by (2) of the matching proof. Thus
$$
 \left|\mathbb E_S\left[\frac{g(Z_l)}{f}(L-Z_l)\right]\right|
 \le C\ell_i^2/r_i+C\ell_i^2/r_i^2 .
$$
The first term uses (3) for the constant part of the multiplier at $\xi_i$. The second uses its variation and $s_i=O(1)$. Expanding in $L-Z_l+\sigma$, the shift costs $O(h^2/r_i)$ and the quadratic remainder costs $O((\ell_i+h^2)^2/r_i)$. By the mesh inequality $\ell_i\le Ch r_i^{1/2}u_i^{5/4}$ this yields
$$
 \left|\frac{J'_{i,S}}{f_i J_i}-1\right|\le C h^2 w_i,
 \qquad w_i=u_i^4/r_i .                                           \tag{4}
$$

Now keep each group's prescribed particle and energy moments $J,JX$ on each lead, reversing the cold sign as in the cone construction. Solve for the two actual masses $q'_i,q'_j$ using the shell means in place of the full-bin primed means. Equation (8) of the matching proof gives the same relative error $O(h^2w_i)$ at bin $i$. Its algebra depends only on the two mean estimates above and the original separation bounds. Specifically when $u_j>4u_i$ the term propagated from the other mean is bounded by $C h^2 u_i u_j^{-1/4}$. For $u_j\le4u_i$ it is bounded by $C h^2 u_i^{5/2}/r_i$. The prescribed mass has magnitude $f_i\alpha_i|J_i|$. Consequently (4) implies
$$
          0<\frac{|q'_i|}{|J'_{i,S}|}
                  \le \alpha_i(1+C h^2 w_i)\le1
$$
with the original sufficiently large fixed slack constant. The extremal constants are independent of the shell mass. The corrected signs agree with the actual contact signs after restoring the cold convention.

## Full swaps and the count on the entire line

On a shell use $|j'|$ as a positive density. Select mass $|q'_i|$ with mean $\xi'_{i,S}$ by sliding a window of this mass in the cumulative mass coordinate on the shell. The leftmost and rightmost windows bracket the full mean. The first moment of the sliding window varies continuously, since the quantile is bounded and integrable. Pulling the window back to the shell uses at most two intervals. Full swaps on these intervals implement the corrected contact exactly. No two assignments on the same lead conflict.

For a group the internal exchange on $[X-h^2/2,X+h^2/2]$ has positive full-swap mass at least $c h^4$ on **each** half, as in the matching proof. Use $m=\lceil J/(c h^4)\rceil$ parallel mode pairs. With the same sliding argument choose one subinterval of mass $J/m$ with mean $X$, since the extreme windows lie on opposite sides. Swap all $m$ pairs simultaneously on this subinterval. Its endpoints count only once. The interval lies inside the direct band with uniform clearance for large $k$. Different groups use disjoint vertices and can overlap arbitrarily.

Each group thus needs at most eight external pieces and one internal interval before the exact-heat correction. It uses $O(1+J h^{-4})$ modes. Summing gives $O(k)$ probes, $O(k^4)$ modes and $O(k)$ consecutive intervals of full swap patterns. The internal and external moments agree exactly at each probe. The two lead totals are precisely the prescribed totals of the matching construction.

For exact heat use the same final mixture with the direct-only swap on negative physical energy. Its weight is $O(h^2)$. Outside the direct band split the current schedule at its endpoints and at physical energy zero. On each resulting interval there are two alternative patterns on at most four terminals. Use [finite purification](../2026-12-19-current-projection/README.md), section 2, restricted to these alternatives on this interval. There are at most 28 additional cuts there. Inside the direct band, at positive physical energy, the extra control reflects everything. Thin the direct swap and each group's simultaneous internal block independently on their own whole intervals. One sliding window retaining the required mass fraction and mean suffices for each, since the gap in each block has fixed sign and all parallel copies have identical gaps. This retains $O(k)$ total cuts and preserves the required heat and balances.

Finally choose $k$ as the integer part of a sufficiently small constant times $\min\{N,M^{1/4},B\}$. The resulting loss $O(k^{-2})$ proves the upper estimate in (1). The rate counts ideal constant permutations. It establishes no bound on how sharply a physical scatterer must change between adjacent patterns.
