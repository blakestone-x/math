# Quadratic compression lower bounds for product graph cores

Berkman and Haviv (IPEC 2025, Theorem 5 and final discussion) ask whether the near-quadratic compression lower bound for projective nonbipartite cores extends to nonprojective cores. We prove it for every connected nonbipartite product core with a truly projective factor, and establish a separate multiplicative-factor transfer. The first reduction uses one shared anchor, bipartite list inputs, and constant-size list-exclusion gadgets per vertex, avoiding the quadratic vertex blow-up of the prior edge-gadget construction. As an explicit consequence, there are nonprojective cores of arbitrarily large odd girth and chromatic number three with this lower bound. Certain disconnected target cores are covered as well.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification and prior-art notes](VERIFICATION.md)

Primary sources: [Berkman–Haviv (IPEC 2025)](https://doi.org/10.4230/LIPIcs.IPEC.2025.5), [Chen et al. (ISAAC 2020)](https://arxiv.org/abs/2009.08353), [Okrasa–Rzążewski](https://arxiv.org/abs/1906.08371), [Jansen–Pieterse](https://doi.org/10.1007/s00453-019-00578-5). The result is conditional on NP not being contained in coNP/poly, and its extension to all nonprojective cores is not asserted.
