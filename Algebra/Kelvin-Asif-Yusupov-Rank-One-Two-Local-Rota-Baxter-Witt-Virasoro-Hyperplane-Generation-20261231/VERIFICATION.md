# Verification and scope

## Mathematical status

Two independent nonauthor analytic checks passed on 31 December 2026, one by the research coordinator and another by a cold independent worker. They reconstructed the signed-index generation, multiplicative bracket operation, all nonexceptional coefficient deductions, the exceptional-index two-case construction r=2,3, the perfect central extension argument, and the reduction for arbitrary unrestricted ordinary witnesses. The direct proof is valid over any characteristic-zero field.

The earlier exploratory shortcut using pairs (m,−1) was not valid and was rejected before the final proof; the final proof deliberately uses coprime opposite indices of absolute value at least two and a separate perturbation for ±1. No unresolved proof step is used.

The author and coordinating root separately executed the exact BigInt diagnostic `checker.js`: 4 bracket identities as polynomial identities in the perturbation parameter, 8 distinct-index mixed paths, and 650 multiplicative identities. These are diagnostic checks only. The universal assertion rests on the prose proof. The package is internally audited; there is no claim of Lean formalization, journal acceptance, or external peer review.

## Prior literature and exact question

- Sania Asif and Bakhtiyor Yusupov, *Local and 2-Local Rota–Baxter and Anti-Rota–Baxter Operators on Witt and Virasoro Algebras*, [arXiv:2612.47816v1](https://arxiv.org/html/2612.47816v1), §3.2 Lemma 3.5, Theorem 3.6, Proposition 3.9, Theorem 3.10, and §6. The latter explicitly leaves unrestricted arbitrary-image rank-one rigidity open at nonzero weight. Their original scope is the complex field.
- M. Ondrus and E. Wiesner, *Modules induced from polynomial subalgebras of the Virasoro algebra*, J. Algebra 504 (2018), 54–84, [doi:10.1016/j.jalgebra.2018.01.042](https://doi.org/10.1016/j.jalgebra.2018.01.042), Proposition 2.3. Evaluation hyperplane classification is prior.
- L. Buzaglo, *Derivations, extensions, and rigidity of subalgebras of the Witt algebra*, J. Algebra 647 (2024), 230–276, [doi:10.1016/j.jalgebra.2024.02.028](https://doi.org/10.1016/j.jalgebra.2024.02.028). Adjacent finite-codimension Lie-subalgebra structure, not the classification of arbitrary linear hyperplanes avoiding generating pairs.

Rolling recent-literature and older-source screens located the target and adjacent classifications, but did not locate the exact hyperplane generation theorem or unrestricted rank-one solution. This is not a guarantee of historical priority. The exact contribution is the linear hyperplane dichotomy and its rank-one nonzero-weight application; higher ranks remain open.


