# Sharp Bernoulli sampling phases for rank-one matrix completion with imperfect leverage information

This standalone manuscript gives exact results for fixed matrix dimensions and pre-value independent Bernoulli entry inclusion in the rank-one imperfect-leverage models of [Hariri, arXiv:2612.47139v1](https://arxiv.org/abs/2612.47139), Section 17.

- For every fixed strict slack α>1, both imperfect experiments require and attain, for sufficiently small requested success q, the exact uniform-design inverse of the connectivity probability of K_{n,m}. The rare-success coefficient is nm/[n^{m−1}m^{n−1}]^{1/(n+m−1)} and exponent 1/(n+m−1).
- For any finite connected simple edge-transitive host, uniform probabilities uniquely maximize connectivity for sufficiently small budgets. For every finite connected simple host, equal probability on a spanning tree is optimal (and every optimizer has that form) sufficiently near the certainty budget.
- With small strict leverage slack, the near-certainty budget in both models is exactly (n+m−1)q^{1/(n+m−1)}. In the incoherence model the all-confidence problem reduces exactly to reliability optimization.
- In dimension 2×2 the paper gives exact all-confidence formulas for small-slack incoherence and for both unrestricted-support models (α≥2). Small-slack supplied overestimates have explicit low and high endpoint intervals, but the middle interval is not claimed.

Classical rank-one tree reconstruction, Hariri's exponential finite-grid lower-bound technique and exact-score asymptotic, Cohen's 1986 reliability/redundancy optimization question and tree-only counterexample, and Hoeffding's 1956 extremal probability theorem are explicitly credited. The finite-grid graph-rank constraint, transfer from tree polynomial to exact low-budget reliability, and matrix-design phases are the scoped contributions. No arbitrary-rank, adaptive, additive-leverage single-log, or varying-dimension claim is made.

Internal independent mathematical review and finite diagnostics have been completed; this is a research preprint, not externally peer-reviewed or a priority guarantee. [Compiled proof](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md) · [rare-coefficient checker](rare-checker.py) · [phase checker](phase-checker.py).
