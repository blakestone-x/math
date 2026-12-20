# How much density variation buys the square-root correction?

Use the [moving-probe model](../2026-12-20-moving-cut/cut.md), with three probes, arbitrary fixed positive integer mode counts, and fixed lead temperatures $T_H>T_C>0$. Let $P_B(\delta)$ be the sustained-power supremum with the ratio of the largest to the smallest storage density at most $B\ge1$. Allow the ideal elastic time schedules of that model. Let $D(\delta)$ be the optimal one-mode direct power at the same efficiency requirement, and $C$ the maximum mode-weighted cut separating the leads. Define the normalized loss
$$
                        L_B=C-P_B(\delta)/D(\delta).
$$

**Proposed classification.** Sort the probe mode counts as $a\le b\le c$ and lead counts as $m\le n$.

1. If $m<a$ and $m<n$, then $L_B\asymp\delta^{6/13}$ for every $B$.
2. Otherwise there are alternating maximal cuts. For each maximizing cut call the lead on the side with just one probe $L$, that probe $i$ and the opposite lead $J$. Test whether any such cut has $n_J\ge n_L+n_i$. There are only six assignments to check.
   * If none does, put $F=\delta^{6/13}$.
   * If one does, put
$$
 F=\min\left\{\delta^{6/13},
     \max\left(\delta^{13/28},
        (\delta^{29}/B^9)^{1/85},(\delta^{59}/B^3)^{1/135}\right)\right\}.
$$
In both alternating cases
$$
       \boxed{\displaystyle
            L_B\asymp\max\left\{\sqrt\delta,\ \min(F,(\delta/B)^{1/5})\right\}.}
$$
The comparison constants are independent of $B$ for small $\delta$. The unrestricted limit follows by letting $B$ tend to infinity.

In particular, in either alternating case, the square-root order is attainable **exactly when $B\gtrsim\delta^{-3/2}$**. This is a necessity as well as a construction rate. It concerns prescribed small deficits tending to zero, with an allowed ratio that may vary as a function of the deficit.

## The powers at a glance

Write $B=\delta^{-\gamma}$ and $L_B\asymp\delta^{\beta}$. Here are the alternating cases. The first two columns give the range of $\gamma$ and the last gives $\beta$. Common endpoints agree.

| Cut with $n_J\ge n_L+n_i$ | $\gamma$ | $\beta$ |
| --- | --- | --- |
| None | $[0,17/13]$ | $6/13$ |
| None | $[17/13,3/2]$ | $(1+\gamma)/5$ |
| Some | $[0,133/117]$ | $6/13$ |
| Some | $[133/117,55/48]$ | $(29+9\gamma)/85$ |
| Some | $[55/48,103/84]$ | $(59+3\gamma)/135$ |
| Some | $[103/84,37/28]$ | $13/28$ |
| Some | $[37/28,3/2]$ | $(1+\gamma)/5$ |
| Either | $[3/2,\infty)$ | $1/2$ |

For example, with three single-mode probes, leads of sizes $1,1$ have no spare modes for the simultaneous flows and leads of sizes $1,2$ allow them. Increasing every probe in this second example to two modes instead forces the nonalternating case, where $\beta=6/13$ throughout.

## Proof guide

* The [mode test](../2026-12-20-programmed/relay-modes.md) proves the stated alternation criterion. At the first mode layer, all maxima split two terminals against three.
* With no alternation the [forced-side bound](forced-three.md) applies. The matching [equal-density schedule](../2026-12-20-programmed/programmed.md) works at every mode count.
* With alternation the [density theorem](density.md) and [its construction](density-design.md) prove the claimed comparison if no cut has spare modes, as well as the square-root threshold in both cases.
* If some cut has spare modes, intersect the preceding upper estimates with the [additional construction](wide-column.md) and use the [matching lower estimate](wide-lower.md) together with the [square-root bound](../2026-12-20-programmed/root_gap.md). This yields exactly the boxed expression. The extra schedule is [locally attracting](wide-stability.md).
* Substitution gives the powers in the table. In either alternating case $F/\sqrt\delta\to\infty$ uniformly, so the threshold follows directly from the boxed formula.

These results determine orders. They leave the leading constants open. The schedules are prescribed in advance, with no switching costs or memory of the scatterer included in the model.

## A closed test for spare modes

In fact the six-cut test has a direct form. With the counts sorted as above, a maximizing cut with spare modes exists exactly when
$$
    \boxed{a\le m,\qquad n\ge m+
      \begin{cases} b,& c\le m,\\ c,& c>m.\end{cases}}
$$
Spare capacity forces $J$ to be the larger lead and $n\ge m+n_i>n_i$. Recall that each layer must be split as evenly as possible.

If $c\le m$, the singleton must have at least $b$ modes. Otherwise at layer $n_i+1$ both leads and both other probes remain, split one against three. Taking the middle probe as singleton works on every layer. Through layer $b$ the two sides have two and either two or three terminals. Above it at most the largest probe remains, and whenever that probe is present both leads are present.

If $c>m$, the singleton must have $c$ modes. Otherwise at layer $\max(m,n_i)+1$ its side is empty while the opposite lead and a probe remain. In this case at layer $m+1$ at least one other probe must be absent, so $a\le m$. Conversely, with $a\le m<c$ and $n\ge m+c$ take the largest probe as singleton. Through layer $m$ the sides have two and between one and three terminals. From $m+1$ to $c$ they have one and either one or two. Above $c$ only the larger lead can remain. In both cases the asserted count condition is therefore necessary and sufficient.
