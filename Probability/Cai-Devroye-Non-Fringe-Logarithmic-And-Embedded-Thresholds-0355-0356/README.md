# Cai–Devroye 2017: exact non-fringe coverage and deletion-embedded subtree thresholds

**Independent internal mathematical audits PASS.** Two further Section 6 questions are addressed. For simultaneous occurrence of all possible small non-fringe trees, the full first-order logarithmic threshold is determined (when the threshold constant is infinite, the logarithmic-scale ratio is zero; finer sublogarithmic scale is open). For the largest complete deletion-embedded r-ary subtree, we prove two-point height concentration for any critical finite positive variance offspring distribution, including infinite r-th moment, with explicit recursion. An earlier result on the distinct contracted/topological register notion is credited.

- [Coverage proof PDF](coverage.pdf), [LaTeX](coverage.tex), [audit](coverage-audit.md).
- [Deletion-only embedded proof PDF](embedded.pdf), [LaTeX](embedded.tex), [audit](embedded-audit.md).
- [Three companion Section 6 results, Poisson approximations and counterexamples](../Cai-Devroye-Fringe-and-Non-Fringe-Limit-Laws-0346-0347/README.md).
- [Primary source, Cai–Devroye, 2017](https://alea.impa.br/articles/v14/14-29.pdf).

No external peer review or Lean formalization claimed; priority provisional.

## Prior-art distinction (23 Dec 2026)
[Kortchemski–Vetter (July 2026), Theorem 1.3](https://arxiv.org/html/2607.22291v1#Thmtheorem1.3) proves two-point concentration for a prescribed complete r-ary prefix followed by grafting trees **only at its leaves**; every internal vertex must have exactly r children. Its unconditioned occurrence probability is μ_r^((r^h−1)/(r−1)). The present deletion-embedded question permits deleting surplus children at *any* internal vertex; its occurrence probability is the recursion P(Bin(ξ,p_h)≥r), even if μ_r=0 and P(ξ>r)>0. Where surplus children are impossible the notions coincide and the corresponding prior result is credited. The 2021 register result uses a different contraction/embedding convention.
