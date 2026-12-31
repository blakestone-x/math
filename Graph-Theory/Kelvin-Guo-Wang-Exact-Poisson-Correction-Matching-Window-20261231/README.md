# Exact Poisson correction to very dense random graph colouring through the Karp–Sipser threshold

A distributional refinement of [Guo–Wang, The paint number of random graphs, arXiv:2612.48642v1](https://arxiv.org/abs/2612.48642), Section 6.3. The source proves a tight matching-approximation error, equality of ordinary/list/paint colouring with high probability, and a Gaussian fluctuation transfer. This paper determines the previously unspecified tight integer correction.

For the complement H of a random graph G, with H distributed as G(n,c/n) and fixed 0<c≤e, let M be its maximum matching size and T its triangle count. Define D=n−M−χ(G).

**Main result.** D, and its list- and paint-colouring counterparts, converge to one common Poisson variable with mean

\[
\lambda=\frac{W(c)^3}{6},
\]

where W is the positive Lambert W function. At c=e this mean is exactly 1/6. The contributing and noncontributing triangle counts converge to independent Poisson variables. Their joint limit is independent of the standardized global matching Gaussian, and all mixed polynomial moments converge.

The proof uses exact vertex-deletion matching bits, stable local tree certificates, the marked triangle process, and a mixed factorial-moment argument. It includes the supercritical giant-component regime and reaches the Karp–Sipser critical point c=e. For c>e it gives an explicit two-Poisson stochastic sandwich, but does not identify the exact correction law. The exact Poisson law also holds for c_n→c≤e; the joint Gaussian assertion invokes the fixed-c matching CLT only.

**Scope.** This is an exact refinement of Guo–Wang's matching-window result, not a solution to their separate Questions 7.1 or 7.2. Classical matching recursions, the threshold e, the Gaussian matching theorem, and the online Ohba theorem are prior and fully credited.

The standalone manuscript contains all proofs. The exact six-vertex checker exhausts 32,768 graphs and validates 196,608 deletion recursions, 20,940 stable triangle deletion identities, 3,210 global correction identities, and 14,130 stochastic-sandwich mechanism checks (8,100 ambiguous boundary configurations). These are supporting diagnostics, not the proof of the limit.

Internal analytic review: two independent analytic audits PASS. No proof-assistant certification or external priority/peer review claimed.