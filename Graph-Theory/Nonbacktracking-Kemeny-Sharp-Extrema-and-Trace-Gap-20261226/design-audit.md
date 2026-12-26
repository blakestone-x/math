# Independent audit of target sets and memory budgets

26 December 2026. The formula holds under the manuscript's graph assumptions. Write $A$ for a nonempty proper target set, $U$ for its complement and $y_i=1-s_i$ for the probability of using the exclusion rule. Set $z_i=d_i y_i/(d_i-1+y_i)$ and $\alpha_i=z_i/d_i$ on $U$. Use $\alpha_i=0$ on $A$ for this solve only.

## Grounding and scale

Minimize $\sum r_e f_e^2$ for $r_{ij}=1-\alpha_i-\alpha_j$ with outward divergence $\pi_i$ on $U$. The target divergences are free. Zero resistances form a forest entirely outside $A$, so no nonzero feasible variation has zero energy. The outside incidence rows are independent by connectedness. Thus the minimizer has a potential $v$ with $r_{ij}f_{ij}=v_i-v_j$ and $v=0$ on all of $A$.

Set $b_i=(\operatorname{div}f)_i/\pi_i$ and $H_i=Nv_i+\alpha_i b_i$. Then $b$ has stationary mean zero and equals one on $U$. The manuscript's current is $Nf$. The voltage and divergence equations hold with this scaling. Both $H_i$ and the continuation value vanish at targets, giving the actual first-hit equations on $U$. Pairing yields
$$\mathbb E_\pi T_A=N\sum r_e f_e^2+\sum_{i\in U}\pi_i\alpha_i.$$
For every feasible flow,
$$\sum_{j\sim i}(f_{ij}-1/N)^2=\sum_{j\sim i} f_{ij}^2-d_i/N^2\qquad(i\in U).$$
Hence the claimed centered star objective times $N$ is exactly this energy plus its flow-independent local term. Target-target edges cause no difficulty.

## Optimization

The feasible flow set is independent of $z$. Each trial cost is affine with nonpositive coefficients, so the minimum is concave and nonincreasing. For a finite nonnegative weighted sum, use one flow per target set. For fixed flows let $D_i$ be the sum of weighted star dispersions at site $i$ divided by $d_i$, omitting those terms for which $i$ is a target and leaving $N$ outside. On the unit box with $\sum z_i=k$ integral, minimizing over $z$ subtracts the $k$ largest $D_i$ among eligible sites. The two minima commute. There is a binary optimum even when ties also permit fractional solutions. The dispersions depend on the joint optimizer. Merely ranking those for one preselected walk need not solve this optimization.

## Actual probabilities

On two triangle-ended arms of length two with common target $t$, $N=20$. The outgoing currents at each eligible internal vertex are $9/20$ toward $t$ and $-7/20$ toward the triangle by the two bridge cuts. Thus each contributes a saving of $(16/5)z_i$ relative to forgetting there. Those outgoing values are forced for every feasible flow, so the other optimization terms are unchanged. Here $z_i=2y_i/(1+y_i)$ is strictly concave. Under $y_1+y_2=1$, the unique optimum is $y_1=y_2=1/2$, saving $64/15$ versus $16/5$ at a binary choice. The strict improvement $16/15$ holds with the other vertices all simple or all nonbacktracking.

More generally, for fixed trial flows and a budget on $\sum y_i$, the savings maximization is separable concave. For positive marginal price $\lambda$, optimal coordinates are $\sqrt{d_i(d_i-1)D_i/\lambda}-(d_i-1)$ clipped to $[0,1]$. If the budget covers all positive $D_i$ the remainder can be assigned arbitrarily on zero terms.

The companion script checks 252 graph, target and parameter combinations using exact arithmetic, plus ten budget cases. It compares an outgoing-arc killed Markov system against a grounded incidence system with free target divergences.
