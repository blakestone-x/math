# An isolated logarithmic reward in the actual selected process

Use either of the two [branching-selection laws](../4311-finite-height-boundary-barrier/theorem.md). Let \(K-3\log_2 L\to y\) along integer thresholds, \(L=\log_2N\), \(W\) be initial additive mass, and \(Q_N=W/L^2\). Condition on the actual first selected hit \(\tau\le \lfloor b_0 L^2\rfloor\) with \(b_0>0\). Let \(J\) be the winning initial root, with any measurable convention in a tie. For \(b>0\) fixed, observe the same selected sample at \(t_\tau=\tau+\lfloor bL^2\rfloor\); write \(G_{\rm all}\) for its clipped principal sine projection and \(G_{\rm oth}\) for the projection from all initial roots other than \(J\). Define the everywhere finite log ratio
\[
 \Xi_N=\log\frac{G_{\rm all}+e^{-L}W}{G_{\rm oth}+e^{-L}W}.
\]

**Theorem.** Under compact reciprocal initial mass and the indicated typical-profile rare conditioning, the law of the actual ratio is asymptotic to
\[
 \log\!\left(1+\frac{4\,2^y}{Q_N} e^{\kappa\mathcal T}V_i\right),
 \qquad \kappa=\pi^2/2.
\]
Here \(\mathcal T\) has the exponential law of rate \(\kappa\) conditioned to be at most \(b_0\); \(V_i=\sum_{d\ge0}2^{-d}\sum_{j\le P_i(d)}\mathscr D_{i,d,j}\), with the [limiting winning-root packet](../4336-uniform-projection-and-winning-packet/packet.md) \(P_i\) independent of \(\mathcal T\), and fresh independent derivative variables conditional on it. The comparison is quenched in probability over typical stationary initial clouds with \(Q_N\) in a fixed compact subset of \((0,\infty)\). Equivalently, on any deterministic typical sequence with \(Q_N\to q\in(0,\infty)\) and the corresponding hypotheses below, the right-hand side is the limit with \(q\) substituted for \(Q_N\). Conditional expectations converge as well on such sequences. The theorem is about one actual entrance and a genuinely realized projection ratio. It does not compute the stationary speed correction.

## Distributional projection comparison

The [causal background theorem](../4337-causal-background-and-realized-arrival-reward/theorem.md) gives
\[
 G_{\rm oth}/W=(\pi/4)e^{-\kappa(\tau/L^2+b)}+o_{\mathbb P}(1)
\]
under the indicated rare conditioning; it applies to the actual labels throughout the observation window. The [winning-family theorem](winning-family.md) gives \((G_{\rm all}-G_{\rm oth})/(2^K/L)\Rightarrow \pi e^{-\kappa b}V_i\), jointly with the first hit time, by using the independent future of the actual winning packet at the stopping time and the same genealogy on both sides of the mass comparison. The time and packet factorization is the 4336 limit and requires no assertion of independence of competing selected branches. Their joint limits apply to the ratio because the background normalized by \(W\) has a strictly positive limiting lower bound on each fixed horizon and \(Q_N\) is reciprocal compact. Finally \(2^K/(LW)\sim 2^y/Q_N\). This yields the stated distribution and shows why the observation lag \(b\) cancels in this isolated ratio.

## Expectations and explicit scope

The [lower-tail calculation](log-integrability.md) assumes \(Q_N\) in a fixed compact subset of \((0,\infty)\), a fixed positive lower bound on the weighted initial bulk \(\nu_N([1/4,1/2])\), and \(\Pr(\tau\le b_0L^2)\ge cW2^{-K}\). These hold in stationary probability on the compact mass range by the sine shape and time law. It proves a conditional exponentially small probability that the ordinary projection is below \(c'W\), plus a tunable polynomial retention error. The full ratio is deterministically \(O(L)\) in log because the test is clipped and the added floor is strictly positive. The bad-background event consequently contributes \(o(1)\) to the conditional mean. On its complement positive logarithms have uniformly integrable tails by the actual all-descendant upper bound, establishing expectation convergence. If mixing initial clouds for an annealed expectation, impose the stated bulk and hit lower constraints explicitly; no uniform-integrability inference is made outside those constraints.

The denominator describes the old families actually retained alongside the winner, not a separately sampled counterfactual projection. The observable is intentionally regularized, not an assertion that every finite-\(N\) unregularized denominator is positive. Post-entrance labels are from the whole winning initial root, including siblings below the first-hit level; an IID law from the top cohort alone would omit that part. There is no result here about repeated cycles, overlap, a next-order no-entrance drift, or net long-run velocity.

Compare [Maillard's breakout analysis for branching Brownian motion](https://arxiv.org/abs/1304.0562) for the continuous comparison setting. The statement here is a same-genealogy one-window result for discrete selected laws. The ratio, conditional independence, and expectation step passed independent constituent audits; no external peer review or literature-priority claim is made.
