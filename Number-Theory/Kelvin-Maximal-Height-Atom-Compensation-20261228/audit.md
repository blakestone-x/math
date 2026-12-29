# Internal audits and exact replay

Two independent reviewers reconstructed the earlier specific maximal-atom compensation theorem and sharp fixed-subgroup barrier. The new unified triple-special statement was then independently reconstructed by two cold reviewers. Both verified arbitrary quotient bases, well-defined correction terms when the exponent divides c, endpoint counts, the exceptional c=4 case, and the exact omission formulas. One further independently derived the maximal-height scope proof included in §3. Root independently checked the proof and group examples. No general rank-three resolution is claimed.

**Exact reproducibility.** The supplied Node-compatible checker was originally executed in a JavaScript V8 environment and independently replayed by the director: 98,304 cases for all 192 valid ordered quotient bases with b=c=4, all 16 exponent pairs and all 32 lifts; and 78,732 cases for standard basis b=c=6, all 36 exponent pairs and all 2,187 lift choices. All 177,036 exact cases matched predicted omissions, zero-sum-freeness and common odd character. The c4 nonuniform all-second-class boundary had 18,432 cases. A separate independent checker across four parameter sets sampled 131 arbitrary quotient bases, 72,736 deterministic evaluations (may repeat), including 624 c4 boundary cases; zero mismatches. Director independently ran 3,360 standard-basis deterministic lift evaluations at five parameter pairs, all with at most two nonzero omitted labels and no binary-zero label omitted. These finite checks supplement the theorem, not replace proof.

Earlier barrier audit directly checked unique full-subsequence representation and odd-coset omissions; the argument is given in the proof.

## Primary source boundaries
- W. A. Schmid, EJC 18 (2011) #P33, Theorem 3.13, maximal atom classification; reproduced in [Geroldinger–Yang, Part I, arXiv:2608.19090v1, Proposition 4.2](https://arxiv.org/html/2608.19090v1). The atom types and maximal lengths are prior; the statement here imposes height c−1.
- [Geroldinger–Wang–Yang, Part II, arXiv:2609.17127v2](https://arxiv.org/html/2609.17127v2), open problem on rank-three/homocyclic groups, Lemma 3.4 subgroup lifting, §4 Case 2 (two distinct near-complete subgroup translates). The two-translate principle is known, not claimed new.
- [Previous local omission theorem](../../Number-Theory/Kelvin-Doubled-Subgroup-Obstruction-20261228/README.md) and its Savchev–Chen rank-two antecedents.

Current primary sources and scoped prior-art searches found no identical unified lifted height-class statement. Priority remains provisional. No Lean formalization or external peer review.
