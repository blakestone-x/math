# Two moving probes always have the six-thirteenths loss

Use [the moving model](../2026-12-20-moving-cut/cut.md) with two floating probes and arbitrary fixed positive integer mode counts at the two leads and the probes. As in that model the scatterer may be programmed in time without driving charges or energy sidebands. The positive densities have no ratio restriction.

**Proposed theorem.** For every fixed $T_H>T_C>0$ and these resources,
$$
       C-\frac{P_{\max}(\delta)}{D(\delta)}
                                  \asymp\delta^{6/13}
                           \qquad(\delta\downarrow0).
$$
For one mode per terminal, in particular, the limiting coefficient relative to $D(\delta)$ is four, exceeding [the steady optimum of three](../2026-12-19-directional-law/law.md).

The [attracting programmed cycle](../2026-12-20-programmed/programmed.md) gives the constructive bound. For the obstruction use the [forced three-probe proof](forced-three.md), with two substitutions.

* Designate a larger lead $L$, breaking a tie arbitrarily, and the opposite lead $J$ of count $m$. The first layer of modes has four terminals. Every maximizing cut splits them evenly, so exactly one probe joins $L$. This is the partition property needed in Section 3. The gradient in Section 2 works for any finite number of probes and the group containing $L$ again has exactly one internal edge in Section 6.
* In Section 4 the two capacities from $L$ and its accompanying probe $i_0$ to $J$ are now $m$ and $\min(m,n_{i_0})>0$. Their sum still exceeds $m$. On the common part of the two occupation intervals their combined intensity is at most $m$, by the occupation-level projection. Thus at each energy on the indicated scaled interval the deficit from full capacity in absolute particle current density, summed over these two pairs, is at least
$$
        \min(m,n_{i_0})\,\min\big\{
              |F(\ell_L)-F(\ell_J)|,\,
              |F(\ell_{i_0})-F(\ell_J)|\big\}.
$$
This is bounded below by a positive constant times $1/q$. Both prices reward this current by a factor bounded below away from zero on an energy interval of length comparable to $1/q$. Hence the integrated loss contradicts leading saturation. This proves the same displacement condition (7).

With these changes the cross-pair loss and the internal bounds are unchanged. They give the supporting deficit of order $q^{-6/13}$ and the same power conversion, as asserted.

This is an AI-assisted mathematical derivation for independent review.
