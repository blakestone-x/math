# Exact Gaussian transition throughout the odd symmetric Hassett blowup sequence

Internally audited candidate full answer to the odd, labeled, symmetric stage question in Choi–Kiem (2026), §5.3. Let n be odd, r the integer collision cutoff (3≤r≤(n−1)/2), K the Betti-weighted cohomological half-degree, and center K at (n−3)/2.

| Regime | Limit and variance |
| --- | --- |
| Fixed r | Gaussian at √n scale, explicit ν_r; Var K∼ν_r n. |
| Diverging r=o(√n) | Gaussian at √n scale, variance n/12. |
| r/√n→c>0 | Gaussian N(0,1/12) plus c times two independent centered uniforms, at √n scale. |
| r≫√n | Triangular at scale r, variance ∼r²/6, including proportional early stages. |

For all diverging cutoffs, Var K∼n/12+r²/6; standardized Gaussianity holds exactly when r=o(√n), including fixed cutoffs. All absolute polynomial moments converge in the corresponding scaling limits. The positive forest decomposition explains the transition: unary chains yield Gaussian fluctuations; large minimal collision clusters yield the triangular contribution. Prior Kiem–Moon geometry, Li's motive decomposition and weighted GIT cohomology are credited. Even or general unequal-weight chambers are not asserted.

- [Fixed-cutoff theorem](Fixed-Late-Gaussian/README.md)
- [Proportional triangular law](Proportional-Triangular/Proof.md) and [audit](Proportional-Triangular/Audit-B.md)
- [Growing-cutoff crossover](Growing-Crossover/Proof.md) and [audit](Growing-Crossover/Audit-A.md)
- [Slow growing-cutoff completion](Slow-Growing-Gaussian/Proof.md) and [independent probability audit](Slow-Growing-Gaussian/Audit-A.md), [second reconstruction audit](Slow-Growing-Gaussian/Audit-B.md) (explicitly discloses shared conceptual overlap)

All component proofs underwent independent mathematical/source checks; no full Lean proof, peer review or priority claim. Direct registry screens found no exact prior; this is provisional. Editorial changes replace internal dependency locators with public links; no mathematical proof changes.
