# Sharp stability and observability of Gibbs-chain reduction

A quantitative companion to Ivan Z. Feng, [arXiv:2612.51183v1, Theorem 2.9](https://arxiv.org/html/2612.51183v1). Feng establishes exact information-preserving Gibbs reduction; this package studies nonzero loss.

* Exact universal one-step reconstruction modulus: `δ ≤ ‖K−EKE‖ ≤ (δ+√(4δ−3δ²))/2`, with both extremes attained.
* Worst-case t-step reconstruction order `min(1,√δ+tδ)`, plus a gap-dependent estimate and strictly positive finite-state counterexamples to uniform-in-time stability.
* Sharp mass-sensitive inverse of finite-time TV tests, with the exact stationary evaluation factor κ. Full all-initial-law TV tests cannot remove this factor even on three states with a fixed gap.
* Dimension-free balanced posterior sensitivity, a counterexample for rowwise posterior TV, and optimal trace-power estimates.

The claims apply to arbitrary finite two-component Gibbs pairs. The basic exact reduction/factorization and Frobenius monotonicity are explicitly credited to Feng and Choi–Wang, respectively. We are not claiming a new Burnside group classification, a faster sampler in runtime, or resolution of a conjecture explicitly posed by Feng. External priority and peer review remain provisional.

See `paper.tex` for complete proofs, `check_examples.py` for exact diagnostic calculations, and `VERIFICATION.md` for internal audit scope and provenance.

