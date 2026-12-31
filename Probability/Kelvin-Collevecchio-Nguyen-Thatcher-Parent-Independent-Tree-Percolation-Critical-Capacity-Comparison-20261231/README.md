# Capacity comparison for parent-independent tree percolation with sibling dependence

**Result.** Consider a locally finite rooted tree where each parent independently chooses an arbitrary random subset of outgoing edges. Siblings may be dependent. Suppose every sibling pair opens jointly with probability between η and Θ times the product of its individual marginals. Under either a uniform conditional third-order bound or a bounded degree, the probability of reaching any finite antichain or infinity is comparable, with explicit uniform constants, to independent Bernoulli percolation with exactly the same edge marginals.

For conditional triple bound Λ, the upper comparison constant is max(2,(1+Λ)/η); the lower constant is 1/(2Θ). With degree bound D, the upper constant is max(1,(D+2)/(2η)). In particular, if all positive marginals are at least p₀, the pair lower bound suffices: the upper constant is max(2,(1+p₀⁻¹)/η) and the lower is p₀/2, without a degree restriction.

The classical marginal electrical capacity therefore gives an exact survival criterion throughout all regimes, including criticality: survival has positive probability if and only if the adapted network has finite effective resistance. Criticality cannot in general be decided from the limiting edge probability alone.

**Method.** A local factorial moment inequality quantifies the loss between the expected count of successful children and the probability at least one succeeds. Comparing the dependent recursion to a scaled independent recursion, then inducting from a target antichain, gives the new upper bound. The lower bound is the classical weighted second-moment capacity argument. The paper provides a self-contained proof of the independent capacity comparison as well.

**Boundary.** The theorem requires full mutual independence of the random outgoing subsets at distinct parents. It does not follow from independence of only one chosen edge per parent. Examples show (i) dropping pair co-opening control can reverse survival at criticality, and (ii) on unbounded-degree trees two-sided pair comparability alone is insufficient. The constants are sufficient, not claimed optimal. No conclusion about critical random walks in random environment is made without checking the stronger hypotheses on their induced percolation.

**Source and prior.** [Collevecchio–Nguyen–Thatcher, arXiv:2612.47612v1](https://arxiv.org/abs/2612.47612), Proposition 3.2, treats strict subcritical and supercritical regimes of a related model. Lyons (1992), Lyons–Peres (2016), and Olofsson (1996) are explicitly credited for capacity, the independent and quasi-independent comparisons, and local branching dependence. The new contribution is the uniform marginal-preserving comparison upper bound in the stated class.

See `paper.tex`, `paper.pdf` and `VERIFICATION.md`. This is an independently reviewed research contribution; no external refereeing or acceptance is asserted.

Related prior: [Mathieu–Temmel (2012)](https://doi.org/10.1016/j.spa.2011.10.014) derive sharp critical-parameter bounds for distance-dependent tree percolation through moment and capacity methods. Their broader dependence classes and marginal-threshold setting are distinct from the local co-opening constrained, marginal-preserving comparison here.
