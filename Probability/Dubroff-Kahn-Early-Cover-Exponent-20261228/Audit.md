# Proof review and source record

**28 December 2026 · Self-review of [The exponent for early graph coverage](Early-cover.pdf)**

This is the author's review of a proposed proof. The scripts check finite claims. The asymptotic arguments and literature comparison still need independent scrutiny.

## Prior results used or compared

| Source | Scope used |
|---|---|
| [Benjamini, Gurel-Gurevich and Morris](https://arxiv.org/abs/1011.3118), Theorem 1.1 | Exponential decay for bounded-degree simple graphs at fixed linear times. |
| [Dubroff and Kahn](https://arxiv.org/pdf/2109.01237v2#page=2), Theorem 1.1, Corollary 1.4 and Questions 1.5 and 1.8 | Exponential decay for arbitrary finite connected simple graphs. The partition and quantitative questions are explicitly stated here. [Publication record](https://doi.org/10.1214/24-AOP1699) |
| [Feige](https://doi.org/10.1002/rsa.3240060406) | General expected lower bound $(1-o(1))n\log n$ in leading order. The proposal asks for a distributional optimization and an additive $o(n)$ error. |
| [Lupu](https://arxiv.org/abs/1402.0298), Theorem 1 | Gaussian-sign and loop-cluster coupling. The paper gives its own finite enumeration for the inequality with a marked reset and possible holds. |
| [Chen, Dafnis and Paouris](https://doi.org/10.1016/j.jim.2014.09.029) | Gaussian Hölder comparison, restated and proved in the scalar form used here. |
| [Zhai](https://arxiv.org/pdf/1407.7617v1), Theorem 3.1 | Inverse local-time domination for an electrical network. Used only in Section 11. |
| Cooper and Frieze, SIAM J. Discrete Math. 18 (2005), 728–740 | Random regular first-order scale. See also [the introduction of Hartung and Klippel](https://arxiv.org/pdf/2610.26363v1#page=2). |
| [Hartung and Klippel, version 1](https://arxiv.org/pdf/2610.26363v1), Theorem 1.1 and Proposition 4.1 | Gumbel limit for typical random regular graphs, uniform over starts. Their spectral and local tree estimates supply the examples. The proposed new inequality ranges over **all** graphs of maximum degree $d$. |

The stated question numbers are from arXiv. The comparison used the public papers and available citation and bibliographic records, including a scan of work citing Feige. Index coverage and recent-paper discovery are incomplete. A stronger prior result would change the novelty assessment.

## Checks by argument

### 1. Marking and the signed product

A rooted tuple of length $k$ has intensity $\prod A_{ij}/(2k)$. Holding steps count as loops of degree two in the parity argument. A single distinguished reset gives $m+1$ different marked positions even for a periodic unmarked tuple. This cancels the divisor $m+1$. The similarity factors telescope. For a general fixed start, dividing by $\pi_x$ is essential. A biased path starting at the low-mass end rules out an unrestricted-start theorem with uniform constants for arbitrary reversible chains.

The symmetric transition matrix may have negative eigenvalues. Directly using it as a covariance can fail, for example on a bipartite graph. Instead $B=(I+A)/2$ has spectrum strictly between zero and one. For the empty principal set use determinant one. Gaussian integration, followed by the tilt, gives $W=(I+A)(I-A)^{-1}$. The factor $1-\sqrt2\exp(-G_i^2/2)$ can be negative. Absolute values enter only **after** the product identity. The sign probability alone loses a factor of order $\sqrt C$ in the rate, as the uniform rank-one example in Section 7 shows.

The fast covariance $(I+A)^2$ has diagonal at least one and norm at most four. In the longer split it is multiplied by a positive polynomial in $A^2$. Both pieces are positive semidefinite by functional calculus. Section 4.4 treats the second Hölder exponent all the way from one to infinity. A saddle-point argument at fixed variance misses the regimes in which $up\log(1/u)$ is bounded or tends to zero.

### 2. Rate limit and partitions

The path argument at $C=1$ uses both directions of time. Each internal vertex position has disjoint sets of neighbors missing from the two observed portions of the path. End positions are unpaired and cost the extra power of $z$. At $C>1$ a fresh edge at an often-visited start can change the exponential rate. Instead identify two copies there and interleave return excursions in their respective orders. The central binomial coefficient pays for doubling the degree. Only the last discoveries are used as connectors. They each occur once.

In the partition, only the one-step estimate on high degrees uses simplicity. The degrees used in reversibility are the original degrees. Removing bad vertices individually and recomputing the trace could create large transitions. The proof keeps or discards entire parts and identifies usable targets within the parts that remain.

### 3. Independent random sets

The interpolation uses a maximum over **all subsets** of a given $S$. At a maximizing subset, a bound for deleting at most $D$ targets under the original law transfers to the interpolating law. Sites outside the deleted set need not be conditionally independent. If the other draws fail to cover a target, their first missing site can be chosen before sampling the distinguished draw. Its marginal hit probability is at most $1/3$ under the interpolation. This gives the needed factor $3/2$.

The lower bound on the conditional miss probability uses resampling only draws hitting the site being avoided. A target lost in that operation had all its visits in those draws. The factor $\exp(h/(1-p_*))$ pays for this possibility. Two sites that always appear together demonstrate why controlling only the maximum size of a draw and the single-site probabilities would be unsafe.

### 4. Blocks and the additive time budget

- A record fixes only successive endpoints. Conditional bridges are independent. Endpoints are counted in both incident blocks. The overcount is $O(m/B)=o(n)$ in both length ranges.
- Smoothing costs entropy of an endpoint, bounded by $L^2$ outside an event of probability $n^{-\omega(1)}$. That exceptional event is common to all subsets. An exponential union bound over subsets at this step would fail.
- For the collision estimate the product at times $t,t+r$ is first averaged forward, then a lag $s$ is realized, then the lag is averaged backward. Reversibility costs at most $1/\pi_x$ for the whole reversed path. This is why no comparison between particular neighboring degrees appears in the return-band sum.
- At fine length $B'\le K^{1/12}$ the concentration terms have exponent at least $c n/(L^9 K^{1/4})$. The logarithm of the number of possible sets chosen from coarse records is at most $nL^3/K^{1/2}$. The ratio diverges in the required direction. The powers of two make the coarse record measurable from every fine one.
- The large-return set is deterministic. It can be traced on the original chain. The high conditional hit set is selected by the path. Applying the same trace argument to that random set would be unjustified. The proof instead uses the fine record, where its squared hit sum is $o(n/L)$.
- Only a fraction $1-o(1)$ of coarse lengths must work on a covered path. This fraction multiplies the coverage probability. An additive $o(1)$ failure estimate would be too large for polynomially small probabilities. When coverage tends to one, use the conditional **failure** probability. This resolves the other endpoint of the logarithmic estimate.

### 5. Degree cap and individual visits

For the bounded-degree extension the root-distance comparison gives a lower bound on the *cumulative* Green sum. On a good site, the tail above the tree truncation is $O(\delta)$. Nearby deficient degrees give a fixed excess in the return probability, ruling them out around a good root. At equal-degree endpoints the symmetric Green sum through an even time dominates $I/2$, including in the bipartite case.

The conditional cost of a cluster is estimated by the entropy of only $O_d(\log L)$ subsequent steps. Joint hits use the union probability of hitting the two sites as the reference. Adding two separate one-direction estimates could lose the strict gap. The constants in Section 10 give $0.76(2.02)/1.76<0.90$ and $0.01-1+0.90/0.99<0$, as required for Lemma 12.

For the examples, the ordinary and signless spectral gaps both matter. Subdividing an edge controls the ordinary form directly. A vector of small signless energy has almost constant absolute value, so restoring the removed edge cannot rescue a vanishing signless gap. Discarding a subpolynomial exceptional set of targets without a conditional probability estimate could lose the relative probability. Equation (41) is used to pay for them even after ordinary coverage is imposed.

The last section is independent of these window estimates. Its local-time argument uses normalized exponential holding times, disjoint bins of stationary weights and **several** resistance scales. A single separated set would leave a poor probability estimate on the last few discoveries. Self-transitions are erased only after accounting for the rate change.

## Next questions

1. Does the complete graph give the exact limiting rate for every sufficiently large fixed $C$? The leading equivalence leaves room for smaller corrections.
2. For fixed $d$, can one push the degree-cap estimate through all growing linear budgets? The unrestricted proof uses a one-unit fast Gaussian variance. Substituting the tree Green value into that proof changes the multiplicative coefficient. The window argument recovers it for the stated range.
3. Can the $o(n)$ error in the minimum expectation be made logarithmic, and which graph sequences attain it? A fixed $z$ limit alone is insufficient to determine that error.
