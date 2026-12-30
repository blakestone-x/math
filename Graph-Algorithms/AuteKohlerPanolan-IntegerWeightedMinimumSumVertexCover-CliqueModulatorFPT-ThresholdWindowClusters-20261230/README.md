# Integer-weighted minimum sum vertex cover: FPT by clique modulator

For arbitrary nonnegative binary integer vertex weights, the weighted min-sum vertex cover problem is fixed-parameter tractable by clique modulator size. This improves the XP algorithm of Aute–Köhler–Panolan (arXiv:2611.34312v1, Appendix 0.A) in its motivating integer-weight regime.

The proof uses bounded weight inversions, threshold-window clusters with deterministic spill, an additive region/gap dynamic program, and a bounded-Hessian integer quadratic program for each cluster.

- [Paper (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Exact finite diagnostics](verify.py) and [log](verification.log)

No general rational-weight, split-modulator, or cluster-modulator classification is claimed.
