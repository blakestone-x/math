# Near-coverage compensation for maximal-height projected atoms

A new restricted structural result toward the [rank-three Emde–Boas question](https://arxiv.org/html/2609.17127v2).

Let $G$ be finite abelian, $H$ cyclic of order $m\ge2$, and $G/H\cong C_2^2\oplus C_c$ for even $c\ge4$, with $\exp G\mid c$. Let $h$ generate $H$. Suppose $T$ projects to a maximal atom of length $c+2$ with an element repeated $c-1$ times, and $\sigma(T)=h$. Then the subset sums of $h^{m-2}T$ omit points only in one nonzero index-two coset, even though the extracted sequence $h^{m-2}$ misses one element of $H$.

We obtain the exact omitted-fibre description for both uniform and unequal repeated lifts. The theorem handles every maximal projected atom of this height, including previously considered classes (c), (d*) and a special (f) case. It does not cover all maximal atoms. We also give an infinite rank-three family demonstrating that the entire original sequence can be necessary to cover the fixed doubled subgroup: direct extraction is genuinely insufficient there, although the coset conclusion holds.

[Proof and application](proof.md) · [Independent verification and prior art](audit.md) · [Exact replay](check.js) (Node: `node check.js`)

Two cold proofs of the compensated maximal-height theorem passed; exact enumerations include 177,036 cases in the supplied checker and independent boundary-case audits. This is a restricted structural strengthening, not the full rank-three/homocyclic conjecture or a claim of settled priority. Schmid's atom classification, subgroup extraction, and the two-translate idea are prior.

**Literature status clarification (29 December 2026).** A later preprint by Gao–Geroldinger–Wang–Zeng, [arXiv:2611.24775v6](https://arxiv.org/html/2611.24775v6), revised December 20, proves exact Davenport constants for fixed-rank homocyclic groups at all sufficiently large exponents (Theorem 1.2). The first part of its Proposition 9.1 proof in §9.1 directly implies that, for any fixed rank s, sufficiently large n satisfies ν(C_n^s)=s(n−1)−1, including rank three. The general nonhomocyclic rank-three question and cases not covered by that eventual result are distinct. This manuscript concerns its particular lifted configurations, exact index-two subset-sum coverage and/or selected-flag obstruction, not a proof of the already established eventual homocyclic result. Its scoped mathematical statements are unchanged. We checked the updated primary implication, not independently replayed the entirety of Theorem 1.2.
