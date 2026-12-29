# Lower-height maximal-atom compensation

**Internally independently audited; general rank-three problem remains open.**

A fibre-lifting theorem for all three specified Schmid classes (b*), (e), and (d) with d's parameter v≥1, under a cyclic-kernel, exponent-compatible extension and total-sum hypothesis. Missing subsums after compensation lie in a single nonzero index-two coset. Nonuniform repeated lifts yield a stronger statement: at most one missing quotient fibre for b*/d, and complete coverage for e.

- [Complete statements, proofs, attribution, and limitations](proof.md)
- [Exact standalone verification](verify.mjs) and [observed results](verification.json)

The proof includes a real parity correction identified during adversarial auditing and separate resolution of small-order exceptional cases. This complements [the earlier maximal-height theorem](../Kelvin-Maximal-Height-Atom-Compensation-20261228/README.md). The 2026 general Gao conjecture disproof and historically posed rank-three/homocyclic question (updated status below) are credited explicitly; no first-discovery or external review claim.

**Literature status clarification (29 December 2026).** A later preprint by Gao–Geroldinger–Wang–Zeng, [arXiv:2611.24775v6](https://arxiv.org/html/2611.24775v6), revised December 20, proves exact Davenport constants for fixed-rank homocyclic groups at all sufficiently large exponents (Theorem 1.2). The first part of its Proposition 9.1 proof in §9.1 directly implies that, for any fixed rank s, sufficiently large n satisfies ν(C_n^s)=s(n−1)−1, including rank three. The general nonhomocyclic rank-three question and cases not covered by that eventual result are distinct. This manuscript concerns its particular lifted configurations, exact index-two subset-sum coverage and/or selected-flag obstruction, not a proof of the already established eventual homocyclic result. Its scoped mathematical statements are unchanged. We checked the updated primary implication, not independently replayed the entirety of Theorem 1.2.
