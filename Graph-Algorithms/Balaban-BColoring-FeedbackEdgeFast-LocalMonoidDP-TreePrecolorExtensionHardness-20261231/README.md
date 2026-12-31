# Faster feedback-edge b-coloring and exact diameter boundaries

- **Ordinary decision and b-chromatic number:** deterministic 2^{O(p log(p+2))} time times a polynomial, improving Balabán's 2^{O(p²)} by replacing only the small-palette branch.
- **Lists, costs and counting:** a unified finite local/global commutative-monoid forest algorithm, with hard constraints and signed costs.
- **Sharp diameter boundaries:** list b-coloring and general additive-cost optimization are polynomial through diameter four, NP-hard at diameter five even for size-two lists or binary costs. Counting is polynomial through diameter three, #P-hard at diameter four for size-two lists and for leaves-only precolors. Leaves-only precoloring decision is NP-complete at diameter at most six, as is threshold-zero binary leaf-cost optimization.

[Paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification and attribution](VERIFICATION.md) · [Executable diagnostics](verify.py) · [Output](verification.log)

Primary source: [Balabán, arXiv:2512.14390v2](https://arxiv.org/abs/2512.14390).

- [Lean local-mask counting and optimization core](Lean/BalabanMasks)
