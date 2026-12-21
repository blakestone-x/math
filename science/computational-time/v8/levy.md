# Passing from unit-time selection to continuous selection

**Conditional corollary.** Consider binary branching at rate one with children starting at the parent's position. Between branchings the motions are independent copies of a real Lévy process $\xi$. Keep the $N$ rightmost particles immediately at each branching. Let
$$
   \psi(t)=1+\log\mathbb E e^{t\xi_1},\qquad
   \theta\psi'(\theta)=\psi(\theta),\qquad \theta>0.
$$
Suppose $\psi$ is finite on an open interval containing $[0,2\theta]$ and $\psi''(\theta)>0$. Conditional on the [discrete family estimate](families.md), the limiting velocity at fixed $N$ obeys
$$
        v_N=\psi'(\theta)-
           \frac{\pi^2\theta\psi''(\theta)}{2(\log N+3\log\log N)^2}
           +O((\log N)^{-3}).
$$
This also gives a second route in the standard Brownian case. The [continuous Brownian proof](continuous.md) covers rank laws outside the scope of this argument. For earlier comparisons at leading order see [Mercer, Appendix](https://arxiv.org/pdf/2412.04527#page=32) and [Mallein and Ramassamy, Section 7](https://arxiv.org/pdf/1610.04043#page=21).

## 1. Moment checks and fixed-size speeds

Use the unrestricted cloud at time one from a single parent as the offspring list for discrete selection. Its size $J$ has the geometric law on positive integers with parameter $e^{-1}$, by the pure birth equations with rate $k$ at size $k$. Conditional on the tree each endpoint has law $\xi_1$, by stationary independent increments and independence of the branching clocks. Thus the log Laplace transform of the mean measure is exactly $\psi$, and
$$
 \mathbb E\left(\sum_i e^{tX_i}\right)^2
             \le\mathbb E J^2\,\mathbb E e^{2t\xi_1}
$$
by Cauchy–Schwarz. The maximum absolute displacement has an exponential moment by a union bound. More generally the maximum absolute path excursion from any of $N$ starting points over one unit in the free trees has tail $\le\min(1,CN e^{-c z})$ at level $z$. Use the nonnegative exponential martingale of each sign for the single motion and condition on the genealogical trees. This gives an $L^2$ norm $O(1+\log N)$ and includes the case of jumps.

For fixed $N$, selection immediately after each branching has a deterministic limiting speed of the maximum by subadditivity as in [the Brownian argument](continuous.md). Couple motions by rank at integer times and at each branching, using a uniform parent rank and a common Poisson clock of rate $N$. For a common speed of all ranks one can start a comparison from the leader. Duplicate an entry only for a parent rank within the comparison population and cap it at $N$ by retaining the best. It reaches $N$ by time one with a positive probability depending on $N$, since its size grows at rate $k$ when $k<N$. The same spread contraction as in the Brownian argument, with unit intervals, applies by the excursion bound. This also extends the speed law to real times.

## 2. Paying for each overflow

Write $u_m$ for the discrete speed at capacity $m$ with the above family law. For $m=\lfloor N/(2e)\rfloor$ and large $N$ we claim
$$
                u_m-O((1+\log N)e^{-cN})\le v_N\le u_N .
$$
The upper comparison uses unrestricted trees from the $N$ actual particles for one unit. Every retained endpoint is among those unrestricted descendants. Selecting only at the end of the interval thus dominates, and iteration uses monotonicity under ordered initial displacements.

For the lower comparison let $a_i$ and $b_i$ be actual and discrete positions at the beginning of a step, ranked from the right, with $a_i\ge b_i-D$ for $i\le m$ and $D\ge0$. Run the $m$ discrete trees freely up to time one. Couple them to the actual population up to the first time their total size exceeds $N$. Match roots by rank with the offset $D$, share motions, and at each actual event with uniform source rank $I$ duplicate the corresponding comparison particle if $I$ lies within the comparison population. Pair by rank again just before using $I$. This gives each comparison particle rate one and preserves the order with the offset whenever the new size is at most $N$, since the actual system keeps the best $N$. On overflow complete the freely growing discrete trees without further coupling constraints. Their joint marginal is the unrestricted forest, as each matched particle always has its original motion and independent rate-one branching generator.

The conditional overflow probability is at most $e^{-cN}$ by the exponential moment of the sum of $m$ independent geometric counts, whose mean is at most $N/2$. In an overflowing step we still need a bound which does not involve the spread at its start. The actual $m$th endpoint is at least $a_m-U$ for a variable with conditional $L^2$ norm $O(1+\log N)$. Indeed the actual process dominates $m$ nonbranching motions from the top $m$ starts by pairing and sorting at events. This marginal tail bound needs no joint coupling to the discrete trees. One can take $U$ to be the positive drop of the actual $m$th rank. In the discrete process even one higher parent can furnish multiple children. On overflow we therefore track the **old gaps of the discrete process**. Its new leader is at most $b_1+V$ where $V$ is the maximum free excursion. It suffices to enlarge the offset by
$$
                  \mathbf1_{\rm overflow}(U+V+b_1-b_m).
$$

For completeness the discrete spread from a flat start has polynomially bounded expectation in $N$, uniformly in the step index. At a discrete restart from the leader, track a lower population until it fills all $m$ places. Its size increases by at least one with probability at least $\Pr(J\ge2)>0$ at each step until full, by following one designated family and retaining all other parents' first children. Cap at $m$ and use ordered matching. Over $h=\lceil C m\rceil$ steps it fills with probability at least $1/2$. Once full it stays full. Its minimum is at least the old leader minus the sum of the maximum absolute family displacements at each step, whose expected sum is $O(h(1+\log N))$. The discrete leader can advance at most that same sum. Even on failure the old spread increases by at most twice that sum. Iteration bounds the mean spread at every step by $O(m(1+\log N))$.

Thus the mean increase in offset per step is $O((1+\log N)e^{-c'N})$, by conditional Cauchy–Schwarz for $U,V$ and the conditional overflow bound for the old discrete spread. Sum over all steps, divide expected leader positions by the number of steps and take the fixed-$N$ limit. This proves the two comparisons with an adjusted exponent. Since $\log m=\log N+O(1)$, the proposed discrete expansion is unchanged at the stated precision. Simply bounding the probability of an overflow on a fixed time interval would not justify taking this infinite-time limit.
