# Volume-adaptive first-return bounds for edge-reinforced random walks

**Status:** complete, independently analytically audited proof; external review and priority remain provisional. No computation or formalization is required.

For small constant initial edge weight, on any connected rooted bounded-degree simple graph, the first-return tail is bounded by an adaptive sum of the near-root volume divided by the square root of time and an exponentially weighted distant-volume term. In particular, for polynomial volume growth of degree D, the return tail is O(n^(-1/2)(1+log n)^D), improving the recently obtained log^(3d/2) factor on Z^d for d≥2 and removing transitivity from the graph scope. The same method yields finite moments of every order p<1/2 on polynomial-growth graphs at fixed sufficiently small initial weight; on arbitrary bounded-degree graphs the smallness threshold may depend on p. Killed reversible spectral estimates give corresponding point-mass and all fixed even alternating finite-difference upper bounds.

Primary inputs: [Angel–Crawford–Kozma, arXiv:1203.4010v1](https://arxiv.org/abs/1203.4010), Theorem 2; [Merkl–Rolles, EJP 2008](https://doi.org/10.1214/EJP.v13-495), root-change density; [Basu–Dhar–Kozma–Velusamy, arXiv:2612.47168v1](https://arxiv.org/abs/2612.47168), Theorem 2, Lemmas 18–19 and Remark 1. The source localization and one-dimensional return theorem are prior, and the repository's separate [exact one-dimensional return manuscript](../Kelvin-BasuDharKozmaVelusamy-LERRW-Exact-First-Return-20261230/) is not duplicated.

A clearly separated final remark computes the exact exponent of the specified bounce-path event and the arithmetic omission in Proposition 9 of the 2012 arXiv **v1**. The final 2014 journal text was inaccessible; we do not claim it contains that omission or that the main localization theorem fails.

See manuscript.tex and VERIFICATION.md. No new exact high-dimensional return asymptotic, lower tail exponent, or result for all reinforcement parameters is asserted.
