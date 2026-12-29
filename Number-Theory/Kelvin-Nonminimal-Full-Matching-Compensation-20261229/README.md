# Exceptional complete-matching compensation for long projected zero blocks

**Internally independently audited; complete exceptional branch, not all nonminimal residuals.**

For shortest projected zero block length c or c+1, consider the graph of zero-block complements (singletons or pairs). If disjoint complement blocks reach the order of the total projected sum, the sequence necessarily has a full matching of identical-sum pairs in a small-kernel decomposition. We solve the entire resulting branch, including the previously outstanding v₂(c)=2 case, by an exact four-singleton congruence and contiguous cyclic interval coverage of an index-two subgroup. Infinite examples achieve the sharp coset omission.

- [Complete theorem, proof and prior attribution](proof.md)
- [Exact interval and sharp-example verifier](verify.mjs) and [actual output](verification.json)

Two independent cold mathematical audits passed. Matching-deficient residuals, more general short-block and no-flag cases, and the unrestricted rank-three conjecture remain open.

**Literature status clarification (29 December 2026).** A later preprint by Gao–Geroldinger–Wang–Zeng, [arXiv:2611.24775v6](https://arxiv.org/html/2611.24775v6), revised December 20, proves exact Davenport constants for fixed-rank homocyclic groups at all sufficiently large exponents (Theorem 1.2). The first part of its Proposition 9.1 proof in §9.1 directly implies that, for any fixed rank s, sufficiently large n satisfies ν(C_n^s)=s(n−1)−1, including rank three. The general nonhomocyclic rank-three question and cases not covered by that eventual result are distinct. This manuscript concerns its particular lifted configurations, exact index-two subset-sum coverage and/or selected-flag obstruction, not a proof of the already established eventual homocyclic result. Its scoped mathematical statements are unchanged. We checked the updated primary implication, not independently replayed the entirety of Theorem 1.2.
