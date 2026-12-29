# Compensation beyond maximal projected atoms

**Internally independently audited results for nonminimal residuals; not a general solution.**

Two larger shape classes admit an odd-coset compensation theorem without assuming a maximal projected atom or total h: c−1 repeated γ projections with three distinct binary specials of arbitrary exponents; and a rank-two maximal atom in an index-two direct summand plus one outside singleton. A projected zero block of size one or two also suffices by known quotient results.

Valid residual examples with larger shortest blocks and no common zero-block index rule out two naive reductions. All still satisfy the desired compensation; no global rank-three counterexample or proof.

- [Complete statements, proofs and examples](proof.md)
- [Exact example verifier](verify-examples.mjs) and [actual output](verification.json)
- [Reproducible residual search](residual-search.js) and [actual exact-count output](residual-search-output.json) (larger finite search, not a theorem)

Two independent cold audits of the new families passed. The unrestricted nonminimal case is open.

**Literature status clarification (29 December 2026).** A later preprint by Gao–Geroldinger–Wang–Zeng, [arXiv:2611.24775v6](https://arxiv.org/html/2611.24775v6), revised December 20, proves exact Davenport constants for fixed-rank homocyclic groups at all sufficiently large exponents (Theorem 1.2). The first part of its Proposition 9.1 proof in §9.1 directly implies that, for any fixed rank s, sufficiently large n satisfies ν(C_n^s)=s(n−1)−1, including rank three. The general nonhomocyclic rank-three question and cases not covered by that eventual result are distinct. This manuscript concerns its particular lifted configurations, exact index-two subset-sum coverage and/or selected-flag obstruction, not a proof of the already established eventual homocyclic result. Its scoped mathematical statements are unchanged. We checked the updated primary implication, not independently replayed the entirety of Theorem 1.2.
