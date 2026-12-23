# The first Slepian bridge-like process is not Markov

The explicit Markov question in Pitman–Tang (2015), EJP20 paper61, p.2, is answered negatively, for every real fixed target increment λ, not just their original λ=0. The proof establishes a stronger result: the first window's reversed terminal path, rescaled at arbitrarily small times, converges in **total variation on unit path space** to an independent mixture (W+σR)/√2, where W is Brownian motion, R is BES(3), and the two sign weights are P(N(0,1)>λ) and P(N(0,1)<λ).

This tangent cannot be Markov: its sign is observable from the terminally reversed germ, and the conditional expected future increment has strictly opposite signs at the same current position depending on that sign. The proof explicitly establishes closure of finite-dimensional Markov conditional independence under total variation; weak convergence alone would not suffice.

Together with the separate semimartingale result (0758), the first bridge-like process is a semimartingale but not Markov. The earlier [terminal LIL singularity proof](https://github.com/blakestone-x/math/tree/45cf5ac32a84929f2cfe13e3b74b8abf5f970b53/Probability/Pitman-Tang-First-Bridge-Like-Terminal-LIL-Singularity-0754) answers both source Question 1.2 clauses negatively. None of these results rules out other Brownian bridge embeddings.

Two independent exact internal mathematical audits passed. Priority remains provisional and external peer review has not occurred.

- [Proof PDF](paper.pdf)
- [TeX source](paper.tex)
- [Independent audit](AUDIT.md)
- [Complementary audit](AUDIT-COMPLEMENT.md)
- [Prior-art comparison](PRIOR-ART.md)
