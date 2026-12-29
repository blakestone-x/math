# Programmable width-dependent sharp growth in Burer–Monteiro semidefinite factorizations

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Explicit rational SDPs with a unique rank-one optimum, singularity degree d and programmable semidefinite-factor width profiles. The exact local feasible growth exponent is 2^s, where s is the supported prefix length. With unsupported blocks the augmented-Lagrangian exponent is 2^max(s,L+2), where L is the longest subsequent supported run; with no unsupported block both are 2^d.

This establishes arbitrary nondecreasing power-of-two growth staircases in suitable profiles, and a nonmonotone separation of feasible and augmented exponents. The theorem is for the constructed family at widths p≥2 and zero attained multiplier, not a universal classification or algorithm convergence theorem.

Primary source [Ding, arXiv:2612.00572v1](https://arxiv.org/abs/2612.00572) previously gives one width transition, and classical error-bound theory is credited. Two independent audits passed. Run `node checker.js` for exact symbolic diagnostics.