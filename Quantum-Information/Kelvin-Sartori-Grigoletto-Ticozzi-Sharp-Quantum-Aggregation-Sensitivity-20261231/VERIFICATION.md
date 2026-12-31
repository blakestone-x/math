# Verification

Author proof frozen December 31, 2026. Two independent analytical reviewers passed the original theorem and integrated sharp selectable-reference coefficient; the sharper spectral bound was also independently derived by one reviewer. An additional independent reconstruction established exact sharpness of the spectral coefficient for every fixed reference by a Perron-vector entangled input, and a further reviewer checked this refinement. No computational test or formalization is claimed.

Analytic checks in manuscript:
- positivity/Choi factorization characterizes every CPTP right section;
- direct-sum input diamond norm takes the maximum over block restrictions;
- matrix-unit polarization and singular-value decomposition establish the upper bound with environment dimension b;
- the reference eigenvalue-weighted matrix-unit bound refines the coefficient to the spectral norm of the all-ones matrix minus diag(reference eigenvalues), giving exact minimax b−1/b;
- both lower bounds follow by CPTP norm contractivity;
- measure-and-prepare example computes the exact section diameter via complete trace duality;
- separate coherence example and full-fiber comparison are explicit channel/state constructions.

Primary source directly checked: arXiv:2612.48136v1, Corollary 2, Proposition 4, Section VII. Prior factor-state construction directly checked: arXiv:2307.06319v2, §IV-A Eqs. (9)–(10), Theorem 1. Related controlled and approximate Lindblad reduction references included. No novelty claim for these underlying tools.

No formal proof assistant compilation or external peer review claimed. No numerical experiment required for the theorem.
