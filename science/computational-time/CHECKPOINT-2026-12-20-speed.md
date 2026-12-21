# Review checkpoint · 20 December 2026 · Third-order speed

[Release and manuscripts](v7/README.md) · [Questions through XII](v7/CONJECTURES.md) · [Reproduction log](v7/verification.txt) · [Integrity manifest](v7/SHA256SUMS)

## Publication judgment

The [branching-walk manuscript](v7/Branching-speed.pdf) merits specialist review first. The [ordered-graph manuscript](v7/Ordered-graphs.pdf) is a second candidate. A correct proof of the proposed precision would give a rigorous explanation of a prediction discussed for roughly two decades in probability and statistical physics. A targeted literature search found explicit prior predictions and leading-order theorems. It did not establish priority. No independent referee, formal proof assistant or journal has validated this release. The responsible description at this stage is a proposed solution under stated hypotheses. We have no basis to announce a discovery about the physical origin of time.

## The two main claims

**Selection.** Let $\psi(t)=\log\mathbb E\sum_j e^{tX_j}$ for the displacements of one family. Assume independent families, at least one child per family and a positive chance of more, bounded family size and displacements, and a finite positive $\theta$ satisfying $\theta\psi'(\theta)=\psi(\theta)$ with $\psi''(\theta)>0$. Keep the $N$ rightmost children at each discrete generation. For $L=\log N$ the proposed limiting speed is
$$
 v_N=\psi'(\theta)-\frac{\pi^2\theta\psi''(\theta)}{2(L+3\log L)^2}+O(L^{-3}).
$$
This addresses the velocity part of the prediction of [Brunet, Derrida, Mueller and Munier](https://arxiv.org/abs/cond-mat/0512021), explicitly recorded in [Berestycki, Conjecture 84](https://www.stats.ox.ac.uk/~berestyc/Articles/EBP18_v2.pdf#page=78) and [Mallein, equation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103). The [higher-risk independent binary extension](v7/tails.md) uses the moment assumptions of [Bérard and Gouéré, Theorem 1](https://arxiv.org/pdf/0811.2782#page=3). Neither the fluctuation process nor genealogy follows.

**Graph.** For independent forward edges with probability $p$ set $L=\log(1/p)$, $T=np$ and $v_0=\mathrm e\exp[-\pi^2/(2(L+3\log L)^2)]$. For $T\ge L^2$ the [proposed uniform approximation](v7/graph.md) to length in edges from vertex one is $v_0T-3\log L$, with expected absolute error $O(1+T/L^3)$. A free start adds $L$ to the approximation. The rooted bound alone implies the coefficient $3\pi^2$ at $\log L/L^3$ in $C(p)/(\mathrm e p)$ predicted by [Mallein and Ramassamy, after Theorem 1.6](https://arxiv.org/pdf/1610.04043#page=6). It also gives Stone IX for every diverging $T/L^2$. When $T=L^3/(\mathrm e\pi^2)$ the logarithmic deadline loss and speed gain cancel up to bounded mean absolute error. This is an asymptotic prediction.

## The bridge between the proofs

The centered walk confined to a strip has a leading decay of order $w^{-2}$ and a transition mass between boundary bins proportional to $w^{-3}$ after compensating for the decay at durations comparable to $w^3$. Related strip methods appear in [Ding, Sun and Wilson](https://arxiv.org/abs/1504.00918). A block required to succeed at one predetermined generation can pay a logarithmic penalty at every restart. Instead we stop at a successful generation in a family of test windows. The upper bound records only the last high ancestor for any segment that climbs above the strip. The count of possible restart times is of order $w^3$. The lower bound charges lost hits to competing lineages. One separated crossing in this sum costs $w^{-3}$. These two factors balance at the same width.

In the graph the upper bound uses the intensity of candidate high ancestors. In the forest construction the lower bound must assign each actual vertex to at most one eligible parent. Ignoring those collisions would give an unjustified independent-tree approximation. A second lower route [counts repeated meetings](v7/overlaps.md) directly. The two routes share strip estimates. Neither graph route proves the independent-particle theorem merely by transferring a speed expansion.

## Attempts to break the argument

- The retained suffix can start from a particle unrelated to the original record. This is an overcount. Its endpoint and elapsed time still give a telescoping weight. Inspect [the record list](v7/binary-upper.md) and the analogous [Poisson argument](v7/records.md).
- Conditioning on the previous test window's failure would change the next window's distribution. The [stopping rule](v7/binary-lower.md) needs only the unconditional failure estimate for each window from the block start. Check the same issue in [the forest construction](v7/forest.md).
- A lattice law can miss a narrow target. The [walk lower bound](v7/branch-kernel.md) chooses a sufficiently wide fixed terminal interval. For unbounded jumps, exponential tails do not imply bounded conditional overshoots. [The proposed correction](v7/tails.md) uses unconditional estimates. Review these signs separately.
- A universal next constant determined by the mean measure fails. The [exact duplication coupling](v7/replicas.md) shifts the residual width by asymptotically $\log 2$ even with identical mean measures.

## Evidence and adverse outcomes

Six diagnostics ran twice with matching output, including 528 rational strip identities, 348 eligible-parent tests, six exact stationary chain computations, 163,840 graph deletion comparisons and a rational check of the [qubit bound](v7/quantum.md). The latter strengthens a lower bound to 2.0054616 for the lower limit of noise strength times the number of batches. The quantum argument still depends on the prior reduction and amplification results.

Both particle laws in the simulation are related by the duplication identity. The shifted formula was closer at all twelve larger settings and still too fast at every one. At $N=2^{38}$ the smaller speed error was 0.0002768 against a between-run standard error of 0.0000186. Finite observations leave the bounded residual undetermined.

The [finite placement follow-up](v7/finite-placement.md) integrated edges across a cut and retained the discrepancy in the previous release. The loss at 13,519 vertices was 2.0231 (SE 0.0218) against 1.1447. At 875,341 vertices the loss was 1.0873 (SE 0.0549) against 0.6051. The initial monotone trend did not replicate. Avoid extrapolating an asymptotic approximation to these sizes. The [continuum optimizer](v7/support.md) is a separate question. The proposed [pivotal fraction law](v7/pivots.md) depends on earlier critical results and also exhibits substantial finite deviations.

## Next problem

Obtain an independent line-by-line review of the bounded theorem, in particular the factor $w^{-3}$ in the competitor sum, before expanding its scope. For the next mathematical target, determine whether the bounded width residual converges separately in the independent Bernoulli example and in the ordered graph. [XI and XII](v7/CONJECTURES.md) state distinct, falsifiable versions. For the operational time program, ask which required tasks can actually be certified from interventions. Assigning one mandatory round to every vertex is already an assumption about allowable operations.
